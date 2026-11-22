"""Compose the checked RegExpr and Pascal operand installers and the sparse-case exception profile."""
import d7_except_sparse_install as sparse
import operand_storage_install as operands
import typed_opaque_install as typed


def extend_builder(builder, compile_layer):
    # d7-except-sparse-case-v6 rows live in dedicated layers; every other row is
    # delegated unchanged to the existing chain underneath.
    chain = typed.extend_builder(builder, compile_layer)
    return operands.wrap_builder(sparse.extend_builder(chain, compile_layer, chained=True))


mixed_main = operands.specialize(operands.mixed_main, extend_builder=extend_builder)
source_data_backend = operands.specialize(
    typed.source_data_backend, previous=operands, extend_builder=extend_builder,
)
