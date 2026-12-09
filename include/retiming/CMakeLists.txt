add_circt_dialect(Retiming retiming)
add_circt_dialect_doc(Retiming retiming)

set(LLVM_TARGET_DEFINITIONS Passes.td)
mlir_tablegen(Passes.h.inc -gen-pass-decls)
add_public_tablegen_target(RetimingTransformsIncGen)
add_circt_doc(Passes Passes -gen-pass-doc)


