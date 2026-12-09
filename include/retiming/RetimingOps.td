#ifndef RETIMING_OPS_TD
#define RETIMING_OPS_TD 

include "mlir/IR/OpBase.td"
include "mlir/IR/OpAsmInterface.td"
include "mlir/IR/SymbolInterfaces.td"
include "mlir/Interfaces/InferTypeOpInterface.td"
include "mlir/Interfaces/SideEffectInterfaces.td"
include "retiming/RetimingDialect.td"
include "circt/Dialect/HW/HWTypes.td"

class RetimingOp<string mnemonic, list<Trait> traits = []> :
  Op<RetimingDialect, mnemonic, traits>;


def DelayOp : RetimingOp<"delay", [Pure
                                  /*SameOperandsAndResultType*/]> {
  let summary = "delay opereion";
  let arguments = (ins I1:$clock, AnyType:$input, I32Attr:$delay);
  let results = (outs AnyType:$result);
  let assemblyFormat = "$input `clk` $clock `delay` $delay attr-dict `:` type($result)`,`type($input)";
  let hasVerifier = 1;
}

def DelayResetOp : RetimingOp<"delay_reset", [Pure
                                            /*SameOperandsAndResultType*/]> {
  let summary = "delay with reset opereion";
  let arguments = (ins I1:$clock, AnyType:$input, I1:$reset, AnyType:$resetValue, I32Attr:$delay);
  let results = (outs AnyType:$result);
  let assemblyFormat = "$input `clk` $clock `reset` $reset $resetValue `delay` $delay attr-dict `:` type($result)`,` type($input)`,` type($resetValue)";
  let hasVerifier = 1;
}

def AbstractNodeOp : RetimingOp<"bubble", [Pure,
                                            SameOperandsAndResultType]> {
  let summary = "Abstract combination node with zero latency";
  let arguments = (ins AnyType:$input);
  let results = (outs AnyType:$result);
  let assemblyFormat = "$input attr-dict `:` type($result)";
}

def DefInPortOp : RetimingOp<"pin"> {
  let summary = "Define an input port of the circuit";
  let arguments = (ins AnyType:$input);
  let assemblyFormat = [{
    `pin` $input attr-dict `:` type($input)
  }];
}

def DefOutPortOp : RetimingOp<"sink"> {
  let summary = "Define an output port of the circuit";
  let arguments = (ins AnyType:$input);
  let assemblyFormat = [{
    `sink` $input attr-dict `:` type($input)
  }];
}

def DefStageOp : RetimingOp<"potential"> {
  let summary = "Define stage for combinational logic";
  let description = summary;
  let arguments = (ins AnyType:$input, I32Attr:$stage,
                   OptionalAttr<SymbolNameAttr>:$sym_name);
  let hasCustomAssemblyFormat = 1;
}

#endif // RETIMING_OPS_TD 
