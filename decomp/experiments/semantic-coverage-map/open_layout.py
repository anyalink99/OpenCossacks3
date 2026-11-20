"""Structural evidence for PE thunks, literals, tables, and Delphi alignment."""
from bisect import bisect_right
from collections import defaultdict
import re

import capstone
from capstone.x86 import X86_OP_MEM

from audit_unknown import incoming
from bounded_signatures import literal_reference
from residual_layout import ALIGNMENT_BYTES, call_target, import_thunk
from residual_operands import ANSI_TEXT, VALUE_OPS, bounded_jump_table

PADDING_BASIS = 'Delphi four-byte alignment between verified objects'


def import_stubs(image, roots):
    for va in sorted(roots):
        gap = image.gap(va)
        if not gap or gap[2] != 'CODE' or va + 6 > gap[1]:
            continue
        slot = image.relocations.get(va + 2)
        if slot not in image.imports or image.read(va, 2) != b'\xff\x25':
            continue
        identity = import_thunk(image, va)
        if identity != image.imports[slot]:
            continue
        dll, name = identity
        key = {'opengl32.dll': 'render_assets', 'ws2_32.dll': 'network',
               'wsock32.dll': 'network', 'wininet.dll': 'network'}.get(dll.lower(), 'rtl_vcl')
        yield va, va + 6, key, f'{dll}!{name}'


def literal_targets(image):
    """Find candidates by D7 StrRec plus exact relocated character pointer."""
    result = {}
    for target in image.references:
        if target % 4:
            continue
        row = image.row(target)
        if not row or row[4] != 'CODE' or row[3] is not None:
            continue
        try:
            if image.dword(target - 8) != 0xffffffff:
                continue
            length = image.dword(target - 4)
            if not 1 <= length <= 8192:
                continue
            payload = image.read(target, length + 1)
        except ValueError:
            continue
        a = target - 8
        b = target + length + 1
        row_index = bisect_right(image.row_starts, a) - 1
        stop = bisect_right(image.row_starts, b - 1)
        if (row_index >= 0 and all(row[3] is None and row[4] == 'CODE' for row in image.rows[row_index:stop])
                and payload[-1] == 0 and ANSI_TEXT.fullmatch(payload[:-1])):
            result[target] = (a, b)
    return result


def bounded_literals(image, certified=None):
    """Recover literal bounds from decoded instruction operands, not raw patterns."""
    targets = literal_targets(image)
    sites = defaultdict(set)
    for target in targets:
        for site in image.references[target]:
            span = image.span(site)
            if span and image.row(site)[4] == 'CODE':
                sites[span].add(site)
    decoder = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
    output = {}
    for (lo, hi, _), references in sorted(sites.items()):
        raw = image.read(lo, hi - lo)
        instructions = list(decoder.disasm_lite(raw, lo))
        if sum(i[1] for i in instructions) != hi - lo:
            continue
        for va, size, mnemonic, _ in instructions:
            if mnemonic not in ('mov', 'push', 'lea') or not any(va + j in references for j in range(1, size)):
                continue
            ins = next(image.decoder.disasm(image.read(va, size), va, count=1))
            candidate = literal_from_operand(image, ins, targets)
            if candidate:
                target, a, b = candidate
                output.setdefault((a, b), f'Delphi AnsiString literal at {target:#x}, operand at {va:#x}')
    for va, instructions in (certified or {}).items():
        for ins in instructions:
            if candidate := literal_from_operand(image, ins, targets):
                target, a, b = candidate
                output.setdefault((a, b), f'Delphi AnsiString literal at {target:#x}, operand at {ins.address:#x}')
    return [(a, b, label, 'delphi_string_literal') for (a, b), label in sorted(output.items())]


def literal_from_operand(image, ins, targets):
    if ins.mnemonic in ('mov', 'push') and ins.imm_size == 4:
        address = image.relocations.get(ins.address + ins.imm_offset)
    elif ins.mnemonic == 'lea' and ins.disp_size == 4 and len(ins.operands) == 2:
        addr = ins.operands[1]
        if addr.type != X86_OP_MEM or addr.mem.base or addr.mem.index or addr.mem.segment:
            return
        address = image.relocations.get(ins.address + ins.disp_offset)
    else:
        return
    if address in targets:
        return address, *targets[address]


def decoded_layout(image, bodies, entries, literals):
    """Extract data operands from separately bounded CFG instruction starts."""
    spans = sorted((lo, hi) for lo, (hi, _) in bodies.items())
    starts = [lo for lo, _ in spans]
    records = set()

    def external(a, b):
        pos = bisect_right(starts, b - 1) - 1
        return (pos < 0 or spans[pos][1] <= a) and not any(at in entries for at in range(a, b))

    for _, instructions in bodies.values():
        for ins in instructions:
            if literal := literal_from_operand(image, ins, literals):
                target, a, b = literal
                if external(a, b):
                    records.add((a, b, f'Delphi AnsiString at {target:#x} from verified CFG', 'delphi_string_literal'))
            if ins.mnemonic not in VALUE_OPS or ins.disp_size != 4:
                continue
            for op in ins.operands:
                if (op.type != X86_OP_MEM or op.mem.base or op.mem.index or op.mem.segment
                        or op.access != capstone.CS_AC_READ or op.size not in (1, 2, 4, 8, 10, 16)):
                    continue
                address = image.relocations.get(ins.address + ins.disp_offset)
                gap = image.gap(address) if address is not None else None
                if (gap and gap[2] == 'CODE' and address + op.size <= gap[1]
                        and external(address, address + op.size)):
                    records.add((address, address + op.size, f'Read-only value used at {ins.address:#x}',
                                 'readonly_value'))
    return records


def variant_tables(image, owners):
    chunks = defaultdict(list)
    for lo, hi, root in image.code:
        if root in owners:
            chunks[root].extend(image.instructions(lo, hi))
    for root, instructions in sorted(chunks.items()):
        entries = {ins.address for ins in instructions}
        for j, ins in enumerate(instructions):
            if ins.mnemonic != 'jmp':
                continue
            table = bounded_jump_table(image, instructions, j, entries.__contains__)
            if not table or table[0] != ins.address + ins.size:
                continue
            lo, hi, _ = table
            if any(at in entries for at in range(lo, hi)):
                continue
            yield lo, hi, f'Delphi Variants jump table at {lo:#x}', 'switch_table'


def export_names(image, idr):
    # OpenAL uses a named bridge with a GetProcAddress fallback, Vorbis uses
    # the Win32 API directly. Verify that the same producer is in the DLL loader.
    if import_thunk(image, 0x4082BC) != ('kernel32.dll', 'GetProcAddress'):
        return
    resolver = image.span(0x56E2AC)
    if not resolver or not any(call_target(ins) == 0x4082BC for ins in image.instructions(*resolver[:2])):
        return
    for lo, hi, owner in image.code:
        unit = idr.get(owner, ('',))[0]
        if unit not in ('_Unit172', '_Unit173'):
            continue
        instructions = image.instructions(lo, hi)
        for j, call in enumerate(instructions):
            target = call_target(call)
            candidate = None
            if target == 0x56E2AC and unit == '_Unit172' and j > 0:
                candidate = instructions[j - 1]
                if candidate.mnemonic != 'mov' or not candidate.op_str.startswith('eax, '):
                    continue
            elif target == 0x4082BC and j >= 2:
                for operand in instructions[max(0, j - 4):j - 1]:
                    if operand.mnemonic == 'push' and operand.imm_size == 4:
                        candidate = operand
            if candidate and (literal := literal_reference(image, candidate)):
                a, b, name = literal
                pattern = r'al(?:c)?[A-Z]\w+' if unit == '_Unit172' else r'(?:ogg_|ov_|vorbis_|vcedit_)\w+'
                if re.fullmatch(pattern, name, flags=re.ASCII):
                    yield a, b, f'{name} export resolved by call at {call.address:#x}', 'dynamic_export_name'


def linked_alignment(image, records, shapes, independent_entries, noncode):
    """Use verified neighboring objects as linker boundaries for canonical fill."""
    starts = {lo for lo, _, _, _ in records} | independent_entries
    ends = {hi for _, hi, _, _ in records}
    code = [(lo, hi) for lo, hi, _ in image.code]
    code.extend((va, row['end']) for va, row in shapes.items())
    terminal = {row['end'] for row in shapes.values() if row['end'] - 1 in row['exits']
                and image.read(row['end'] - 1, 1) == b'\xc3'}
    by_end = {hi: lo for lo, hi in code}
    boundaries = sorted(starts | ends | terminal | by_end.keys())
    decoder = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
    possible = {}
    for first, last, section in image.gaps:
        if section != 'CODE':
            continue
        i = bisect_right(boundaries, first)
        cursor = first
        while cursor < last:
            hi = min(last, boundaries[i]) if i < len(boundaries) else last
            lo, cursor = cursor, hi
            i += 1
            size = hi - lo
            if (size not in ALIGNMENT_BYTES or hi % 4 or hi not in starts
                    or any(va in independent_entries or va in image.references or va in image.relocations
                           for va in range(lo, hi))):
                continue
            if lo not in ends and lo not in terminal:
                if lo not in by_end:
                    continue
                start = by_end[lo]
                last_ins = None
                for last_ins in decoder.disasm_lite(image.read(start, lo - start), start):
                    pass
                if not last_ins or last_ins[0] + last_ins[1] != lo or last_ins[2] not in ('ret', 'jmp'):
                    continue
            fill = image.read(lo, size)
            if fill in (ALIGNMENT_BYTES[size], bytes(size)):
                possible[lo] = dict(end=hi)
    conflicts, _ = incoming(image.pe, possible, image.relocations, code, noncode, include_start=True)
    for lo, row in sorted(possible.items()):
        if not conflicts.get(lo):
            yield lo, row['end'], PADDING_BASIS, 'alignment_padding'
