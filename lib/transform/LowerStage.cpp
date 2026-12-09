#include "mlir/IR/Builders.h"
#include "mlir/IR/PatternMatch.h"
#include "mlir/Pass/Pass.h"
#include "mlir/Transforms/GreedyPatternRewriteDriver.h"
#include "llvm/ADT/DenseMap.h"
#include "llvm/ADT/SmallVector.h"
#include "llvm/Support/Casting.h"
#include "retiming/RetimingDialect.h"
#include "retiming/RetimingOps.h"
#include "retiming/Passes.h"

#include "CircuitGraph.h"

#define GEN_PASS_DEF_LOWERSTAGETODELAY
#include "PassDetail.hpp"

using namespace mlir;
using namespace circt;

typedef retiming::graph::CircuitGraph CircuitGraph;
typedef retiming::graph::NodePtr NodePtr;
typedef retiming::graph::EdgePtr EdgePtr;

namespace {

inline int computeTotalCost(hw::HWModuleOp mod) {
    int cost = 0;
    for (auto op : mod.getOps<retiming::DelayOp>()) {
        auto type = op.getResult().getType();
        cost += retiming::graph::getBitwidth(type) * op.getDelay();
    }
    return cost;
}

inline int computeTotalRegs(hw::HWModuleOp mod) {
    int regs = 0;
    for (auto op : mod.getOps<retiming::DelayOp>())
        regs += op.getDelay();
    return regs;
}

mlir::Value getClockPort(hw::HWModuleOp module) {
    auto inPorts = module.getPorts().inputs;
    int clockIdx = -1;
    for (int i = 0; i < static_cast<int>(inPorts.size()); ++i) {
        if (inPorts[i].getName() == "clock") {
            clockIdx = i;
            break;
        }
    }
    assert(clockIdx != -1);
    return module.getArgument(clockIdx);
}

struct DelayRewritePattern : public OpRewritePattern<retiming::DelayOp> {
    DelayRewritePattern(const llvm::DenseMap<retiming::DelayOp, int> &opDelayMap,
                        MLIRContext *ctx)
        : OpRewritePattern<retiming::DelayOp>(ctx, 1), opDelayMap(opDelayMap) {}

    LogicalResult matchAndRewrite(retiming::DelayOp op,
                                  PatternRewriter &rewriter) const override {
        if (!opDelayMap.contains(op))
            return failure();
        if (static_cast<int>(op.getDelay()) == opDelayMap.at(op))
            return failure();

        if (opDelayMap.at(op) != 0) {
            rewriter.updateRootInPlace(op, [&] { op.setDelay(opDelayMap.at(op)); });
        } else {
            rewriter.setInsertionPoint(op);
            auto node =
                rewriter.create<retiming::AbstractNodeOp>(op->getLoc(), op.getInput());
            rewriter.replaceOp(op, node->getResults());
        }
        return success();
    }

  private:
    const llvm::DenseMap<retiming::DelayOp, int> &opDelayMap;
};

static LogicalResult collectStageMap(hw::HWModuleOp mod,
                                     llvm::DenseMap<mlir::Value, int> &stageMap) {
    LogicalResult result = success();
    mod.walk([&](retiming::DefStageOp op) {
        auto [it, inserted] =
            stageMap.try_emplace(op.getInput(), static_cast<int>(op.getStage()));
        if (!inserted && it->second != static_cast<int>(op.getStage())) {
            op.emitOpError("conflicting stage annotations for value");
            result = failure();
        }
    });
    return result;
}

static int getNodeStage(NodePtr node,
                        const llvm::DenseMap<mlir::Value, int> &stageMap) {
    if (node->is_output())
        return 0;
    if (node->is_pin()) {
        auto it = stageMap.find(node->get_value());
        assert(it != stageMap.end());
        return it->second;
    }

    auto *op = node->get_operation();
    assert(op && op->getNumResults() == 1);
    auto it = stageMap.find(op->getResult(0));
    assert(it != stageMap.end());
    return it->second;
}

static void eraseStageOps(hw::HWModuleOp mod) {
    llvm::SmallVector<retiming::DefStageOp> stageOps;
    mod.walk([&](retiming::DefStageOp op) { stageOps.push_back(op); });
    for (auto op : stageOps)
        op->erase();
}

static void materializeWireDelay(IRRewriter &rewriter, hw::HWModuleOp mod,
                                 CircuitGraph &circuit, EdgePtr edge,
                                 int delay, mlir::Value clock) {
    if (delay == 0)
        return;

    auto source = edge->source;
    auto target = edge->target;
    assert(target->is_operation() || target->is_output());

    mlir::Operation *targetOp = target->is_operation() ? target->get_operation()
                                                       : circuit.getOutputOperation(edge);

    if (source->is_pin()) {
        auto port = source->get_value();
        retiming::AbstractNodeOp placeHolder;
        retiming::DelayOp delayOp;

        if (auto *definingOp = port.getDefiningOp()) {
            rewriter.setInsertionPointAfter(definingOp);
            placeHolder =
                rewriter.create<retiming::AbstractNodeOp>(definingOp->getLoc(), port);
            delayOp = rewriter.create<retiming::DelayOp>(
                definingOp->getLoc(), port.getType(), clock, port,
                rewriter.getI32IntegerAttr(delay));
        } else {
            rewriter.setInsertionPointToStart(mod.getBodyBlock());
            placeHolder = rewriter.create<retiming::AbstractNodeOp>(mod->getLoc(), port);
            delayOp = rewriter.create<retiming::DelayOp>(
                mod->getLoc(), port.getType(), clock, port,
                rewriter.getI32IntegerAttr(delay));
        }

        rewriter.replaceAllUsesExcept(port, placeHolder, targetOp);
        rewriter.replaceAllUsesExcept(port, delayOp.getResult(), delayOp);
        rewriter.replaceAllUsesWith(placeHolder.getResult(), port);
        placeHolder->erase();
        return;
    }

    auto *op = source->get_operation();
    assert(op && op->getNumResults() == 1);
    rewriter.setInsertionPoint(op);
    llvm::SmallVector<retiming::AbstractNodeOp> placeHolders;
    for (auto result : op->getResults()) {
        auto placeHolder =
            rewriter.create<retiming::AbstractNodeOp>(op->getLoc(), result);
        placeHolders.push_back(placeHolder);

        rewriter.replaceAllUsesExcept(result, placeHolder, targetOp);

        auto delayOp = rewriter.create<retiming::DelayOp>(
            op->getLoc(), result.getType(), clock, result,
            rewriter.getI32IntegerAttr(delay));

        rewriter.replaceAllUsesExcept(result, delayOp.getResult(), delayOp);
        rewriter.replaceAllUsesWith(placeHolder.getResult(), result);
    }

    for (auto ph : placeHolders)
        ph->erase();
}

struct LowerStageToDelayPass
    : public retiming::impl::LowerStageToDelayBase<LowerStageToDelayPass> {
    using retiming::impl::LowerStageToDelayBase<
        LowerStageToDelayPass>::LowerStageToDelayBase;

    void getDependentDialects(DialectRegistry &registry) const final {
        registry.insert<retiming::RetimingDialect>();
    }

    void runOnOperation() override {
        auto mod = getOperation();
        int preArea = computeTotalCost(mod), preRegs = computeTotalRegs(mod);
        totalBits = preArea;
        totalReg = preRegs;
        llvm::DenseMap<mlir::Value, int> stageMap;
        if (failed(collectStageMap(mod, stageMap))) {
            signalPassFailure();
            return;
        }

        CircuitGraph circuit(mod);
        llvm::DenseMap<retiming::DelayOp, int> opDelayMap;
        llvm::SmallVector<std::pair<EdgePtr, int>> wireDelays;

        for (auto edge : circuit.get_edges()) {
            int finalDelay = edge->getDelay() + getNodeStage(edge->source, stageMap) -
                             getNodeStage(edge->target, stageMap);
            if (finalDelay < 0) {
                mod.emitError("lowered retiming edge has negative delay");
                signalPassFailure();
                return;
            }

            if (edge->is_wire()) {
                wireDelays.push_back(std::make_pair(edge, finalDelay));
            } else {
                opDelayMap.insert(std::make_pair(edge->getDelayOp(), finalDelay));
            }
        }

        RewritePatternSet patterns(&getContext());
        patterns.add<DelayRewritePattern>(opDelayMap, &getContext());
        if (failed(applyPatternsAndFoldGreedily(mod, std::move(patterns)))) {
            signalPassFailure();
            return;
        }

        IRRewriter rewriter(&getContext());
        auto clock = getClockPort(mod);
        for (const auto &[edge, delay] : wireDelays)
            materializeWireDelay(rewriter, mod, circuit, edge, delay, clock);

        eraseStageOps(mod);
        numBits = preArea - computeTotalCost(mod);
        numReg = preRegs - computeTotalRegs(mod);
        llvm::outs() << "Total Area Before Optimization: " << totalBits
                     << ", Total Registers Before Optimization: " << totalReg
                     << "\n";
    }
};

} // namespace

std::unique_ptr<mlir::Pass> retiming::createLowerStageToDelayPass() {
    return std::make_unique<LowerStageToDelayPass>();
}
