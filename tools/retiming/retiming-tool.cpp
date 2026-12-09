#include "circt/Dialect/HW/HWDialect.h"
#include "circt/Dialect/HW/HWOps.h"
#include "circt/Dialect/Comb/CombDialect.h"
#include "circt/Dialect/SV/SVDialect.h"
#include "circt/Dialect/Seq/SeqDialect.h"
#include "circt/Dialect/SV/SVPasses.h"
#include "circt/Conversion/ExportVerilog.h"
#include "circt/Conversion/Passes.h"
#include "circt/Support/Version.h"
#include "circt/Dialect/Seq/SeqPasses.h"

#include "mlir/IR/AsmState.h"
#include "mlir/Parser/Parser.h"
#include "mlir/Pass/PassManager.h"
#include "mlir/Support/Timing.h"
#include "mlir/Support/FileUtilities.h"
#include "mlir/Support/ToolUtilities.h"
#include "mlir/Transforms/Passes.h"
#include "mlir/Transforms/GreedyPatternRewriteDriver.h"


#include "llvm/ADT/SmallString.h"
#include "llvm/Support/CommandLine.h"
#include "llvm/Support/FileSystem.h"
#include "llvm/Support/Path.h"
#include "llvm/Support/PrettyStackTrace.h"
#include "llvm/Support/SourceMgr.h"
#include "llvm/Support/ToolOutputFile.h"
#include "llvm/Support/raw_ostream.h"
#include "llvm/Support/InitLLVM.h"

#include "retiming/RetimingDialect.h"
#include "retiming/RetimingOps.h"
#include "retiming/Passes.h"

#include <memory>
#include <string>

using namespace circt;
using namespace mlir;
using namespace llvm;

//===----------------------------------------------------------------------===//
// Command Line Arguments
//===----------------------------------------------------------------------===//

static cl::OptionCategory mainCategory("Retiming Options");

static cl::opt<std::string> inputFilename(cl::Positional,
                                          cl::desc("<input file>"),
                                          cl::init("-"), cl::cat(mainCategory));

static cl::opt<std::string> topModulename("top", cl::desc("top module name"),
                                           cl::value_desc("filename"),
                                           cl::init(""),
                                           cl::cat(mainCategory));

static cl::opt<std::string> outputFilename("o", cl::desc("Output filename"),
                                           cl::value_desc("filename"),
                                           cl::init("-"),
                                           cl::cat(mainCategory));


static cl::opt<bool> disableOptimization("disable-optimization", 
                                        cl::desc("Directly emit Verilog without retiming"), 
                                        cl::init(false), 
                                        cl::cat(mainCategory));


static cl::opt<bool> verbose("verbose", 
                                        cl::desc("print pass timing and area reduction"), 
                                        cl::init(false), 
                                        cl::cat(mainCategory));

static std::unique_ptr<Pass> createSimpleCanonicalizerPass() {
  mlir::GreedyRewriteConfig config;
  config.useTopDownTraversal = true;
  config.enableRegionSimplification = false;
  return mlir::createCanonicalizerPass(config);
}

static void populatePipeline(
    PassManager &pm, 
    std::optional<std::unique_ptr<llvm::ToolOutputFile>> &outputFile,
    StringRef timingModelDataPath) 
{   
    retiming::ClearUselessModulesOptions moduleOptions;
    if(!topModulename.empty()) {
        moduleOptions.topModuleName = topModulename;
    }
    pm.addPass(retiming::createClearUselessModulesPass(moduleOptions));
    pm.addPass(retiming::createInlineModulesPass());
    if(!disableOptimization) {
        pm.nest<hw::HWModuleOp>().addPass(retiming::createDCEPass());
        retiming::CombPredictOptions modelOptions;
        modelOptions.dataFile = timingModelDataPath.str();
        pm.nest<hw::HWModuleOp>().addPass(retiming::createCombPredictPass(modelOptions));
        pm.nest<hw::HWModuleOp>().addPass(retiming::createLowerFIRRegPass());
        pm.nest<hw::HWModuleOp>().addPass(retiming::createFuseDelayPass());
        pm.nest<hw::HWModuleOp>().addPass(retiming::createShareDelayFanoutPass());
        // MinAreaRetiming builds a CircuitGraph that is anchored on
        // retiming.in_port / retiming.out_port markers. Insert the
        // markers just before it runs and strip them right after.
        pm.nest<hw::HWModuleOp>().addPass(retiming::createInsertPortNodesPass());
        pm.nest<hw::HWModuleOp>().addPass(retiming::createMinAreaRetimingPass());
        pm.nest<hw::HWModuleOp>().addPass(retiming::createLowerStageToDelayPass());
        pm.nest<hw::HWModuleOp>().addPass(retiming::createRemovePortNodesPass());
        pm.nest<hw::HWModuleOp>().addPass(retiming::createReportPerfPass());
        pm.nest<hw::HWModuleOp>().addPass(retiming::createFuseBranchDelayPass());
        pm.nest<hw::HWModuleOp>().addPass(retiming::createLowingDelayToRegPass());
    }

    pm.nest<hw::HWModuleOp>().addPass(retiming::createAddZeroResetPass());

    if(!disableOptimization) {
        pm.nest<hw::HWModuleOp>().addPass(createCSEPass());
        pm.nest<hw::HWModuleOp>().addPass(createSimpleCanonicalizerPass());
        pm.nest<hw::HWModuleOp>().addPass(createCSEPass());
    }

    pm.addPass(sv::createHWMemSimImplPass());
    pm.nest<hw::HWModuleOp>().addPass(seq::createSeqFIRRTLLowerToSVPass());
    
    pm.addPass(seq::createSeqLowerToSVPass());
    if(!disableOptimization) {
        pm.nest<hw::HWModuleOp>().addPass(createCSEPass());
        pm.nest<hw::HWModuleOp>().addPass(createSimpleCanonicalizerPass());
        pm.nest<hw::HWModuleOp>().addPass(createCSEPass());
        pm.nest<hw::HWModuleOp>().addPass(sv::createHWCleanupPass());
    }
    pm.nest<hw::HWModuleOp>().addPass(sv::createHWLegalizeModulesPass());
    // Tidy up the IR to improve verilog emission quality.
    if (!disableOptimization)
        pm.nest<hw::HWModuleOp>().addPass(sv::createPrettifyVerilogPass());
    pm.addPass(createExportVerilogPass((*outputFile)->os()));
}

static LogicalResult processBuffer(
    MLIRContext &context,
    TimingScope &ts,
    llvm::SourceMgr &SourceMgr,
    std::optional<std::unique_ptr<llvm::ToolOutputFile>> &outputFile,
    StringRef timingModelDataPath
) {
    mlir::OwningOpRef<mlir::ModuleOp> mod;
    {
        ts.nest("Parse MLIR Input");
        mod = parseSourceFile<ModuleOp>(SourceMgr, &context);
    }
    if(!mod)
        return failure();
    PassManager pm(&context);
    if(verbose)
        pm.enableStatistics();
    pm.enableVerifier();
    pm.enableTiming(ts);
    if(failed(applyPassManagerCLOptions(pm)))
        return failure();

    populatePipeline(pm, outputFile, timingModelDataPath);

    if(failed(pm.run(mod.get())))
        return failure();
        
    return success();
}

static LogicalResult processInput(MLIRContext &context, TimingScope &ts,
                  std::unique_ptr<llvm::MemoryBuffer> buffer,
                  Optional<std::unique_ptr<llvm::ToolOutputFile>> &outputFile,
                  StringRef timingModelDataPath) {
    llvm::SourceMgr sourceMgr;
    sourceMgr.AddNewSourceBuffer(std::move(buffer), llvm::SMLoc());

    SourceMgrDiagnosticHandler sourceMgrHandler(sourceMgr, &context);
    return processBuffer(context, ts, sourceMgr, outputFile, timingModelDataPath);
}

static LogicalResult executeRetiming(MLIRContext &context, StringRef timingModelDataPath) {
    // Create the timing manager we use to sample execution times.
    DefaultTimingManager tm;
    applyDefaultTimingManagerCLOptions(tm);
    if(verbose)
        tm.setEnabled(true);
    auto ts = tm.getRootScope();

    // Set up the input file.
    std::string errorMessage;
    auto input = openInputFile(inputFilename, &errorMessage);
    if (!input) {
        llvm::errs() << errorMessage << "\n";
        return failure();
    }

    // Create the output directory or output file depending on our mode.
    Optional<std::unique_ptr<llvm::ToolOutputFile>> outputFile;
    // Create an output file.
    outputFile.emplace(openOutputFile(outputFilename, &errorMessage));
    if (!outputFile.value()) {
        llvm::errs() << errorMessage << "\n";
        return failure();
    }


    // Register our dialects.
    DialectRegistry registry;
    registry.insert<hw::HWDialect, comb::CombDialect, seq::SeqDialect,
                    sv::SVDialect, retiming::RetimingDialect>();

    context.appendDialectRegistry(registry);

    // Process the input.
    if (failed(processInput(context, ts, std::move(input), outputFile,
                            timingModelDataPath)))
        return failure();

    // If the result succeeded and we're emitting a file, close it.
    if (outputFile.has_value())
        outputFile.value()->keep();

    if(verbose)
        tm.print();

    return success();
    
}

int main(int argc, char **argv) {
    InitLLVM y(argc, argv);
    // Hide default LLVM options, other than for this tool.
    // MLIR options are added below.
    cl::HideUnrelatedOptions(mainCategory);

    {
        // MLIR transforms:
        // Don't use registerTransformsPasses, pulls in too much.
        registerCSEPass();
        registerCanonicalizerPass();
        registerStripDebugInfoPass();
        registerSymbolDCEPass();

        sv::registerPasses();
        seq::registerPasses();

        // Export passes:
        // registerExportSplitVerilogPass();
        registerExportVerilogPass();
    }


    // Register any pass manager command line options.
    registerMLIRContextCLOptions();
    registerPassManagerCLOptions();
    registerDefaultTimingManagerCLOptions();
    registerAsmPrinterCLOptions();

    cl::AddExtraVersionPrinter(
      [](raw_ostream &os) { os << getCirctVersion() << '\n'; });
    // Parse pass names in main to ensure static initialization completed.
    cl::ParseCommandLineOptions(argc, argv, "MLIR-based Verilog Retiming Tool\n");

    MLIRContext context;
    SmallString<256> timingModelDataPath;
    if (!disableOptimization) {
        timingModelDataPath = "third_party/xgboost/data.csv";
        if (!llvm::sys::fs::exists(timingModelDataPath)) {
            timingModelDataPath = llvm::sys::fs::getMainExecutable(
                argv[0], reinterpret_cast<void *>(&main));
            llvm::sys::path::remove_filename(timingModelDataPath);
            llvm::sys::path::append(timingModelDataPath, "..", "..",
                                   "third_party/xgboost/data.csv");
            llvm::sys::path::remove_dots(timingModelDataPath, true);
        }
        if (!llvm::sys::fs::exists(timingModelDataPath)) {
            llvm::errs() << "Cannot open timing model CSV: " << timingModelDataPath
                         << "\n";
            return 1;
        }
    }

    // Do the guts of the firtool process.
    auto result = executeRetiming(context, timingModelDataPath);

    // Use "exit" instead of return'ing to signal completion.  This avoids
    // invoking the MLIRContext destructor, which spends a bunch of time
    // deallocating memory etc which process exit will do for us.
    exit(failed(result));
}
