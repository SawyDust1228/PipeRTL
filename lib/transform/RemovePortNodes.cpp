#include "circt/Dialect/HW/HWOps.h"
#include "mlir/IR/PatternMatch.h"
#include "mlir/Pass/Pass.h"
#include "mlir/Transforms/GreedyPatternRewriteDriver.h"
#include "retiming/RetimingDialect.h"
#include "retiming/RetimingOps.h"

#define GEN_PASS_DEF_REMOVEPORTNODES
#include "PassDetail.hpp"
#include "retiming/Passes.h"

using namespace mlir;

struct RemoveInPortPattern : public OpRewritePattern<retiming::DefInPortOp> {
    using OpRewritePattern<retiming::DefInPortOp>::OpRewritePattern;
    LogicalResult matchAndRewrite(retiming::DefInPortOp op,
                                  PatternRewriter &rewriter) const override {
        rewriter.eraseOp(op);
        return success();
    }
};

struct RemoveOutPortPattern : public OpRewritePattern<retiming::DefOutPortOp> {
    using OpRewritePattern<retiming::DefOutPortOp>::OpRewritePattern;
    LogicalResult matchAndRewrite(retiming::DefOutPortOp op,
                                  PatternRewriter &rewriter) const override {
        rewriter.eraseOp(op);
        return success();
    }
};

struct RemovePortNodesPass
    : public retiming::impl::RemovePortNodesBase<RemovePortNodesPass> {
    using retiming::impl::RemovePortNodesBase<
        RemovePortNodesPass>::RemovePortNodesBase;

    void getDependentDialects(::mlir::DialectRegistry &registry) const final {
        registry.insert<retiming::RetimingDialect>();
    }

    void runOnOperation() override final {
        MLIRContext &context = getContext();
        RewritePatternSet patterns(&context);
        patterns.add<RemoveInPortPattern, RemoveOutPortPattern>(&context);
        if (failed(applyPatternsAndFoldGreedily(getOperation(),
                                                std::move(patterns))))
            signalPassFailure();
    }
};

std::unique_ptr<mlir::Pass> retiming::createRemovePortNodesPass() {
    return std::make_unique<RemovePortNodesPass>();
}
