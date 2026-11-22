"""Evidence rules binding a Delphi GLScene carrier to the game's renamed OSW fork.

1. ``renamed_name_bindings``: a compiled MAP code symbol and a native IDR code name
   that are each unique and equal after the fork's ``osw``->``gl`` rename. This is
   the same standard as ``unique_bindings`` (independently named native entry),
   extended by the rename already used in glscene-osw-named-entrypoints.
2. ``class_header_bindings``: a compiled VMT self-pointer slot (``vmtSelfPtr``) and
   the native one from decomp/reference/delphi_metadata.json, when the class names
   correspond after the rename, both names are unique and both slots are
   self-pointers. The fork may add fields, so instance sizes are recorded, not
   required: a caller loading the class reference does not depend on layout.
   The VMT itself is bound alongside.
3. ``installed_symbol_bindings``: a body already installed in the manifest with a
   proved link names its MAP symbol; the unique compiled symbol of that name binds
   to the installed native VA when the relocation-masked bodies are equal.

Bindings are operand identities for strict proofs only; they grant no credit.
"""
from collections import defaultdict
import json
from pathlib import Path
import struct

ROOT = Path(__file__).resolve().parents[1]
METADATA = ROOT / 'decomp/reference/delphi_metadata.json'
SELF, CLASSNAME, INSTANCE = 0x4C, 0x2C, 0x28   # D7 vmtSelfPtr, vmtClassName, vmtInstanceSize (from vmtSelfPtr)


def rename(name):
    return name.casefold().replace('osw', 'gl')


def unique(mapping):
    return {k: next(iter(v)) for k, v in mapping.items() if len(v) == 1}


def renamed_name_bindings(entries, native_names):
    """compiled address -> native address for names unique on both sides after the rename."""
    compiled = defaultdict(set)
    for row in entries:
        if row['segment'] == 1:
            compiled[rename(row['symbol'])].add(row['address'])
    native = defaultdict(set)
    for name, addresses in native_names.items():
        native[rename(name)].update(addresses)
    left, right = unique(compiled), unique(native)
    return {left[k]: right[k] for k in left.keys() & right.keys()}


def _dword(pe, va):
    rva = va - pe.OPTIONAL_HEADER.ImageBase
    return struct.unpack('<I', pe.get_data(rva, 4))[0]


def _shortstring(pe, va):
    rva = va - pe.OPTIONAL_HEADER.ImageBase
    size = pe.get_data(rva, 1)[0]
    return pe.get_data(rva + 1, size).decode('latin-1')


def compiled_classes(pe):
    """Scan code sections for D7 VMT headers: a self pointer followed by a valid class-name pointer."""
    found = defaultdict(list)
    base = pe.OPTIONAL_HEADER.ImageBase
    for section in pe.sections:
        if not section.Characteristics & 0x20000000:
            continue
        data = section.get_data()
        start = base + section.VirtualAddress
        for off in range(0, len(data) - SELF - 4, 4):
            header = start + off
            if struct.unpack_from('<I', data, off)[0] != header + SELF:
                continue
            try:
                name = _shortstring(pe, _dword(pe, header + SELF - CLASSNAME))
                size = _dword(pe, header + SELF - INSTANCE)
            except Exception:
                continue
            if name and name.isidentifier():
                found[name].append((header, size))
    return found


def class_header_bindings(compiled_pe, native_pe, metadata=None):
    """compiled vmtSelfPtr slot / VMT -> native ones, with evidence rows."""
    metadata = metadata or json.loads(METADATA.read_bytes())
    native = defaultdict(list)
    for row in metadata['classes']:
        native[rename(row['name'])].append(row)
    bindings, evidence = {}, []
    for name, rows in compiled_classes(compiled_pe).items():
        theirs = native.get(rename(name), [])
        if len(rows) != 1 or len(theirs) != 1:
            continue
        (header, size), target = rows[0], theirs[0]
        if (_dword(native_pe, target['vmt_header']) != target['vmt']
                or target['vmt'] != target['vmt_header'] + SELF
                or rename(_shortstring(native_pe, _dword(native_pe, target['vmt'] - CLASSNAME))) != rename(name)):
            continue
        bindings[header] = target['vmt_header']
        bindings[header + SELF] = target['vmt']
        evidence.append(dict(kind='vmt_header_by_renamed_class_and_size', compiled_class=name,
                             native_class=target['name'], compiled_header=header, native_header=target['vmt_header'],
                             compiled_instance_size=size, native_instance_size=target['size']))
    return bindings, evidence


def installed_symbol_bindings(entries, compiled_pe, native_pe, project):
    """compiled address -> installed native VA for uniquely named, proved manifest bodies."""
    from recovery_scan_anchors import mask
    compiled = defaultdict(set)
    for row in entries:
        if row['segment'] == 1:
            compiled[row['symbol'].casefold()].add(row['address'])
    installed = defaultdict(set)
    live = {}
    for layer in [project['pascal'], *project['pascal_layers']]:
        if layer.get('origin') != 'recovered_pascal':
            continue
        for row in layer['functions']:
            if row.get('link_proof'):
                live[row['va']] = row['size']
                if row.get('map_symbol'):
                    installed[row['map_symbol'].casefold()].add((row['va'], row['size']))
    # Older layers predate map_symbol; their accepted proof reports still name each body.
    ledger = json.loads((ROOT / 'recovery/accepted.json').read_bytes())
    accepted = defaultdict(set)
    for row in ledger['functions']:
        for source in row['proof_sources']:
            if source.endswith('.json') and not source.startswith('recovered/'):
                accepted[source].add(row['va'])
    for report, vas in sorted(accepted.items()):
        path = ROOT / report
        if not path.is_file():
            continue
        for row in json.loads(path.read_bytes()).get('functions', []):
            name = row.get('map_symbol') or row.get('symbol')
            # Acceptance is ledger membership under this very report, not a status string.
            if name and row.get('va') in vas and live.get(row['va']) == row.get('size'):
                installed[name.casefold()].add((row['va'], row['size']))
    bindings, evidence = {}, []
    for name, rows in installed.items():
        if len(rows) != 1 or len(compiled.get(name, ())) != 1:
            continue
        (va, size), = rows
        ca, = compiled[name]
        try:
            if mask(compiled_pe, ca, size) != mask(native_pe, va, size):
                continue
        except ValueError:
            continue
        bindings[ca] = va
        evidence.append(dict(kind='installed_map_symbol_masked_body', symbol=name, compiled_va=ca, native_va=va, size=size))
    return bindings, evidence


def unit_data_spans(compiled_pe, map_text, entries, native_pe, unit, minimum=32):
    """Typed-constant spans for one unit's initialized DATA, located uniquely in the native image.

    The unit's whole DATA contribution (from the detailed MAP segment list) must
    occur exactly once in the native image with equal bytes outside relocations and
    relocations at the same offsets. Then every public DATA symbol of that unit maps
    by offset. A short or ambiguous block yields nothing.
    """
    import re
    from address_link import image_bytes, relocation_types
    base = compiled_pe.OPTIONAL_HEADER.ImageBase
    data_rva = next(s.VirtualAddress for s in compiled_pe.sections if s.Name.rstrip(b'\0') in (b'DATA', b'.data'))
    blocks = [(int(m[1], 16), int(m[2], 16)) for m in re.finditer(
        r'^\s*0002:([0-9A-F]{8}) ([0-9A-F]{8}) C=DATA\s+S=\.data\s+G=DGROUP\s+M=(\S+)', map_text, re.M)
        if m[3].casefold() == unit.casefold()]
    if len(blocks) != 1:
        return [], None
    offset, size = blocks[0]
    start = base + data_rva + offset
    if size < minimum:
        return [], None
    data = image_bytes(compiled_pe, start, size)
    crel = sorted(k - start for k, t in relocation_types(compiled_pe).items() if t == 3 and start <= k < start + size)
    masked = set(i for k in crel for i in range(k, k + 4))
    runs, run = [], []
    for i in range(size):
        if i in masked:
            if run: runs.append(run); run = []
        else:
            run.append(i)
    if run: runs.append(run)
    best = max(runs, key=len)
    if len(best) < minimum:
        return [], None
    needle = data[best[0]:best[-1] + 1]
    nrel = relocation_types(native_pe)
    nbase = native_pe.OPTIONAL_HEADER.ImageBase
    matches = []
    for section in native_pe.sections:
        hay = section.get_data()
        at = hay.find(needle)
        while at >= 0:
            candidate = nbase + section.VirtualAddress + at - best[0]
            try:
                other = image_bytes(native_pe, candidate, size)
            except Exception:
                other = None
            if other is not None and all(other[i] == data[i] for i in range(size) if i not in masked):
                rel = sorted(k - candidate for k, t in nrel.items() if t == 3 and candidate <= k < candidate + size)
                if rel == crel:
                    matches.append(candidate)
            at = hay.find(needle, at + 1)
    if len(matches) != 1:
        return [], None
    native_start, = matches
    symbols = sorted(r['address'] for r in entries if r['segment'] == 2 and start <= r['address'] < start + size
                     and r['symbol'].casefold().startswith(unit.casefold() + '.'))
    spans = [dict(rebuilt=a, native=native_start + a - start, size=(symbols[i + 1] if i + 1 < len(symbols) else start + size) - a)
             for i, a in enumerate(symbols)]
    return spans, dict(kind='unit_data_block_unique_in_native', unit=unit, compiled_start=start, native_start=native_start,
                       size=size, relocations=len(crel), needle=len(needle))


def data_window_spans(compiled_pe, entries, native_pe, targets, minimum=64):
    """Typed constants located by a unique relocation-free window of neighbouring constants.

    For each compiled DATA symbol in ``targets`` the window grows over adjacent
    symbols of the same unit until it spans ``minimum`` bytes. It binds only if the
    window bytes occur exactly once in the native image and no relocation falls in
    the window on either side. A forked unit with changed constants elsewhere still
    binds its unchanged neighbourhood; an ambiguous window binds nothing.
    """
    from address_link import image_bytes, relocation_types
    rows = sorted((r['address'], r['symbol']) for r in entries if r['segment'] == 2)
    addresses = [a for a, _ in rows]
    crel = {k for k, t in relocation_types(compiled_pe).items() if t == 3}
    nrel = {k for k, t in relocation_types(native_pe).items() if t == 3}
    nbase = native_pe.OPTIONAL_HEADER.ImageBase
    images = [(nbase + s.VirtualAddress, s.get_data()) for s in native_pe.sections]
    spans, evidence = [], []
    def occurrences(window):
        found = []
        for base, data in images:
            at = data.find(window)
            while at >= 0:
                found.append(base + at)
                at = data.find(window, at + 1)
        return found

    for target in targets:
        if target not in addresses:
            continue
        i = addresses.index(target)
        unit = rows[i][1].split('.', 1)[0].casefold()
        same = lambda j: 0 <= j < len(rows) and rows[j][1].split('.', 1)[0].casefold() == unit
        if not same(i + 1):
            continue
        size = addresses[i + 1] - target
        placements, windows = set(), []
        # Every minimal window of whole neighbouring constants that covers the target.
        for lo in range(i, max(i - 8, -1), -1):
            if not same(lo):
                break
            hi = i + 1
            while same(hi) and hi - lo <= 8 and addresses[hi] - addresses[lo] < minimum:
                hi += 1
            if not same(hi) or addresses[hi] - addresses[lo] < minimum:
                continue
            start, end = addresses[lo], addresses[hi]
            if any(start - 3 <= k < end for k in crel):
                continue
            try:
                window = image_bytes(compiled_pe, start, end - start)
            except Exception:   # window reaches uninitialized storage
                continue
            found = occurrences(window)
            if len(found) == 1 and not any(found[0] - 3 <= k < found[0] + len(window) for k in nrel):
                placements.add(found[0] + target - start)
                windows.append([start, end - start, found[0]])
        if len(placements) != 1:
            continue
        native = placements.pop()
        spans.append(dict(rebuilt=target, native=native, size=size))
        evidence.append(dict(kind='unique_typed_constant_window', symbol=rows[i][1], compiled_va=target,
                             native_va=native, size=size, windows=windows))
    return spans, evidence
