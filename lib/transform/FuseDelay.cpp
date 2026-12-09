#include "mlir/IR/PatternMatch.h"
#include "mlir/Pass/Pass.h"
#include "mlir/Transforms/DialectConversion.h"
#include "mlir/Transforms/GreedyPatternRewriteDriver.h"
#include "retiming/RetimingOps.h"
#include "circt/Dialect/Seq/SeqOps.h"
#include "retiming/RetimingDialect.h"
#include "circt/Dialect/HW/HWOps.h"
#include "llvm/ADT/SmallVector.h"
#include "retiming/RegUtils.h"
#include "llvm/ADT/TypeSwitch.h"
#include "llvm/ADT/STLExtras.h"
#include "mlir/IR/Visitors.h"
#include <numeric>
#include <queue>

#define GEN_PASS_DEF_FUSEDELAY
#include "PassDetail.hpp"
#include "retiming/Passes.h"

using namespace mlir;
using namespace circt;

struct FuseDelayPattern : public OpRewritePattern<retiming::DelayOp> {
    using OpRewritePattern<retiming::DelayOp>::OpRewritePattern;
    LogicalResult matchAndRewrite(retiming::DelayOp op, PatternRewriter &rewriter) const override {
        if(op->use_empty()) {
            op->erase();
            return failure();
        }
        if(!op->hasOneUse())
            return failure();
        auto user_vec = llvm::to_vector(op->getUsers());
        if(!llvm::isa<retiming::DelayOp>(user_vec[0]))
            return failure();
        auto nextOp = llvm::dyn_cast<retiming::DelayOp>(user_vec[0]);
        rewriter.updateRootInPlace(op, [&]{
            op.setDelay(op.getDelay() + nextOp.getDelay());
        });
        nextOp->replaceAllUsesWith(op->getResults());
        // nextOp->erase();
        return success();
    }
};

struct FuseDelayPass : retiming::impl::FuseDelayBase<FuseDelayPass> {
    using retiming::impl::FuseDelayBase<FuseDelayPass>::FuseDelayBase;

    void getDependentDialects(::mlir::DialectRegistry &registry) const final {
        registry.insert<retiming::RetimingDialect>();
    }

    void runOnOperation() override final {
        MLIRContext &context = getContext();
        RewritePatternSet patterns(&context);
        patterns.add<FuseDelayPattern>(&context);
        if (failed(applyPatternsAndFoldGreedily(getOperation(), std::move(patterns))))
            signalPassFailure();
        
    }
};

std::unique_ptr<mlir::Pass> retiming::createFuseDelayPass() {
    return std::make_unique<FuseDelayPass>();

}