#include "circt/Dialect/HW/HWOps.h"
#include "mlir/IR/Builders.h"
#include "mlir/Pass/Pass.h"
#include "retiming/RetimingDialect.h"
#include "retiming/RetimingOps.h"
#include "llvm/ADT/STLExtras.h"

#define GEN_PASS_DEF_INSERTPORTNODES
#include "PassDetail.hpp"
#include "retiming/Passes.h"

using namespace mlir;
using namespace circt;

struct InsertPortNodesPass
    : public retiming::impl::InsertPortNodesBase<InsertPortNodesPass> {
    using retiming::impl::InsertPortNodesBase<
        InsertPortNodesPass>::InsertPortNodesBase;

    void getDependentDialects(DialectRegistry &registry) const final {
        registry.insert<retiming::RetimingDialect>();
    }

    void runOnOperation() override {
        auto mod = getOperation();
        OpBuilder builder(&getContext());

        // === Sources (PinNodes in CircuitGraph) ===
        // 1. Module input arguments (excluding clock/reset).
        builder.setInsertionPointToStart(mod.getBodyBlock());
        for (const auto &[port, arg] :
             llvm::zip(mod.getPorts().inputs, mod.getArguments())) {
            auto name = port.getName().str();
            if (name == "clock" || name == "reset") {
                continue;
            }
            builder.create<retiming::DefInPortOp>(arg.getLoc(), arg);
        }

        // 2. & 3. hw::InstanceOp / retiming::DelayResetOp results, plus
        //        emit sink markers right before each sink consumer so that
        //        each DefOutPortOp pairs with a unique downstream op.
        SmallVector<Operation *> instances;
        SmallVector<retiming::DelayResetOp> delayResets;
        SmallVector<hw::OutputOp> outputs;
        mod.getBodyBlock()->walk([&](Operation *op) {
            if (auto inst = llvm::dyn_cast<hw::InstanceOp>(op))
                instances.push_back(inst);
            else if (auto dr = llvm::dyn_cast<retiming::DelayResetOp>(op))
                delayResets.push_back(dr);
            else if (auto out = llvm::dyn_cast<hw::OutputOp>(op))
                outputs.push_back(out);
        });

        // in_port on instance results
        for (auto *op : instances) {
            builder.setInsertionPointAfter(op);
            for (auto result : op->getResults()) {
                builder.create<retiming::DefInPortOp>(result.getLoc(), result);
            }
        }
        // in_port on delay-reset results
        for (auto dr : delayResets) {
            builder.setInsertionPointAfter(dr);
            auto result = dr.getResult();
            builder.create<retiming::DefInPortOp>(result.getLoc(), result);
        }

        // out_port right before each sink op, one per relevant operand.
        for (auto out : outputs) {
            builder.setInsertionPoint(out);
            for (auto operand : out.getOperands()) {
                builder.create<retiming::DefOutPortOp>(operand.getLoc(),
                                                       operand);
            }
        }
        for (auto *op : instances) {
            builder.setInsertionPoint(op);
            for (auto operand : op->getOperands()) {
                builder.create<retiming::DefOutPortOp>(operand.getLoc(),
                                                       operand);
            }
        }
        for (auto dr : delayResets) {
            builder.setInsertionPoint(dr);
            // Only the data input is a meaningful graph sink; clock/reset
            // are module ports and resetValue is typically a constant.
            auto input = dr.getInput();
            builder.create<retiming::DefOutPortOp>(input.getLoc(), input);
        }
    }
};

std::unique_ptr<mlir::Pass> retiming::createInsertPortNodesPass() {
    return std::make_unique<InsertPortNodesPass>();
}
