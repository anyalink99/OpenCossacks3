"""Read-only verification of alignment, import names, and unit startup tables."""
from bisect import bisect_right
from collections import defaultdict
import re

import capstone
from capstone.x86 import X86_OP_IMM, X86_OP_MEM, X86_OP_REG, X86_REG_EAX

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


def alignment(image, entries, records=()):
    terminal = {}
    fill = []
    record_starts = {start for start, _, _, _ in records}
    record_ends = {end for _, end, _, _ in records}
    if records:
        # The physical inventory groups intervening bytes in one gap. Split
        # it at independently bounded records before checking the filler.
        boundaries = sorted(record_starts | record_ends)
        gaps = []
        for lo, hi, section in image.gaps:
            j = bisect_right(boundaries, lo)
            while j < len(boundaries) and boundaries[j] < hi:
                gaps.append((lo, boundaries[j], section))
                lo = boundaries[j]
                j += 1
            gaps.append((lo, hi, section))
    else:
        gaps = image.gaps
    decoder = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
    for lo, hi, section in gaps:
        n = hi - lo
        if section != 'CODE' or n not in ALIGNMENT_BYTES or hi % 4 or n != -lo % 4:
            continue
        data = image.read(lo, n)
        if data != ALIGNMENT_BYTES[n] and data != bytes(n):
            continue
        if any(x in entries or x in image.references or x in image.relocations for x in range(lo, hi)):
            continue
        previous, following = image.span(lo - 1), image.span(hi)
        starts_body = following and following[0] == hi and following[2] == hi
        if not starts_body and hi not in record_starts:
            continue
        if lo in record_ends:
            fill.append((lo, hi))
            continue
        if not previous or previous[1] != lo:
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
            label = 'Four-byte record alignment' if lo in record_ends or hi in record_starts else 'Four-byte function alignment'
            yield (lo, hi, label, 'alignment_padding')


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


def unit_startup_entries(image, idr):
    for start, end, _, _ in unit_startup_table(image, idr):
        for index, at in enumerate(range(start + 8, end, 8)):
            for j, role in enumerate(('initialization', 'finalization')):
                slot = at + 4 * j
                if slot in image.relocations:
                    yield image.relocations[slot], f'Delphi startup table: unit {index} {role} at {slot:#x}'


def steam_loader_owners(image):
    """Match the loader and teardown to the same 499 Steam export slots."""
    resolver, loader, cleanup = 0x6ED1E0, 0x6ED1F0, 0x6F3370
    bodies = [image.span(address) for address in (resolver, loader, cleanup)]
    if any(not span or span[0] != address or span[2] != address
           for span, address in zip(bodies, (resolver, loader, cleanup))):
        return []
    resolve, load, clear = (image.instructions(*span[:2]) for span in bodies)
    imports = (('GetProcAddress', 0x4082BC), ('LoadLibraryA', 0x40836C), ('FreeLibrary', 0x4081EC))
    for instructions, (name, thunk) in zip((resolve, load, clear), imports):
        if (import_thunk(image, thunk) != ('kernel32.dll', name)
                or sum(call_target(ins) == thunk for ins in instructions) != 1):
            return []
    handle = 0x8FA4F0
    for instructions, address, operands in (
            (resolve, 0x6ED1E1, 'eax, dword ptr [0x8fa4f0]'),
            (load, 0x6ED250, 'dword ptr [0x8fa4f0], eax'),
            (clear, 0x6F338A, 'eax, dword ptr [0x8fa4f0]')):
        if not any(ins.address == address and ins.mnemonic == 'mov' and ins.op_str == operands
                   and image.relocations.get(address + ins.disp_offset) == handle for ins in instructions):
            return []

    def stored_cell(ins):
        if ins.mnemonic != 'mov' or len(ins.operands) != 2:
            return None
        dst, src = ins.operands
        if (dst.type == X86_OP_MEM and dst.size == 4 and not (dst.mem.base or dst.mem.index or dst.mem.segment)
                and src.type == X86_OP_REG and src.reg == X86_REG_EAX):
            return image.relocations.get(ins.address + ins.disp_offset)

    if (sum(call_target(ins) == cleanup for ins in load) != 2
            or image.read(0x6EF008, 14) != b'steamwrap.dll\0'
            or not any(immediate(ins, ins.address + ins.imm_offset, 0x6EF008, 'edx')
                       and image.relocations.get(ins.address + ins.imm_offset) == 0x6EF008 for ins in load)):
        return []
    slots = []
    for j, ins in enumerate(load[1:-1], 1):
        if call_target(ins) != resolver:
            continue
        operand = load[j - 1]
        site = operand.address + operand.imm_offset
        address = image.relocations.get(site)
        cell = stored_cell(load[j + 1])
        if not cell or not address or not 0x6EF016 <= address < cleanup or not immediate(operand, site, address, 'eax'):
            return []
        raw = image.read(address, min(161, cleanup - address))
        stop = raw.find(b'\0')
        if stop < 0 or not SYMBOL.fullmatch(raw[:stop]):
            return []
        slots.append(cell)
    cleared = [cell for j, ins in enumerate(clear[1:], 1) if (cell := stored_cell(ins))
               and clear[j - 1].mnemonic == 'xor' and clear[j - 1].op_str == 'eax, eax']
    if slots != list(range(0x904954, 0x905120, 4)) or cleared != [handle] + slots:
        return []
    return [(resolver, 'network', 'steamwrap.dll GetProcAddress helper'),
            (loader, 'network', 'steamwrap.dll loader for 499 exports'),
            (cleanup, 'network', 'steamwrap.dll teardown clears the same 499 export slots')]


def winsock_records(image):
    """Independent pointer-table bounds for the lazy Winsock export loader."""
    resolver = image.span(0x5AEAD8)
    if not resolver or resolver[0] != 0x5AEAD8:
        return [], []
    instructions = {ins.address: ins for ins in image.instructions(*resolver[:2])}
    checks = [(0x5AEAF6, 'lea', 'eax, [eax + eax*2]'), (0x5AEAF9, 'lea', 'ebx, [eax*4 + 0x8f730c]'),
              (0x5AEB4A, 'mov', 'eax, dword ptr [ebx + 8]'), (0x5AEB4D, 'push', 'eax'),
              (0x5AEB54, 'call', '0x4082bc'), (0x5AEB5B, 'mov', 'eax, dword ptr [ebx + 4]')]
    if (any(at not in instructions or (instructions[at].mnemonic, instructions[at].op_str) != (mn, op)
            for at, mn, op in checks)
            or import_thunk(image, 0x4082BC) != ('kernel32.dll', 'GetProcAddress')):
        return [], []
    bodies, names = [], []
    bss = next(s for s in image.pe.sections if s.Name.rstrip(b'\0') == b'BSS')
    bss_at = image.base + bss.VirtualAddress
    for n in range(112):
        record = 0x8F730C + n * 12
        thunk, cell, address = (image.relocations.get(record + i) for i in (0, 4, 8))
        if (thunk != 0x5ADD48 + n * 16 or not cell or cell % 4
                or not bss_at <= cell < bss_at + bss.Misc_VirtualSize or not address):
            return [], []
        block = image.read(thunk, 16)
        gap = image.gap(address)
        if (block[0] != 0xB8 or int.from_bytes(block[1:5], 'little') != n or block[5] != 0xE8
                or thunk + 10 + int.from_bytes(block[6:10], 'little', signed=True) != resolver[0]
                or block[10:] != b'\xff\xe0\xc3\x8d\x40\x00' or not gap):
            return [], []
        payload = image.read(address, min(161, gap[1] - address))
        stop = payload.find(b'\0')
        if stop <= 0 or not SYMBOL.fullmatch(payload[:stop].rstrip(b' ')):
            return [], []
        name = payload[:stop].decode()
        names.append((address, address + stop + 1, 'Winsock DLL export: ' + name,
                      'dynamic_export_name'))
        bodies.append((thunk, thunk + 12, name, record))
    table_end = 0x8F730C + len(bodies) * 12
    if image.read(table_end, 12) != bytes(12) or any(
            table_end + at in image.relocations for at in (0, 4, 8)):
        return [], []
    return bodies, names
