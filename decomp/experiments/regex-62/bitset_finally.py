"""Complete ordinary CFG/bit-set/finally proof; old checkers stay immutable.

No tables, except handlers or unknown FS access are admitted. The unchanged
prove_body must still compare every address identity and non-address byte.
"""
from collections import deque
import struct, capstone
from capstone.x86_const import X86_OP_IMM, X86_OP_MEM, X86_OP_REG
from address_link import (LinkFailure, image_bytes, relocation_types, decode,
                          address_fields, closed_cfg, image_contains)
from graph_link import RECOVERY_INTEGER_OPS, RECOVERY_X87_OPS
PROFILE = 'd7-regex-bitset-finally62-v1'
EXTRA = frozenset({'bt', 'bts'})


def bounded(pe, start, upper, handler):
    def require(ok, label):
        if not ok: raise LinkFailure('regex62_' + label)
    require(start < upper <= start + 8192, 'MAP_bound')
    raw = image_bytes(pe, start, upper - start)
    relocs = relocation_types(pe)
    md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32); md.detail = True
    frames = []; allowed_fs = set()
    for reg, zero in [(0, b'\x33\xc0'), (2, b'\x33\xd2')]:
        sig = zero + b'\x55\x68'; offset = 0
        while True:
            off = raw.find(sig, offset)
            if off < 0: break
            offset = off + 1
            suffix = b'\x64\xff' + bytes([0x30 + reg]) + b'\x64\x89' + bytes([0x20 + reg])
            if raw[off+8:off+14] != suffix or relocs.get(start+off+4) != 3: continue
            h = struct.unpack_from('<I', raw, off+4)[0]
            require(start < h < upper-7, 'handler_bound')
            tail = list(md.disasm(raw[h-start:h-start+7], h))
            require(len(tail) == 2 and tail[0].mnemonic == 'jmp' and tail[0].size == 5 and tail[0].operands[0].type == X86_OP_IMM and tail[0].operands[0].imm == handler and tail[1].mnemonic == 'jmp' and tail[1].size == 2 and tail[1].operands[0].type == X86_OP_IMM, 'finally_thunk')
            cont = h+7
            unlink = bytes.fromhex('33c05a595964891068') + struct.pack('<I', cont)
            hits = [i for i in range(h-start) if raw.startswith(unlink, i)]
            require(len(hits) == 1, 'unique_unlink')
            un = start+hits[0]; cleanup = un+len(unlink)
            require(start+off < un < cleanup < h and raw[h-start-1:h-start] == b'\xc3' and tail[1].operands[0].imm == cleanup and relocs.get(un+9) == 3, 'cleanup_order')
            frames.append(dict(registration=start+off, unlink=un, cleanup=cleanup, handler=h, continuation=cont))
            allowed_fs.update([start+off+8, start+off+11, un+5])
    require(len(frames) <= 1, 'frame_limit')
    frames.sort(key=lambda f: f['registration'])
    for i, a in enumerate(frames):
        for b in frames[i+1:]:
            require(a['registration'] < b['registration'] < b['continuation'] <= a['unlink'] or a['continuation'] <= b['registration'], 'crossed_frames')
    pending = deque([start] + [f[k] for f in frames for k in ['handler', 'continuation']])
    seen = {}; actual_fs = set(); handlers = {f['handler'] for f in frames}
    while pending:
        at = pending.popleft()
        if at in seen: continue
        require(start <= at < upper and len(seen) < 4096, 'CFG_bound')
        q = next(md.disasm(raw[at-start:], at, count=1), None)
        require(q is not None and at+q.size <= upper, 'decode')
        require(not any(z.address < at+q.size and at < z.address+z.size for z in seen.values()), 'instruction_overlap')
        copy = (q.mnemonic, bytes(q.bytes)) in [('movsd', b'\xa5'), ('rep movsd', b'\xf3\xa5')]
        require(q.mnemonic in RECOVERY_INTEGER_OPS | RECOVERY_X87_OPS | EXTRA or copy, 'opcode')
        if any(o.type == X86_OP_MEM and o.mem.segment for o in q.operands) and not copy:
            require(at in allowed_fs, 'unregistered_segment'); actual_fs.add(at)
        seen[at] = q
        if q.group(capstone.CS_GRP_RET): continue
        jump, call = q.group(capstone.CS_GRP_JUMP), q.group(capstone.CS_GRP_CALL)
        if jump or call:
            require(len(q.operands) == 1, 'control_operand'); op = q.operands[0]
            if op.type == X86_OP_IMM:
                target = op.imm & 0xffffffff
                if start <= target < upper: pending.append(target)
                elif jump: require(q.mnemonic == 'jmp' and at in handlers and target == handler, 'external_jump')
                if q.mnemonic == 'jmp':
                    if at in handlers: pending.append(at+5)
                    continue
            else: require(call and op.size == 4 and (op.type == X86_OP_REG or op.type == X86_OP_MEM and (op.mem.base or op.mem.index)), 'indirect_jump_or_call')
        pending.append(at+q.size)
    require(actual_fs == allowed_fs and all(f[k] in seen for f in frames for k in ['registration', 'unlink', 'cleanup', 'handler', 'continuation']), 'incomplete_finally')
    instructions = [q for at, q in sorted(seen.items())]; end = max(q.address+q.size for q in instructions)
    code = raw[:end-start]
    require([q.address for q in decode(code, start)] == [q.address for q in instructions], 'unowned_bytes')
    fields = address_fields(instructions, start, pe)
    for q in instructions:
        if not (q.group(capstone.CS_GRP_CALL) or q.group(capstone.CS_GRP_JUMP)):
            relocated = any(not f.relative and f.offset == q.address-start+q.imm_offset and f.kind == 'image_immediate' for f in fields)
            require(relocated or not any(o.type == X86_OP_IMM and image_contains(pe, o.imm & 0xffffffff) for o in q.operands), 'unrelocated_image_immediate')
    closed_cfg(instructions, start, fields, [handler] if frames else [])
    return code, dict(profile=PROFILE, MAP_upper=upper, size=len(code), frames=frames, instructions=[[q.address-start, q.size] for q in instructions], fields=[vars(f) for f in fields])
