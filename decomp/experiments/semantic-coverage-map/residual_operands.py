"""Identify native data by consumers with independently bounded instructions."""
from bisect import bisect_left, bisect_right
from collections import defaultdict
import re

import capstone
from capstone.x86 import (
    X86_OP_IMM, X86_OP_MEM, X86_OP_REG, X86_REG_AL, X86_REG_BL, X86_REG_CL, X86_REG_DL,
    X86_REG_EAX, X86_REG_EBX, X86_REG_ECX, X86_REG_EDX,
)

from residual_layout import SYMBOL, call_target, import_thunk


VALUE_OPS = {
    'adc', 'add', 'and', 'bt', 'cmp', 'cmpxchg', 'imul', 'mov', 'movsx', 'movsxd', 'movzx',
    'or', 'sbb', 'sub', 'test', 'xor', 'fadd', 'fcom', 'fcomp', 'fdiv', 'fdivr', 'fiadd',
    'ficom', 'fidiv', 'fild', 'fimul', 'fisub', 'fld', 'fmul', 'fsub', 'fsubr',
    'addsd', 'addss', 'comisd', 'comiss', 'divsd', 'divss', 'movapd', 'movaps', 'movd',
    'movdqa', 'movdqu', 'movq', 'movsd', 'movss', 'movupd', 'movups', 'mulsd', 'mulss',
    'subsd', 'subss', 'ucomisd', 'ucomiss',
}
ASCII_PREFIX = re.compile(rb'[ -~]{2,240}\Z')
ANSI_TEXT = re.compile(rb'[\x09\x0a\x0d\x20-\x7e\x80-\xff]+\Z')
STRING_ARGUMENT = {
    'LoadLibraryA': 1, 'LoadLibraryExA': 1, 'GetModuleHandleA': 1,
    'OutputDebugStringA': 1, 'RegisterClipboardFormatA': 1, 'GetFileAttributesA': 1,
    'DeleteFileA': 1, 'SetCurrentDirectoryA': 1, 'CreateFileA': 1, 'GetProcAddress': 2,
    'FindFirstFileA': 1, 'SetEnvironmentVariableA': 1, 'WinExec': 1, 'MessageBoxA': 2,
}


def import_used(image, ins):
    if len(ins.operands) != 1 or ins.operands[0].type != X86_OP_MEM:
        return None
    operand = ins.operands[0].mem
    if operand.base or operand.index or operand.segment:
        return None
    return image.imports.get(operand.disp & 0xffffffff)


def get_thunks(image):
    result = {}
    for a, b, root in image.code:
        if b - a != 6 or a != root:
            continue
        ins = next(image.decoder.disasm(image.read(a, 6), a, count=1), None)
        if ins and ins.mnemonic == 'jmp' and (entry := import_used(image, ins)):
            result[a] = entry
    return result


def in_gap(image, address, width, protected):
    gap = image.gap(address)
    return (gap and gap[2] == 'CODE' and address + width <= gap[1]
            and bisect_left(protected, address) == bisect_left(protected, address + width))


def bounded_jump_table(image, instructions, j, allowed):
    """Recognize a directly dominating unsigned range check and dword dispatch."""
    if j < 2:
        return
    switch = instructions[j]
    compare, guard = instructions[j - 2:j]
    if (len(switch.operands) != 1 or switch.operands[0].type != X86_OP_MEM
            or compare.mnemonic != 'cmp' or len(compare.operands) != 2
            or compare.operands[0].type != X86_OP_REG or compare.operands[1].type != X86_OP_IMM
            or guard.mnemonic not in ('ja', 'jae') or len(guard.operands) != 1
            or guard.operands[0].type != X86_OP_IMM):
        return
    operand = switch.operands[0]
    mem = operand.mem
    address = mem.disp & 0xffffffff
    count = compare.operands[1].imm + (guard.mnemonic == 'ja')
    if (mem.segment or mem.base or mem.scale != 4 or operand.size != 4
            or mem.index != compare.operands[0].reg or not 2 <= count <= 1024
            or image.relocations.get(switch.address + switch.disp_offset) != address
            or not allowed(guard.operands[0].imm) or image.row(address) is None):
        return
    end = address + count * 4
    try:
        targets = [image.relocations.get(at) for at in range(address, end, 4)]
        if not all(target is not None and allowed(target) for target in targets):
            return
        if len(image.read(address, end - address)) != end - address:
            return
    except ValueError:
        return
    return address, end, targets


def compressed_jump_table(image, compare, guard, lookup, dispatch, allowed, *, generalized=False):
    """D7 case selector with a guarded byte map and relocated jump entries."""
    if (compare.mnemonic != 'cmp' or len(compare.operands) != 2
            or compare.operands[0].type != X86_OP_REG
            or compare.operands[1].type != X86_OP_IMM or guard.mnemonic != 'ja'
            or len(guard.operands) != 1 or guard.operands[0].type != X86_OP_IMM
            or not allowed(guard.operands[0].imm)
            or lookup.mnemonic != 'mov' or len(lookup.operands) != 2
            or lookup.operands[0].type != X86_OP_REG
            or lookup.operands[1].type != X86_OP_MEM
            or len(dispatch.operands) != 1 or dispatch.operands[0].type != X86_OP_MEM):
        return
    reg = compare.operands[0].reg
    low = {X86_REG_EAX: X86_REG_AL}
    if generalized:
        low.update({X86_REG_EBX: X86_REG_BL, X86_REG_ECX: X86_REG_CL, X86_REG_EDX: X86_REG_DL})
    if lookup.operands[0].reg != low.get(reg):
        return
    source, target = lookup.operands[1].mem, dispatch.operands[0].mem
    count = compare.operands[1].imm + 1
    lo = image.relocations.get(lookup.address + lookup.disp_offset)
    slots = image.relocations.get(dispatch.address + dispatch.disp_offset)
    if (source.base != reg or source.index or source.segment or target.base or target.segment
            or target.index != reg or target.scale != 4 or not 2 <= count <= 256
            or lo != dispatch.address + dispatch.size or slots != lo + count):
        return
    indices = set(image.read(lo, count))
    if len(indices) < 2 or indices != set(range(max(indices) + 1)):
        return
    fields = list(range(slots, slots + 4 * len(indices), 4))
    destinations = [image.relocations.get(at) for at in fields]
    if any(target is None or not allowed(target) for target in destinations):
        return
    return lo, fields[-1] + 4, destinations, [lookup.address + lookup.disp_offset,
                                            dispatch.address + dispatch.disp_offset, *fields]


def dynamic_call_slots(image, start, raw):
    """Recognize a native GetProcAddress result saved to an absolute slot."""
    resolver = 0x4082BC
    if import_thunk(image, resolver) != ('kernel32.dll', 'GetProcAddress'):
        return {}
    found = {}
    for match in re.finditer(rb'\x68....[\x50-\x57]\xe8....\xa3....', raw, re.DOTALL):
        at = match.start()
        producer = start + at + 6
        store = producer + 5
        if store + int.from_bytes(raw[at + 7:at + 11], 'little', signed=True) != resolver:
            continue
        address = image.relocations.get(start + at + 1)
        cell = image.relocations.get(store + 1)
        if address is None or cell is None:
            continue
        try:
            name = image.read(address, 112).split(b'\0', 1)
        except ValueError:
            continue
        if len(name) == 2 and SYMBOL.fullmatch(name[0]):
            found[cell] = (producer, store)
    return found


def delphi_string_literal(image, ins, allowed):
    if ins.mnemonic not in ('mov', 'push') or ins.imm_size != 4:
        return
    address = image.relocations.get(ins.address + ins.imm_offset)
    if not address or address % 4 or not allowed(address - 8, 9):
        return
    # System.StrRec is two dwords immediately before the character pointer.
    # A negative static refcount and the terminator bound the complete record.
    if image.dword(address - 8) != 0xFFFFFFFF:
        return
    length = image.dword(address - 4)
    if not 1 <= length <= 8192 or not allowed(address - 8, 9 + length):
        return
    raw = image.read(address, length + 1)
    if raw[-1] == 0 and ANSI_TEXT.fullmatch(raw[:-1]):
        return (address - 8, address + length + 1, f'Delphi AnsiString literal at {address:#x}',
                'delphi_string_literal')


def data_operands(image, entrypoints):
    thunks = get_thunks(image)
    protected = sorted(entrypoints)
    allowed = lambda address, width: in_gap(image, address, width, protected)
    for start, end, owner in image.code:
        if image.row(start)[4] != 'CODE':
            continue
        # Only chunks with relocations can carry the pointers sought here.
        instructions = list(image.decoder.disasm(image.read(start, end - start), start))
        if not instructions or instructions[-1].address + instructions[-1].size != end:
            continue
        starts = {ins.address for ins in instructions}
        for j, ins in enumerate(instructions):
            if literal := delphi_string_literal(image, ins, allowed):
                yield literal
            if ins.mnemonic == 'jmp':
                table = bounded_jump_table(image, instructions, j, starts.__contains__)
                if table and in_gap(image, table[0], table[1] - table[0], protected):
                    yield (*table[:2], f'Bounded switch table at {ins.address:#x}', 'switch_table')
            elif ins.mnemonic == 'call':
                identity = thunks.get(call_target(ins)) or import_used(image, ins)
                if identity is None or identity[1] not in STRING_ARGUMENT:
                    continue
                parameter = STRING_ARGUMENT[identity[1]]
                if j < parameter or any(x.mnemonic != 'push' for x in instructions[j - parameter:j]):
                    continue
                push = instructions[j - parameter]
                if len(push.operands) != 1 or push.operands[0].type != X86_OP_IMM:
                    continue
                address = push.operands[0].imm
                if image.relocations.get(push.address + push.imm_offset) != address:
                    continue
                gap = image.gap(address)
                if gap and gap[2] == 'CODE':
                    raw = image.read(address, min(241, gap[1] - address))
                    stop = raw.find(b'\0')
                    if (stop > 0 and ASCII_PREFIX.fullmatch(raw[:stop])
                            and in_gap(image, address, stop + 1, protected)):
                        yield (address, address + stop + 1, identity[1] + ' literal', 'native_api_string')
            elif ins.mnemonic in VALUE_OPS and ins.disp_size == 4:
                for op in ins.operands:
                    if (op.type != X86_OP_MEM or op.mem.base or op.mem.index or op.mem.segment
                            or op.access != capstone.CS_AC_READ or op.size not in (1, 2, 4, 8, 10, 16)):
                        continue
                    address = op.mem.disp & 0xffffffff
                    if (image.relocations.get(ins.address + ins.disp_offset) == address
                            and in_gap(image, address, op.size, protected)):
                        yield (address, address + op.size, 'Read-only value in CODE', 'readonly_value')


def union_data(records):
    """Union duplicate operand ranges without relabeling stronger structures."""
    order = {'switch_table': 0, 'delphi_string_literal': 1, 'native_api_string': 2,
             'readonly_value': 3}
    by_kind = defaultdict(list)
    for record in records:
        by_kind[record[3]].append(record)
    chosen = []
    for kind, rows in sorted(by_kind.items(), key=lambda item: order[item[0]]):
        blocked = [lo for lo, _, _, _ in chosen]
        filtered = []
        for lo, hi, symbol, _ in sorted(set(rows)):
            at = bisect_right(blocked, lo) - 1
            if ((at >= 0 and chosen[at][1] > lo)
                    or (at + 1 < len(chosen) and chosen[at + 1][0] < hi)):
                continue
            if filtered and lo < filtered[-1][1]:
                a, end, old_symbol, _ = filtered[-1]
                filtered[-1] = (a, max(hi, end), old_symbol, kind)
            else:
                filtered.append((lo, hi, symbol, kind))
        chosen = sorted(chosen + filtered)
    return chosen
