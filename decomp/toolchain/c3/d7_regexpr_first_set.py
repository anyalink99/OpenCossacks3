"""Verify Delphi's guarded switch in RegExpr's first-character-set builder."""
from capstone.x86_const import X86_OP_MEM, X86_OP_REG, X86_REG_EAX, X86_REG_ESI

import d7_switch_link as switch
from d7_regexpr_switch import specialize


PROFILE = 'd7-regexpr-first-set-switch-v1'
UPDATES = {'bts': bytes.fromhex('0fab86b4000000'), 'btr': bytes.fromhex('0fb386b4000000')}
_bounded_updates = specialize(switch.bounded, RECOVERY_INTEGER_OPS=switch.RECOVERY_INTEGER_OPS | UPDATES.keys())


def bounded(image, start, upper, handlers=()):
    code, graph, instructions, fields = _bounded_updates(image, start, upper, handlers)
    updates = [item for item in instructions if item.mnemonic in UPDATES]
    switch.require(len(graph['tables']) == 1 and not graph['frames'] and len(updates) == 9,
                   'regexpr_first_set_switch_extent')
    for instruction in updates:
        memory, index = instruction.operands
        switch.require(bytes(instruction.bytes) == UPDATES[instruction.mnemonic]
                       and memory.type == X86_OP_MEM and memory.size == 4 and not memory.mem.segment
                       and memory.mem.base == X86_REG_ESI and not memory.mem.index and memory.mem.disp == 0xB4
                       and index.type == X86_OP_REG and index.reg == X86_REG_EAX and index.size == 4,
                       'regexpr_first_set_typed_bit_update')
    return code, graph, instructions, fields


prove = specialize(switch.prove, PROFILE=PROFILE, bounded=bounded)
replay = specialize(switch.replay, PROFILE=PROFILE, bounded=bounded)
