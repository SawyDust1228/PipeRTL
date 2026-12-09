#include "circt/Dialect/HW/HWDialect.h"
#include "circt/Support/LLVM.h"
#include "mlir/IR/BuiltinAttributes.h"
#include "mlir/IR/PatternMatch.h"
#include "mlir/Pass/Pass.h"
#include "mlir/Support/LogicalResult.h"
#include "mlir/Transforms/DialectConversion.h"
#include "mlir/Transforms/GreedyPatternRewriteDriver.h"
#include "retiming/RetimingOps.h"
#include "retiming/RetimingDialect.h"
#include "circt/Dialect/HW/HWOps.h"
#include "circt/Dialect/Seq/SeqDialect.h"
#include "circt/Dialect/Seq/SeqOps.h"
#include "circt/Dialect/Comb/CombDialect.h"
#include "circt/Support/Namespace.h"
#include "llvm/ADT/SmallVector.h"
#include <memory>

#define GEN_PASS_DEF_LOWINGDELAYTOREG
#include "PassDetail.hpp"
#include "retiming/Passes.h"

using namespace mlir;
using namespace circt;

struct LowingDelayPattern : public OpRewritePattern<retiming::DelayOp> {
    using OpRewritePattern<retiming::DelayOp>::OpRewritePattern;
    LogicalResult matchAndRewrite(retiming::DelayOp op, PatternRewriter &rewriter) const override {
        auto num_regs = static_cast<int>(op.getDelay());
        llvm::SmallVector<seq::FirRegOp> regOps;
        Namespace ns;
        rewriter.setInsertionPointAfter(op);
        auto hint = getSVNameHint(op);

        for(auto i = 0; i < num_regs; ++i) {
            seq::FirRegOp reg;
            auto name = hint ? ns.newName(hint.value()) : ns.newName("_reg");
            if(regOps.empty()) {
                reg = rewriter.create<seq::FirRegOp>(op->getLoc(), 
                op.getInput(), op.getClock(), rewriter.getStringAttr(name));
            } else {
                auto prevOp = regOps.back();
                reg = rewriter.create<seq::FirRegOp>(prevOp->getLoc(), 
                prevOp.getResult(), prevOp.getClk(), rewriter.getStringAttr(name));
            }
            regOps.push_back(reg);
        }

        rewriter.replaceOp(op, regOps.back()->getResults());
        return success();
    }
};

struct LowingAbstractNodePattern : public OpRewritePattern<retiming::AbstractNodeOp> {
    using OpRewritePattern<retiming::AbstractNodeOp>::OpRewritePattern;
    LogicalResult matchAndRewrite(retiming::AbstractNodeOp op, PatternRewriter &rewriter) const override {
        rewriter.replaceOp(op, op.getInput());
        return success();
    }
};

struct LowingDelayResetPattern : public OpRewritePattern<retiming::DelayResetOp> {
    using OpRewritePattern<retiming::DelayResetOp>::OpRewritePattern;
    LogicalResult matchAndRewrite(retiming::DelayResetOp op, PatternRewriter &rewriter) const override {
        seq::FirRegOp reg;
        Namespace ns;
        rewriter.setInsertionPointAfter(op);
        auto hint = getSVNameHint(op);
        auto name = hint ? ns.newName(hint.value()) : ns.newName("_reg_with_reset");
        reg = rewriter.create<seq::FirRegOp>(op->getLoc(), 
                op.getInput(), op.getClock(), rewriter.getStringAttr(name),
                op.getReset(), op.getResetValue());
        rewriter.replaceOp(op, reg->getResults());
        return success();
    }
};

struct LowingDelayToRegPass : public retiming::impl::LowingDelayToRegBase<LowingDelayToRegPass> {
    using retiming::impl::LowingDelayToRegBase<LowingDelayToRegPass>::LowingDelayToRegBase;

    void getDependentDialects(mlir::DialectRegistry &registry) const final {
        registry.insert<seq::SeqDialect>();
    }

    void runOnOperation() override final {
        MLIRContext &context = getContext();
        ConversionTarget target(context);
        target.addIllegalDialect<retiming::RetimingDialect>();
        target.addLegalDialect<hw::HWDialect>();
        target.addLegalDialect<comb::CombDialect>();
        target.addLegalDialect<seq::SeqDialect>();

        RewritePatternSet patterns(&context);
        patterns.add<LowingDelayPattern>(&context);
        patterns.add<LowingAbstractNodePattern>(&context);
        patterns.add<LowingDelayResetPattern>(&context);
        if (failed(applyPartialConversion(getOperation(), target, std::move(patterns))))
            signalPassFailure();
    }

};


std::unique_ptr<mlir::Pass> retiming::createLowingDelayToRegPass() {
    return std::make_unique<LowingDelayToRegPass>();
}


