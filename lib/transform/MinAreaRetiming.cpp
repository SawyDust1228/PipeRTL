#include "mlir/IR/AsmState.h"
#include "mlir/IR/Builders.h"
#include "mlir/IR/BuiltinOps.h"
#include "mlir/IR/MLIRContext.h"
#include "mlir/IR/PatternMatch.h"
#include "mlir/IR/PatternMatch.h"
#include "mlir/Pass/Pass.h"
#include "mlir/Transforms/DialectConversion.h"
#include "mlir/Transforms/GreedyPatternRewriteDriver.h"
#include "mlir/Support/LogicalResult.h"
#include "llvm/ADT/DenseMap.h"
#include "llvm/ADT/DenseSet.h"
#include "llvm/ADT/SmallVector.h"
#include "llvm/Support/Casting.h"
#include "llvm/Support/raw_ostream.h"
#include "retiming/RetimingDialect.h"
#include "retiming/RetimingOps.h"
#include "circt/Dialect/HW/HWDialect.h"
#include "circt/Dialect/HW/HWOps.h"

#include "CircuitGraph.h"

#include "lemon/core.h"
#include "lemon/list_graph.h"
#include "lemon/network_simplex.h"

#include <algorithm>
#include <cassert>
#include <climits>
#include <cstddef>
#include <cstdlib>
#include <iomanip>
#include <memory>
#include <limits>
#include <queue>
#include <unordered_map>
#include <unordered_set>
#include <utility>
#include <vector>

#define GEN_PASS_DEF_MINAREARETIMING
#include "PassDetail.hpp"
#include "retiming/Passes.h"

#include "tqdm/tqdm.hpp"

using namespace mlir;
using namespace circt;
using namespace lemon;

typedef ListDigraph Graph;
typedef Graph::Arc Arc;
typedef Graph::ArcIt ArcIt;
typedef Graph::InArcIt InArcIt;
typedef Graph::Node Node;
typedef Graph::NodeIt NodeIt;
typedef Graph::ArcMap<int> CapacityMap;
typedef Graph::ArcMap<double> CostMap;
typedef Graph::ArcMap<int> FlowMap;
typedef Graph::NodeMap<int> SupplyMap;
typedef Graph::NodeMap<int> PotentialMap;
typedef NetworkSimplex<Graph> MinCostSolver;

typedef retiming::graph::CircuitGraph  CircuitGraph;
typedef retiming::graph::NodePtr  NodePtr;
typedef retiming::graph::EdgePtr  EdgePtr;


inline mlir::Value getClockPort(hw::HWModuleOp module) {
    auto in_ports = module.getPorts().inputs;
    int clock_idx = -1;
    for(int i = 0; i < (int)in_ports.size(); ++i) {
        if(in_ports[i].getName() == "clock") {
            clock_idx = i;
            break;
        }
    }
    assert(clock_idx != -1);
    return module.getArgument(clock_idx);
}

void dumpGraph( llvm::raw_ostream& out,
                const Graph& graph, 
                const std::vector<Arc>& arcVec,
                const CostMap& costMap,
                const SupplyMap& supplyMap) {

    auto printNode = [&](Node node){
        std::stringstream ss;
        ss << "ID " << graph.id(node) << " (" << supplyMap[node] << ")";
        return ss.str();
    };
    
    for(const auto& arc : arcVec) {
        auto source = graph.source(arc), target = graph.target(arc);
        out << printNode(source) << " ==(" << costMap[arc] << ")==> " << printNode(target) << "\n";
    }
}

inline int computeTotalCost(hw::HWModuleOp mod) {
    int cost = 0;
    for(auto op : mod.getOps<retiming::DelayOp>()) {
        auto type = op.getResult().getType();
        cost += retiming::graph::getBitwidth(type) * op.getDelay();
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

inline double getCurrentOpDelay(mlir::Operation *op) {
    auto delay = getTimingAttr(op);
    if (!delay.has_value())
        return 0.;
    return delay.value().convertToDouble();
}

double computeCycleCriticalPath(hw::HWModuleOp mod) {
    DenseSet<mlir::Operation *> visited;
    std::queue<mlir::Operation *> queue;
    DenseMap<mlir::Operation *, double> latency;
    mlir::Value clock = nullptr, reset = nullptr;

    auto isClockOrReset = [&](mlir::Value value) {
        return value == clock || value == reset;
    };

    auto getOperandDelay = [&](mlir::Value operand) {
        auto *defineOp = operand.getDefiningOp();
        if (!defineOp)
            return 0.;
        if (llvm::isa<hw::ConstantOp>(defineOp))
            return 0.;
        if (!latency.contains(defineOp))
            return -std::numeric_limits<double>::infinity();
        return latency[defineOp];
    };

    auto update = [&](mlir::Operation *op) {
        bool changed = false;
        llvm::TypeSwitch<mlir::Operation *, void>(op)
            .template Case<retiming::DelayOp, retiming::DelayResetOp, hw::InstanceOp>(
                [&](mlir::Operation *op) {
                    if (!latency.contains(op)) {
                        latency.insert(std::make_pair(op, 0.));
                        changed = true;
                    }
                })
            .Default([&](mlir::Operation *op) {
                double max = -1.;
                for (auto operand : op->getOperands()) {
                    if (isClockOrReset(operand))
                        continue;
                    max = std::max(max, getOperandDelay(operand));
                }
                double current = max + getCurrentOpDelay(op);
                if (!latency.contains(op)) {
                    latency.insert(std::make_pair(op, current));
                    changed = true;
                } else if (current > latency[op]) {
                    latency[op] = current;
                    changed = true;
                }
            });
        return changed;
    };

    for (auto [port, arg] : llvm::zip(mod.getPorts().inputs, mod.getArguments())) {
        if (port.getName().str() == "clock") {
            clock = arg;
            continue;
        }
        if (port.getName().str() == "reset") {
            reset = arg;
            continue;
        }
        for (auto *user : arg.getUsers()) {
            queue.push(user);
            update(user);
            visited.insert(user);
        }
    }

    while (!queue.empty()) {
        auto *cur = queue.front();
        queue.pop();
        visited.erase(cur);

        for (auto *user : cur->getUsers()) {
            if (update(user) && !visited.contains(user)) {
                queue.push(user);
                visited.insert(user);
            }
        }
    }

    double maxDelay = 0.;
    for (auto [_, delay] : latency)
        maxDelay = std::max(maxDelay, delay);
    return maxDelay;
}


const double INF = (double) -0x3f3f3f3f;

bool SPFA(CircuitGraph& circuit, 
          std::unordered_map<NodePtr, int>& labels, 
          double threshold) {

    std::unordered_map<NodePtr, bool> visited;
    std::unordered_map<NodePtr, int> cnt;
    std::unordered_map<NodePtr, double> delays;

    std::queue<NodePtr> queue;

    auto weight = [&](EdgePtr e){
        return e->getDelay() + labels[e->target] - labels[e->source];
    };

    auto update = [&](NodePtr n) {
        double delta = 0.;
        int idx = -1;

        for (size_t i = 0; i < circuit.getNodeInEdges(n).size(); ++i) {
            auto e = circuit.getNodeInEdges(n)[i];
            if(weight(e) > 0) {
                continue;
            }

            if(delta < delays[e->source]) {
                delta = delays[e->source];
                idx = i;
            }

        }

        if(idx != -1) {
            cnt[n] = cnt[circuit.getNodeInEdges(n)[idx]->source] + 1;
        } else {
            cnt[n] = 0;
        }

        delays[n] = n->getLatency() + delta;
    };

    auto& nodes = circuit.get_nodes();

    for (size_t i = 0; i < nodes.size(); ++i) {
        labels.insert(std::make_pair(nodes[i], 0));
        if(nodes[i]->getInDegree() == 0) {
            assert(nodes[i]->is_pin());
            delays.insert(std::make_pair(nodes[i], nodes[i]->getLatency()));
            visited.insert(std::make_pair(nodes[i], true));
            queue.push(nodes[i]);
        } else {
            delays.insert(std::make_pair(nodes[i], INF));
            visited.insert(std::make_pair(nodes[i], false));
        }
        cnt.insert(std::make_pair(nodes[i], 0));
    }

    while (!queue.empty()) {
        auto n = queue.front(); 
        queue.pop();
        visited[n] = false;

        if(n->getOutDegree() == 0) {
            continue;
        }

        for (auto e : circuit.getNodeOutEdges(n)) {
            auto target = e->target;

            if(weight(e) > 0) {
                bool zero = true;
                for(EdgePtr in : circuit.getNodeInEdges(target)) {
                    if (weight(in) <= 0) {
                        zero = false;
                    }
                }

                if (zero) {
                    delays[target] = target->getLatency();
                    cnt[target] = 0;
                } else {
                    continue;
                }
            } else {
                if(delays[n] + target->getLatency() > delays[target]) {
                    delays[target] = delays[n] + target->getLatency();
                    cnt[target] = cnt[n] + 1;

                    if (cnt[target] >= (int)nodes.size()) {
                        return false;
                    }
                } else {
                    continue;
                }
            }

            if(delays[target] > threshold) {
                labels[target] += 1;
                update(target);
            }

            if(!visited[target]) {
                queue.push(target);
                visited[target] = true; 
            }
        }
    }

    auto check = [&](){
        for(NodePtr n : nodes) {
            assert(delays[n] >= 0);
            if(delays[n] > threshold) {
                return false;
            }
        }

        for (EdgePtr e : circuit.get_edges()) {
            if(weight(e) < 0) {
                return false;
            }
        }

        return true;
    };

    return check();

}

std::pair<bool, double> binaryPeriodSearch(
    CircuitGraph& circuit, 
    std::unordered_map<NodePtr, int>& labels,
    double start_period,
    double end_period,
    double theta = 0.05
) {

   if (end_period - start_period < theta) {
       return std::make_pair(true, end_period);
   }

   labels.clear();
   double period = (end_period + start_period) / 2;

    // llvm::outs() << "Period: " << period << "\n";

   auto find = SPFA(circuit, labels, period);

   if (find) {
        return binaryPeriodSearch(circuit, labels, start_period, period);
   } else {
        return binaryPeriodSearch(circuit, labels, period, end_period);
   }
}

struct Constrain{
    Constrain(NodePtr source, NodePtr target, int cost) : source(source), target(target), cost(cost) {}
    NodePtr source, target;
    int cost;

    bool operator==(const Constrain &other) const {
        return source == other.source && target == other.target;
    }
};

struct Hash {
    std::size_t operator()(const Constrain &c) const {
        return std::hash<NodePtr>()(c.source) ^ (std::hash<NodePtr>()(c.target) << 1);
    }
};

typedef std::unordered_set<Constrain, Hash> ConstrainSet;

ConstrainSet constrainPrunning(CircuitGraph& circuit, double threshold) {

    ConstrainSet constrains;

    struct cmp {
        bool operator()(NodePtr lhs, NodePtr rhs) {
            if(lhs->weight == rhs->weight) {
                return lhs->delay < rhs->delay;
            }
            return lhs->weight < rhs->weight;
        }
    };

    auto cmp_f = [](int weight, int target_weight, double delay, double target_delay) {
        if(weight == target_weight) {
            return delay < target_delay;
        }
        return weight < target_weight;
    };

    typedef std::priority_queue<NodePtr, std::vector<NodePtr>, cmp> PriorityQueue;

    std::map<int, PriorityQueue> heaps;

    auto is_empty = [&](){
        bool flag = true;
        for (const auto& [_, q] : heaps) {
            if (!q.empty()) {
                flag = false;
                break;
            }
        }
        return flag;
    };

    auto get_cur_heap_idx = [&](){
        int idx = -1;
        for (const auto& [id, q] : heaps) {
            if (!q.empty()) {
                idx = id;
                break;
            }
        }
        assert(idx >= 0);
        return idx;
    };



    for(auto w : tq::tqdm(circuit.get_nodes())) {
        heaps.clear();
        PriorityQueue q;
        w->weight = 0;w->delay = -w->getLatency();
        q.push(w);
        heaps.insert(std::make_pair(0, q));

        std::unordered_set<NodePtr> visited;

        while (!is_empty()) {
            auto k = get_cur_heap_idx();
            auto cur = heaps.at(k).top();
            heaps.at(k).pop();

            if(-cur->delay > threshold) {
                constrains.insert(Constrain(w, cur, cur->weight - 1));
            } else {
                if(!cur->getOutDegree())
                    continue;
                for(auto e : circuit.getNodeOutEdges(cur)) {
                    auto target = e->target;
                    
                    auto weight = cur->weight + e->getDelay();
                    auto delay = cur->delay - target->getLatency();

                    if(!visited.count(target)) {
                        target->weight = weight;
                        target->delay = delay;
                        visited.insert(target);
                        heaps[weight].push(target);
                    } else {
                        if(cmp_f(weight, target->weight, delay, target->delay)) {
                            target->weight = weight;
                            target->delay = delay;
                            heaps[weight].push(target);
                        } 
                    }
                }
            }
        }
    }

    return constrains;

}

static retiming::DefInPortOp findDefInPortForValue(mlir::Value value) {
    for (auto *user : value.getUsers()) {
        if (auto pin = llvm::dyn_cast<retiming::DefInPortOp>(user))
            return pin;
    }
    return nullptr;
}

static void eraseExistingStageOps(hw::HWModuleOp mod) {
    llvm::SmallVector<retiming::DefStageOp> stageOps;
    mod.walk([&](retiming::DefStageOp op) { stageOps.push_back(op); });
    for (auto op : stageOps)
        op->erase();
}

static StringAttr getStageSymNameAttr(IRRewriter &rewriter, mlir::Value value) {
    if (findDefInPortForValue(value))
        return rewriter.getStringAttr("pin");

    auto *definingOp = value.getDefiningOp();
    assert(definingOp && "stage values without defining ops must have DefInPortOp");
    return rewriter.getStringAttr(definingOp->getName().getStringRef());
}

static void emitStageForValue(IRRewriter &rewriter, mlir::Value value, int stage) {
    auto symName = getStageSymNameAttr(rewriter, value);
    if (auto pin = findDefInPortForValue(value)) {
        rewriter.setInsertionPointAfter(pin);
        rewriter.create<retiming::DefStageOp>(pin.getLoc(), value,
                                              rewriter.getI32IntegerAttr(stage),
                                              symName);
        return;
    }

    auto *definingOp = value.getDefiningOp();
    assert(definingOp && "stage values without defining ops must have DefInPortOp");
    rewriter.setInsertionPointAfter(definingOp);
    rewriter.create<retiming::DefStageOp>(definingOp->getLoc(), value,
                                          rewriter.getI32IntegerAttr(stage),
                                          symName);
}

struct MinAreaRetimingPass : public retiming::impl::MinAreaRetimingBase<MinAreaRetimingPass>
{
    using retiming::impl::MinAreaRetimingBase<MinAreaRetimingPass>::MinAreaRetimingBase;

    void runOnOperation() override {
        MLIRContext &context = getContext();
        CircuitGraph circuit(getOperation());
        double cycleCriticalPath = computeCycleCriticalPath(getOperation());
        eraseExistingStageOps(getOperation());

        llvm::outs() << "Critial Path: " <<  cycleCriticalPath << "\n";

        ConstrainSet clockEdges;
        std::unordered_map<NodePtr, int> labels;
        auto search_start_time = std::chrono::high_resolution_clock::now();
        auto constrain = binaryPeriodSearch(circuit, labels, 0., cycleCriticalPath);
        auto search_end_time = std::chrono::high_resolution_clock::now();
        double search_seconds = (search_end_time - search_start_time).count() / 1e9;
        if(constrain.first) {
            llvm::outs() << "[CONSTRAIN TIMING]: " << constrain.second  << ", [SEARCH TIME]: " << search_seconds << "s" << "\n";
        }

        labels.clear();
        assert(SPFA(circuit, labels, constrain.second));
        clockEdges = constrainPrunning(circuit, constrain.second);
        llvm::outs() << "[CLOCK EDGES]: " << clockEdges.size() << "\n";
       
        // circuit.dump();
        auto min_cost_flow_start_time = std::chrono::high_resolution_clock::now();
        Graph graph;
        std::vector<Node> nodeVec;
        std::vector<Arc> arcVec;
        std::unordered_map<NodePtr, Node> nodePtrMap;
        std::unordered_map<int, std::pair<NodePtr, Node>> nodesMap;
        std::unordered_map<EdgePtr, Arc> edgePtrMap;
        std::unordered_map<int, std::pair<EdgePtr, Arc>> arcMap;

        CapacityMap lowerMap(graph), upperMap(graph);
        CostMap costMap(graph);
        PotentialMap potentialMap(graph);
        SupplyMap supplyMap(graph);

        // add output node
        Node abstractOutput = graph.addNode();
        nodeVec.push_back(abstractOutput);
        nodePtrMap.insert(std::make_pair(circuit.getAbstractOutput(), abstractOutput));
        nodesMap.insert(std::make_pair(graph.id(abstractOutput), 
            std::make_pair(circuit.getAbstractOutput(), abstractOutput)));

        // add input node
        Node abstractInput = graph.addNode();
        nodeVec.push_back(abstractInput);
        for (auto pin : circuit.get_pins()) {
            nodePtrMap.insert(std::make_pair(pin, abstractInput));
            nodesMap.insert(std::make_pair(graph.id(abstractInput), std::make_pair(pin, abstractInput)));
        }

        // set output supply

        supplyMap[abstractOutput] = circuit.getSupplyWithBitwidth(circuit.getAbstractOutput());

        // set input supply

        int supply = 0;
        for(auto pin : circuit.get_pins()) {
            supply += circuit.getSupplyWithBitwidth(pin);
        }
        supplyMap[abstractInput] = supply;
        
        for(size_t i = 0; i < circuit.get_nodes().size(); ++i) {
            auto nodePtr = circuit.get_nodes()[i];
            if (nodePtr->is_pin()) {
                continue;
            }
            Node node = graph.addNode();
            nodeVec.push_back(node);
            nodePtrMap.insert(std::make_pair(nodePtr, node));
            nodesMap.insert(std::make_pair(graph.id(node), std::make_pair(nodePtr, node)));

            supplyMap[node] = circuit.getSupplyWithBitwidth(nodePtr);
            
        }

        for(size_t i = 0; i < circuit.get_edges().size(); ++i) {
            auto edge = circuit.get_edges()[i];
            Node source = nodePtrMap.at(edge->source);
            Node target = nodePtrMap.at(edge->target);
            Arc arc = graph.addArc(source, target);
            arcVec.push_back(arc);
            edgePtrMap.insert(std::make_pair(edge, arc));
            arcMap.insert(std::make_pair(graph.id(arc), std::make_pair(edge, arc)));
            
            lowerMap[arc] = 0;
            upperMap[arc] = INT_MAX;

            costMap[arc] = (double)edge->getDelay();
            
        }

        // add clock edges 
        for(auto& edge : clockEdges) {
            Node source = nodePtrMap.at(edge.source);
            Node target = nodePtrMap.at(edge.target);
            Arc arc = graph.addArc(source, target);
            lowerMap[arc] = 0;
            upperMap[arc] = INT_MAX;
            costMap[arc] = (double)edge.cost;
        }

        // dumpGraph(llvm::outs(), graph, arcVec, costMap, supplyMap);

        MinCostSolver solver(graph);
        solver.costMap(costMap).lowerMap(lowerMap).upperMap(upperMap).supplyMap(supplyMap);

        
        auto status = solver.run();
        

        if(status != MinCostSolver::ProblemType::OPTIMAL) {
            assert(status == MinCostSolver::ProblemType::INFEASIBLE);
            return;
        }

        solver.potentialMap(potentialMap);
        
        int outputStage = potentialMap[abstractOutput];
        IRRewriter rewriter(&context);

        for (auto pin : circuit.get_pins()) {
            emitStageForValue(rewriter, pin->get_value(),
                              potentialMap[abstractInput] - outputStage);
        }

        for (auto nodePtr : circuit.get_nodes()) {
            if (nodePtr->is_pin() || nodePtr->is_output())
                continue;
            auto *op = nodePtr->get_operation();
            assert(op && op->getNumResults() == 1);
            emitStageForValue(rewriter, op->getResult(0),
                              potentialMap[nodePtrMap.at(nodePtr)] - outputStage);
        }

        auto min_cost_flow_end_time = std::chrono::high_resolution_clock::now();
        double min_cost_flow_seconds = (min_cost_flow_end_time - min_cost_flow_start_time).count() / 1e9;
        llvm::outs() << "[MIN COST FLOW TIME]: " << min_cost_flow_seconds << "s" << "\n";
    }
};


std::unique_ptr<mlir::Pass> retiming::createMinAreaRetimingPass() {
    return std::make_unique<MinAreaRetimingPass>();
}
