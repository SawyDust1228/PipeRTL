#include "circt/Dialect/HW/HWDialect.h"
#include "circt/Dialect/HW/HWOps.h"
#include "circt/Dialect/Comb/CombDialect.h"
#include "circt/Dialect/Comb/CombOps.h"

#include "mlir/IR/BuiltinOps.h"
#include "mlir/IR/MLIRContext.h"
#include "mlir/IR/PatternMatch.h"
#include "mlir/IR/SymbolTable.h"
#include "mlir/IR/Value.h"
#include "mlir/Pass/Pass.h"
#include "mlir/Support/LogicalResult.h"
#include "mlir/Transforms/DialectConversion.h"
#include "mlir/Transforms/GreedyPatternRewriteDriver.h"

#include "llvm/ADT/STLExtras.h"
#include "llvm/ADT/SmallVector.h"

#include "retiming/RetimingOps.h"

#include <iterator>
#include <memory>

#define GEN_PASS_DEF_SHAREDELAYFANOUT
#include "PassDetail.hpp"
#include "retiming/Passes.h"

using namespace mlir;
using namespace circt;


struct ShareDelayFanoutPattern : public OpRewritePattern<retiming::DelayOp> {
    using OpRewritePattern<retiming::DelayOp>::OpRewritePattern;

    static bool isAbstractNodeUser(retiming::DelayOp op) {
        for (auto *user : op->getUsers()) {
            if (!llvm::isa<retiming::AbstractNodeOp>(user))
                return false;
        }
        return true;
    }

    LogicalResult matchAndRewrite(retiming::DelayOp op, PatternRewriter &rewriter) const override {
        if (op->hasOneUse() && isAbstractNodeUser(op)) {
            return failure();
        }
        rewriter.setInsertionPointAfter(op);
        auto node =  rewriter.create<retiming::AbstractNodeOp>(op->getLoc(), op.getResult());
        rewriter.replaceAllUsesExcept(op.getResult(), node.getResult(), node);
        return success();
    }
};

void findMultiFanoutOps(mlir::Operation * op, 
                        llvm::DenseSet<mlir::Operation * >& visited, 
                        llvm::DenseSet<mlir::Operation * >& ops) {
    if(visited.contains(op)) {
        return;
    }
    llvm::TypeSwitch<mlir::Operation *, void>(op)
        .template Case<retiming::DelayOp>([&](retiming::DelayOp op){
            visited.insert(op);
            for(const auto user : op->getUsers()) {
                findMultiFanoutOps(user, visited, ops);
            }
        })
        .template Case<hw::OutputOp>([&](hw::OutputOp op){
            visited.insert(op);
            return;
        })
        .Default([&](Operation* op){
            if(op->getDialect()->getNamespace() == "sv") {
                return;
            }
            visited.insert(op);
            if(!op->hasOneUse()) {
                ops.insert(op);
            }

            for(const auto user : op->getUsers()) {
                findMultiFanoutOps(user, visited, ops);
            }

        }
    );

    visited.insert(op);
}

void insertAbstractNode(IRRewriter& rewriter, mlir::Operation * op) {
    rewriter.setInsertionPointAfter(op);
    for(auto result : op->getResults()) {
        auto node =  rewriter.create<retiming::AbstractNodeOp>(op->getLoc(), result);
        rewriter.replaceAllUsesExcept(result, node.getResult(), node);
    }
}

void insertAbstractNode(IRRewriter& rewriter, hw::HWModuleOp mod,  mlir::Value port) {
    rewriter.setInsertionPointToStart(mod.getBodyBlock());
    auto node =  rewriter.create<retiming::AbstractNodeOp>(mod->getLoc(), port);
    rewriter.replaceAllUsesExcept(port, node.getResult(), node);
}

struct ShareDelayFanoutPass : public retiming::impl::ShareDelayFanoutBase<ShareDelayFanoutPass> {
    using retiming::impl::ShareDelayFanoutBase<ShareDelayFanoutPass>::ShareDelayFanoutBase;

    void getDependentDialects(::mlir::DialectRegistry &registry) const final {
        registry.insert<retiming::RetimingDialect>();
    }

    void runOnOperation() override final {
        hw::HWModuleOp mod = getOperation();

        IRRewriter rewriter(&getContext());

        llvm::SmallVector<mlir::Value, 12> in_ports;
        for(const auto& [port, info] : llvm::zip(mod.getArguments(), mod.getPorts().inputs)) {
            if(info.name == "clock" || info.name == "reset") {
                continue;
            }
            in_ports.push_back(port);
        }

        llvm::DenseSet<mlir::Operation *> visited, multiFanoutOps;
        
        for(const auto port : in_ports) {
            for(const auto user : port.getUsers()) {
                findMultiFanoutOps(user, visited, multiFanoutOps);
            }
        }
        visited.clear();
        for(auto op : multiFanoutOps) {
            insertAbstractNode(rewriter, op);
        }

        for (auto port : in_ports) {
            insertAbstractNode(rewriter, mod, port);
        }
        multiFanoutOps.clear();

        MLIRContext &context = getContext();
        RewritePatternSet patterns(&context);
        patterns.add<ShareDelayFanoutPattern>(&context);
        if (failed(applyPatternsAndFoldGreedily(getOperation(), std::move(patterns))))
            signalPassFailure();

    }
};


std::unique_ptr<mlir::Pass> retiming::createShareDelayFanoutPass() {
    return std::make_unique<ShareDelayFanoutPass>();
}
