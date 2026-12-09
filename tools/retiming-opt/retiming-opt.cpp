#include "circt/Dialect/HW/HWDialect.h"
#include "circt/Dialect/SV/SVDialect.h"
#include "circt/Dialect/Seq/SeqDialect.h"
#include "circt/Dialect/Seq/SeqPasses.h"
#include "circt/Dialect/Comb/CombDialect.h"
#include "mlir/Pass/PassRegistry.h"
#include "circt/Dialect/SV/SVPasses.h"
#include "mlir/Tools/mlir-opt/MlirOptMain.h"
#include "mlir/Transforms/Passes.h"
#include "retiming/Passes.h"
#include "retiming/RetimingDialect.h"
#include "circt/Conversion/Passes.h"
#include "circt/Conversion/ExportVerilog.h"

using namespace circt;

int main(int argc, char **argv) {
    mlir::DialectRegistry registry;
    registry.insert<hw::HWDialect>();
    registry.insert<sv::SVDialect>();
    registry.insert<seq::SeqDialect>();
    registry.insert<comb::CombDialect>();
    registry.insert<retiming::RetimingDialect>();
    retiming::registerPasses();
    sv::registerPasses();
    seq::registerPasses();
    mlir::registerCSEPass();
    mlir::registerSCCPPass();
    mlir::registerInlinerPass();
    mlir::registerCanonicalizerPass();
    mlir::registerViewOpGraphPass();
    mlir::registerSymbolDCEPass();
    // registerExportSplitVerilogPass();
    registerExportVerilogPass();
    return mlir::failed(mlir::MlirOptMain(
      argc, argv, "Retiming Opitmization Driver", registry));
}