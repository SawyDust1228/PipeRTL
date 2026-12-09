#include "retiming/RetimingDialect.h"
#include "retiming/RetimingOps.h"

using namespace mlir;
using namespace retiming;

void RetimingDialect::initialize() {
// Register operations.
    addOperations<
#define GET_OP_LIST
#include "retiming/Retiming.cpp.inc"
    >();
}

#include "retiming/RetimingDialect.cpp.inc"


