#include "mlir/IR/PatternMatch.h"
#include "circt/Support/Namespace.h"
#include "mlir/Pass/Pass.h"
#include "mlir/Transforms/DialectConversion.h"
#include "mlir/Transforms/GreedyPatternRewriteDriver.h"
#include "circt/Dialect/Seq/SeqOps.h"
#include "circt/Dialect/HW/HWOps.h"
#include "llvm/ADT/SmallVector.h"
#include "retiming/RegUtils.h"
#include "llvm/ADT/TypeSwitch.h"
#include "llvm/ADT/STLExtras.h"
#include "mlir/IR/Visitors.h"

#include "retiming/RetimingDialect.h"
#include "retiming/RetimingOps.h"
#include "retiming/RegUtils.h"
#include <numeric>
#include <queue>

#define GEN_PASS_DEF_ADDZERORESET
#include "PassDetail.hpp"
#include "retiming/Passes.h"

using namespace mlir;
using namespace circt;

struct AddZeroResetPass : retiming::impl::AddZeroResetBase<AddZeroResetPass> {
    using retiming::impl::AddZeroResetBase<AddZeroResetPass>::AddZeroResetBase;

    void getDependentDialects(::mlir::DialectRegistry &registry) const final {
        registry.insert<retiming::RetimingDialect>();
    }

    void runOnOperation() override final {
        auto mod = getOperation();
        mlir::Value reset = nullptr;
        Namespace ns;
        for(auto [arg, port]: llvm::zip(mod.getArguments(), mod.getPorts().inputs)) {
            if(port.getName() == "reset") {
                reset = arg;
            }
        }
        mlir::Value forceClock = nullptr;
        SmallVector<Operation*> regs;
        for(auto &opRef: mod.getOps()) {
            auto op = &opRef;
            if(retiming::is_reg(op)) {
                retiming::RegInfo info(op);
                forceClock = info.clock;
                regs.push_back(op);
            }
        }
        OpBuilder builder(&getContext());
        if(!reset) {
            reset = mod.appendInput("reset", builder.getI1Type()).second;
        }
        for(auto op: regs) {
            retiming::RegInfo info(op);
            if(info.reset) {
                assert(info.resetValue);
                continue;
            } 
            builder.setInsertionPoint(op);
            auto resetValue = builder.create<hw::ConstantOp>(op->getLoc(), info.dataType, 0);
            llvm::TypeSwitch<Operation*, void>(op)
            .template Case<seq::FirRegOp>([&](seq::FirRegOp op){
                auto reg = builder.create<seq::FirRegOp>(op.getLoc(), op.getNext(), forceClock, op.getNameAttr(), reset, resetValue);
                op.getData().replaceAllUsesWith(reg);
                op->erase();
            })
            .template Case<seq::CompRegOp>([&](seq::CompRegOp op){
                auto reg = builder.create<seq::CompRegOp>(op.getLoc(), op.getInput(), forceClock, reset, resetValue, op.getSymName().value_or(StringRef()));
                op.getResult().replaceAllUsesWith(reg);
                op->erase();
            })
            .template Case<seq::CompRegClockEnabledOp>([&](seq::CompRegClockEnabledOp op){
                auto reg = builder.create<seq::CompRegClockEnabledOp>(op.getLoc(), op.getInput(), forceClock, op.getClockEnable(), reset, resetValue, op.getSymName().value_or(StringRef()));
                op.getResult().replaceAllUsesWith(reg);
                op->erase();
            })
            .Default([&](auto){assert(false);});
        }
    }
};

std::unique_ptr<mlir::Pass> retiming::createAddZeroResetPass() {
    return std::make_unique<AddZeroResetPass>();
}