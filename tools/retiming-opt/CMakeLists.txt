add_llvm_tool(retiming-opt 
    retiming-opt.cpp
)
llvm_update_compile_flags(retiming-opt)
target_link_libraries(retiming-opt PRIVATE 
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

    MLIRIR
    MLIRParser
    MLIRTransforms
    MLIRSupport
    MLIROptLib
)