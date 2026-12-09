
#ifndef RETIMING_PASSES_TD
#define RETIMING_PASSES_TD

include "mlir/Pass/PassBase.td"

def MinAreaRetiming : Pass<"retiming-min-area-retiming", "circt::hw::HWModuleOp"> {
  let summary = "Min Area retiming";
  let description = summary;
  let constructor = "retiming::createMinAreaRetimingPass()";

}

def LowerStageToDelay : Pass<"retiming-lower-stage", "circt::hw::HWModuleOp"> {
  let summary = "Lower solved retiming stages to retiming.delay operations";
  let description = summary;
  let constructor = "retiming::createLowerStageToDelayPass()";
  let statistics = [
    Statistic<"totalReg", "total-regs", "number registers before optimization">,
    Statistic<"totalBits", "total-bits", "number bits before optimization">,
    Statistic<"numReg", "num-regs", "number registers deleted">,
    Statistic<"numBits", "num-bits", "number bits deleted">
  ];
}

def ClearUselessModules : Pass<"retiming-clear-useless-modules", "mlir::ModuleOp"> {
  let summary = "clear useless modules";
  let description = summary;
  let constructor = "retiming::createClearUselessModulesPass()";
  let options = [
    Option<"topModuleName", "top", "std::string", "", "The top circuit module name">
  ];
}

def InlineModules : Pass<"retiming-inline-modules", "mlir::ModuleOp"> {
  let summary = "Inline private modules into topmodule";
  let description = summary;
  let constructor = "retiming::createInlineModulesPass()";
  let statistics = [
    Statistic<"numEdges", "num-edges", "number of edges after inline">,
    Statistic<"numOps", "num-ops", "number of ops after inline">
  ];
}


def DCE : Pass<"retiming-dead-code-eliminate", "circt::hw::HWModuleOp"> {
  let summary = "dead code elimiation";
  let description = summary;
  let constructor = "retiming::createDCEPass()";
  let statistics = [
    Statistic<"numOps", "num-ops", "number ops deleted">
  ];
}

def LowerFIRReg : Pass<"retiming-lowing-reg", "circt::hw::HWModuleOp"> {
  let summary = "lowing seq.firreg op to retiming.delay";
  let description = summary;
  let constructor = "retiming::createLowerFIRRegPass()";
  let statistics = [
    Statistic<"numPureRegs", "num-pure-regs", "number zero reset regs">
  ];
}

def FuseDelay: Pass<"retiming-fuse-delay", "circt::hw::HWModuleOp"> {
  let summary = "fuse retiming.delay operation";
  let description = summary;
  let constructor = "retiming::createFuseDelayPass()";
}

def FuseBranchDelay: Pass<"retiming-fuse-branch", "circt::hw::HWModuleOp"> {
  let summary = "fuse delay in multi-branch";
  let description = summary;
  let constructor = "retiming::createFuseBranchDelayPass()";
  let statistics = [
    Statistic<"numReg", "num-regs", "number registers deleted">,
    Statistic<"numBits", "num-bits", "number bits deleted">,
    Statistic<"totalReg", "total-regs", "number registers after optimization">,
    Statistic<"totalBits", "total-bits", "number bits after optimization">,
  ];
}

def LowingDelayToReg: Pass<"retiming-lowing-delay", "circt::hw::HWModuleOp"> {
  let summary = "lowing retiming.delayOp to seq.reg";
  let description = summary;
  let constructor = "retiming::createLowingDelayToRegPass()";
}

def ShareDelayFanout: Pass<"retiming-share-delay", "circt::hw::HWModuleOp"> {
  let summary = "sharing delay fan out";
  let description = summary;
  let constructor = "retiming::createShareDelayFanoutPass()";
}

def AddZeroReset : Pass<"retiming-add-reset", "circt::hw::HWModuleOp"> {
  let summary = "Add zero reset to registers without reset value";
  let description = summary;
  let constructor = "retiming::createAddZeroResetPass()";
}

def ReportPerf : Pass<"retiming-report-perf", "circt::hw::HWModuleOp"> {
  let summary = "Report the critical path";
  let description = [{
    This path will adopt the BFS search to calculate the critical path.
  }];
  let statistics = [
    Statistic<"totalLatency", "critical-path", "The total latency of the critical path">,
  ];
  let constructor = "retiming::createReportPerfPass()";
}

def CombPredict : Pass<"retiming-predict-comb", "circt::hw::HWModuleOp"> {
  let summary = "Combination operator PPA prediction using xgboost";
  let description = [{
    This pass will use xgboost to fast predict the timing, area, and power for each combinational operator.
  }];
  let options = [
    Option<"dataFile", "data-file", "std::string", "", "Path to the combinational timing model CSV">
  ];
  let constructor = "retiming::createCombPredictPass()";
}

def InsertPortNodes : Pass<"retiming-insert-ports", "circt::hw::HWModuleOp"> {
  let summary = "Insert retiming.in_port/out_port markers at circuit graph source/sink points";
  let description = summary;
  let constructor = "retiming::createInsertPortNodesPass()";
}

def RemovePortNodes : Pass<"retiming-remove-ports", "circt::hw::HWModuleOp"> {
  let summary = "Remove all retiming.in_port/out_port marker ops";
  let description = summary;
  let constructor = "retiming::createRemovePortNodesPass()";
}

#endif // RETIMING_PASSES_TD
