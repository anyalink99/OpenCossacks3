"""Verify stock VCL bodies with typed bitmap state and monitor/API bindings."""
import argparse
from bisect import bisect_right
from importlib.util import module_from_spec, spec_from_file_location
import json
from pathlib import Path
import sys
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
D = HERE.parents[1]
ROOT = D.parent
P = D / 'recovered'
sys.path[:0] = [str(ROOT / 'tools'), str(D / 'toolchain/c3')]

from address_link import decode, image_bytes, prove_body, relocation_types, replay_link, sha
import d7_frames_bounds as frames
from recovery_carriers import EXCLUDED, compile_workspace
import recovery_osw_bindings as osw
import recovery_scan_engine as engine
from recovery_scan_imports import CHECKER, checker as imports
from recovery_scan_inputs import IDR, INDEX, Intervals, names_and_bounds, read


FINALLY = 0x404D1C
BITMAP = 0x437030
BITMAP_SETTER = 0x438414
DEVICE_ONLY = 0x8F323C
MONITOR_HELPER = D / 'experiments/official-vcl-142/multimon_state.py'
MONITOR_IDR = MONITOR_HELPER.with_name('native-idr-evidence.map')
BITMAP_DONOR = D / 'experiments/delphi-bitmap-read-dib-compression-20261121/proof.json'
SHARED = D / 'experiments/library-vcl-frame-profile-20261121/verify.py'
HISTORICAL = D / 'reference/native_ranges.json'
STOCK = D / 'reference/delphi7/Source/Vcl'


def encoded(value):
    return (json.dumps(value, sort_keys=True, indent=2) + '\n').encode()


def load(path, name):
    spec = spec_from_file_location(name, path)
    module = module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def known_bitmap(compiled, native, compiled_va, raw_va, symbols, named, ledger, manifest, legacy, source):
    assert raw_va == BITMAP and 'DDBsOnly: Boolean = False;' in source
    assert 'if DDBsOnly then HandleType := bmDDB;' in source
    report = BITMAP_DONOR.relative_to(ROOT).as_posix()
    proof, = (r for r in read(BITMAP_DONOR)['functions'] if r['symbol'] == 'Graphics.TBitmap.ReadDIB')
    receipt, = (r for r in ledger['functions'] if r['va'] == proof['va'])
    assert receipt['ranges'] == [[proof['va'], proof['va'] + proof['size']]]
    installed, = (f for layer in manifest['pascal_layers'] if layer.get('origin') == 'recovered_pascal'
                  for f in layer['functions'] if f['va'] == proof['va'])
    assert installed['size'] == proof['size'] and installed['baseline_sha256'] == proof['native_sha256']
    body = image_bytes(native, proof['va'], proof['size'])
    assert sha(body) == proof['native_sha256']
    donor, = (p for p in proof['patches'] if p['native_target'] == DEVICE_ONLY)
    assert donor in installed['link_proof']['patches']
    assert donor['offset'] == 665 and donor['access_width'] == 1
    assert body[665:669] == DEVICE_ONLY.to_bytes(4, 'little')
    assert relocation_types(native).get(proof['va'] + 665) == 3
    vmts = legacy.class_identity(compiled, native, 'TBitmap')
    native_setter, = named['graphics.tbitmap.sethandletype']
    assert native_setter == BITMAP_SETTER
    slots = []
    for image, va, vmt, setter in (
        (compiled, compiled_va, vmts[0], symbols['Graphics.TBitmap.SetHandleType']),
        (native, raw_va, vmts[1], native_setter),
    ):
        code = image_bytes(image, va + 59, 18)
        assert code[:2] == bytes.fromhex('803d') and code[6:] == bytes.fromhex('007409b2018bc78b08ff516c')
        pointer = int.from_bytes(code[2:6], 'little')
        assert relocation_types(image).get(va + 61) == 3
        assert image_bytes(image, pointer, 1) == b'\0'
        section = image.get_section_by_rva(pointer-image.OPTIONAL_HEADER.ImageBase)
        assert section.Characteristics & 0x80000000 and not section.Characteristics & 0x20000000
        assert int.from_bytes(image_bytes(image, vmt + 0x6C, 4), 'little') == setter
        slots.append(pointer)
    assert slots == [symbols['Graphics.DDBsOnly'], DEVICE_ONLY]
    return slots, dict(kind='paired_constructor_and_accepted_ReadDIB_Boolean_state',
                       report=report, native_consumer=proof['va'], native_consumer_sha256=proof['native_sha256'],
                       operand=61, consumer_operand=665, vmt_slot=0x6C, size=1,
                       compiled=slots[0], native=slots[1])


def main():
    if sys.flags.optimize:
        raise RuntimeError('Proofs require Python assertions')
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    args = parser.parse_args()
    cases = HERE / 'cases.json'
    root_inputs = HERE / 'root-inputs.json'
    for rel, expected in read(root_inputs).items():
        path = (ROOT / rel).resolve()
        assert path == IDR or path.is_relative_to(ROOT / 'tools')
        assert sha(path.read_bytes()) == expected, rel
    plan = read(cases)
    rows = plan['targets']
    manifest_path = P / 'project.json'
    manifest = read(manifest_path)
    ledger = read(ROOT / 'recovery/accepted.json')
    proof_path = HERE / 'proof.json'
    report = proof_path.relative_to(ROOT).as_posix()
    current = [layer for layer in manifest['pascal_layers'] if layer.get('module') == HERE.name]
    occupied = Intervals(
        [tuple(s) for r in ledger['functions'] if args.install or report not in r['proof_sources'] for s in r['ranges']]
        + [(f['va'], f['va'] + f['size']) for layer in [manifest['pascal'], *manifest['pascal_layers']]
           if args.install or layer.get('module') != HERE.name for f in layer['functions']]
    )
    selected = Intervals([(r['va'], r['va'] + r['size']) for r in rows])
    assert sum(r['size'] for r in rows) == sum(b-a for a, b in zip(selected.starts, selected.ends))
    index = read(HISTORICAL)
    names, _, spans, native_starts = names_and_bounds()
    native = engine.load_image()
    shared = load(SHARED, '_vcl_address_existing_proof')
    seed, = (layer for layer in manifest['pascal_layers'] if layer.get('module') == plan['carrier'])
    settings = {k: v for k, v in seed.items() if k not in EXCLUDED}
    sources = {Path(s['path']).stem.casefold(): s for s in settings['sources']
               if Path(s['path']).suffix.casefold() == '.pas'}
    unit_paths = {unit: P / sources[unit]['path'] for unit in ('graphics', 'forms', 'multimon')}
    source_text = {unit: path.read_text(encoding='latin1') for unit, path in unit_paths.items()}
    for unit in ('graphics', 'forms'):
        assert unit_paths[unit].read_bytes() == (STOCK / unit_paths[unit].name).read_bytes()
    with TemporaryDirectory(prefix='va-', dir=ROOT / '.local') as scratch:
        compiled, map_path = compile_workspace(Path(scratch) / 'x', settings)
        text = map_path.read_text(encoding='latin1')
        entries = engine.map_entries(text, compiled)
        labels = {}
        for entry in entries:
            labels.setdefault((entry['segment'], entry['symbol']), set()).add(entry['address'])
        symbols = {s: next(iter(addresses)) for (_, s), addresses in labels.items() if len(addresses) == 1}
        compiled_starts = sorted({r['address'] for r in entries if r['segment'] == 1})
        lines = engine.line_tables(text, compiled)
        fin = symbols['System.@HandleFinally']
        assert names['system.@handlefinally'] == {FINALLY}
        known = osw.class_header_bindings(compiled, native)[0]
        known.update(engine.unique_bindings(entries, names))
        known[fin] = FINALLY
        mm = load(MONITOR_HELPER, '_stock_monitor_variables')
        monitor_pairs, monitor_terms = mm.pin(compiled, native, symbols, index, shared.old.prior, entries,
                                              source_text['multimon'], MONITOR_IDR.read_text())
        compiled_import = imports.import_thunks(compiled)
        native_import = imports.import_thunks(native)
        records, proofs = [], []
        for row in rows:
            label, va, size = row['label'], row['va'], row['size']
            symbol = label.casefold()
            unit, name = label.split('.', 1)
            unit = unit.casefold()
            assert names[symbol] == {va} and len(labels[1, label]) == 1
            ca = symbols[label]
            compiled_upper = compiled_starts[bisect_right(compiled_starts, ca)]
            native_upper = native_starts[bisect_right(native_starts, va)]
            end = va+size
            chunks = index['ranges'][str(va)]['chunks']
            assert chunks and all(va <= c['start'] < c['end'] <= end for c in chunks)
            assert end <= native_upper and not occupied.overlaps(va, end)
            assert not any(lo < end and va < hi and owner != va for lo, hi, owner in spans)
            code, cf, cg = frames.bounded(compiled, ca, compiled_upper, (fin,))
            raw, nf, ng = frames.bounded(native, va, native_upper, (FINALLY,))
            assert len(code) == len(raw) == size
            source = engine.declarations.source_owner(engine.declarations.source_index(unit_paths[unit]),
                                                      lines[unit], symbol, ca, size)
            assert source['parent'] is None
            bindings = dict(known)
            witnesses = {}
            if va == BITMAP:
                (a, b), detail = known_bitmap(compiled, native, ca, va, symbols, names, ledger, manifest,
                                              shared.old.prior, source_text[unit])
                bindings[a] = b
                witnesses[a] = detail
            else:
                bindings.update(monitor_pairs)
            for a, b in zip(cf, nf):
                if a.kind == b.kind == 'relative_branch' and not ca <= a.target < ca+size:
                    imported = compiled_import(a.target)
                    if imported and imported == native_import(b.target):
                        assert bindings.get(a.target, b.target) == b.target
                        bindings[a.target] = b.target
                        witnesses[a.target] = dict(kind='paired_relocated_PE_import',
                                                   library=imported[0].decode('ascii'),
                                                   api=imported[1].decode('ascii'), native=b.target)
                if a.kind == b.kind == 'image_memory' and monitor_pairs.get(a.target) == b.target:
                    detail, = (term for term in monitor_terms
                               if a.target == term.get('compiled_va') or a.target in term.get('compiled_import_cells', []))
                    witnesses[a.target] = detail
            patches = prove_body(code, ca, compiled, raw, va, native, bindings, finally_handlers=(FINALLY,))
            link = dict(schema=1, compiled_va=ca, native_va=va, size=size, compiled_sha256=sha(code),
                        native_sha256=sha(raw), instruction_sizes=[i.size for i in decode(code, ca)],
                        patches=patches, compiled_finally_handlers=[fin])
            assert replay_link(code, ca, compiled, va, link) == raw
            indexed = sum(c['end']-c['start'] for c in chunks)
            records.append(dict(va=va, size=size, unit=unit, name=name, map_symbol=label,
                                baseline_sha256=link['native_sha256'], indexed_bytes=indexed,
                                instructions=len(link['instruction_sizes']), link_proof=link,
                                file_offset=native.get_offset_from_rva(va-manifest['image_base'])))
            proofs.append(dict(link, va=va, symbol=label, source=dict(source, path=sources[unit]['path']),
                               code=code.hex(), native=raw.hex(), native_chunks=chunks, indexed_bytes=indexed,
                               outside_index_bytes=size-indexed, status='full_pascal_exact',
                               compiled_graph=cg, native_graph=ng, operand_witnesses=witnesses))
            print(f'{va:08X} {size:4} {label}', flush=True)
    layer = dict(settings, module=HERE.name, origin='recovered_pascal', functions=records,
                 claim='Stock Delphi VCL bodies with complete frame and typed operand proofs.')
    full = sum(r['size'] for r in proofs)
    indexed = sum(r['indexed_bytes'] for r in proofs)
    document = dict(module=HERE.name, functions=proofs, accepted_count=len(proofs), full_native_bytes=full,
                    indexed_bytes=indexed, outside_index_bytes=full-indexed,
                    pins=dict(index_sha256=sha(HISTORICAL.read_bytes()), binary_sha256=sha(native.__data__)),
                    source_edit_tested=False, runtime_tested=False)
    pin_paths = {Path(__file__), cases, root_inputs, INDEX, HISTORICAL, SHARED, BITMAP_DONOR, CHECKER,
                 MONITOR_HELPER, MONITOR_IDR, engine.MODULE, osw.METADATA, Path(frames.__file__)}
    pin_paths.update(STOCK / unit_paths[unit].name for unit in ('forms', 'graphics'))
    pin_paths.update(P / s['path'] for s in settings['sources'])
    pin_paths.update(D / 'toolchain/c3' / f'{name}.py' for name in ('address_link', 'graph_link', 'library_batch'))
    pin_paths.add(D / 'experiments/save-replay-38/carrier_compile.py')
    pins = {p.relative_to(D).as_posix(): sha(p.read_bytes()) for p in pin_paths}
    pin_path = HERE / 'inputs-sha256.json'
    if args.install:
        assert not current
        manifest['pascal_layers'].append(layer)
        proof_path.write_bytes(encoded(document))
        pin_path.write_bytes(encoded(pins))
        manifest_path.write_bytes(encoded(manifest))
    else:
        assert current == [layer]
        assert proof_path.read_bytes() == encoded(document)
        assert pins == read(pin_path)
    print(f'{len(proofs)} bodies, {full} bytes, {indexed} indexed bytes')


if __name__ == '__main__':
    main()
