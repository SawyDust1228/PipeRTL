#pragma once

#include "retiming/RetimingOps.h"
#include "circt/Dialect/Seq/SeqOps.h"
#include "llvm/ADT/TypeSwitch.h"
#include <cassert>

using namespace circt;

namespace retiming {
    struct RegInfo {
        mlir::Value result = nullptr;
        mlir::Value next = nullptr;
        mlir::Value clock = nullptr;
        mlir::Value reset = nullptr;
        mlir::Value resetValue = nullptr;
        mlir::Type dataType = nullptr;

        mlir::Value en = nullptr;
        std::optional<mlir::StringRef> name;

        RegInfo(seq::FirRegOp op) {
            next = op.getNext();
            result = op.getResult();
            clock = op.getClk();
            reset = op.getReset();
            resetValue = op.getResetValue();
            dataType = op.getType();
            name = op.getName();
        }

        RegInfo(mlir::Operation * op) {
            using namespace circt;
            llvm::TypeSwitch<mlir::Operation*, void>(op)
            .template Case<seq::FirRegOp>([&](seq::FirRegOp op){
                next = op.getNext(); reset = op.getReset();
                resetValue = op.getResetValue();
                clock = op.getClk(); result = op.getResult();
                name = op.getName();
            })
            .template Case<seq::CompRegOp>([&](seq::CompRegOp op){
                next = op.getInput(); reset = op.getReset();
                resetValue = op.getResetValue();
                clock = op.getClk(); result = op.getResult();
                name = op.getSymName();
            })
            .template Case<seq::CompRegClockEnabledOp>([&](seq::CompRegClockEnabledOp op){
                next = op.getInput(); reset = op.getReset();
                resetValue = op.getResetValue();
                clock = op.getClk(); result = op.getResult();
                en = op.getClockEnable();
                name = op.getSymName();
            })
            .Default([&](auto op){assert(false);});
            dataType = result.getType();
        }

        bool has_reset() {return reset != nullptr;}
    };

    inline bool is_delay(mlir::Operation *op) {
        return llvm::TypeSwitch<mlir::Operation *, bool>(op)
        .template Case<retiming::DelayOp>([&](retiming::DelayOp op){
            return true;
        })
        .template Case<retiming::DelayResetOp>([&](retiming::DelayResetOp op){
            return true;
        })
        .Default([&](auto op){return false;});
    }

    inline bool is_reg(mlir::Operation *op) {
        return llvm::TypeSwitch<mlir::Operation *, bool>(op)
        .template Case<seq::FirRegOp>([&](seq::FirRegOp op){
            return true;
        })
        .template Case<seq::CompRegOp>([&](seq::CompRegOp op){
            return true;
        })
        .template Case<seq::CompRegClockEnabledOp>([&](seq::CompRegClockEnabledOp op){
            return true;
        })
        .Default([&](auto op){return false;});
    }
}
