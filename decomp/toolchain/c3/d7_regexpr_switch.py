"""Exact Delphi switch replay for the legacy RegExpr bit-set readers."""
from types import FunctionType

import d7_switch_link as switch
from capstone.x86_const import X86_OP_MEM, X86_OP_REG, X86_REG_EAX


PROFILE = 'd7-regexpr-bit-test-switch-v1'
BIT_TESTS = frozenset(bytes.fromhex(code) for code in ('0fa303', '0fa306', '0fa3862f010000'))


def specialize(function, **overrides):
    """Reuse frozen verifier code with a private, explicit profile environment."""
    result = FunctionType(function.__code__, {**function.__globals__, **overrides},
                          function.__name__, function.__defaults__, function.__closure__)
    result.__kwdefaults__ = function.__kwdefaults__
    return result


_switch_with_bit_test = specialize(switch.bounded, RECOVERY_INTEGER_OPS=switch.RECOVERY_INTEGER_OPS | {'bt'})


def bounded(image, start, upper, handlers=()):
    code, graph, instructions, fields = _switch_with_bit_test(image, start, upper, handlers)
    tests = [instruction for instruction in instructions if instruction.mnemonic == 'bt']
    switch.require(len(graph['tables']) == 1 and not graph['frames'] and bool(tests), 'regexpr_switch_extent')
    for instruction in tests:
        memory, index = instruction.operands
        switch.require(bytes(instruction.bytes) in BIT_TESTS
                       and memory.type == X86_OP_MEM and memory.size == 4 and not memory.mem.segment
                       and index.type == X86_OP_REG and index.reg == X86_REG_EAX and index.size == 4,
                       'regexpr_exact_memory_bit_test')
    return code, graph, instructions, fields


prove = specialize(switch.prove, PROFILE=PROFILE, bounded=bounded)
replay = specialize(switch.replay, PROFILE=PROFILE, bounded=bounded)
