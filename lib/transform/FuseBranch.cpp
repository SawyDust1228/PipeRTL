#include "mlir/IR/PatternMatch.h"
#include "mlir/Pass/Pass.h"
#include "mlir/Transforms/DialectConversion.h"
#include "mlir/Transforms/GreedyPatternRewriteDriver.h"
#include "retiming/RetimingOps.h"
#include "retiming/RetimingDialect.h"
#include "circt/Dialect/HW/HWOps.h"
#include "circt/Dialect/Comb/CombDialect.h"
#include "circt/Dialect/Comb/CombOps.h"
#include "llvm/ADT/SmallVector.h"
#include "llvm/ADT/TypeSwitch.h"
#include "llvm/ADT/STLExtras.h"
#include "mlir/IR/Visitors.h"
#include <numeric>
#include <queue>

#define GEN_PASS_DEF_FUSEBRANCHDELAY
#include "PassDetail.hpp"
#include "retiming/Passes.h"


using namespace mlir;
using namespace circt;


inline int getBitwidth(mlir::Type type) {
    if(hw::isHWIntegerType(type)) {
        auto integer = llvm::cast<IntegerType>(type);
        return integer.getWidth();
    }

    auto array = llvm::cast<hw::ArrayType>(type);
    return array.getSize() * array.getElementType().getIntOrFloatBitWidth();
}

inline int computeTotalCost(hw::HWModuleOp mod) {
    int cost = 0;
    for(auto op : mod.getOps<retiming::DelayOp>()) {
        auto type = op.getResult().getType();
        cost += getBitwidth(type) * op.getDelay();
    }
    return cost;
}

inline int computeTotalRegs(hw::HWModuleOp mod) {
    int regs = 0;
    for(auto op : mod.getOps<retiming::DelayOp>()) {
        regs += op.getDelay();
    }
    return regs;
}

struct FuseBranchDelayPattern : public OpRewritePattern<retiming::AbstractNodeOp> {
    using OpRewritePattern<retiming::AbstractNodeOp>::OpRewritePattern;

    LogicalResult matchAndRewrite(retiming::AbstractNodeOp curOp, PatternRewriter &rewriter) const override {
        if(llvm::isa<retiming::DelayOp>(curOp) && curOp->use_empty()){
            curOp->erase();
            return failure();
        }
        auto user_vec = llvm::to_vector(curOp->getUsers());
        llvm::SmallVector<retiming::DelayOp> delayOps;
        for(const auto op : user_vec) {
            if(auto op_cast = llvm::dyn_cast<retiming::DelayOp>(op)) {
                delayOps.push_back(op_cast);
            }
        }
        if(delayOps.size() <= 1)
            return failure();
        // get Clock
        mlir::Value clock = nullptr;
        if(auto op = llvm::dyn_cast<retiming::DelayOp>(curOp.getOperation())){
            clock = op.getClock();
        } else {
            clock = delayOps[0].getClock();
        }
        //TODO
        llvm::sort(delayOps.begin(), delayOps.end(), [&](retiming::DelayOp lhs, retiming::DelayOp rhs){
            return lhs.getDelay() < rhs.getDelay();
        });
        auto max_delay = delayOps.back().getDelay();
        llvm::SmallVector<uint32_t> delay_segments;

        for(auto [idx, op] : llvm::enumerate(delayOps)) {
            if(delay_segments.empty()) {
                assert(idx == 0);
                delay_segments.push_back(op.getDelay());
            } else {
                auto delta_delay = op.getDelay() - delayOps[idx - 1].getDelay();
                delay_segments.push_back(delta_delay);
            }
        }

        assert(std::accumulate(delay_segments.begin(), 
                                delay_segments.end(), 
                                static_cast<uint32_t>(0)) == max_delay);

        rewriter.setInsertionPointAfter(curOp);
        llvm::SmallVector<retiming::DelayOp> fused_delayOps;
        
        for(auto [op, delaySeg] : llvm::zip(delayOps, delay_segments)) {
            retiming::DelayOp fused_op;
            if(fused_delayOps.empty()) {
                fused_op = rewriter.create<retiming::DelayOp>(curOp->getLoc(), 
                    op.getResult().getType(), clock, curOp.getResult(), delaySeg);
            } else {
                if(delaySeg > 0) {
                    fused_op = rewriter.create<retiming::DelayOp>(fused_delayOps.back()->getLoc(), 
                        op.getResult().getType(), fused_delayOps.back().getClock(), 
                        fused_delayOps.back().getResult(), delaySeg);
                } else {
                    fused_op = fused_delayOps.back();
                }
            }
            rewriter.replaceAllUsesWith(op.getResult(), fused_op.getResult());
            fused_delayOps.push_back(fused_op);
        }
        
        for(auto op : delayOps) {
            rewriter.eraseOp(op);
        }

        return success();
    }
};

struct FuseBranchDelayPass : retiming::impl::FuseBranchDelayBase<FuseBranchDelayPass> {
    using retiming::impl::FuseBranchDelayBase<FuseBranchDelayPass>::FuseBranchDelayBase;

    void getDependentDialects(::mlir::DialectRegistry &registry) const final {
        registry.insert<retiming::RetimingDialect>();
    }

    void runOnOperation() override final {
        MLIRContext &context = getContext();
        int preArea = computeTotalCost(getOperation()), preRegs = computeTotalRegs(getOperation());
    
        RewritePatternSet patterns(&context);
        patterns.add<FuseBranchDelayPattern>(&context);
        if (failed(applyPatternsAndFoldGreedily(getOperation(), std::move(patterns))))
            signalPassFailure();
        
        totalBits = computeTotalCost(getOperation());
        totalReg = computeTotalRegs(getOperation());
        numBits = preArea -  (int)totalBits;
        numReg = preRegs - (int)totalReg;
        
        llvm::outs() << "Total Area After Optimization: " << totalBits  << ", Total Registers After Optimization: " << totalReg << "\n";
        // llvm::outs() << "Total Area Minimization: " << static_cast<int>(numBits.getValue())  << ", Total Registers Minimization: " << static_cast<int>(numReg.getValue()) << "\n";
    }
};


std::unique_ptr<mlir::Pass> retiming::createFuseBranchDelayPass() {
    return std::make_unique<FuseBranchDelayPass>();

}


