include_directories(${CMAKE_CURRENT_SOURCE_DIR})
include_directories(${CMAKE_CURRENT_BINARY_DIR})

set(RETIMING_TRANSFORM_SOURCES
    FuseBranch.cpp
    FuseDelay.cpp
    LowerFIRReg.cpp
    LowerDelay.cpp
    LowerStage.cpp
    ClearUselessModules.cpp
    MinAreaRetiming.cpp
    InlineModules.cpp
    DCE.cpp
    CircuitGraph.cpp
    ShareDelayFanout.cpp
    AddZeroReset.cpp
    ReportPerf.cpp
    CombPredict.cpp
    InsertPortNodes.cpp
    RemovePortNodes.cpp
)

add_circt_dialect_library(RetimingTransforms
  ${RETIMING_TRANSFORM_SOURCES}

  DEPENDS
  RetimingTransformsIncGen

  LINK_LIBS PUBLIC
  Retiming
  CIRCTComb
  CIRCTHW
  CIRCTSV
  CIRCTSeq
  CIRCTSupport
  MLIRIR
  MLIRPass
  MLIRTransformUtils

  lemon
  csv
)
