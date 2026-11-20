"""Scoped ABI bounds for three SynEdit routines with D7 finally envelopes.

These checks discover complete extents and validate FS ownership before the
unchanged address linker proves and replays every byte.
"""
import struct

import capstone
from capstone.x86_const import X86_OP_IMM, X86_OP_MEM, X86_OP_REG, X86_REG_FS

from address_link import (LinkFailure, address_fields, closed_cfg, decode, image_bytes,
                          image_contains, relocation_types)
from graph_link import RECOVERY_INTEGER_OPS, RECOVERY_X87_OPS

PROFILE = 'synedit-d7-finally-envelopes-v1'


def require(condition, reason):
    if not condition:
        raise LinkFailure('synedit_finally_' + reason)


def positions(data, pattern):
    return [at for at in range(len(data) - len(pattern) + 1) if data.startswith(pattern, at)]


def direct_target(instruction):
    require(len(instruction.operands) == 1 and instruction.operands[0].type == X86_OP_IMM,
            'direct_operand')
    return instruction.operands[0].imm & 0xffffffff


def bounded(pe, start, upper, runtime, frame_count, constructor_helpers=()):
    require(0 < upper - start <= 8192, 'owner_bound')
    raw = image_bytes(pe, start, upper - start)
    require(raw[:3] == bytes.fromhex('558bec'), 'ebp_frame')
    decoder = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
    decoder.detail = True
    relocations = relocation_types(pe)
    frames, fs_sites = [], set()
    for register in (0, 1, 2):
        signature = bytes([0x33, 0xc0 + 9 * register, 0x55, 0x68])
        for offset in positions(raw, signature):
            suffix = bytes([0x64, 0xff, 0x30 + register, 0x64, 0x89, 0x20 + register])
            if raw[offset+8:offset+14] != suffix:
                continue
            registration = start + offset
            require(relocations.get(registration+4) == 3, 'handler_relocation')
            handler, = struct.unpack_from('<I', raw, offset+4)
            continuation = handler + 7
            require(registration+14 < handler < continuation < upper, 'handler_extent')
            thunk = decode(raw[handler-start:continuation-start], handler)
            require([(q.mnemonic, q.size) for q in thunk] == [('jmp', 5), ('jmp', 2)]
                    and direct_target(thunk[0]) == runtime, 'handler_runtime')
            unlink = bytes.fromhex('33c05a595964891068') + struct.pack('<I', continuation)
            unlink_offsets = positions(raw[:handler-start], unlink)
            require(len(unlink_offsets) == 1, 'one_unlink')
            unlink_at = start + unlink_offsets[0]
            cleanup = unlink_at + len(unlink)
            require(registration+14 <= unlink_at < cleanup < handler
                    and relocations.get(unlink_at+9) == 3, 'unlink_binding')
            require(direct_target(thunk[1]) == cleanup and raw[handler-start-1] == 0xc3, 'cleanup_binding')
            fs_sites.update((registration+8, registration+11, unlink_at+5))
            frames.append(dict(register=register, registration=registration, unlink=unlink_at,
                               cleanup=cleanup, handler=handler, continuation=continuation))
    frames.sort(key=lambda row: row['registration'])
    require(len(frames) == frame_count, 'frame_count')
    outer, *nested = frames
    require(all(outer['registration'] < row['registration'] < row['continuation'] <= outer['unlink']
                for row in nested), 'nested_extent')
    continuation = outer['continuation']
    epilogue = []
    for ins in decoder.disasm(raw[continuation-start:], continuation):
        epilogue.append(ins)
        if ins.mnemonic == 'ret':
            break
        require(ins.mnemonic in ('mov', 'movzx', 'pop', 'leave', 'test', 'cmp', 'je', 'call', 'add'),
                'epilogue_instruction')
    require(epilogue and epilogue[-1].mnemonic == 'ret', 'bounded_return')
    end = epilogue[-1].address + epilogue[-1].size
    code = raw[:end-start]
    instructions = decode(code, start)
    by_va = {ins.address: ins for ins in instructions}
    if constructor_helpers:
        # The TSynPasSyn constructor zeros twelve managed slots in a loop,
        # then uses the standard D7 conditional class allocation and FS unlink.
        prologue = bytes.fromhex('558bec51b9060000006a006a004975f9874dfc535684d2740883c4f0')
        require(code.startswith(prologue) and code[len(prologue)] == 0xe8, 'class_prologue')
        create_site = start + len(prologue)
        create, after = constructor_helpers
        require(direct_target(by_va[create_site]) == create, 'class_create_runtime')
        tail = raw[continuation-start:end-start]
        require(tail[:9] == bytes.fromhex('8bc3807dff00740fe8') and
                tail[13:] == bytes.fromhex('648f050000000083c40c8bc35e5b8be55dc3'),
                'class_restore')
        require(direct_target(by_va[continuation+8]) == after, 'class_after_runtime')
        fs_sites.add(continuation+13)
    else:
        require(all(i.mnemonic in ('mov', 'movzx', 'pop', 'leave', 'ret') for i in epilogue),
                'ordinary_restore')
    require(all(frame[key] in by_va for frame in frames
                for key in ('registration', 'unlink', 'cleanup', 'handler', 'continuation')), 'frame_boundaries')
    observed_fs = set()
    handler_sites = {row['handler'] for row in frames}
    fields = address_fields(instructions, start, pe)
    for ins in instructions:
        string_copy = bytes(ins.bytes) in (b'\xa5', b'\xf3\xa5')
        require(ins.mnemonic in RECOVERY_INTEGER_OPS | RECOVERY_X87_OPS or string_copy,
                'unsupported_instruction_' + ins.mnemonic)
        for op in ins.operands:
            if op.type == X86_OP_MEM and op.mem.segment and not string_copy:
                require(op.mem.segment == X86_REG_FS, 'non_fs_segment')
                observed_fs.add(ins.address)
        jump, call = ins.group(capstone.CS_GRP_JUMP), ins.group(capstone.CS_GRP_CALL)
        if jump:
            target = direct_target(ins)
            require(start <= target < end or ins.address in handler_sites and target == runtime,
                    'external_jump')
        elif call and ins.operands[0].type != X86_OP_IMM:
            op = ins.operands[0]
            require(op.size == 4 and (op.type == X86_OP_REG or
                    op.type == X86_OP_MEM and (op.mem.base or op.mem.index)), 'indirect_call')
        elif not call:
            immediate = any(op.type == X86_OP_IMM and image_contains(pe, op.imm & 0xffffffff)
                            for op in ins.operands)
            require(not immediate or any(f.kind == 'image_immediate' and
                    f.offset == ins.address-start+ins.imm_offset for f in fields),
                    'image_immediate_without_relocation')
    require(fs_sites == observed_fs, 'fs_ownership')
    closed_cfg(instructions, start, fields, (runtime,))
    return code, dict(profile=PROFILE, upper_bound=upper, frames=frames, fs_sites=sorted(fs_sites),
                      instructions=[[i.address-start, i.size] for i in instructions])
