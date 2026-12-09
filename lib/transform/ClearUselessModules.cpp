#include "circt/Dialect/HW/HWDialect.h"
#include "circt/Dialect/HW/HWOpInterfaces.h"
#include "circt/Dialect/HW/HWOps.h"
#include "circt/Dialect/HW/InstanceGraphBase.h"
#include "circt/Dialect/HW/HWInstanceGraph.h"
#include "mlir/IR/Operation.h"
#include "mlir/Pass/Pass.h"
#include "mlir/IR/BuiltinOps.h"
#include "mlir/Support/LLVM.h"
#include "llvm/Support/Casting.h"
#include "llvm/Support/raw_ostream.h"
#include "llvm/ADT/PostOrderIterator.h"
#include <memory>

#define GEN_PASS_DEF_CLEARUSELESSMODULES
#include "PassDetail.hpp"
#include "retiming/Passes.h"

using namespace mlir;
using namespace llvm;
using namespace circt;

struct ClearUselessModulesPass : public retiming::impl::ClearUselessModulesBase<ClearUselessModulesPass> {
    using retiming::impl::ClearUselessModulesBase<ClearUselessModulesPass>::ClearUselessModulesBase;

    void runOnOperation() override {
        auto mod = getOperation();
        bool flag = false;
        hw::HWModuleOp topModule;
        for(auto op : mod.getOps<hw::HWModuleOp>()) {
            bool isTop = topModuleName.empty() ? op.isPublic() : op.getModuleName() == topModuleName;
            if(isTop) {
                if(flag){
                    mod->emitError("Can't have 2 top module");
                    return signalPassFailure();
                }
                flag = true;
                topModule = op;
            } 
            op.setPrivate();
        }
        if(!topModule) {
            mod->emitError("Can't find top module");
            return signalPassFailure();
        }
        topModule.setPublic();
        llvm::DenseSet<Operation *> keepModule;
        auto &instanceGraph = getAnalysis<hw::InstanceGraph>();
        
        hw::InstanceGraphNode *startNode = instanceGraph.lookup(topModule);
        for(auto *node : llvm::post_order(startNode)) {
            auto op = node->getModule().getOperation();
            if(keepModule.contains(op)) {
                continue;
            }
            keepModule.insert(op);
        }
        mod->walk([&](hw::HWModuleLike op){
            if(!keepModule.contains(op)) {
                op->erase();
            }
        });
    }

};


std::unique_ptr<mlir::Pass> retiming::createClearUselessModulesPass(ClearUselessModulesOptions options) {
    return std::make_unique<ClearUselessModulesPass>(options);
}




