#ifndef RETIMING_DIALECT_TD
#define RETIMING_DIALECT_TD 

include "mlir/IR/OpBase.td"

def RetimingDialect : Dialect {
  let name = "retiming";
  let cppNamespace = "::retiming";
  let summary = "Dialect for RTL stage min-area retiming";
}
#endif // RETIMING_DIALECT_TD