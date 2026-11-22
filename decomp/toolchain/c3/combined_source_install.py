"""Compose the checked RegExpr and Pascal operand installers."""
import operand_storage_install as operands
import typed_opaque_install as typed


def extend_builder(builder, compile_layer):
    return operands.wrap_builder(typed.extend_builder(builder, compile_layer))


mixed_main = operands.specialize(operands.mixed_main, extend_builder=extend_builder)
source_data_backend = operands.specialize(
    typed.source_data_backend, previous=operands, extend_builder=extend_builder,
)
