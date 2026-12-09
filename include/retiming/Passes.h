#pragma once

#include "mlir/Pass/Pass.h"
#include "mlir/Pass/PassRegistry.h"
#include <memory>
#include <optional>

namespace retiming {
    
#define GEN_PASS_DECL
#include "retiming/Passes.h.inc"

std::unique_ptr<mlir::Pass> createClearUselessModulesPass(ClearUselessModulesOptions options = ClearUselessModulesOptions());
std::unique_ptr<mlir::Pass> createMinAreaRetimingPass();
std::unique_ptr<mlir::Pass> createLowerStageToDelayPass();
std::unique_ptr<mlir::Pass> createInlineModulesPass();
std::unique_ptr<mlir::Pass> createDCEPass();
std::unique_ptr<mlir::Pass> createLowerFIRRegPass();
std::unique_ptr<mlir::Pass> createFuseDelayPass();
std::unique_ptr<mlir::Pass> createFuseBranchDelayPass();
std::unique_ptr<mlir::Pass> createLowingDelayToRegPass();
std::unique_ptr<mlir::Pass> createShareDelayFanoutPass();
std::unique_ptr<mlir::Pass> createAddZeroResetPass();
std::unique_ptr<mlir::Pass> createReportPerfPass();
std::unique_ptr<mlir::Pass> createCombPredictPass(CombPredictOptions options = CombPredictOptions());
std::unique_ptr<mlir::Pass> createInsertPortNodesPass();
std::unique_ptr<mlir::Pass> createRemovePortNodesPass();

#define GEN_PASS_REGISTRATION
#include "retiming/Passes.h.inc"

}
