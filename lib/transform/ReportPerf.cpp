#include "mlir/IR/Operation.h"
#include "mlir/IR/Value.h"
#include "mlir/Pass/Pass.h"
#include "mlir/Support/LLVM.h"

#include "circt/Dialect/HW/HWOps.h"
#include "retiming/RetimingOps.h"
#include "retiming/RetimingDialect.h"
#include "llvm/ADT/STLExtras.h"
#include "llvm/ADT/TypeSwitch.h"
#include "llvm/Support/Casting.h"
#include "llvm/Support/raw_ostream.h"

#include <algorithm>
#include <cassert>
#include <memory>
#include <queue>
#include <utility>

#define GEN_PASS_DEF_REPORTPERF
#include "PassDetail.hpp"
#include "retiming/Passes.h"

using namespace mlir;
using namespace circt;

const int INF = 0x3f3f3f3f;

struct ReportPerfPass : retiming::impl::ReportPerfBase<ReportPerfPass> {
    using retiming::impl::ReportPerfBase<ReportPerfPass>::ReportPerfBase;

    double getCurrentOpDelay(mlir::Operation *op) {
       auto delay = getTimingAttr(op);
       if (!delay.has_value()) {
        return 0.;
       } else {
        return delay.value().convertToDouble();
       }
    } 

    double getOperandDelay(mlir::Value operand,
                        DenseMap<mlir::Operation*, double>& latency) {
        auto defineOp = operand.getDefiningOp();
        if(!defineOp) {
            return 0;
        } else {
            if (llvm::isa<hw::ConstantOp>(defineOp)) {
                return 0;
            }
            if(!latency.contains(defineOp)) {
                return -(double)INF;
            } else {
                return latency[defineOp];
            }
        }
    }

    void runOnOperation() override final {
        auto mod = getOperation();
        // mod->dump();
        DenseSet<mlir::Operation*> visited;
        std::queue<mlir::Operation*> queue;
        
        DenseMap<mlir::Operation*, double> latency;
        mlir::Value clock = nullptr, reset = nullptr;

        auto is_clock_or_reset = [&](mlir::Value value) {
            if(value == clock or value == reset) {
                return true;
            }
            return false;
        };

        auto update = [&](mlir::Operation* op) {
            bool flag = false;
                llvm::TypeSwitch<mlir::Operation*, void>(op)
                .template Case<retiming::DelayOp>([&](retiming::DelayOp op){
                    if(!latency.contains(op)) {
                        latency.insert(std::make_pair(op, 0));
                        flag = true;
                    }
                    
                })
                .template Case<retiming::DelayResetOp>([&](retiming::DelayResetOp op){
                    if(!latency.contains(op)) {
                        latency.insert(std::make_pair(op, 0));
                        flag = true;
                    }
                    
                })
                .template Case<hw::InstanceOp>([&](hw::InstanceOp op){
                    if(!latency.contains(op)) {
                        latency.insert(std::make_pair(op, 0));
                        flag = true;
                    }
                })
                .Default([&](mlir::Operation* op){
                    double max = -1;
                    for(auto operand : op->getOperands()) {
                        if(is_clock_or_reset(operand)) {
                            continue;
                        }
                        auto delay = getOperandDelay(operand, latency);
                        max = std::max(max, delay);
                    }
                    if (!latency.contains(op)) {
                        latency.insert(std::make_pair(op, max + getCurrentOpDelay(op)));
                        flag = true;
                    } else {
                        if (max + getCurrentOpDelay(op) > latency[op]) {
                            latency[op] = max + getCurrentOpDelay(op);
                            flag = true;
                        } else {
                            flag = false;
                        }
                    }
                    
                });
            return flag;
        };

        for(auto [port, arg] : llvm::zip(mod.getPorts().inputs, mod.getArguments())) {
            if (port.getName().str() == "clock") {
                clock = arg;continue;
            }
            if (port.getName().str() == "reset") {
                reset = arg;continue;
            }

            for(auto user : arg.getUsers()) {
                queue.push(user);
                bool flag = update(user);
                // assert(flag);
                visited.insert(user);
            }
        }

        while (!queue.empty()) {
            auto cur = queue.front();
            queue.pop();

            visited.erase(cur);

            for (auto op : cur->getUsers()) {
                
                if (update(op)) {
                    if(!visited.contains(op)) {
                        queue.push(op);
                        visited.insert(op);
                    }    
                }
            }
            // op->dump();
        }

        double max_delay = -1.;
        for(auto [op, delay] : latency) {
            max_delay = std::max(max_delay, delay);
        }
        llvm::outs() << "[MAX DELAY]: " << max_delay << "\n";

        // delete attr of comb
        mod->walk([&](mlir::Operation *op){
            if(getTimingAttr(op).has_value()) {
                deleteTimeAttr(op);
            }
            if (getAreaAttr(op).has_value()) {
                deleteAreaAttr(op);
            }
            if(getDynPowerAttr(op).has_value()) {
                deleteDynPowerAttr(op);
            }
            if(getStaticPowerAttr(op).has_value()) {
                deleteStaticPowerAttr(op);
            }
        });
    }
};

std::unique_ptr<mlir::Pass> retiming::createReportPerfPass() {
    return std::make_unique<ReportPerfPass>();
}

 