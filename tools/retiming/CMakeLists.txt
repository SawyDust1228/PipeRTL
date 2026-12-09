add_llvm_tool(retiming-tool retiming-tool.cpp)
llvm_update_compile_flags(retiming-tool)
target_link_libraries(retiming-tool PRIVATE 
  Retiming
  RetimingTransforms

  CIRCTHW
  CIRCTHWTransforms

  CIRCTComb

  CIRCTSeq
  CIRCTSeqTransforms
  
  CIRCTSV
  CIRCTSVTransforms

  CIRCTExportVerilog
  CIRCTTransforms


  MLIRBytecodeReader
  MLIRBytecodeWriter
  MLIRIR
  MLIRParser
  MLIRTransforms
  MLIRSupport
  MLIROptLib
)