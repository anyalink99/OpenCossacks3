"""Recover the stock Delphi PsAPI loader, memory-info wrapper and unit lifecycle."""
import argparse
from bisect import bisect_right
from collections import defaultdict
import importlib.util
from pathlib import Path
import re
import tempfile


HERE = Path(__file__).resolve().parent
MODULE = HERE.name
PREVIOUS = HERE.parent / 'paired-library-counters-20261122'


def load(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


group = load('_verified_psapi_unit_counter', PREVIOUS / 'verify.py')
ROOT, PROJECT, base, digest, read = group.ROOT, group.PROJECT, group.base, group.digest, group.read
shared, require = group.shared, group.require

from address_link import address_fields, decode, image_bytes, prove_body, relocation_types, replay_link
from d7_unit_lifecycle import NATIVE_STARTUP_TABLE, PROFILE, resolve_layer, select_table
from graph_link import bounded_body, code_symbols
from map_binding import MapBindings
from recovery_scan_inputs import BASELINE, INDEX, names_and_bounds


UNIT = 'PsAPI'
SLUG = UNIT.casefold()
DIR = 'pascal-psapi-20261122'
SOURCE = f'{DIR}/PsAPI.pas'
REFERENCE = ROOT / 'decomp/reference/delphi7/Source/Rtl/Win/PsAPI.pas'
DPR = 'PsAPIProbe.dpr'
LOADER, WRAPPER, FINALIZER, INITIALIZER = 0x4AF0A4, 0x4AF410, 0x4AF434, 0x4AF464
NATIVE_SLOT, NATIVE_COUNTER, NATIVE_HANDLE = 93, 0x901A98, 0x901A9C
SIZES = {LOADER: 458, WRAPPER: 35, FINALIZER: 46, INITIALIZER: 8}
NATIVE_INDEXED = {LOADER: 458, WRAPPER: 35, FINALIZER: 46, INITIALIZER: 0}


def settings(project):
    template, = [layer for layer in project['pascal_layers'] if layer.get('module') == 'rtl-core-20261116']
    keys = ('compiler', 'compiler_sha256', 'library_directory', 'libraries', 'compiler_support', 'compiler_profile')
    result = {key: template[key] for key in keys if key in template}
    result.update(origin='recovered_pascal', source_directory=DIR, entry_point=DPR, output_image=Path(DPR).with_suffix('.dll').name,
                  sources=[dict(path=path, sha256=digest((PROJECT / path).read_bytes()))
                           for path in (SOURCE, f'{DIR}/{DPR}')])
    return result


def verify_ownership(project, ready, proof_path):
    catalogue = {row['va']: row for row in read(INDEX)['rows']}
    _, _, spans, _ = names_and_bounds()
    proof_ref = proof_path.relative_to(ROOT).as_posix()
    occupied = [span for row in read(ROOT / 'recovery/accepted.json')['functions']
                if proof_ref not in row['proof_sources'] for span in row['ranges']]
    occupied.extend((row['va'], row['va'] + row['size'])
                    for layer in (project['pascal'], *project['pascal_layers']) if layer not in ready
                    for row in layer['functions'])
    for va, size in SIZES.items():
        indexed = [(lo, hi, owner) for lo, hi, owner in spans if va < hi and lo < va + size]
        wanted = [(va, va + size, va)] if NATIVE_INDEXED[va] else []
        actual = [(r['start'], r['end'], va) for r in catalogue[va]['ranges']]
        require(actual == indexed == wanted, f'Different indexed owner at {va:#x}')
        if va == INITIALIZER:
            require(catalogue[va]['candidate_ranges'] == [[va, va + size]], 'Different startup candidate extent')
        require(not any(va < hi and lo < va + size for lo, hi in occupied), f'Already occupied: {va:#x}')


def loader_layout(pe, start, body, names, thunk):
    ops = decode(body, start)
    fields = address_fields(ops, start, pe)
    imports = [field.target for field in fields if field.relative and not start <= field.target < start + len(body)]
    identifies = [thunk(target) for target in imports]
    expected = [(b'kernel32.dll', b'LoadLibraryA')] + [(b'kernel32.dll', b'GetProcAddress')] * (len(names) - 1)
    require(identifies == expected, 'Different Win32 import thunks or call order')

    c_strings, cells = [], []
    for instruction in ops:
        site = instruction.address - start
        operands = [item for item in fields if site <= item.offset < site + instruction.size]
        if not operands or operands[0].relative:
            continue
        field, = operands
        if instruction.mnemonic == 'push':
            raw = image_bytes(pe, field.target, 96).split(b'\0', 1)
            require(len(raw) == 2 and field.kind == 'image_immediate'
                    and shared.section(pe, field.target).Characteristics & 0x20000000,
                    'Different stock PAnsiChar operand')
            c_strings.append((field.target, raw[0]))
        elif instruction.mnemonic == 'mov':
            cells.append(field.target)
        else:
            raise ValueError('Unexpected relocated PsAPI operand')
    require([name for _, name in c_strings] == names and len(cells) == len(names),
            'Different loader API string or variable order')
    handle, *slots = cells
    require(cells == [handle + index * 4 for index in range(len(names))], 'Different PsAPI global cell layout')
    section = shared.section(pe, handle)
    require(section.Name.rstrip(b'\0').lower() in (b'bss', b'.bss') and section.SizeOfRawData == 0
            and section.Characteristics & 0x80000000
            and all(shared.section(pe, cell + 3) is section for cell in cells), 'Different zero-filled BSS owner')
    return imports, c_strings, cells


def bind_addresses(left, right):
    imports, literals, cells = left
    native_imports, native_literals, native_cells = right
    result = {}
    for source, dest in zip(imports, native_imports, strict=True):
        require(result.setdefault(source, dest) == dest, 'Conflicting Win32 thunk identity')
    for (source, text), (dest, native_text) in zip(literals, native_literals, strict=True):
        require(text == native_text and result.setdefault(source, dest) == dest, 'Conflicting PsAPI string identity')
    for source, dest in zip(cells, native_cells, strict=True):
        require(result.setdefault(source, dest) == dest, 'Conflicting PsAPI cell identity')
    return result


def wrapper_body(pe, at, upper, loader_at, memory_info):
    code = image_bytes(pe, at, SIZES[WRAPPER])
    ops = decode(code, at)
    fields = address_fields(ops, at, pe)
    require(at + len(code) <= upper and ops[-1].mnemonic == 'ret' and not ops[-1].op_str
            and [op.mnemonic for op in ops].count('call') == 2, 'Different Delphi register wrapper extent')
    calls = [op for op in ops if op.mnemonic == 'call']
    require([field.target for field in fields if field.relative and not at <= field.target < at + len(code)] == [loader_at]
            and [field.target for field in fields if not field.relative] == [memory_info]
            and calls[1].bytes[:2] == b'\xff\x15', 'Different typed Win32 procedure cell')
    return code, fields


def proof_record(project, compiled, native, symbol, va, at, code, original, pairs, fields, native_fields,
                 upper, role=None, startup=None):
    handlers = [shared.FINALLY] if role == 'finalization' else []
    patches = prove_body(code, at, compiled, original, va, native, pairs, finally_handlers=handlers)
    sizes = [op.size for op in decode(code, at)]
    link = dict(compiled_va=at, native_va=va, size=len(code), compiled_sha256=digest(code),
                native_sha256=digest(original), instruction_sizes=sizes, patches=patches)
    if role:
        slot, ci, cf, runtime = startup
        link.update(cfg_profile=PROFILE, unit_role=role, compiled_unit_index=slot,
                    compiled_initializer=ci, compiled_finalizer=cf,
                    compiled_finally_handlers=[runtime] if handlers else [])
    require(replay_link(code, at, compiled, va, link) == original, f'Different exact {symbol} replay')
    row = dict(va=va, size=len(code), unit=UNIT, name=symbol, indexed_bytes=NATIVE_INDEXED[va],
               map_symbol=f'{UNIT}.{UNIT if role else symbol}', instructions=len(sizes),
               file_offset=native.get_offset_from_rva(va-project['image_base']), link_proof=link,
               baseline_sha256=link['native_sha256'])
    body = dict(link, va=va, symbol=f'{UNIT}.{symbol}', indexed_bytes=NATIVE_INDEXED[va],
                outside_index_bytes=len(code)-NATIVE_INDEXED[va], code=code.hex(), native=original.hex(),
                native_chunks=[dict(start=va, end=va+len(code))], status='full_pascal_exact',
                source=dict(path=SOURCE, scope=symbol),
                graph=shared.body_graph(code, at, upper, fields),
                native_graph=shared.body_graph(original, va, va+len(code), native_fields))
    return row, body


def measure(project, cfg, native, work):
    source = (PROJECT / SOURCE).read_bytes()
    require(source == REFERENCE.read_bytes().replace(b'\r\n', b'\n'), 'Different stock Delphi PsAPI input')
    declarations = re.findall(rb"@(_[A-Za-z0-9]+) := GetProcAddress\(hPSAPI, '([A-Za-z0-9]+)'\);", source)
    names = [b'PSAPI.dll'] + [text for _, text in declarations]
    require(len(names) == 24 and declarations[-1] == (b'_GetProcessMemoryInfo', b'GetProcessMemoryInfo'),
            'Different original API declaration order')
    compiled, detail = base.shared.compile_owned(base.helper, work, cfg)
    entries = base.map_entries(detail, compiled)
    symbols = {row['name'].casefold(): row for row in code_symbols(detail, compiled, UNIT, allow_methods=True).values()}
    entry = symbols['checkpsapiloaded']
    at, upper = entry['va'], entry['upper_bound']
    code, fields = bounded_body(compiled, at, upper, 'recovery')
    original, native_fields = bounded_body(native, LOADER, LOADER+SIZES[LOADER], 'recovery')
    require(len(code) == len(original) == SIZES[LOADER], 'Different loader CFG size')
    call_bindings = load('_psapi_import_thunks', HERE.parent / 'shared-batch-proof-20261118/call_bindings.py')
    left = loader_layout(compiled, at, code, names, call_bindings.import_thunks(compiled))
    right = loader_layout(native, LOADER, original, names, call_bindings.import_thunks(native))
    require(right[2][0] == NATIVE_HANDLE, 'Different native Win32 state owner')
    identities = bind_addresses(left, right)
    entry_row, entry_body = proof_record(project, compiled, native, 'CheckPSAPILoaded', LOADER, at, code, original,
                                        identities, fields, native_fields, upper)
    entry_body['ownership'] = dict(compiled_state=left[2], native_state=right[2],
                                   literal_objects=[dict(compiled_va=a, va=b, text=t.decode('ascii'), size=len(t)+1)
                                                    for (a,t),(b,_) in zip(left[1],right[1])],
                                   redirects=[[a,b] for a,b in zip(left[0],right[0])])

    wrapper = symbols['getprocessmemoryinfo']
    wa, wu = wrapper['va'], wrapper['upper_bound']
    code, fields = wrapper_body(compiled, wa, wu, at, left[2][-1])
    original, native_fields = wrapper_body(native, WRAPPER, WRAPPER+SIZES[WRAPPER], LOADER, right[2][-1])
    wrapper_row, wrapper_receipt = proof_record(project, compiled, native, 'GetProcessMemoryInfo', WRAPPER, wa,
        code, original, {at: LOADER, left[2][-1]: right[2][-1]}, fields, native_fields, wu)

    grouped = defaultdict(set)
    for symbol in entries:
        grouped[symbol['segment'], symbol['symbol'].casefold()].add(symbol['address'])
    initializer, = grouped[1, 'psapi.psapi']
    finalizer, = grouped[1, 'psapi.finalization']
    runtime, = grouped[1, 'system.@handlefinally']
    table, pairs = select_table(compiled, [initializer])
    slot = pairs.index((initializer, finalizer))
    native_table, native_pairs = select_table(native, [INITIALIZER], NATIVE_STARTUP_TABLE)
    require(native_pairs[NATIVE_SLOT] == (INITIALIZER, FINALIZER), 'Different native lifecycle pair')
    left_counter = group.previous.counter(compiled, initializer, finalizer)
    right_counter = group.previous.counter(native, INITIALIZER, FINALIZER)
    require(right_counter == NATIVE_COUNTER and right_counter + 4 == NATIVE_HANDLE
            and left_counter + 4 == left[2][0], 'Different PsAPI pairing with its BSS block')
    native_refs = shared.startup_ownership(native, native_table, NATIVE_SLOT, (INITIALIZER, FINALIZER), (8,46))
    compiled_refs = shared.startup_ownership(compiled, table, slot, (initializer, finalizer), (8,46))
    bounds = base.MapBounds(detail, compiled, entries)
    lifecycle, life_bodies = [], []
    for role, va, ca in (('initialization', INITIALIZER, initializer), ('finalization', FINALIZER, finalizer)):
        is_final = role == 'finalization'
        upper, = [hi for lo,hi in bounds.contributions[SLUG] if lo <= ca < hi]
        following = bisect_right(bounds.points, ca)
        if following < len(bounds.points):
            upper = min(upper, bounds.points[following])
        handlers = [runtime] if is_final else []
        native_handlers = [shared.FINALLY] if is_final else []
        code, fields = bounded_body(compiled, ca, upper, 'recovery', handlers)
        original, native_fields = bounded_body(native, va, va+SIZES[va], 'recovery', native_handlers)
        require(len(code) == len(original) == SIZES[va], f'Different PsAPI unit {role} extent')
        caller, evidence = proof_record(project, compiled, native, role.capitalize(), va, ca, code, original,
            {left_counter:right_counter, runtime:shared.FINALLY}, fields, native_fields, upper,
            role, (slot, initializer, finalizer, runtime))
        evidence['ownership'] = dict(native_slot=NATIVE_SLOT, compiled_slot=slot, native_counter=right_counter,
                                     compiled_counter=left_counter, native_startup_references=native_refs,
                                     compiled_startup_references=compiled_refs)
        lifecycle.append(caller)
        life_bodies.append(evidence)
    mapped = MapBindings(detail, compiled)
    require(mapped.resolve(entry_row) == at and mapped.resolve(wrapper_row) == wa
            and resolve_layer(mapped, compiled, lifecycle) == {INITIALIZER:initializer,FINALIZER:finalizer},
            'Different production PsAPI MAP replay')
    layers = [dict(cfg, module=f'{MODULE}-api', functions=[entry_row,wrapper_row],
                   claim='Stock Delphi PsAPI startup loader and GetProcessMemoryInfo wrapper.'),
              dict(cfg, module=f'{MODULE}-startup', functions=lifecycle,
                   claim='Compiler-emitted Delphi PsAPI unit counter startup and cleanup.')]
    return layers, [entry_body,wrapper_receipt,*life_bodies]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    args = parser.parse_args()
    manifest_path = PROJECT / 'project.json'
    project = read(manifest_path)
    ready = [layer for layer in project['pascal_layers'] if layer.get('module','').startswith(MODULE+'-')]
    targets = [dict(va=va, ranges=[[va,va+size]]) for va,size in SIZES.items()]
    require(read(HERE / 'cases.json')['targets'] == targets, 'Different reserved Delphi PsAPI intervals')
    proof_path, pins_path = HERE / 'proof.json', HERE / 'inputs-sha256.json'
    verify_ownership(project, ready, proof_path)
    native = base.engine.load_image()
    require(digest(native.__data__) == BASELINE, 'Different pinned native executable')
    cfg = settings(project)
    with tempfile.TemporaryDirectory(prefix='psapi-', dir=ROOT/'.local') as stage:
        layers, bodies = measure(project, cfg, native, Path(stage)/'d7')
    total = sum(SIZES.values())
    indexed = sum(NATIVE_INDEXED.values())
    report = dict(module=MODULE, functions=bodies, accepted_count=len(bodies), full_native_bytes=total,
                  indexed_bytes=indexed, outside_index_bytes=total-indexed, runtime_tested=False,
                  source_edit_completed=False,
                  pins=dict(binary_sha256=BASELINE,index_sha256=digest(shared.FIXED_INDEX.read_bytes())))
    pins = read(PREVIOUS / 'inputs-sha256.json')
    inputs = (REFERENCE, Path(__file__), HERE/'cases.json', PREVIOUS/'verify.py', PREVIOUS/'inputs-sha256.json',
              HERE.parent/'shared-batch-proof-20261118/call_bindings.py')
    pins.update({path.relative_to(ROOT).as_posix():digest(path.read_bytes()) for path in inputs})
    pins.update({'decomp/recovered/'+row['path']:row['sha256'] for row in cfg['sources']})
    if args.install:
        require(not ready and not proof_path.exists() and not pins_path.exists(), 'Already installed')
        project['pascal_layers'].extend(layers)
        proof_path.write_bytes(base.encode(report))
        pins_path.write_bytes(base.encode(pins))
        manifest_path.write_bytes(base.v.ENC(project))
    else:
        require(ready == layers and proof_path.read_bytes() == base.encode(report)
                and pins_path.read_bytes() == base.encode(pins), 'Different installed Delphi PsAPI proof')
    print(f'{len(bodies)} exact Delphi PsAPI bodies. {total} bytes from source.')


if __name__ == '__main__':
    main()
