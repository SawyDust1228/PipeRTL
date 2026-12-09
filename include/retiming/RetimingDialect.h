#pragma once 

#include "mlir/IR/BuiltinAttributes.h"
#include "mlir/IR/BuiltinTypes.h"
#include "mlir/IR/Dialect.h"
#include "mlir/IR/Operation.h"

#include "retiming/RetimingDialect.h.inc"
#include "llvm/ADT/APFloat.h"

namespace {
inline mlir::StringRef getSVNameHintAttrName() {
  return "sv.namehint";
}

inline mlir::StringRef getTimingAttrName() {
  return "rt.timing";
}

inline mlir::StringRef getAreaAttrName() {
  return "rt.area";
}

inline mlir::StringRef getDynPowerAttrName() {
  return "rt.dyn_power";
}

inline mlir::StringRef getStaticPowerAttrName() {
  return "rt.static_power";
}


inline std::optional<mlir::StringRef> getSVNameHint(mlir::Operation * op) {
  if(op->hasAttr(getSVNameHintAttrName())) {
    return op->getAttrOfType<mlir::StringAttr>(getSVNameHintAttrName()).getValue();
  }
  else {
    return std::nullopt;
  }
}

inline std::optional<llvm::APFloat> getTimingAttr(mlir::Operation * op) {
  if(op->hasAttr(getTimingAttrName())) {
    return op->getAttrOfType<mlir::FloatAttr>(getTimingAttrName()).getValue();
  }
  else {
    return std::nullopt;
  }
}

inline std::optional<llvm::APFloat> getAreaAttr(mlir::Operation * op) {
  if(op->hasAttr(getAreaAttrName())) {
    return op->getAttrOfType<mlir::FloatAttr>(getAreaAttrName()).getValue();
  }
  else {
    return std::nullopt;
  }
}

inline std::optional<llvm::APFloat> getDynPowerAttr(mlir::Operation * op) {
  if(op->hasAttr(getDynPowerAttrName())) {
    return op->getAttrOfType<mlir::FloatAttr>(getDynPowerAttrName()).getValue();
  }
  else {
    return std::nullopt;
  }
}


inline std::optional<llvm::APFloat> getStaticPowerAttr(mlir::Operation * op) {
  if(op->hasAttr(getStaticPowerAttrName())) {
    return op->getAttrOfType<mlir::FloatAttr>(getStaticPowerAttrName()).getValue();
  }
  else {
    return std::nullopt;
  }
}

inline void setSVNameHint(mlir::Operation * op, mlir::StringRef name) {
  op->setAttr(getSVNameHintAttrName(), mlir::StringAttr::get(op->getContext(), name));
}

inline void setSVNameHint(mlir::Operation * op, llvm::Twine name) {
  op->setAttr(getSVNameHintAttrName(), mlir::StringAttr::get(op->getContext(), name));
}

inline void setTimingAttr(mlir::Operation * op, double timing) {
  op->setAttr(getTimingAttrName(), 
  mlir::FloatAttr::get(
    mlir::Float32Type::get(op->getContext()), timing));
}

inline void setAreaAttr(mlir::Operation * op, double area) {
  op->setAttr(getAreaAttrName(), 
  mlir::FloatAttr::get(mlir::Float32Type::get(op->getContext()), area));
}

inline void setDynPowerAttr(mlir::Operation * op, double power) {
  op->setAttr(getDynPowerAttrName(), 
  mlir::FloatAttr::get(mlir::Float32Type::get(op->getContext()), power));
}

inline void setStaticPowerAttr(mlir::Operation * op, double power) {
  op->setAttr(getStaticPowerAttrName(), 
  mlir::FloatAttr::get(mlir::Float32Type::get(op->getContext()), power));
}

inline void deleteTimeAttr(mlir::Operation * op) {
  op->removeAttr(getTimingAttrName());
}

inline void deleteAreaAttr(mlir::Operation * op) {
  op->removeAttr(getAreaAttrName());
}

inline void deleteDynPowerAttr(mlir::Operation * op) {
  op->removeAttr(getDynPowerAttrName());
}

inline void deleteStaticPowerAttr(mlir::Operation * op) {
  op->removeAttr(getStaticPowerAttrName());
}

}