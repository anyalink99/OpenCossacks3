"""Read-only verification of alignment, import names, and unit startup tables."""
from bisect import bisect_right
from collections import defaultdict
import re

import capstone
from capstone.x86 import X86_OP_IMM, X86_OP_MEM

from verify_terrain_borders import RELATIVE_BRANCH


ALIGNMENT_BYTES = {1: bytes.fromhex('90'), 2: bytes.fromhex('8bc0'), 3: bytes.fromhex('8d4000')}
SYMBOL = re.compile(rb'[A-Za-z_?][A-Za-z0-9_?@$.-]{1,160}\Z')


def direct_targets(image, candidate_spans):
    """Find possible incoming direct-relative edges. Keeping false hits is safe here."""
    starts = [row[0] for row in candidate_spans]
    hits = set()
    for section in image.pe.sections:
        if not section.Characteristics & 0x20000000:
            continue
        raw = section.get_data()
        base = image.base + section.VirtualAddress
        for match in RELATIVE_BRANCH.finditer(raw):
            at = match.start()
            opcode = raw[at]
            head, width = (2, 4) if opcode == 0x0F else (1, 4 if opcode in (0xE8, 0xE9) else 1)
            end = at + head + width
            if end > len(raw):
                continue
            target = base + end + int.from_bytes(raw[at + head:end], 'little', signed=True)
            index = bisect_right(starts, target) - 1
            if index >= 0 and target < candidate_spans[index][1]:
                hits.add(starts[index])
    return hits


def alignment(image, entries):
    terminal = {}
    fill = []
    decoder = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
    for lo, hi, section in image.gaps:
        n = hi - lo
        if section != 'CODE' or n not in ALIGNMENT_BYTES or hi % 4 or n != -lo % 4:
            continue
        data = image.read(lo, n)
        if data != ALIGNMENT_BYTES[n] and data != bytes(n):
            continue
        if any(x in entries or x in image.references or x in image.relocations for x in range(lo, hi)):
            continue
        previous, following = image.span(lo - 1), image.span(hi)
        if not previous or previous[1] != lo or not following or following[0] != hi or following[2] != hi:
            continue
        start, end, _ = previous
        if (start, end) not in terminal:
            last = None
            for ins in decoder.disasm_lite(image.read(start, end - start), start):
                last = ins
            terminal[(start, end)] = last and last[0] + last[1] == end and last[2] in ('ret', 'jmp')
        if terminal[(start, end)]:
            fill.append((lo, hi))
    hits = direct_targets(image, fill)
    for lo, hi in fill:
        if lo not in hits:
            yield (lo, hi, 'Four-byte function alignment', 'alignment_padding')


def import_thunk(image, address):
    ins = next(image.decoder.disasm(image.read(address, 6), address, count=1), None)
    if ins and ins.mnemonic == 'jmp' and len(ins.operands) == 1:
        op = ins.operands[0]
        if op.type == X86_OP_MEM and not op.mem.base and not op.mem.index:
            return image.imports.get(op.mem.disp & 0xffffffff)


def immediate(ins, address, value, register):
    return (ins.mnemonic == 'mov' and len(ins.operands) == 2 and ins.op_str.startswith(register + ', ')
            and ins.operands[1].type == X86_OP_IMM and ins.operands[1].imm == value
            and ins.address + ins.imm_offset == address)


def call_target(ins):
    if ins.mnemonic == 'call' and len(ins.operands) == 1 and ins.operands[0].type == X86_OP_IMM:
        return ins.operands[0].imm


def dynamic_names(image):
    # Both helpers reach the same PE import. Inspect exact program boundaries
    # and require the name address to occur in the argument-setting instruction.
    if import_thunk(image, 0x4082BC) != ('kernel32.dll', 'GetProcAddress'):
        return
    for start, end, resolver, register, label, distance in (
            (0x6EF016, 0x6F3370, 0x6ED1E0, 'eax', 'Steam DLL export', 1),
            (0x56BE5D, 0x56D680, 0x56AE1C, 'edx', 'FMOD DLL export', 2)):
        helper = image.span(resolver)
        if not helper or helper[0] != resolver or not any(
                call_target(ins) == 0x4082BC for ins in image.instructions(resolver, helper[1])):
            continue
        grouped = defaultdict(dict)
        for site, target in image.relocations.items():
            if start <= target < end and image.gap(target):
                body = image.span(site)
                if body:
                    grouped[body][site] = target
        for (a, b, _), relocations in grouped.items():
            instructions = image.instructions(a, b)
            for index, ins in enumerate(instructions[:-distance]):
                site = ins.address + ins.imm_offset
                target = relocations.get(site)
                if (not target or call_target(instructions[index + distance]) != resolver
                        or not immediate(ins, site, target, register)):
                    continue
                payload = image.read(target, min(161, end - target))
                length = payload.find(b'\0')
                if length > 0 and SYMBOL.fullmatch(payload[:length]):
                    yield (target, target + length + 1, label + ': ' + payload[:length].decode(),
                           'dynamic_export_name')


def unit_startup_table(image, idr):
    # System.TPackageInfoTable / TUnitEntry plus relocated pointers to
    # initialization and finalization functions of the named Delphi units.
    start = 0x8F0B48
    entries = image.dword(start)
    table = image.relocations.get(start + 4)
    if table != start + 8 or not 2 <= entries <= 1024:
        return
    witnessed = set()
    for i in range(entries):
        cursor = table + 8 * i
        pair = [image.dword(cursor), image.dword(cursor + 4)]
        for j, target in enumerate(pair):
            if not target:
                continue
            row = image.row(target)
            if image.relocations.get(cursor + j * 4) != target or not row or row[4] != 'CODE':
                return
            label = idr.get(target, ())
            if label and label[-1].lower() == ('initialization', 'finalization')[j]:
                witnessed.add(label[0])
    if len(witnessed) >= 50:
        yield (start, table + entries * 8, f'Delphi unit startup table ({entries} entries)',
               'delphi_unit_table')
