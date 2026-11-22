"""Bound RegExpr.Error's non-returning Delphi raise and emitted finally cleanup."""
from collections import deque

import capstone
from capstone.x86_const import X86_OP_IMM, X86_OP_MEM, X86_REG_EDI, X86_REG_FS

from address_link import address_fields, decode, image_bytes, image_contains, relocation_types
from d7_except_emitted_tails import require
import d7_except_link_v4 as link
from d7_regexpr_switch import specialize
from d7_switch_link import frame_entries
from graph_link import RECOVERY_INTEGER_OPS


PROFILE = 'd7-regexpr-raise-finally-v1'
SIZE = 215
RAISE, UNLINK, CLEANUP, HANDLER, RESUME = 0xA9, 0xAE, 0xBB, 0xC9, 0xD0
REGISTRATION = 0x10
REGISTER_PREFIX = bytes.fromhex('558bec33c9515151515356578bf28bd8')
EPILOGUE = bytes.fromhex('5f5e5b8be55dc3')


def direct(instruction):
    operand, = instruction.operands
    require(operand.type == X86_OP_IMM, 'regexpr_direct_transfer')
    return operand.imm


def active_body(start, rows, raise_at):
    pending = deque([0])
    seen = set()
    edges = []

    def edge(source, target, role):
        require(0 <= target < UNLINK and target in rows, 'regexpr_active_branch')
        edges.append([source, target, role])
        pending.append(target)

    while pending:
        offset = pending.popleft()
        if offset in seen:
            continue
        seen.add(offset)
        instruction = rows[offset]
        require(not instruction.group(capstone.CS_GRP_RET), 'regexpr_unexpected_active_return')
        if instruction.group(capstone.CS_GRP_JUMP):
            target = direct(instruction)
            if offset == RAISE:
                require(instruction.mnemonic == 'jmp' and instruction.size == 5 and target == raise_at,
                        'regexpr_nonreturning_raise_transfer')
                edges.append([offset, HANDLER, 'raise_through_registered_finally'])
                continue
            edge(offset, target - start, 'branch')
            if instruction.mnemonic == 'jmp':
                continue
        if instruction.group(capstone.CS_GRP_CALL):
            operand, = instruction.operands
            if operand.type == X86_OP_IMM:
                require(not start <= operand.imm < start + SIZE, 'regexpr_unexpected_local_call')
            else:
                require(offset in (0x35, 0x80) and operand.type == X86_OP_MEM and operand.size == 4
                        and operand.mem.base == X86_REG_EDI and not operand.mem.index
                        and not operand.mem.segment and operand.mem.disp == 4, 'regexpr_error_message_dispatch')
            edges.append([offset, HANDLER, 'registered_exception'])
        edge(offset, offset + instruction.size, 'fallthrough')
    require(seen == {offset for offset in rows if offset < UNLINK} and RAISE in seen,
            'regexpr_complete_active_body')
    return edges


def bounded(image, start, upper, runtimes):
    require(start + SIZE <= upper <= start + 256 and set(runtimes) == {'raise', 'finally', 'clear_strings'},
            'regexpr_raise_map_bound')
    raw = image_bytes(image, start, SIZE)
    require(raw[:REGISTRATION] == REGISTER_PREFIX and raw[RESUME:] == EPILOGUE, 'regexpr_error_register_frame')
    instructions = decode(raw, start)
    require(all(instruction.mnemonic in RECOVERY_INTEGER_OPS for instruction in instructions),
            'regexpr_raise_instruction_set')
    rows = {instruction.address - start: instruction for instruction in instructions}
    relocations = relocation_types(image)
    frames = frame_entries(raw, start, start + SIZE, relocations, runtimes['finally'])
    expected = dict(registration=REGISTRATION, handler=HANDLER, cleanup=CLEANUP,
                    continuation=RESUME, normal_resume=RESUME, unlink=UNLINK)
    require(frames == [expected], 'regexpr_exact_raise_finally_frame')
    require(raw[CLEANUP:0xC3] == bytes.fromhex('8d45f0ba04000000') and raw[0xC8] == 0xC3
            and rows[0xC3].mnemonic == 'call' and direct(rows[0xC3]) == runtimes['clear_strings'],
            'regexpr_managed_local_cleanup')
    fs_fields = [offset for offset, instruction in rows.items()
                 if any(operand.type == X86_OP_MEM and operand.mem.segment == X86_REG_FS
                        for operand in instruction.operands)]
    require(fs_fields == [0x18, 0x1B, 0xB3] and not any(
        operand.type == X86_OP_MEM and operand.mem.segment not in (0, X86_REG_FS)
        for instruction in instructions for operand in instruction.operands), 'regexpr_scoped_fs_use')
    edges = active_body(start, rows, runtimes['raise'])
    edges.extend([[HANDLER, 0xCE, 'runtime_finally_bridge'], [0xCE, CLEANUP, 'exception_cleanup'],
                  [UNLINK, CLEANUP, 'compiler_emitted_normal_unlink'],
                  [0xC8, RESUME, 'compiler_emitted_normal_resume']])
    fields = address_fields(instructions, start, image)
    absolute = {field.offset for field in fields if not field.relative and field.kind == 'image_immediate'}
    require(all(instruction.address - start + instruction.imm_offset in absolute
                for instruction in instructions
                if not (instruction.group(capstone.CS_GRP_CALL) or instruction.group(capstone.CS_GRP_JUMP))
                and any(operand.type == X86_OP_IMM and image_contains(image, operand.imm & 0xffffffff)
                        for operand in instruction.operands)), 'regexpr_unrelocated_image_immediate')
    layout = dict(size=len(raw), frames=frames, branch_tables=[], edges=sorted(edges),
                  instructions=[[offset, item.size] for offset, item in rows.items()],
                  detached=[[UNLINK, CLEANUP], [RESUME, SIZE]])
    return raw, layout, instructions, fields


prove = specialize(link.prove, PROFILE=PROFILE, bounded=bounded)
replay = specialize(link.replay, PROFILE=PROFILE, bounded=bounded)
