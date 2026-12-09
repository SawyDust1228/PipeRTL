set(RETIMING_SOURCES
  RetimingOps.cpp
  RetimingDialect.cpp
)


add_circt_dialect_library(
  Retiming

  ${RETIMING_SOURCES}

  DEPENDS
  CIRCTHW
  MLIRRetimingIncGen

  LINK_LIBS PUBLIC
  MLIRIR
  MLIRInferTypeOpInterface
)


add_subdirectory(transform)