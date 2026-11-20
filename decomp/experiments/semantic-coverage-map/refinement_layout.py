"""Verify additional Delphi linker layout using exact instruction operands."""
from bisect import bisect_right
from collections import defaultdict
import re

import capstone
from capstone.x86 import X86_OP_IMM, X86_OP_MEM, X86_OP_REG

from bounded_signatures import literal_reference
from open_layout import literal_from_operand
from residual_layout import call_target, import_thunk
from residual_operands import VALUE_OPS


EXPORT = re.compile(r'[A-Za-z_?][A-Za-z0-9_?@$]{2,100}\Z')
MESSAGE = re.compile(rb'[\x09\x0a\x0d\x20-\x7e]{2,4096}\Z')
PCHAR_CONSUMERS = {0x4055F8: 'edx', 0x40D8E0: 'eax'}


def message_span(image, address, roots):
    gap = image.gap(address)
    if gap is None or gap[2] != 'CODE':
        return
    raw = image.read(address, min(4097, gap[1] - address))
    stop = raw.find(b'\0')
    if stop > 0 and MESSAGE.fullmatch(raw[:stop]) and not any(at in roots for at in range(address, address + stop + 1)):
        return address, address + stop + 1


def decoded_operands(image, instructions, roots, literal_pool, block_entries=None):
    if block_entries is None:
        block_entries = {
            ins.operands[0].imm for ins in instructions
            if ins.group(capstone.CS_GRP_JUMP) and ins.operands and ins.operands[0].type == X86_OP_IMM
        }
    for index, ins in enumerate(instructions):
        if literal := literal_from_operand(image, ins, literal_pool):
            _, lo, hi = literal
            if not any(at in roots for at in range(lo, hi)):
                yield lo, hi, f'Delphi literal used by instruction at {ins.address:#x}', 'delphi_string_literal'
        if ins.mnemonic == 'call' and (target := call_target(ins)) in (0x408C6C, 0x408C74, 0x4094A0):
            arguments = []
            if (target == 0x4094A0 and index and image.read(0x4094BE, 9).hex() == '52506a00e8adf7ffff'
                    and import_thunk(image, 0x408C74) == ('user32.dll', 'MessageBoxA')):
                candidate = instructions[index - 1]
                if candidate.mnemonic == 'mov' and candidate.op_str.startswith('eax, ') and candidate.address + candidate.size == ins.address:
                    arguments.append(candidate)
            elif target != 0x4094A0 and index >= 4 and import_thunk(image, target) == ('user32.dll', 'MessageBoxA'):
                pushes = instructions[index - 4:index]
                if all(p.mnemonic == 'push' and p.address + p.size == q.address
                       for p, q in zip(pushes, (*pushes[1:], ins))):
                    arguments.extend(pushes[1:3])
            for argument in arguments:
                address = image.relocations.get(argument.address + argument.imm_offset)
                if argument.imm_size == 4 and address and (span := message_span(image, address, roots)):
                    yield *span, f'Win32 MessageBoxA text from call at {ins.address:#x}', 'pchar_literal'
        if (ins.mnemonic in ('mov', 'push') and ins.imm_size == 4
                and (target := image.relocations.get(ins.address + ins.imm_offset))
                and image.gap(target) and image.gap(target)[2] == 'CODE'
                and (text := literal_reference(image, ins))):
            lo, hi, name = text
            next_ops = instructions[index + 1:index + 3]
            if ins.mnemonic == 'push' and EXPORT.fullmatch(name):
                tail = instructions[index + 1:index + 4]
                if tail and (tail[0].mnemonic, tail[0].op_str) == ('mov', 'eax, dword ptr [ebx]'):
                    tail = tail if len(tail) == 3 and tail[1].op_str == 'eax' else []
                else:
                    tail = tail[:2]
                if (len(tail) >= 2 and tail[-2].mnemonic == 'push' and call_target(tail[-1]) == 0x4082BC
                        and all(p.address + p.size == q.address for p, q in zip((ins, *tail), tail))
                        and import_thunk(image, 0x4082BC) == ('kernel32.dll', 'GetProcAddress')
                        and not any(at in roots for at in range(lo, hi))):
                    yield lo, hi, f'{name} loaded by GetProcAddress at {tail[-1].address:#x}', 'dynamic_export_name'
            if next_ops and next_ops[0].address == ins.address + ins.size and ins.mnemonic == 'mov':
                register = PCHAR_CONSUMERS.get(call_target(next_ops[0]))
                if register and ins.op_str.startswith(register + ', ') and not any(at in roots for at in range(lo, hi)):
                    yield lo, hi, f'PChar string used by instruction at {ins.address:#x}', 'pchar_literal'
            if ins.mnemonic == 'mov' and ins.op_str.startswith('ecx, '):
                cursor = ins.address + ins.size
                for following in instructions[index + 1:index + 6]:
                    if following.address != cursor:
                        break
                    if (call_target(following) == 0x47CA14
                            and not any(at in roots for at in range(lo, hi))):
                        yield lo, hi, f'TApplication.MessageBox PChar caption at {ins.address:#x}', 'pchar_literal'
                        break
                    if following.group(capstone.CS_GRP_CALL) or following.group(capstone.CS_GRP_JUMP):
                        break
                    if any(following.reg_name(reg) in ('cl', 'ch', 'cx', 'ecx') for reg in following.regs_access()[1]):
                        break
                    cursor += following.size
        if ins.mnemonic not in VALUE_OPS or ins.disp_size != 4:
            continue
        if ins.mnemonic == 'bt' and index >= 3 and len(ins.operands) == 2:
            compare, guard, mask = instructions[index - 3:index]
            op, bit = ins.operands
            if (op.type == X86_OP_MEM and not (op.mem.base or op.mem.index or op.mem.segment)
                    and bit.type == X86_OP_REG and ins.reg_name(bit.reg) == 'eax'
                    and (compare.mnemonic, compare.op_str) == ('cmp', 'al, 0x7f')
                    and guard.mnemonic == 'ja' and guard.operands[0].imm == ins.address + ins.size
                    and (mask.mnemonic, mask.op_str) == ('and', 'eax, 0xff')
                    and all(p.address + p.size == q.address for p, q in
                            zip((compare, guard, mask), (guard, mask, ins)))
                    and not any(q.address in block_entries or image.references.get(q.address)
                                for q in (guard, mask, ins))):
                lo = image.relocations.get(ins.address + ins.disp_offset)
                if lo and (row := image.row(lo)) and row[4] == 'CODE' and not any(
                        at in roots or image.span(at) or at in image.relocations for at in range(lo, lo + 16)):
                    yield lo, lo + 16, f'128-bit Delphi set tested at {ins.address:#x}', 'delphi_bitset'
                # The full bitset evidence supersedes the scalar width.
                continue
        for op in ins.operands:
            if (op.type != X86_OP_MEM or op.mem.base or op.mem.index or op.mem.segment
                    or op.access != capstone.CS_AC_READ or op.size not in (1, 2, 4, 8, 10, 16)):
                continue
            lo = image.relocations.get(ins.address + ins.disp_offset)
            gap = image.gap(lo) if lo is not None else None
            if gap and gap[2] == 'CODE' and lo + op.size <= gap[1] and not any(
                    at in roots or at in image.relocations for at in range(lo, lo + op.size)):
                yield lo, lo + op.size, f'Absolute read-only operand of {ins.mnemonic} at {ins.address:#x}', 'readonly_value'


def bounded_data_witnesses(image, roots, literal_pool):
    sites = defaultdict(set)
    for target, fields in image.references.items():
        if target not in literal_pool and not image.gap(target) and not image.gap(target + 4):
            continue
        for site in fields:
            if (piece := image.span(site)) and image.row(site)[4] == 'CODE':
                sites[piece].add(site)
    decoder = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
    for (lo, hi, _), fields in sorted(sites.items()):
        code = list(decoder.disasm_lite(image.read(lo, hi - lo), lo))
        if sum(row[1] for row in code) != hi - lo:
            continue
        starts = {va: index for index, (va, _, _, _) in enumerate(code)}
        needed = set()
        for index, (at, width, mnemonic, _) in enumerate(code):
            if mnemonic in VALUE_OPS | {'push', 'lea'} and any(at + off in fields for off in range(1, width)):
                needed.update(range(max(0, index - 3), min(index + 6, len(code))))
        if not needed:
            continue
        program = [next(image.decoder.disasm(image.read(code[index][0], code[index][1]), code[index][0], count=1))
                   for index in sorted(needed)]
        if all(ins.address in starts for ins in program):
            block_entries = {int(operand, 16) for _, _, mnemonic, operand in code
                             if mnemonic.startswith(('j', 'loop')) and operand.startswith('0x')}
            yield from decoded_operands(image, program, roots, literal_pool, block_entries)


def initialized_string_objects(image, entries, literals):
    for pointer, (lo, hi) in sorted(literals.items()):
        if any(at in entries or at in image.relocations for at in range(lo, hi)):
            continue
        cells = sorted(site for site in image.references[pointer]
                       if (row := image.row(site)) and row[4] == 'DATA' and site + 4 <= row[1])
        if cells:
            yield lo, hi, f'Delphi StrRec at {lo:#x} with relocated initialized DATA pointer at {cells[0]:#x}', 'delphi_string_literal'


def fillchar_dispatches(image, roots):
    """Prove the computed entry into the 15 word writes for lengths 1..31."""
    for va in sorted(roots):
        front = image.read(va, 7)
        if front[:6] != bytes.fromhex('83fa20 88cd 7c') or not 1 <= front[6] < 128:
            continue
        entry = va + 7 + front[6]
        raw = image.read(entry, 23)
        if raw[:3] != b'\x85\xd2\x7e' or raw[4:16] != bytes.fromhex('884c02ff 83e2fe f7da 8d1455'):
            continue
        stop = image.relocations.get(entry + 16)
        if stop != entry + 4 + raw[3] or raw[20:22] != b'\xff\xe2':
            continue
        slot = stop - 60
        if slot < entry + 22 or slot - (entry + 22) not in (0, 2):
            continue
        stores = b''.join(bytes((0x66, 0x89, 0x48, offset)) for offset in range(28, 0, -2))
        if image.read(slot, len(stores) + 5) != stores + bytes.fromhex('668908 c3 c3'):
            continue
        targets = tuple(sorted({stop - 2 * (length & ~1) for length in range(1, 32)}))
        yield entry + 20, (targets, (entry, entry + 2, entry + 4, entry + 8,
                                    entry + 11, entry + 13, entry + 20),
                           entry, va + 5, entry + 16)


def inert_alignment(image, lo, hi, roots):
    """Recognize only actual NOPs and Delphi's register-preserving fills."""
    if not 1 <= hi - lo <= 15 or any(at in roots or at in image.relocations or at in image.references
                                     for at in range(lo, hi)):
        return False
    raw = image.read(lo, hi - lo)
    if hi % 4 == 0 and hi - lo <= 3 and raw == bytes(hi - lo):
        return True
    code = list(image.decoder.disasm(raw, lo))
    if sum(ins.size for ins in code) != hi - lo:
        return False
    for ins in code:
        if ins.mnemonic == 'nop':
            continue
        if len(ins.operands) != 2 or ins.operands[0].type != X86_OP_REG:
            return False
        dst, src = ins.operands
        if ins.mnemonic == 'mov' and src.type == X86_OP_REG and dst.reg == src.reg:
            continue
        if (ins.mnemonic == 'lea' and src.type == X86_OP_MEM and src.mem.base == dst.reg
                and not src.mem.index and not src.mem.disp and not src.mem.segment):
            continue
        return False
    return True


def closed_layout(image, protected, roots):
    starts = [lo for lo, _ in protected]

    def hole(lo, hi):
        while lo < hi:
            index = bisect_right(starts, lo) - 1
            if index >= 0 and lo < protected[index][1]:
                lo = protected[index][1]
                continue
            stop = min(hi, starts[index + 1] if index + 1 < len(starts) else hi)
            if not inert_alignment(image, lo, stop, roots):
                return None
            lo = stop
        return 'verified inline data or inert compiler alignment'

    return hole
