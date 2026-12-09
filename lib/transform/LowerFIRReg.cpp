
#include "circt/Dialect/HW/HWDialect.h"
#include "circt/Dialect/Seq/SeqDialect.h"
#include "mlir/IR/BuiltinOps.h"
#include "mlir/IR/MLIRContext.h"
#include "mlir/IR/PatternMatch.h"
#include "mlir/IR/SymbolTable.h"
#include "mlir/Pass/Pass.h"
#include "circt/Dialect/HW/HWOps.h"
#include "mlir/Support/LogicalResult.h"
#include "mlir/Transforms/DialectConversion.h"
#include "circt/Dialect/Comb/CombDialect.h"
#include "circt/Dialect/Seq/SeqOps.h"
#include "retiming/RetimingDialect.h"
#include "retiming/RegUtils.h"
#include "retiming/RetimingOps.h"

#include <cassert>
#include <memory>

#define GEN_PASS_DEF_LOWERFIRREG
#include "PassDetail.hpp"
#include "retiming/Passes.h"

using namespace mlir;
using namespace circt;

template<typename RegLikeOp>
struct LowerFIRRegPattern : public OpRewritePattern<RegLikeOp> {
    using OpRewritePattern<RegLikeOp>::OpRewritePattern;
    static bool isZero(mlir::Value resetValue) {
        if(auto defineOp = resetValue.getDefiningOp()) {
            if(auto constOp = llvm::dyn_cast<hw::ConstantOp>(defineOp)) {
                if(constOp.getValue().isZero()) {
                    return true;
                }
            }
        }
        return false;
    }
    LogicalResult matchAndRewrite(RegLikeOp op, PatternRewriter &rewriter) const override {
        retiming::RegInfo info(op); 
        rewriter.setInsertionPointAfter(op);
        mlir::Operation* delayOp;
        if(info.reset && !isZero(info.resetValue)) {
            delayOp = rewriter.create<retiming::DelayResetOp>(op.getLoc(), info.dataType, info.clock, 
                info.next, info.reset, info.resetValue, rewriter.getI32IntegerAttr(1));
        } else {
            delayOp = rewriter.create<retiming::DelayOp>(op.getLoc(), info.dataType, info.clock, 
                info.next, rewriter.getI32IntegerAttr(1));
        } 
        auto hint = getSVNameHint(op);
        if(hint) {
            setSVNameHint(delayOp, hint.value());
        }
        rewriter.replaceOp(op, delayOp->getResults());
        return success();
    }
};


struct LowerFIRRegPass : public retiming::impl::LowerFIRRegBase<LowerFIRRegPass> {
    using retiming::impl::LowerFIRRegBase<LowerFIRRegPass>::LowerFIRRegBase;
    void getDependentDialects(::mlir::DialectRegistry &registry) const final {
        registry.insert<retiming::RetimingDialect>();
    }

    std::pair<uint64_t, uint64_t> getNumPureRegs(hw::HWModuleOp mod) {
        uint64_t result = 0, no_zero = 0;
        mod->walk([&](mlir::Operation* op){
            if(retiming::is_reg(op)) {
                retiming::RegInfo info(op);
                if(info.reset == nullptr) {
                    result += 1;
                } else {
                    assert(info.resetValue);
                    if(auto defOp = info.resetValue.getDefiningOp()) {
                        if(auto constOp = llvm::dyn_cast<hw::ConstantOp>(defOp)) {
                            if(constOp.getValue().isZero()) {
                                result += 1;
                            } else {
                                no_zero += 1;
                            }
                        } else {defOp->dump();assert(false);}
                    } else {assert(false);}
                }
            }
        });
        return std::make_pair(result, no_zero);
    }

    void runOnOperation() final {
        MLIRContext &context = getContext();
        auto mod = dyn_cast<mlir::ModuleOp>(getOperation()->getBlock()->getParentOp());

        auto pure_pair = getNumPureRegs(getOperation());
        numPureRegs = pure_pair.first + pure_pair.second;
    
        ConversionTarget target(context);
        target.addIllegalDialect<seq::SeqDialect>();
        target.addLegalDialect<hw::HWDialect>();
        // target.addIllegalOp<hw::InstanceOp>();
        target.addDynamicallyLegalOp<hw::InstanceOp>([&](hw::InstanceOp op){
            auto ref = SymbolTable::lookupSymbolIn(mod, op.getModuleName());
            if(auto generated = llvm::dyn_cast<hw::HWModuleGeneratedOp>(ref)) {
                auto schema = cast<hw::HWGeneratorSchemaOp>(SymbolTable::lookupSymbolIn(mod, generated.getGeneratorKind()));
                return schema.getDescriptor() == "FIRRTL_Memory";
            } else {
                if(auto external = llvm::dyn_cast<hw::HWModuleExternOp>(ref)) {
                    return true;
                }
            }    
            return false;        
        });

        target.addLegalDialect<retiming::RetimingDialect>();
        target.addLegalDialect<comb::CombDialect>();

        RewritePatternSet patterns(&context);
        patterns.add<
            LowerFIRRegPattern<seq::FirRegOp>,
            LowerFIRRegPattern<seq::CompRegOp>,
            LowerFIRRegPattern<seq::CompRegClockEnabledOp>
        >(&context);
        if (failed(applyPartialConversion(getOperation(), target, std::move(patterns))))
            signalPassFailure();
        
        llvm::outs() << "Total pure regs: " << numPureRegs << ", Total none zero reset regs: " << pure_pair.second << "\n";
    }
};

std::unique_ptr<mlir::Pass> retiming::createLowerFIRRegPass() {
    return std::make_unique<LowerFIRRegPass>();
}



