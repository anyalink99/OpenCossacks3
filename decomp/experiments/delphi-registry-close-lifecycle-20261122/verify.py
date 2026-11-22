"""Verify the Delphi Registry unit close path and implicit managed lifecycle."""
import argparse
from bisect import bisect_right
from collections import defaultdict
from pathlib import Path
import re
import sys
import tempfile


HERE = Path(__file__).resolve().parent
EXPERIMENTS = HERE.parent
sys.path.insert(0, str(EXPERIMENTS / 'cadencer-subscriber-properties-20261121'))
sys.path.insert(0, str(EXPERIMENTS / 'fixed-map-bindings-127'))
from pascal_batch import ROOT, PROJECT, base, digest, read, recipe
from recovery_scan_inputs import BASELINE, INDEX, IDR, names_and_bounds
from address_link import ansi_literal, decode, has_relocation, image_bytes, prove_body, relocation_types, replay_link
from call_bindings import import_thunks
from d7_unit_lifecycle import NATIVE_STARTUP_TABLE, PROFILE, resolve_layer, select_table
from map_binding import MapBindings


SLUG = 'pascal-rtl-registry-close'
ENTRY = 'RegistryCloseProbe.dpr'
SOURCE = SLUG + '/Registry.pas'
REFERENCE = ROOT / 'decomp/reference/delphi7/Source/Rtl'
STOCK = REFERENCE / 'Common/Registry.pas'
SYSTEM = REFERENCE / 'Sys/System.pas'
FIXED_INDEX = ROOT / 'decomp/reference/native_ranges.json'
INTRINSICS = EXPERIMENTS / 'save-replay-10/native-bindings.json'
MODULES = [HERE.name + '-method', HERE.name + '-startup']
FINALLY = 0x404D1C
FINALIZE_ARRAY = 0x406270
FINALIZE_PREFIX = bytes.fromhex(
    '83f9000f84e00000005053565789c389d689cf31d28a068a56013c0a74253c0b743e'
    '3c0c74513c0d745c3c0e74763c0f0f84840000003c110f848b000000e997'
)


def word(image, address):
    return int.from_bytes(image_bytes(image, address, 4), 'little')


def section(image, address):
    result = image.get_section_by_rva(address - image.OPTIONAL_HEADER.ImageBase)
    assert result is not None
    return result


def startup_storage(image, init, final, values):
    """Read the independently typed storage selected by the two compiler slots."""
    relocations = relocation_types(image)
    initial = image_bytes(image, init, 8)
    tail = image_bytes(image, final, 69)
    assert initial[:2] == b'\x83\x2d' and initial[6:] == b'\x01\xc3'
    assert tail[17:19] == b'\xff\x05' and tail[25] == 0xb8
    assert tail[30:37] == bytes.fromhex('b9020000008b15')
    assert all(relocations.get(address) == 3 for address in
               (init + 2, final + 19, final + 26, final + 37, values, values + 4))
    counter = word(image, init + 2)
    assert counter == word(image, final + 19)
    storage = section(image, counter)
    assert storage.Characteristics & 0x80000000 and counter % 4 == 0
    assert not has_relocation(image, counter, 4)
    if counter - image.OPTIONAL_HEADER.ImageBase < storage.VirtualAddress + storage.SizeOfRawData:
        assert word(image, counter) == 0
    assert values == word(image, final + 26) and section(image, values).Characteristics & 0x80000000
    literals = [ansi_literal(image, word(image, values + 4 * i)) for i in range(2)]
    assert literals == [bytes.fromhex('ffffffff010000003000'), bytes.fromhex('ffffffff010000003100')]
    type_cell = word(image, final + 37)
    assert relocations.get(type_cell) == 3
    descriptor = word(image, type_cell)
    assert not section(image, descriptor).Characteristics & 0x80000000
    assert image_bytes(image, descriptor, 8) == b'\x0a\x06String'
    assert not has_relocation(image, descriptor, 8)
    return dict(counter=counter, values=values, type_cell=type_cell, type_info=descriptor,
                literals=[value.hex() for value in literals])


def startup_ownership(image, table, slot, pair, sizes):
    """The only cross-body relocated pointers to these slots are startup entries."""
    wanted = {entry: table + 8 + slot * 8 + 4 * i for i, entry in enumerate(pair)}
    hits = {entry: [] for entry in pair}
    for at, kind in relocation_types(image).items():
        if kind != 3:
            continue
        dst = word(image, at)
        for entry, size in zip(pair, sizes):
            if entry <= dst < entry + size and not entry <= at < entry + size:
                assert dst == entry and at == wanted[entry], (hex(at), hex(dst))
                hits[entry].append(at)
    assert hits == {entry: [at] for entry, at in wanted.items()}
    return [wanted[entry] for entry in pair]


def body_graph(code, entry, upper, fields):
    return dict(entry=entry, independent_upper=upper, address_fields=[vars(field) for field in fields],
                instructions=[[op.address - entry, op.size, op.mnemonic, op.op_str]
                              for op in decode(code, entry)])


def run(project, settings, cases, work):
    native = base.engine.load_image()
    assert digest(native.__data__) == BASELINE
    compiled, map_text = base.shared.compile_owned(base.helper, work, settings)
    entries = base.map_entries(map_text, compiled)
    aliases = defaultdict(set)
    for item in entries:
        aliases[item['segment'], item['symbol'].casefold()].add(item['address'])
    bounds = base.MapBounds(map_text, compiled, entries)
    lines = base.engine.line_tables(map_text, compiled)['registry']
    syntax = base.engine.declarations.source_index(work / SOURCE)
    source = (work / SOURCE).read_text(encoding='latin1')
    declaration, = re.finditer(r"(?m)^  Values: array\[Boolean\] of string = \('0', '1'\);$", source)
    declaration_line = source.count('\n', 0, declaration.start()) + 1
    end, = re.finditer(r'^end\.$', source, re.M)
    end_line = source.count('\n', 0, end.start()) + 1
    names, owners, spans, _ = names_and_bounds()
    frozen = read(FIXED_INDEX)['ranges']
    catalog = {item['va']: item for item in read(INDEX)['rows'] if item['va'] in {r['va'] for r in cases}}
    proof_ref = (HERE / 'proof.json').relative_to(ROOT).as_posix()
    occupied = [(a, b) for row in read(ROOT / 'recovery/accepted.json')['functions']
                if proof_ref not in row['proof_sources'] for a, b in row['ranges']]
    occupied.extend((f['va'], f['va'] + f['size'])
                    for layer in (project['pascal'], *project['pascal_layers'])
                    if layer.get('module') not in MODULES for f in layer['functions'])

    ci, = aliases[1, 'registry.registry']
    cf, = aliases[1, 'registry.finalization']
    ni, = names['registry.initialization']
    nf, = names['registry.finalization']
    compiled_start, compiled_entries = select_table(compiled, [ci])
    native_start, native_entries = select_table(native, [ni], NATIVE_STARTUP_TABLE)
    compiled_slot = compiled_entries.index((ci, cf))
    native_slot = native_entries.index((ni, nf))
    assert native_slot == 63
    sizes = tuple(next(row['size'] for row in cases if row['va'] == va) for va in (ni, nf))
    compiled_refs = startup_ownership(compiled, compiled_start, compiled_slot, (ci, cf), sizes)
    native_refs = startup_ownership(native, native_start, native_slot, (ni, nf), sizes)
    values, = aliases[2, 'registry.values']
    compiled_storage = startup_storage(compiled, ci, cf, values)
    native_storage = startup_storage(native, ni, nf, 0x8F3878)
    handle, = aliases[1, 'system.@handlefinally']
    assert names['system.@handlefinally'] == {FINALLY}
    finalize, = aliases[1, 'system.@finalizearray']
    assert read(INTRINSICS)['System.@FinalizeArray'] == FINALIZE_ARRAY
    assert 'procedure _FinalizeArray(p: Pointer; typeInfo: Pointer; elemCount: Cardinal);' in SYSTEM.read_text(encoding='latin1')
    for image, site in ((compiled, finalize), (native, FINALIZE_ARRAY)):
        assert image_bytes(image, site, len(FINALIZE_PREFIX)) == FINALIZE_PREFIX
    cleanup = {compiled_storage[key]: native_storage[key] for key in ('counter', 'values', 'type_cell')}
    cleanup.update({handle: FINALLY, finalize: FINALIZE_ARRAY})
    assert sorted({line for at, line in lines if ci <= at < ci + sizes[0]}) == [end_line]

    linked = [[], []]
    results = []
    resolver = MapBindings(map_text, compiled)
    for case in cases:
        va, size, name, role = (case[key] for key in ('va', 'size', 'name', 'role'))
        finish = va + size
        label = 'Registry.' + name
        assert names[label.casefold()] == {va}
        assert not any(a < finish and va < b for a, b in occupied)
        assert not any(a < finish and va < b and owner != va for a, b, owner in spans)
        occupied.append((va, finish))
        chunks = frozen.get(str(va), {}).get('chunks', [])
        indexed = sum(item['end'] - item['start'] for item in chunks)
        if role == 'method':
            assert owners[va] == finish and indexed == size
            ca, = aliases[1, label.casefold()]
            upper = bounds.for_unit('registry')[ca]['upper_bound']
            handlers = (), ()
            scope = dict(basis='fixed index and detailed source declaration')
            map_symbol = label
        else:
            assert indexed == 0 and catalog[va]['candidate_ranges'] == [[va, finish]]
            ca = ci if role == 'initialization' else cf
            assert va == (ni if role == 'initialization' else nf)
            upper, = [hi for lo, hi in bounds.contributions['registry'] if lo <= ca < hi]
            i = bisect_right(bounds.points, ca)
            if i < len(bounds.points):
                upper = min(upper, bounds.points[i])
            handlers = (handle,), (FINALLY,)
            scope = dict(basis='typed managed array and paired Delphi startup slots',
                         declaration_line=declaration_line, end_line=end_line, compiled_table=compiled_start,
                         native_table=native_start, compiled_slot=compiled_slot, native_slot=native_slot,
                         compiled_references=compiled_refs, native_references=native_refs,
                         compiled_storage=compiled_storage, native_storage=native_storage,
                         finalize_array=[finalize, FINALIZE_ARRAY])
            map_symbol = 'Registry.Registry'
        generated, left = base.bounded_body(compiled, ca, upper, profile='recovery', finally_handlers=handlers[0])
        original, right = base.bounded_body(native, va, finish, profile='recovery', finally_handlers=handlers[1])
        assert len(generated) == len(original) == size, (label, len(generated), len(original), size)
        assert [(f.offset, f.width, f.kind) for f in left] == [(f.offset, f.width, f.kind) for f in right]

        if role == 'method':
            scope.update(base.engine.declarations.source_owner(syntax, lines, label.casefold(), ca, size))
            clear, = aliases[1, 'system.@lstrclr']
            assert names['system.@lstrclr'] == {0x405400}
            known = {clear: 0x405400}
            native_apis = {0x4080DC: b'RegFlushKey', 0x4080C4: b'RegCloseKey'}
            cimport, nimport = import_thunks(compiled), import_thunks(native)
            for cfield, nfield in zip(left, right):
                target = nfield.target
                if target in native_apis:
                    assert cimport(cfield.target) == nimport(target) == (b'advapi32.dll', native_apis[target])
                    known[cfield.target] = target
            assert set(known.values()) == {*native_apis, 0x405400}
            scope['api'] = {name.decode('ascii'): at for at, name in native_apis.items()}
        else:
            known = cleanup
        patches = prove_body(generated, ca, compiled, original, va, native, known, finally_handlers=handlers[1])
        receipt = dict(compiled_va=ca, native_va=va, size=size, compiled_sha256=digest(generated),
                       native_sha256=digest(original), instruction_sizes=[op.size for op in decode(generated, ca)],
                       compiled_finally_handlers=list(handlers[0]), patches=patches)
        if role != 'method':
            receipt.update(cfg_profile=PROFILE, unit_role=role, compiled_unit_index=compiled_slot,
                           compiled_initializer=ci, compiled_finalizer=cf)
        assert replay_link(generated, ca, compiled, va, receipt) == original
        row = dict(va=va, size=size, unit='Registry', name=name, map_symbol=map_symbol, indexed_bytes=indexed,
                   baseline_sha256=receipt['native_sha256'], link_proof=receipt,
                   file_offset=native.get_offset_from_rva(va - project['image_base']),
                   instructions=len(receipt['instruction_sizes']))
        linked[0 if role == 'method' else 1].append(row)
        if role == 'method':
            assert resolver.resolve(row) == ca
        results.append(dict(receipt, va=va, symbol=label, native_chunks=[dict(start=va, end=finish)],
                            indexed_bytes=indexed, outside_index_bytes=size - indexed,
                            code=generated.hex(), native=original.hex(), status='full_pascal_exact',
                            source=dict(scope, path=SOURCE), graph=body_graph(generated, ca, upper, left),
                            native_graph=body_graph(original, va, finish, right)))
        print('proved', hex(va), size, label, flush=True)
    assert resolve_layer(resolver, compiled, linked[1]) == {ni: ci, nf: cf}
    return linked, results


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    args = parser.parse_args()
    source = STOCK.read_bytes().replace(b'\r\n', b'\n').rstrip(b'\n') + b'\n'
    old = b'    if LazyWrite then\n      RegCloseKey(CurrentKey) else\n      RegFlushKey(CurrentKey);'
    new = b'    if not LazyWrite then\n      RegFlushKey(CurrentKey);\n    RegCloseKey(CurrentKey);'
    assert source.count(old) == 1 and (PROJECT / SOURCE).read_bytes() == source.replace(old, new)
    project = read(PROJECT / 'project.json')
    seed, = [item for item in project['pascal_layers'] if item.get('module') == 'fast-rtl-123']
    settings = recipe(seed, SLUG, ENTRY, [SLUG + '/' + ENTRY, SOURCE])
    cases = read(HERE / 'cases.json')
    proof_path, pin_path = HERE / 'proof.json', HERE / 'inputs-sha256.json'
    previous = [layer for layer in project['pascal_layers'] if layer.get('module') in MODULES]
    assert not args.install or not (previous or proof_path.exists() or pin_path.exists())
    with tempfile.TemporaryDirectory(prefix='registry-', dir=ROOT / '.local') as tmp:
        linked, results = run(project, settings, cases, Path(tmp) / 'carrier')
    total = sum(row['size'] for row in results)
    indexed = sum(row['indexed_bytes'] for row in results)
    report = dict(module=HERE.name, accepted_count=len(results), full_native_bytes=total, indexed_bytes=indexed,
                  outside_index_bytes=total - indexed, source_edit_completed=False, runtime_tested=False,
                  functions=results, pins=dict(binary_sha256=BASELINE, index_sha256=digest(FIXED_INDEX.read_bytes())))
    additions = [dict(settings, module=name, functions=bodies, claim=description)
                 for name, bodies, description in zip(MODULES, linked, (
                     'Editable Registry method from fresh Delphi source and strict complete replay.',
                     'Compiler-managed Registry lifecycle with exact typed storage and startup-table ownership.'))]
    pins = read(EXPERIMENTS / 'variants-array-info-owner-20261121/inputs-sha256.json')
    for path in (Path(__file__), HERE / 'cases.json', STOCK, SYSTEM, INDEX, FIXED_INDEX, IDR, INTRINSICS,
                 ROOT / 'tools/recovery_compile_group.py', EXPERIMENTS / 'cadencer-subscriber-properties-20261121/pascal_batch.py',
                 EXPERIMENTS / 'fixed-map-bindings-127/map_binding.py',
                 ROOT / 'decomp/toolchain/c3/d7_unit_lifecycle.py',
                 ROOT / 'decomp/toolchain/c3/d7_unit_lifecycle_install.py'):
        pins[path.relative_to(ROOT).as_posix()] = digest(path.read_bytes())
    pins.update({'decomp/recovered/' + s['path']: s['sha256'] for s in settings['sources']})
    report_bytes = base.encode(report)
    pin_bytes = base.encode(pins)
    if args.install:
        project['pascal_layers'].extend(additions)
        manifest_bytes = base.v.ENC(project)
        proof_path.write_bytes(report_bytes)
        pin_path.write_bytes(pin_bytes)
        (PROJECT / 'project.json').write_bytes(manifest_bytes)
    else:
        assert previous == additions and proof_path.read_bytes() == report_bytes and pin_path.read_bytes() == pin_bytes
    print(f'{len(results)} verified Delphi bodies / {total} source bytes / {total - indexed} outside the fixed index')


if __name__ == '__main__':
    main()
