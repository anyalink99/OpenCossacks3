"""Specific subsystem witnesses in decoded private helpers and callbacks."""
from collections import Counter, defaultdict

import capstone

from bounded_domains import FP, FP_ACCESS, vector_adapters
from bounded_signatures import literal_reference
from build import SCHEMA
from residual_layout import call_target


PARSER_METHODS = {
    0x8959F8, 0x895DFC, 0x895E58, 0x895F6C, 0x896550, 0x8967B4, 0x896A8C,
    0x896BAC, 0x896B1C, 0x896E90, 0x8971C4,
}


def lexical_role(image, idr, code):
    calls = Counter(call_target(ins) for ins in code if ins.mnemonic == 'call')
    strings = {}
    for ins in code:
        if record := literal_reference(image, ins):
            strings[record[2]] = ins.address
    if ('DDS ' in strings and any(key.startswith('Invalid DDS file') for key in strings)
            and ('Unsupported compression type: %s' in strings or 'Unsupported DDSCAPS settings' in strings)):
        return 'render_assets', f'DDS file signature and diagnostics at {strings["DDS "]:#x}'
    timings = ('MinTime', 'MaxTime', 'AvgTime', 'TotalTime')
    if all(label in strings for label in timings) and any(
            idr.get(target) == ('Grids', 'TStringGrid', 'SetCells') for target in calls):
        return 'game_ui_tools', f'Profiler grid timing columns, MinTime at {strings["MinTime"]:#x}'
    parser_calls = {target for target in calls if target in PARSER_METHODS
                    and idr.get(target, ('',))[0] == '_Unit93'
                    and image.row(target)[5] == SCHEMA['persistence'][0]}
    count = sum(calls[target] for target in parser_calls)
    if count < 8 or len(parser_calls) < 2:
        return
    if {'ScrollBox', 'Gui', 'Tahoma', 'screenres'} <= strings.keys() and any(
            idr.get(target, ('',))[0] in ('Controls', 'TntStdCtrls', 'Graphics') for target in calls):
        return 'game_ui_tools', f'GUI schema and native widget creation, ScrollBox at {strings["ScrollBox"]:#x}'
    keys = {}
    for j, ins in enumerate(code):
        if ins.mnemonic != 'mov' or not ins.op_str.startswith('edx, '):
            continue
        if not (text := literal_reference(image, ins)):
            continue
        name = text[2]
        if not name.isascii() or not name.replace('.', '').replace('_', '').isalnum():
            continue
        for nxt in code[j + 1:j + 6]:
            if nxt.mnemonic == 'call':
                if call_target(nxt) in parser_calls:
                    keys[name] = nxt.address
                break
            if (nxt.group(capstone.CS_GRP_JUMP)
                    or any(nxt.reg_name(reg) in ('dl', 'dh', 'dx', 'edx') for reg in nxt.regs_access()[1])):
                break
    if len(keys) >= 5 and count * 2 >= sum(calls.values()):
        witnesses = ', '.join(f'{name} at {site:#x}' for name, site in sorted(keys.items())[:3])
        return 'persistence', 'OSW typed key/value serialization: ' + witnesses


def call_context(image, idr, wanted, roles):
    """Find closed direct calls made by already attributed named owners."""
    sources = defaultdict(lambda: defaultdict(set))
    decoder = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
    for lo, hi, root in image.code:
        if root not in roles or image.row(lo)[4] != 'CODE':
            continue
        unit = idr.get(root, ('',))[0]
        if not unit or unit.startswith('_Unit'):
            continue
        code = list(decoder.disasm_lite(image.read(lo, hi - lo), lo))
        if sum(item[1] for item in code) != hi - lo:
            continue
        category = roles[root]
        for site, _, mnemonic, operand in code:
            if mnemonic == 'call' and operand.startswith('0x') and (target := int(operand, 16)) in wanted:
                sources[target][unit, category].add((root, site))
    return sources


def native_domains(image, idr, functions, roles):
    """Accept a strong body signature or agreeing cross-references in both directions."""
    sources = call_context(image, idr, functions, roles)
    result = {}
    for va, code in functions.items():
        if not code:
            continue
        if found := lexical_role(image, idr, code):
            result[va] = found
            continue
        if va not in sources:
            continue
        unit_roles = sources[va]
        meanings = {category for _, category in unit_roles}
        if len(meanings) != 1:
            continue
        category = next(iter(meanings))
        # RTL helpers and generic numeric functions are widely shared. This
        # check identifies private helpers of a named application subsystem.
        if category in ('rtl_vcl', 'math_containers'):
            continue
        targets = defaultdict(set)
        for ins in code:
            if (target := call_target(ins)) in roles and roles[target] == category:
                targets[idr.get(target, ('',))[0]].add((target, ins.address))
        candidates = []
        for (unit, _), incoming in sorted(unit_roles.items()):
            outgoing = targets[unit]
            if len({root for root, _ in incoming}) >= 2 and len({target for target, _ in outgoing}) >= 2:
                candidates.append((unit, min(site for _, site in incoming), min(site for _, site in outgoing)))
        if len(candidates) == 1:
            unit, inbound, outbound = candidates[0]
            result[va] = (category, f'{unit} private helper, calls from unit at {inbound:#x} and back at {outbound:#x}')
    return result


def vector_domains(image, idr, functions, roles):
    """Attribute numerical callers with their typed math and vector dependencies."""
    result = {}
    known = {va for va, key in roles.items() if key == 'math_containers'}
    known.update(va for va, parts in idr.items() if parts[0] == 'OSWVectorLists')
    known.update(vector_adapters(image))
    eligible = {}
    for va, instructions in functions.items():
        unit = idr.get(va, ('',))[0]
        if unit not in ('_Unit87', '_Unit102', '_Unit117', '_Unit354'):
            continue
        calls = Counter(call_target(ins) for ins in instructions if ins.mnemonic == 'call')
        if None in calls or any(key not in ('rtl_vcl', 'math_containers') for target in calls
                                if (key := roles.get(target)) and target not in known):
            continue
        arithmetic = sum(bool(FP.match(ins.mnemonic)) for ins in instructions)
        floats = sum(bool(FP_ACCESS.match(ins.mnemonic)) for ins in instructions)
        if (arithmetic or floats >= 3) and len(calls) >= 3:
            eligible[va] = (calls, arithmetic, floats)
    while eligible:
        accepted = {}
        for va, (calls, arithmetic, floats) in eligible.items():
            numeric = calls.keys() & known
            if (len(numeric) < 3 or 5 * sum(calls[target] for target in numeric) < 4 * sum(calls.values())):
                continue
            if idr[va][0] == '_Unit354' and (len(numeric) < 8 or len(calls) - len(numeric) > 4):
                continue
            ids = ', '.join(f'{target:#x}' for target in sorted(numeric)[:3])
            basis = f'Numeric/geometry body with {arithmetic + floats} FP instructions and verified callees {ids}'
            accepted[va] = ('math_containers', basis)
        if not accepted:
            break
        for va in accepted:
            eligible.pop(va)
        known.update(accepted)
        result.update(accepted)
    return result
