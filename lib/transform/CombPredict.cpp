
#include "mlir/IR/Operation.h"
#include "mlir/IR/Visitors.h"
#include "mlir/Pass/Pass.h"
#include "mlir/Support/LLVM.h"

#include "circt/Dialect/Comb/CombOps.h"
#include "circt/Dialect/HW/HWOps.h"
#include "retiming/RetimingDialect.h"

#include <cassert>
#include <memory>
#include <unordered_map>
#include <utility>

#include "csv.hpp"
#include "llvm/ADT/TypeSwitch.h"
#include "llvm/Support/Casting.h"
#include "llvm/Support/raw_ostream.h"

#define GEN_PASS_DEF_COMBPREDICT
#include "PassDetail.hpp"
#include "retiming/Passes.h"

using namespace mlir;
using namespace circt;
using namespace csv;

typedef std::unordered_map<int, std::unordered_map<int, double>> OpLookUpTable;
typedef std::unordered_map<std::string, OpLookUpTable> LookUpTable;

int getBitwidth(mlir::Type type) {
  if (hw::isHWIntegerType(type)) {
    auto integer = llvm::cast<IntegerType>(type);
    return integer.getWidth();
  }

  auto array = llvm::cast<hw::ArrayType>(type);
  return array.getSize() * array.getElementType().getIntOrFloatBitWidth();
}

struct CombPredictPass
    : public retiming::impl::CombPredictBase<CombPredictPass> {
  using retiming::impl::CombPredictBase<CombPredictPass>::CombPredictBase;

  void runOnOperation() override final {
    if (dataFile.empty()) {
      getOperation()->emitError(
          "CombPredict requires a timing model CSV path; pass --data-file");
      signalPassFailure();
      return;
    }

    CSVReader reader(dataFile);
    CSVRow row;
    while (reader.read_row(row)) {
      auto type = row["Type"].get<>();
      auto operand = row["Amount"].get<int>();
      auto bitwidth = row["Bits"].get<int>();
      
      double latency = row["xgboost_predict"].get<double>();
      if (!table.count(type)) {
        OpLookUpTable op_table;
        table.insert(std::make_pair(type, op_table));
      }

      if (!table[type].count(operand)) {
        table[type].insert(
            std::make_pair(operand, std::unordered_map<int, double>()));
      }
      table[type][operand].insert(std::make_pair(bitwidth, latency));
    }

    auto mod = getOperation();
    mod->walk([&](mlir::Operation *op) {
      auto flag = false;
      int operand, bitwidth;

      llvm::TypeSwitch<mlir::Operation *, void>(op)
          .template Case<comb::AddOp>([&](comb::AddOp op) {
            auto add_op = llvm::cast<comb::AddOp>(op);
            operand = add_op->getNumOperands();
            bitwidth = getBitwidth(add_op.getType());
            auto type = "add";
            if (table.count(type) && table[type].count(operand)) {
              flag = true;
              auto latency = table[type][operand][bitwidth];
              setTimingAttr(op, latency);
            }
          })
          .template Case<comb::MulOp>([&](comb::MulOp op) {
            auto mul_op = llvm::cast<comb::MulOp>(op);
            operand = mul_op->getNumOperands();
            bitwidth = getBitwidth(mul_op.getType());
            auto type = "mul";
            if (table.count(type) && table[type].count(operand)) {
              flag = true;
              auto latency = table[type][operand][bitwidth];
              setTimingAttr(op, latency);
            }
          })
          .template Case<comb::DivSOp>([&](comb::DivSOp op) {
            auto div_op = llvm::cast<comb::DivSOp>(op);
            operand = div_op->getNumOperands();
            bitwidth = getBitwidth(div_op.getType());
            auto type = "div";
            if (table.count(type) && table[type].count(operand)) {
              flag = true;
              auto latency = table[type][operand][bitwidth];
              setTimingAttr(op, latency);
            }
          })
          .template Case<comb::DivUOp>([&](comb::DivUOp op) {
            auto div_op = llvm::cast<comb::DivUOp>(op);
            operand = div_op->getNumOperands();
            bitwidth = getBitwidth(div_op.getType());
            auto type = "div";
            if (table.count(type) && table[type].count(operand)) {
              flag = true;
              auto latency = table[type][operand][bitwidth];
              setTimingAttr(op, latency);
            }
          })

          .template Case<comb::ModUOp>([&](comb::ModUOp op) {
            auto mod_op = llvm::cast<comb::ModUOp>(op);
            operand = mod_op->getNumOperands();
            bitwidth = getBitwidth(mod_op.getType());
            auto type = "mod";
            if (table.count(type) && table[type].count(operand)) {
              flag = true;
              auto latency = table[type][operand][bitwidth];
              setTimingAttr(op, latency);
            }
          })
          .template Case<comb::ModSOp>([&](comb::ModSOp op) {
            auto mod_op = llvm::cast<comb::ModSOp>(op);
            operand = mod_op->getNumOperands();
            bitwidth = getBitwidth(mod_op.getType());
            auto type = "mod";
            if (table.count(type) && table[type].count(operand)) {
              flag = true;
              auto latency = table[type][operand][bitwidth];
              setTimingAttr(op, latency);
            }
          })
          .template Case<comb::ShlOp>([&](comb::ShlOp op) {
            auto shl_op = llvm::cast<comb::ShlOp>(op);
            operand = shl_op->getNumOperands();
            bitwidth = getBitwidth(shl_op.getType());
            auto type = "shl";
            if (table.count(type) && table[type].count(operand)) {
              flag = true;
              auto latency = table[type][operand][bitwidth];
              setTimingAttr(op, latency);
            }
          })
          .template Case<comb::ShrUOp>([&](comb::ShrUOp op) {
            auto shr_op = llvm::cast<comb::ShrUOp>(op);
            operand = shr_op->getNumOperands();
            bitwidth = getBitwidth(shr_op.getType());
            auto type = "shr";
            if (table.count(type) && table[type].count(operand)) {
              flag = true;
              auto latency = table[type][operand][bitwidth];
              setTimingAttr(op, latency);
            }
          })
          .template Case<comb::ShrSOp>([&](comb::ShrSOp op) {
            auto shr_op = llvm::cast<comb::ShrSOp>(op);
            operand = shr_op->getNumOperands();
            bitwidth = getBitwidth(shr_op.getType());
            auto type = "shr";
            if (table.count(type) && table[type].count(operand)) {
              flag = true;
              auto latency = table[type][operand][bitwidth];
              setTimingAttr(op, latency);
            }
          })
          .template Case<comb::SubOp>([&](comb::SubOp op) {
            auto sub_op = llvm::cast<comb::SubOp>(op);
            operand = sub_op->getNumOperands();
            bitwidth = getBitwidth(sub_op.getType());
            auto type = "sub";
            if (table.count(type) && table[type].count(operand)) {
              flag = true;
              auto latency = table[type][operand][bitwidth];
              setTimingAttr(op, latency);
            }
          })
          .template Case<comb::AndOp>([&](comb::AndOp op) {
            auto and_op = llvm::cast<comb::AndOp>(op);
            operand = and_op->getNumOperands();
            bitwidth = getBitwidth(and_op.getType());
            auto type = "and";
            if (table.count(type) && table[type].count(operand)) {
              flag = true;
              double latency;
              if (table[type][operand].count(bitwidth)) {
                latency = table[type][operand][bitwidth];
              } else {
                assert(table[type][operand].count(1));
                latency = table[type][operand][1];
              }
              setTimingAttr(op, latency);
            }
          })
          .template Case<comb::OrOp>([&](comb::OrOp op) {
            auto or_op = llvm::cast<comb::OrOp>(op);
            operand = or_op->getNumOperands();
            bitwidth = getBitwidth(or_op.getType());
            auto type = "or";
            if (table.count(type) && table[type].count(operand)) {
              flag = true;
              double latency;
              if (table[type][operand].count(bitwidth)) {
                latency = table[type][operand][bitwidth];
              } else {
                assert(table[type][operand].count(1));
                latency = table[type][operand][1];
              }
              setTimingAttr(op, latency);
            }
          })
          .template Case<comb::XorOp>([&](comb::XorOp op) {
            auto xor_op = llvm::cast<comb::XorOp>(op);
            operand = xor_op->getNumOperands();
            bitwidth = getBitwidth(xor_op.getType());
            auto type = "xor";
            if (table.count(type) && table[type].count(operand)) {
              flag = true;
              double latency;
              if (table[type][operand].count(bitwidth)) {
                latency = table[type][operand][bitwidth];
              } else {
                assert(table[type][operand].count(1));
                latency = table[type][operand][1];
              }
              
              setTimingAttr(op, latency);
            }
          })
          .template Case<comb::ICmpOp>([&](comb::ICmpOp op) {
            auto icmp_op = llvm::cast<comb::ICmpOp>(op);
            operand = icmp_op->getNumOperands();
            bitwidth = getBitwidth(icmp_op.getType());
            auto type = "icmp";
            if (table.count(type) && table[type].count(operand)) {
              flag = true;
              auto latency = table[type][operand][bitwidth];
              setTimingAttr(op, latency);
            }
          })
          .template Case<comb::MuxOp>([&](comb::MuxOp op) {
            auto mux_op = llvm::cast<comb::MuxOp>(op);
            operand = mux_op->getNumOperands() - 1;
            bitwidth = getBitwidth(mux_op.getType());
            auto type = "mux";
            if (table.count(type) && table[type].count(operand)) {
              flag = true;
              auto latency = table[type][operand][bitwidth];
              setTimingAttr(op, latency);
            }
          })
          .Default([&](auto op) {flag = true;});

      if (!flag) {
        llvm::outs() << "No timing information for " << op->getName()
                     << ", operand : " << operand << ", bitwidth: " << bitwidth
                     << "\n";
      }
    });
  }

  LookUpTable table;
};

std::unique_ptr<mlir::Pass> retiming::createCombPredictPass(retiming::CombPredictOptions options) {
  return std::make_unique<CombPredictPass>(options);
}
