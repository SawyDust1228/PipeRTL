#include "retiming/RetimingOps.h"
#include "circt/Dialect/HW/HWOps.h"
#include "mlir/IR/OpImplementation.h"
#include "mlir/IR/SymbolTable.h"
#include "mlir/IR/BuiltinTypes.h"
#include "mlir/Support/LogicalResult.h"

using namespace mlir;

LogicalResult retiming::DelayOp::verify() {
    auto delay = getDelay();
    if(delay < 1)
        emitOpError("Delay can not < 1");
    auto inputType = getInput().getType();
    auto outputType = getResult().getType();
    if(inputType != outputType)
        emitOpError("Input and output need to be same type");
    if(inputType.cast<IntegerType>().getWidth() != outputType.cast<IntegerType>().getWidth())
        emitOpError("Input and output need to have same bitwidth");
    return success();
}
LogicalResult retiming::DelayResetOp::verify() {
    auto delay = getDelay();
    if(delay < 1)
        emitOpError("Delay can not < 1");
    auto inputType = getInput().getType();
    auto outputType = getResult().getType();
    auto resetType = getResetValue().getType();

    if(!(inputType == outputType && inputType == resetType))
        emitOpError("Input and output/reset need to be same type");

    if(inputType.cast<IntegerType>().getWidth() != outputType.cast<IntegerType>().getWidth())
        emitOpError("Input and output need to have same bitwidth");
    if(inputType.cast<IntegerType>().getWidth() != resetType.cast<IntegerType>().getWidth())
        emitOpError("Input and reset need to have same bitwidth");
    return success();
}

ParseResult retiming::DefStageOp::parse(OpAsmParser &parser,
                                        OperationState &result) {
    OpAsmParser::UnresolvedOperand input;
    Type inputType;
    IntegerAttr stageAttr;
    StringAttr symNameAttr;

    (void)parser.parseOptionalSymbolName(symNameAttr, "sym_name",
                                         result.attributes);
    if (parser.parseKeyword("node") || parser.parseOperand(input) ||
        parser.parseKeyword("stage") ||
        parser.parseAttribute(stageAttr, "stage", result.attributes) ||
        parser.parseOptionalAttrDict(result.attributes) || parser.parseColonType(inputType))
        return failure();

    if (parser.resolveOperand(input, inputType, result.operands))
        return failure();
    return success();
}

void retiming::DefStageOp::print(OpAsmPrinter &printer) {
    if (auto symName = getSymNameAttr()) {
        printer.printSymbolName(symName.getValue());
        printer << " ";
    }
    printer << " node " << getInput() << " stage " << getStage();
    printer.printOptionalAttrDict((*this)->getAttrs(), {"sym_name", "stage"});
    printer << " : " << getInput().getType();
}

//===----------------------------------------------------------------------===//
// TableGen generated logic.
//===----------------------------------------------------------------------===//
#define GET_OP_CLASSES
#include "retiming/Retiming.cpp.inc"
