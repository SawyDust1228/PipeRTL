#include "circt/Dialect/HW/HWOpInterfaces.h"
#include "circt/Dialect/HW/HWOps.h"
#include "circt/Dialect/HW/HWTypes.h"
#include "circt/Dialect/HW/InstanceGraphBase.h"
#include "mlir/IR/Builders.h"
#include "mlir/IR/BuiltinTypes.h"
#include "mlir/IR/Operation.h"
#include "mlir/IR/Value.h"
#include "retiming/RetimingOps.h"
#include "llvm/ADT/DenseSet.h"
#include "llvm/ADT/STLExtras.h"
#include "llvm/ADT/SmallVector.h"
#include "llvm/Support/Casting.h"
#include "CircuitGraph.h"
#include <algorithm>
#include <cassert>
#include <functional>
#include <memory>
#include <queue>
#include <unordered_map>
#include <unordered_set>
#include <utility>


namespace retiming {
namespace graph {

int Node::counter = 0;

int getBitwidth(mlir::Type type) {
    if(hw::isHWIntegerType(type)) {
        auto integer = llvm::cast<IntegerType>(type);
        return integer.getWidth();
    }

    auto array = llvm::cast<hw::ArrayType>(type);
    return array.getSize() * array.getElementType().getIntOrFloatBitWidth();
}

double getCurrentOpDelay(mlir::Operation *op) {
    auto delay = getTimingAttr(op);
    if (!delay.has_value()) {
        return 0.;
    } else {
        return delay.value().convertToDouble();
    }
} 

// Helper: find the "real" downstream op that a DefOutPortOp marker was
// inserted in front of. The InsertPortNodes pass places the marker
// immediately before its target op in the block, so we scan forward,
// skipping other marker ops, and return the first op that also consumes
// the marker's input value.
static mlir::Operation *findOutPortTargetOp(retiming::DefOutPortOp defOut) {
    mlir::Value port = defOut.getInput();
    mlir::Operation *cur = defOut->getNextNode();
    while (cur) {
        if (llvm::isa<retiming::DefInPortOp, retiming::DefOutPortOp,
                      retiming::DefStageOp>(cur)) {
            cur = cur->getNextNode();
            continue;
        }
        for (auto operand : cur->getOperands()) {
            if (operand == port)
                return cur;
        }
        cur = cur->getNextNode();
    }
    return nullptr;
}

void CircuitGraph::buildBoundarySources(
    mlir::Operation *op, llvm::DenseSet<mlir::Operation *> &visited) {
    if (!visited.insert(op).second)
        return;

    for (auto result : op->getResults()) {
        bool hasSourceMarker = llvm::any_of(result.getUsers(), [](Operation *user) {
            return llvm::isa<retiming::DefInPortOp>(user);
        });
        if (!hasSourceMarker)
            continue;
        NodePtr node = std::make_shared<PinNode>(result);
        setNode(node);
        setPin(node);
        setPinNodeMap(result, node);
        for (auto *user : result.getUsers())
            buildNodeRecursive(user, visited);
    }
}

void CircuitGraph::buildNodeRecursive(mlir::Operation * op, llvm::DenseSet<mlir::Operation * >& visited) {
    if(visited.contains(op)) {
        return;
    }
    llvm::TypeSwitch<mlir::Operation *, void>(op)
        .template Case<retiming::DefInPortOp>([&](retiming::DefInPortOp op){
            // Source marker — no node, do not recurse through it.
            visited.insert(op);
        })
        .template Case<retiming::DefStageOp>([&](retiming::DefStageOp op){
            visited.insert(op);
        })
        .template Case<retiming::DefOutPortOp>([&](retiming::DefOutPortOp op){
            // Sink marker — all edges reaching this op terminate at the
            // shared abstractOutput node.
            visited.insert(op);
            setOpNodeMap(op, abstractOutput);
            if (auto *target = findOutPortTargetOp(op))
                buildBoundarySources(target, visited);
        })
        .template Case<retiming::DelayOp>([&](retiming::DelayOp op){
            visited.insert(op);
            for(const auto user : op->getUsers()) {
                buildNodeRecursive(user, visited);
            }
        })
        .template Case<hw::InstanceOp, hw::OutputOp, retiming::DelayResetOp>(
            [&](mlir::Operation *op) {
                buildBoundarySources(op, visited);
            })
        .Default([&](Operation* op){
            if(op->getDialect()->getNamespace() == "sv") {
                return;
            }
            NodePtr node = std::make_shared<OpNode>(op);
            // node->setLatency(getUnitDelay(node));
            setNode(node);node->setLatency(getCurrentOpDelay(op));
            setOpNodeMap(op, node);

            visited.insert(op);

            for(const auto user : op->getUsers()) {
                buildNodeRecursive(user, visited);
            }

        }
    );

    visited.insert(op);
}

void CircuitGraph::buildEdgeRecursive(NodePtr source, 
                                    mlir::Value port, 
                                    llvm::DenseSet<mlir::Operation* >& visited,
                                    llvm::DenseSet<mlir::Value>& visitedPorts) {
    if(visitedPorts.contains(port))
        return;
    visitedPorts.insert(port);
    for(const auto op : port.getUsers()) {
        llvm::TypeSwitch<mlir::Operation *, void>(op)
            .template Case<retiming::DelayOp>([&](retiming::DelayOp op){
                if(port == op.getInput()) {
                    auto result = op.getResult();
                    for(const auto user : result.getUsers()) {
                        if (llvm::isa<retiming::DefInPortOp,
                                      retiming::DefStageOp, hw::InstanceOp,
                                      hw::OutputOp, retiming::DelayResetOp>(user))
                            continue;
                        NodePtr target;
                        if (auto bubble = llvm::dyn_cast<retiming::AbstractNodeOp>(user)) {
                            target = get_node_from_op(bubble);
                        } else {
                            if (!visited.contains(user))
                                continue;
                            target = get_node_from_op(user);
                        }
                        EdgePtr e = std::make_shared<Edge>(source, target, op);
                        setEdge(e);
                        setDelayEdgeMap(op, e);
                        setNodeOutEdge(source, e);
                        setNodeInEdge(target, e);
                        source->setPredecessor(target);
                        target->setSuccessor(source);
                        for (const auto nextResult : user->getResults()) {
                            buildEdgeRecursive(target, nextResult, visited, visitedPorts);
                        }
                    }
                }
            })
            .template Case<retiming::DefInPortOp>([&](retiming::DefInPortOp op){
                // Source marker — no edge originates here from a user walk.
                return;
            })
            .template Case<retiming::DefStageOp>([&](retiming::DefStageOp op){
                return;
            })
            .template Case<retiming::DefOutPortOp>([&](retiming::DefOutPortOp op){
                // Sink marker — this terminates an edge at abstractOutput.
                NodePtr target = abstractOutput;
                EdgePtr e = std::make_shared<Edge>(source, target);
                setEdge(e);
                setNodeOutEdge(source, e);
                setNodeInEdge(target, e);
                source->setPredecessor(target);
                target->setSuccessor(source);
                // Preserve abstractFanin semantics: record the real
                // downstream op (hw.output / hw.instance / delay_reset)
                // that this marker was placed in front of.
                if (auto *realSink = findOutPortTargetOp(op)) {
                    setAbstractFanin(e, realSink);
                }
                return;
            })
            .template Case<hw::InstanceOp, hw::OutputOp,
                           retiming::DelayResetOp>(
                [&](mlir::Operation *op) {
                    // Sinks are now reached via DefOutPortOp markers; do
                    // not create edges directly to these ops.
                    return;
                })
            .Default([&](Operation* op){
                if(!visited.contains(op)){
                    return;
                }

                NodePtr target = get_node_from_op(op);
                EdgePtr e = std::make_shared<Edge>(source, target);
                setEdge(e);
                setNodeOutEdge(source, e);
                setNodeInEdge(target, e);
                source->setPredecessor(target);
                target->setSuccessor(source);

                assert(op->getNumResults() == 1);

                for(const auto result : op->getResults()) {
                    buildEdgeRecursive(target, result, visited, visitedPorts);
                }

            }
        );

    }
}

inline int CircuitGraph::getTotalPinFanout() const {
    int result = 0;
    for(const auto& pin : get_pins()) {
        if(!hasOutEdge(pin)) {
            continue;
        }
        result += getNodeOutEdges(pin).size();
    }
    return result;
}

inline int CircuitGraph::getTotalPinFanoutWithBitwidth() const {
    int result = 0;
    for(const auto& pin : get_pins()) {
        if(!hasOutEdge(pin)) {
            continue;
        }
        result += getNodeOutEdges(pin).size() * pin->getCost();
    }
    return result;
}

CircuitGraph::CircuitGraph(hw::HWModuleOp mod) : mod(mod), critialLatency(-1) {
    Node::reset();

    abstractOutput = std::make_shared<OutputNode>();
    // abstractOutput->setLatency(getUnitDelay(abstractOutput));
    // setNode(abstrctOuput);

    llvm::DenseSet<mlir::Operation *> visited;

    // Start at marked module inputs. Internal source markers are activated
    // when their boundary is reached, so unrelated reset-only logic is not
    // pulled into the retiming graph.
    llvm::SmallVector<mlir::Value> sourceValues;
    mod.walk([&](retiming::DefInPortOp op) {
        if (auto arg = op.getInput().dyn_cast<BlockArgument>()) {
            if (arg.getOwner() == mod.getBodyBlock())
                sourceValues.push_back(arg);
        }
        visited.insert(op);
    });

    for (auto value : sourceValues) {
        for (const auto user : value.getUsers()) {
            buildNodeRecursive(user, visited);
        }
        NodePtr node = std::make_shared<PinNode>(value);
        setNode(node);
        setPin(node);
        setPinNodeMap(value, node);
    }

    llvm::DenseSet<mlir::Value> visitedPorts;
    for (size_t i = 0; i < get_pins().size(); ++i) {
        auto source = get_pins()[i];
        assert(source->is_pin());
        mlir::Value port = source->get_value();
        buildEdgeRecursive(source, port, visited, visitedPorts);
    }

    critialLatency = topologySort();

}

int CircuitGraph::getSupply(NodePtr node, bool reverse) const {

    if(node->is_pin() && reverse) {
        return 0;
    }

    int inDegree = 0; 
    int outDegree = 0;

    if(hasInEdge(node)) {
        const auto& inEdges = getNodeInEdges(node);
        inDegree += inEdges.size();
    }

    if(hasOutEdge(node)) {
        const auto& outEdges = getNodeOutEdges(node);
        outDegree += outEdges.size();
    }

    if(node->is_output() && reverse) {
        outDegree += getTotalPinFanout();
    }

    return outDegree - inDegree;
}

int CircuitGraph::getSupplyWithBitwidth(NodePtr node, bool reverse) const {

    if(node->is_pin() && reverse) {
        return 0;
    }

    int inBits = 0; 
    int outBits = 0;

    if(hasInEdge(node)) {
        const auto& inEdges = getNodeInEdges(node);
        for (size_t i = 0; i < inEdges.size(); ++i) {
            inBits += inEdges[i]->getBitwidth();
        }
    }

    if(hasOutEdge(node)) {
        const auto& outEdges = getNodeOutEdges(node);
        for (size_t i = 0; i < outEdges.size(); ++i) {
            outBits += outEdges[i]->getBitwidth();
        }
    }

    if(node->is_output() && reverse) {
        outBits += getTotalPinFanoutWithBitwidth();
    }

    return outBits - inBits;
}


int CircuitGraph::getDelay(EdgePtr edge) const {
    return edge->getDelay();
}


void CircuitGraph::dump(bool reverse) const {
    for(auto iter = getOutEdgeMap().begin(); iter != getOutEdgeMap().end(); ++iter) {
        for(auto e : iter->second) {
            llvm::outs() <<  e->str() << "\n";
        }
    }

    llvm::outs() << "=================================" << "\n";

    {
        int in_edges, out_edges;
        in_edges = hasInEdge(abstractOutput) ? getNodeInEdges(abstractOutput).size() : 0;
        out_edges = hasOutEdge(abstractOutput) ? getNodeOutEdges(abstractOutput).size() : 0;
        llvm::outs() << abstractOutput->str() << " " << in_edges << " fanin, " << out_edges << " fanout" << "\n";
    }

    for(const auto& pin : get_nodes()) {
        int in_edges, out_edges;
        in_edges = hasInEdge(pin) ? getNodeInEdges(pin).size() : 0;
        out_edges = hasOutEdge(pin) ? getNodeOutEdges(pin).size() : 0;
        llvm::outs() << pin->str() << " " << in_edges << " fanin, " << out_edges << " fanout" << "\n";
    }

    llvm::outs() << "=================================" << "\n";

    {
        llvm::outs() << abstractOutput->str() << " " << getSupply(abstractOutput, reverse) << " supply" << "\n";
    }

    for(const auto& pin : get_nodes()) {
        
        llvm::outs() << pin->str() << " " << getSupply(pin, reverse) << " supply" << "\n";
    }

    llvm::outs() << "=================================" << "\n";
}

void CircuitGraph::dumpWeight() const {
    for(auto iter = getOutEdgeMap().begin(); iter != getOutEdgeMap().end(); ++iter) {
        for(auto e : iter->second) {
            llvm::outs() <<  e->str(false) << "\n";
        }
    }
}

double CircuitGraph::topologySort() const {
    std::unordered_map<NodePtr, int> degrees;
    std::unordered_map<NodePtr, double> dp;

    std::queue<NodePtr> queue;
    for(const auto& node : get_nodes()) {
        if(!hasInEdge(node)) {
            queue.push(node);
            degrees.insert(std::make_pair(node, 0));
            continue;
        }
        int in_dgree = 0;
        for(const auto& edge : getNodeInEdges(node)) {
            if(edge->getDelay() == 0) {
                in_dgree += 1;
            }
        }
        if(in_dgree == 0) {
            queue.push(node);
        }
        degrees.insert(std::make_pair(node, in_dgree));
    }

    while(!queue.empty()) {
        auto node = queue.front(); queue.pop();
        double latency = node->getLatency();
        double delta = 0;
        for(const auto& successor : node->getSuccessor()) {
            if(!dp.count(successor)) {
                continue;
            }
            assert(degrees[successor] == 0);
            delta = std::max(delta, dp[successor]);
        }
        dp.insert(std::make_pair(node, latency + delta));

        if(hasOutEdge(node)) {
            for(const auto& out_edge : getNodeOutEdges(node)) {
                if(out_edge->getDelay()) {
                   continue;
                }
                auto target = out_edge->target;
                degrees[target] = degrees[target] - 1;
                if(!degrees[target]) {
                    queue.push(target);
                }
            }
        }
    }

    double result = 0;
    for(const auto& [node, latency] : dp) {
        result = std::max(result, latency);
    }
    return result;

}

}
}
