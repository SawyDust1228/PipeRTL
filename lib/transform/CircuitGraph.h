#pragma once

#include "mlir/IR/BuiltinOps.h"
#include "mlir/IR/Operation.h"
#include "mlir/IR/Value.h"
#include "mlir/Pass/Pass.h"
#include "llvm/ADT/DenseMap.h"
#include "llvm/ADT/SmallVector.h"
#include "llvm/Support/Casting.h"

#include "retiming/RetimingDialect.h"
#include "retiming/RetimingOps.h"

#include "circt/Dialect/HW/HWDialect.h"
#include "circt/Dialect/HW/HWOps.h"

#include <cassert>
#include <memory>
#include <sstream>
#include <string>
#include <unordered_set>
#include <utility>
#include <unordered_map>
#include <vector>

using namespace mlir;
using namespace circt;
namespace retiming {
namespace graph {

struct Node;
typedef std::shared_ptr<Node> NodePtr;
struct Edge;
typedef std::shared_ptr<Edge> EdgePtr;

typedef std::unordered_set<NodePtr> Successor, Predecessor;

int getBitwidth(mlir::Type type);

struct Node {
    enum class Type {Pin, Operation};
    Node(Type type) : type(type), latency(0) {id = counter++;}
 
    virtual bool is_pin() const {return type == Type::Pin;}
    bool is_operation() const {return type == Type::Operation;}
    virtual bool is_output() const {return false;}

    Successor& getSuccessor() {return successor;}
    const Successor& getSuccessor() const  {return successor;}
    Predecessor& getPredecessor() {return predecessor;}
    const Predecessor& getPredecessor() const {return predecessor;}

    int getInDegree() const {return successor.size();}
    int getOutDegree() const {return predecessor.size();}
    double getLatency() const {return latency;}

    void setSuccessor(NodePtr node) {successor.insert(node);}
    void setPredecessor(NodePtr node) {predecessor.insert(node);}
    void setLatency(double latency) {this->latency  = latency;}

    virtual mlir::Value get_value() const {return nullptr;}
    virtual mlir::Operation* get_operation() const {return nullptr;}

    virtual std::string str() const {return "";}
    virtual int getCost() const {return -1;}
    static void reset() {counter = 0;}
    virtual ~Node() {}

    Type type;
    int id;
    static int counter;

    double latency;

    Successor successor;
    Predecessor predecessor;

    int weight;
    double delay;
};

struct PinNode : public Node {
    PinNode(mlir::Value value) : Node(Type::Pin), value(value) {}

    virtual mlir::Value get_value() const override {return value;}

    virtual std::string str() const override {
        std::stringstream ss;
        ss << "PIN" << " " << id;
        return ss.str();
    }

    int getCost() const  override {return getBitwidth(value.getType());}
    virtual bool is_output() const override {return false;}

    mlir::Value value;
};

struct OutputNode : public PinNode {
    OutputNode() : PinNode(nullptr) {}

    std::string str() const override {
        std::stringstream ss;
        ss << "OUTPUT" << " " << id;
        return ss.str();
    }

    mlir::Value get_value() const override {return nullptr;}
    bool is_output() const override {return true;}
    bool is_pin() const override {return false;}

};

struct OpNode : public Node {
    OpNode(mlir::Operation *op) : Node(Type::Operation), op(op) {}
    
    mlir::Operation* get_operation() const override {return op;}

    std::string str() const override {
        std::stringstream ss;
        ss << op->getName().getStringRef().str() << " " << id;
        return ss.str();
    }

    int getCost() const override {assert(op->getNumResults() == 1); return getBitwidth(op->getResults()[0].getType());}

    mlir::Operation* op;
};

struct Edge {
    Edge(NodePtr source, NodePtr target, retiming::DelayOp delayOp = nullptr) : source(source), target(target), delayOp(delayOp) {}

    int getDelay() const {return (delayOp == nullptr) ? 0 : llvm::cast<retiming::DelayOp>(delayOp).getDelay();}
    bool is_wire() const {return delayOp == nullptr;}
    retiming::DelayOp getDelayOp() const {return llvm::cast<retiming::DelayOp>(delayOp);}

    std::string str(bool delay = true) const {
        std::stringstream ss;
        if(delay)
            ss << source->str() << " ---( " << getDelay() << " )--> " << target->str();
        else
            ss << source->str() << " ---( " << getWeight() << " )--> " << target->str();
        return ss.str();
    }

    // int getCost() const {return source->getCost() * getDelay();}
    int getBitwidth() const {return source->getCost();}

    void setWeight(int weight) {this->weight = weight;}
    int getWeight() const {return weight;}

    NodePtr source, target;
    mlir::Operation* delayOp;

    int weight;
};

class CircuitGraph
{

public:
    CircuitGraph(hw::HWModuleOp mod);


    // setter
    void setNode(NodePtr node) {nodes.push_back(node);}
    void setDelayEdgeMap(retiming::DelayOp op, EdgePtr edge) {delayEdgeMap.insert(std::make_pair(op, edge));}
    void setPinNodeMap(mlir::Value value, NodePtr node) {assert(node->is_pin()); pinNodeMap.insert(std::make_pair(value, node));}
    void setEdge(EdgePtr edge) {edges.push_back(edge);}
    void setOpNodeMap(mlir::Operation * op, NodePtr node) {assert(node->is_operation() || node->is_output()); opNodeMap.insert(std::make_pair(op, node));}
    void setPin(NodePtr pin) {assert(pin->is_pin()); pins.push_back(pin);} 
    void setNodeOutEdge(NodePtr node, EdgePtr edge) {
        if(!outEdgeMap.count(node)) {
            std::vector<EdgePtr> vec = {edge};
            outEdgeMap.insert(std::make_pair(node, vec));
        } else {
            outEdgeMap[node].push_back(edge);
        }
    }

    void setNodeInEdge(NodePtr node, EdgePtr edge) {
        if(!inEdgeMap.count(node)) {
            std::vector<EdgePtr> vec = {edge};
            inEdgeMap.insert(std::make_pair(node, vec));
        } else {
            inEdgeMap[node].push_back(edge);
        }
    }

    void setAbstractFanin(EdgePtr edge, mlir::Operation* op) {abstractFaninMap.insert(std::make_pair(edge, op));}


    // getter
    const std::vector<NodePtr>& get_nodes() const {return nodes;}
    const std::vector<EdgePtr>& get_edges() const {return edges;}
    std::vector<NodePtr>& get_nodes() {return nodes;}
    std::vector<EdgePtr>& get_edges() {return edges;}
    const std::vector<NodePtr>& get_pins() const {return pins;}
    std::vector<NodePtr>& get_pins() {return pins;}

    const NodePtr get_node_from_pin(mlir::Value pin) const {assert(pinNodeMap.contains(pin));return pinNodeMap.at(pin);}
    const NodePtr get_node_from_op(mlir::Operation* op) const {assert(opNodeMap.contains(op));return opNodeMap.at(op);}

    const EdgePtr get_edge_from_delay(retiming::DelayOp delayOp) const {assert(delayEdgeMap.contains(delayOp)); return delayEdgeMap.at(delayOp);}
    
    std::unordered_map<NodePtr, std::vector<EdgePtr>>& getOutEdgeMap() {return outEdgeMap;}
    const std::unordered_map<NodePtr, std::vector<EdgePtr>>& getOutEdgeMap() const {return outEdgeMap;}
    std::unordered_map<NodePtr, std::vector<EdgePtr>>& getInEdgeMap() {return inEdgeMap;}
    const std::unordered_map<NodePtr, std::vector<EdgePtr>>& getInEdgeMap() const {return inEdgeMap;}

    std::vector<EdgePtr>& getNodeOutEdges(NodePtr node) {assert(outEdgeMap.count(node));return outEdgeMap.at(node);}
    const std::vector<EdgePtr>& getNodeOutEdges(NodePtr node) const {assert(outEdgeMap.count(node));return outEdgeMap.at(node);}
    std::vector<EdgePtr>& getNodeInEdges(NodePtr node) {assert(inEdgeMap.count(node));return inEdgeMap.at(node);}
    const std::vector<EdgePtr>& getNodeInEdges(NodePtr node) const {assert(inEdgeMap.count(node));return inEdgeMap.at(node);}


    std::unordered_map<EdgePtr, mlir::Operation *>& getAbstractFaninMap() {return abstractFaninMap;}
    const std::unordered_map<EdgePtr, mlir::Operation *>& getAbstractFaninMap()const {return abstractFaninMap;}

    mlir::Operation* getOutputOperation(EdgePtr edge) const {assert(abstractFaninMap.count(edge)); return abstractFaninMap.at(edge);}

    bool hasInEdge(NodePtr node) const {return inEdgeMap.count(node);}
    bool hasOutEdge(NodePtr node) const {return outEdgeMap.count(node);}
    int getSupply(NodePtr node, bool reverse = false) const;
    int getDelay(EdgePtr edge) const;
    int getSupplyWithBitwidth(NodePtr node, bool reverse = false) const; 

    const NodePtr getAbstractOutput() const {return abstractOutput;}
    NodePtr getAbstractOutput() {return abstractOutput;}

    double getCritialLatency() const {return critialLatency;}
   
    void dump(bool reverse) const;
    void dumpWeight() const;

    double topologySort() const;


private:

    std::vector<NodePtr> nodes;
    std::vector<NodePtr> pins;

    std::vector<EdgePtr> edges;

    std::unordered_map<NodePtr, std::vector<EdgePtr>> outEdgeMap;
    std::unordered_map<NodePtr, std::vector<EdgePtr>> inEdgeMap;


    llvm::DenseMap<retiming::DelayOp, EdgePtr> delayEdgeMap;
    llvm::DenseMap<mlir::Value, NodePtr> pinNodeMap;
    llvm::DenseMap<mlir::Operation *, NodePtr> opNodeMap;
    hw::HWModuleOp mod;

    void buildNodeRecursive(mlir::Operation * op, llvm::DenseSet<mlir::Operation * >& visited);
    void buildBoundarySources(mlir::Operation *op,
                              llvm::DenseSet<mlir::Operation *> &visited);
    void buildEdgeRecursive(NodePtr source, mlir::Value port, llvm::DenseSet<mlir::Operation *>& visited, llvm::DenseSet<mlir::Value>& visitedPorts);
    inline int getTotalPinFanout() const; 
    inline int getTotalPinFanoutWithBitwidth() const;
    // int getUnitDelay(NodePtr node) const;
    NodePtr abstractOutput;

    std::unordered_map<EdgePtr, mlir::Operation *> abstractFaninMap;

    double critialLatency;
};


}
}
