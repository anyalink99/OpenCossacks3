"""Version 2 Delphi 7 frame-aware body bounds for exact Pascal recovery.

Identical to d7_frames_bounds (version 1, kept unchanged for the proofs that pin it) except that
the implicit es: destination of an unprefixed `movsd` / `rep movsd` record copy is not taken for a
segment reference: inside constructor and try frames version 1 refused such copies.

Version 1 notes follow.

The strict proof (address_link.prove_body / closed_cfg) and build-time replay
(address_link.replay_link) already handle Delphi finally handler entries. Only
the boundary walk in graph_link.bounded_body refused FS-segment instructions
outside one registration shape. This separate profile admits FS instructions
solely inside complete, paired Delphi 7 shapes:

* try/finally: ``xor R,R; push ebp; push HANDLER; push fs:[R]; mov fs:[R],esp``
  for R in eax/ecx/edx/ebx, any number of frames, nested or sequential. HANDLER
  is a relocated internal address whose code is exactly ``jmp FINALLY_RUNTIME;
  jmp short CLEANUP``. The unlink ``xor Z,Z; pop Q; pop ecx; pop ecx;
  mov fs:[Z],Q; push CONTINUATION`` ends exactly at CLEANUP, CONTINUATION is a
  relocated internal address (the code after the handler or a shared epilogue),
  and no second identical unlink pushes the same continuation.
* constructor frame removal: ``pop dword ptr fs:[0]`` directly after a direct
  call, in a body whose prologue tests the constructor flag (``test dl,dl``).
* calls through a relocated absolute procedure variable (``call dword ptr [abs]``),
  which return to their fallthrough; the operand remains a field to bind.

try/except (HandleAnyException/HandleOnException) remains refused: its
continuation and handler tables need their own proof. graph_link is unchanged;
installed proofs stay ordinary link proofs replayed by replay_link.
"""
import struct

import capstone
from capstone.x86_const import X86_OP_IMM, X86_OP_MEM, X86_OP_REG, X86_REG_ES

from address_link import LinkFailure, address_fields, closed_cfg, decode, image_bytes, image_contains, relocation_types
from graph_link import RECOVERY_INTEGER_OPS, RECOVERY_X87_OPS

PROFILE = 'd7-frames-bounds-v2'
REGISTERS = {0: 'eax', 1: 'ecx', 2: 'edx', 3: 'ebx'}
CTOR_POP = bytes.fromhex('648f0500000000')


def fail(reason, detail=None):
    raise LinkFailure('frames_' + reason, detail) if detail is not None else LinkFailure('frames_' + reason)


def recognize(raw, start, upper, relocations, runtimes):
    """Pure byte-level recognition. Returns frames and the admitted FS instruction addresses."""
    frames, allowed = [], {}
    for off in range(len(raw) - 13):
        if raw[off] != 0x33 or raw[off + 2:off + 4] != b'\x55\x68':
            continue
        modrm = raw[off + 1]
        reg = modrm & 7
        if modrm >> 6 != 3 or (modrm >> 3) & 7 != reg or reg not in REGISTERS:
            continue
        if raw[off + 8:off + 11] != bytes([0x64, 0xFF, 0x30 | reg]) or raw[off + 11:off + 14] != bytes([0x64, 0x89, 0x20 | reg]):
            continue
        handler = struct.unpack_from('<I', raw, off + 4)[0]
        if relocations.get(start + off + 4) != 3 or not start + off + 14 < handler < upper:
            fail('registration_target', hex(start + off))
        h = handler - start
        if h + 7 > len(raw) or raw[h] != 0xE9 or raw[h + 5] != 0xEB:
            fail('handler_shape', hex(handler))
        runtime = (handler + 5 + struct.unpack_from('<i', raw, h + 1)[0]) & 0xFFFFFFFF
        if runtime not in runtimes:
            fail('handler_runtime_not_finally', hex(handler))
        cleanup = handler + 7 + struct.unpack_from('<b', raw, h + 6)[0]
        # The unlink is the 13 bytes just before the cleanup the handler bridges back to:
        # xor Z,Z; pop Q; pop ecx; pop ecx; mov fs:[Z],Q; push CONTINUATION (relocated, internal).
        u = cleanup - start - 13
        zero = raw[u + 1] & 7 if 0 <= u < len(raw) - 13 else None
        if (zero is None or not off + 14 <= u or u + 13 > h or raw[u] != 0x33 or raw[u + 1] >> 6 != 3
                or (raw[u + 1] >> 3) & 7 != zero or zero not in REGISTERS
                or not 0x58 <= raw[u + 2] <= 0x5B or raw[u + 3:u + 5] != b'YY'
                or raw[u + 5:u + 8] != bytes([0x64, 0x89, (raw[u + 2] - 0x58) << 3 | zero]) or raw[u + 8] != 0x68):
            fail('unlink_count', hex(handler))
        continuation = struct.unpack_from('<I', raw, u + 9)[0]
        if relocations.get(start + u + 9) != 3 or not start + off + 14 < continuation < upper:
            fail('unlink_or_cleanup_target', hex(handler))
        if any(raw[v:v + 8] == raw[u:u + 8] and struct.unpack_from('<I', raw, v + 9)[0] == continuation
               for v in range(off + 14, h - 13) if v != u and raw[v + 8] == 0x68):
            fail('unlink_count', hex(handler))
        frame = dict(registration=start + off, register=REGISTERS[reg], handler=handler, runtime=runtime,
                     unlink=start + u, cleanup=cleanup, continuation=continuation)
        frames.append(frame)
        for at, role in ((start + off + 8, 'push_previous'), (start + off + 11, 'install'), (start + u + 5, 'unlink')):
            if at in allowed:
                fail('shared_fs_instruction', hex(at))
            allowed[at] = role
    return frames, allowed


def bounded(pe, address, upper, runtimes):
    """Walk the reachable CFG to the MAP/index bound, admitting FS only in recognized frames."""
    if not address < upper or upper - address > 65536:
        raise LinkFailure('compiled_map_bound_invalid')
    raw = image_bytes(pe, address, upper - address)
    relocations = relocation_types(pe)
    frames, allowed = recognize(raw, address, upper, relocations, set(runtimes))
    constructor = raw.find(b'\x84\xd2', 0, 24) >= 0
    md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
    md.detail = True
    supported = RECOVERY_INTEGER_OPS | RECOVERY_X87_OPS | {'movsd', 'rep movsd'}
    pending = [address] + [f['handler'] for f in frames] + [f['continuation'] for f in frames]
    handlers = {f['handler']: f['runtime'] for f in frames}
    visited, seen_fs = {}, set()
    while pending:
        at = pending.pop()
        if at in visited:
            continue
        if not address <= at < upper or len(visited) >= 4096:
            raise LinkFailure('compiled_cfg_exceeds_map_bound', hex(at))
        ins = next(md.disasm(raw[at - address:], at, count=1), None)
        if ins is None or ins.address + ins.size > upper:
            raise LinkFailure('compiled_cfg_decode_failed', hex(at))
        if any(lo < at + ins.size and at < lo + q.size for lo, q in visited.items()):
            raise LinkFailure('compiled_cfg_gap_or_overlapping_instructions', hex(at))
        if ins.mnemonic not in supported:
            raise LinkFailure('graph_instruction_not_supported', ins.mnemonic)
        if ins.mnemonic in ('movsd', 'rep movsd') and bytes(ins.bytes) not in (b'\xa5', b'\xf3\xa5'):
            raise LinkFailure('recovery_movsd_encoding_not_supported')
        # v2: the string copy `movsd` / `rep movsd` (bytes A5 / F3 A5, no segment prefix) names its
        # destination es:[edi] implicitly; that is the flat data segment, not an FS/GS reference.
        if any(op.type == X86_OP_MEM and op.mem.segment and
               not (op.mem.segment == X86_REG_ES and bytes(ins.bytes) in (bytes([0xA5]), bytes([0xF3, 0xA5])))
               for op in ins.operands):
            ctor_pop = (constructor and bytes(ins.bytes) == CTOR_POP)
            if at not in allowed and not ctor_pop:
                fail('unrecognized_segment_reference', hex(at))
            seen_fs.add(at)
        visited[at] = ins
        if ins.group(capstone.CS_GRP_RET):
            continue
        jump, call = ins.group(capstone.CS_GRP_JUMP), ins.group(capstone.CS_GRP_CALL)
        if jump or call:
            op = ins.operands[0] if len(ins.operands) == 1 else None
            if op is None or op.type != X86_OP_IMM:
                dynamic = (op is not None and op.size == 4 and
                           (op.type == X86_OP_REG or (op.type == X86_OP_MEM and (op.mem.base or op.mem.index))))
                # A call through a relocated absolute procedure variable also returns to its
                # fallthrough; its memory operand is an address field that the proof must bind.
                absolute = (op is not None and op.type == X86_OP_MEM and op.size == 4 and not op.mem.base
                            and not op.mem.index and not op.mem.segment
                            and relocations.get(at + ins.disp_offset) == 3)
                if not call or not (dynamic or absolute):
                    raise LinkFailure('graph_indirect_control_flow')
            else:
                target = op.imm & 0xFFFFFFFF
                if address <= target < upper:
                    pending.append(target)
                elif jump and ins.mnemonic != 'jmp':
                    raise LinkFailure('graph_conditional_edge_leaves_function')
                if ins.mnemonic == 'jmp':
                    if handlers.get(at) == target:
                        pending.append(at + ins.size)
                    continue
        pending.append(at + ins.size)
    end = max(i.address + i.size for i in visited.values())
    cursor = address
    for at, ins in sorted(visited.items()):
        if at != cursor:
            raise LinkFailure('compiled_cfg_gap_or_overlapping_instructions', hex(at))
        cursor += ins.size
    if not set(allowed) <= seen_fs:
        fail('incomplete_frame')
    for at in seen_fs - set(allowed):
        previous = [q for q in visited.values() if q.address + q.size == at]
        if (len(previous) != 1 or not previous[0].group(capstone.CS_GRP_CALL)
                or previous[0].operands[0].type != X86_OP_IMM):
            fail('constructor_pop_without_call', hex(at))
    code = raw[:end - address]
    instructions = decode(code, address)
    fields = address_fields(instructions, address, pe)
    for ins in instructions:
        if not (ins.group(capstone.CS_GRP_CALL) or ins.group(capstone.CS_GRP_JUMP)):
            relocated = any(not f.relative and f.offset == ins.address - address + ins.imm_offset
                            and f.kind == 'image_immediate' for f in fields)
            if not relocated and any(op.type == X86_OP_IMM and image_contains(pe, op.imm & 0xFFFFFFFF) for op in ins.operands):
                raise LinkFailure('graph_unrelocated_image_immediate')
    closed_cfg(instructions, address, fields, tuple(runtimes) if frames else ())
    shape = dict(profile=PROFILE, frames=[{k: v - address if isinstance(v, int) and k != 'runtime' else v
                                           for k, v in f.items()} for f in frames],
                 constructor_pops=sorted(a - address for a in seen_fs - set(allowed)), size=len(code))
    return code, fields, shape
