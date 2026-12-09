#include "circt/Dialect/HW/HWOps.h"
#include "circt/Dialect/SV/SVDialect.h"
#include "circt/Dialect/SV/SVOps.h"
#include "mlir/Pass/Pass.h"
#include "mlir/Support/LLVM.h"
#include "llvm/ADT/SmallVector.h"
#include "llvm/Support/Debug.h"
#include "llvm/Support/raw_ostream.h"
#include <functional>
#include <queue>

#define GEN_PASS_DEF_DCE
#include "PassDetail.hpp"
#include "retiming/Passes.h"

using namespace mlir;
using namespace circt;

struct DCEPass : public retiming::impl::DCEBase<DCEPass> {
    using retiming::impl::DCEBase<DCEPass>::DCEBase;

    void deleteOperation(DenseSet<Operation *>& opToDelete, Operation *currentOp) {
        opToDelete.erase(currentOp);
        for(auto op : currentOp->getUsers()) {
            if(opToDelete.contains(op)) {
                deleteOperation(opToDelete, op);
            }
        }
        currentOp->erase();
    }

    void protectSVOps(DenseSet<Operation *>& opToDelete) {

        typedef std::function<void(DenseSet<Operation *>&, Operation *)> RemoveFN;
        
        RemoveFN removeOp = [&](DenseSet<Operation *>& opToDelete, Operation *currentOp) {
            opToDelete.erase(currentOp);
            for(auto operand : currentOp->getOperands()) {
                auto op = operand.getDefiningOp();
                if(op &&  opToDelete.contains(op)) {
                    removeOp(opToDelete, op);
                }
            }
        };

        for(auto op : opToDelete) {
            if(op->getDialect()->getNamespace() == "sv") {
                auto indefOp = llvm::cast<sv::IfDefOp>(op);
                indefOp->walk([&](sv::IfOp op){
                    auto defineOp = op.getCond().getDefiningOp();
                    if(defineOp && opToDelete.contains(defineOp)) {
                        removeOp(opToDelete, defineOp);
                    }
                });
                opToDelete.erase(op);
            }
        }
    }

    void runOnOperation() override {
        auto mod = getOperation();
        std::queue<Operation *> queue;
        DenseSet<Operation *> visited;
        queue.push(mod.getBodyBlock()->getTerminator());
        while (!queue.empty()) {
            auto currentOp = queue.front();queue.pop();
            visited.insert(currentOp);
            for(auto operand : currentOp->getOperands()) {
                auto op = operand.getDefiningOp();
                if(op && !visited.contains(op)) {
                    queue.push(op);
                }
            }
        }
        DenseSet<Operation *> opToDelete; 
        for(auto &op : mod.getOps()) {
            if(!visited.contains(&op)) {
                opToDelete.insert(&op);
            } 
        }
        //TODO
/*
不要删除多余和综合相关的SV操作。
*/     
        // protectSVOps(opToDelete);
        visited.clear();
        numOps = opToDelete.size();

        llvm::DenseSet<Operation*> constToDelete;

        OpBuilder builder(&getContext());
        builder.setInsertionPointToEnd(mod.getBodyBlock());
        for(auto op: opToDelete) {
            for(auto result: op->getResults()) {
                if(result.getType().isa<IntegerType>()) {
                    auto repl = builder.create<hw::ConstantOp>(op->getLoc(), result.getType(), 0);
                    result.replaceAllUsesWith(repl);
                    constToDelete.insert(repl);
                }
            }
        }

        for(auto op : opToDelete) {
            deleteOperation(opToDelete, op);
        }

        for(auto op: constToDelete) {
            op->erase();
        }

        llvm::outs() << "[DCE]: delete " << numOps << " operations.\n";
        
    }
};

std::unique_ptr<mlir::Pass> retiming::createDCEPass() {
    return std::make_unique<DCEPass>();
}

