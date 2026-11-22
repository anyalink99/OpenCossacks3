"""Recover three original compiler-emitted unit counter finalizers from Pascal."""
import argparse
from bisect import bisect_right
from collections import defaultdict
import importlib.util
from pathlib import Path
import re
import tempfile


HERE = Path(__file__).resolve().parent
MODULE = HERE.name
PREVIOUS = HERE.parent / 'synedit-keycmds-finalization-20261122'
spec = importlib.util.spec_from_file_location('_paired_synedit_unit_contract', PREVIOUS / 'verify.py')
contract = importlib.util.module_from_spec(spec)
spec.loader.exec_module(contract)
ROOT, PROJECT, base, digest, read = contract.ROOT, contract.PROJECT, contract.base, contract.digest, contract.read
shared, require = contract.shared, contract.require

from address_link import decode, image_bytes, prove_body, relocation_types, replay_link
from d7_unit_lifecycle import NATIVE_STARTUP_TABLE, PROFILE, resolve_layer, select_table
from map_binding import MapBindings
from recovery_scan_inputs import BASELINE, INDEX, names_and_bounds


SIZE = 46
UNITS = (
    ('SynEdit', 0x8BD188, 0x8BD1B8, 422, 0x905490),
    ('SynHighlighterPas', 0x8C0500, 0x8C0530, 423, 0x905498),
    ('TntClasses', 0x8D6AB8, 0x8D6AE8, 456, 0x905C84),
)


def counter(image, init, fini):
    raw = image_bytes(image, fini, SIZE)
    prefix = image_bytes(image, init, 7)
    require(raw[17:19] == b'\xff\x05' and prefix[:2] == b'\x83\x2d' and prefix[6] == 1,
            'Different increment/decrement unit-counter operations')
    address = shared.word(image, fini + 19)
    require(address % 4 == 0 and shared.word(image, init + 2) == address
            and shared.section(image, address).Characteristics & 0x80000000
            and all(relocation_types(image).get(site) == 3 for site in (init + 2, fini + 19)),
            'Different writable 32-bit unit-counter owner')
    return address


def measure(project, native, cases, work):
    known = {row['va']: (row, layer) for layer in project['pascal_layers'] for row in layer['functions']}
    cache = []
    layers, bodies = [], []
    for unit, va, initializer, native_slot, counter_address in cases:
        previous, seed = known[initializer]
        old = previous['link_proof']
        require(old['cfg_profile'] == PROFILE and old['unit_role'] == 'initialization', 'Different seed role')
        settings = {key: value for key, value in seed.items() if key not in ('module', 'functions', 'claim', 'skipped')}
        slug = unit.casefold()
        source, = [item for item in settings['sources'] if Path(item['path']).name.casefold() == f'{slug}.pas']
        data = (PROJECT / source['path']).read_bytes()
        require(digest(data) == source['sha256'] and re.search(rb'(?im)^\s*unit\s+' + unit.encode('ascii') + rb'\s*;', data),
                'Different source-owned Pascal unit')
        artifacts = next((pair for recipe, pair in cache if recipe == settings), None)
        if artifacts is None:
            artifacts = base.shared.compile_owned(base.helper, work / slug, settings)
            cache.append((settings, artifacts))
        compiled, detail = artifacts
        entries = base.map_entries(detail, compiled)
        named = defaultdict(set)
        for item in entries:
            named[item['segment'], item['symbol'].casefold()].add(item['address'])
        ci, = named[1, f'{slug}.{slug}']
        cf, = named[1, f'{slug}.finalization']
        finally_at, = named[1, 'system.@handlefinally']
        table, pairs = select_table(compiled, [ci])
        slot = pairs.index((ci, cf))
        native_table, native_pairs = select_table(native, [initializer], NATIVE_STARTUP_TABLE)
        require(native_pairs.index((initializer, va)) == native_slot
                and (ci, cf, slot) == (old['compiled_initializer'], old['compiled_finalizer'], old['compiled_unit_index']),
                'Different paired startup slot')
        initializer_code = image_bytes(compiled, ci, previous['size'])
        require(replay_link(initializer_code, ci, compiled, initializer, old)
                == image_bytes(native, initializer, previous['size']), 'Different admitted initializer replay')
        native_counter = counter(native, initializer, va)
        compiled_counter = counter(compiled, ci, cf)
        require(native_counter == counter_address, 'Different native unit counter')
        compiled_refs = shared.startup_ownership(compiled, table, slot, (ci, cf), (previous['size'], SIZE))
        native_refs = shared.startup_ownership(native, native_table, native_slot, (initializer, va), (previous['size'], SIZE))
        bounds = base.MapBounds(detail, compiled, entries)
        upper, = [hi for lo, hi in bounds.contributions[slug] if lo <= cf < hi]
        n = bisect_right(bounds.points, cf)
        if n < len(bounds.points):
            upper = min(upper, bounds.points[n])
        code, fields = base.bounded_body(compiled, cf, upper, profile='recovery', finally_handlers=(finally_at,))
        original, nfields = base.bounded_body(native, va, va + SIZE, profile='recovery', finally_handlers=(shared.FINALLY,))
        require(len(code) == len(original) == SIZE, 'Different finalizer CFG extent')
        patches = prove_body(code, cf, compiled, original, va, native,
                             {finally_at: shared.FINALLY, compiled_counter: native_counter}, finally_handlers=(shared.FINALLY,))
        link = dict(compiled_va=cf, native_va=va, size=SIZE, compiled_sha256=digest(code), native_sha256=digest(original),
                    cfg_profile=PROFILE, unit_role='finalization', compiled_finally_handlers=[finally_at],
                    compiled_unit_index=slot, compiled_initializer=ci, compiled_finalizer=cf,
                    instruction_sizes=[item.size for item in decode(code, cf)], patches=patches)
        require(replay_link(code, cf, compiled, va, link) == original, 'Different exact counter replay')
        record = dict(va=va, size=SIZE, unit=unit, name='Finalization', map_symbol=f'{unit}.{unit}', indexed_bytes=SIZE,
                      baseline_sha256=link['native_sha256'], link_proof=link, instructions=len(link['instruction_sizes']),
                      file_offset=native.get_offset_from_rva(va - project['image_base']))
        require(resolve_layer(MapBindings(detail, compiled), compiled, [record]) == {va: cf}, 'Different production MAP route')
        layers.append(dict(settings, module=f'{MODULE}-{slug}', functions=[record],
                           claim='Exact Delphi startup-unit reference-counter finalization.'))
        bodies.append(dict(link, va=va, symbol=f'{unit}.Finalization', indexed_bytes=SIZE, outside_index_bytes=0,
                           code=code.hex(), native=original.hex(), native_chunks=[dict(start=va, end=va + SIZE)],
                           source=dict(path=source['path'], scope=unit), status='full_pascal_exact',
                           graph=shared.body_graph(code, cf, upper, fields),
                           native_graph=shared.body_graph(original, va, va + SIZE, nfields),
                           ownership=dict(native_slot=native_slot, compiled_slot=slot, native_counter=native_counter,
                                          compiled_counter=compiled_counter, native_startup_references=native_refs,
                                          compiled_startup_references=compiled_refs)))
    return layers, bodies


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    args = parser.parse_args()
    manifest_path = PROJECT / 'project.json'
    project = read(manifest_path)
    expected = [dict(va=va, ranges=[[va, va + SIZE]]) for _, va, _, _, _ in UNITS]
    require(read(HERE / 'cases.json')['targets'] == expected, 'Different reserved native slots')
    proof_path, pins_path = HERE / 'proof.json', HERE / 'inputs-sha256.json'
    proof_ref = proof_path.relative_to(ROOT).as_posix()
    ledger = {row['va']: row for row in read(ROOT / 'recovery/accepted.json')['functions']
              if proof_ref not in row['proof_sources']}
    ready = [layer for layer in project['pascal_layers'] if layer.get('module', '').startswith(MODULE + '-')]
    occupied = [span for row in ledger.values() for span in row['ranges']]
    occupied.extend((row['va'], row['va'] + row['size']) for layer in [project['pascal'], *project['pascal_layers']]
                    if layer not in ready for row in layer['functions'])
    names, _, historical, _ = names_and_bounds()
    catalog = {row['va']: row for row in read(INDEX)['rows']}
    for unit, va, initial, _, _ in UNITS:
        indexed = [(part['start'], part['end']) for part in catalog[va]['ranges']]
        overlaps = [(lo, hi, owner) for lo, hi, owner in historical if va < hi and lo < va + SIZE]
        require(initial in ledger and names[f'{unit.casefold()}.finalization'] == {va}
                and indexed == [(va, va + SIZE)] and overlaps == [(va, va + SIZE, va)]
                and not any(va < hi and lo < va + SIZE for lo, hi in occupied),
                f'Different native interval ownership for {unit}')
    native = base.engine.load_image()
    require(digest(native.__data__) == BASELINE, 'Different pinned native input')
    with tempfile.TemporaryDirectory(prefix='synctr-', dir=ROOT / '.local') as stage:
        layers, bodies = measure(project, native, UNITS, Path(stage))
    total = len(bodies) * SIZE
    report = dict(module=MODULE, functions=bodies, accepted_count=len(bodies), full_native_bytes=total,
                  indexed_bytes=total, outside_index_bytes=0, source_edit_completed=False, runtime_tested=False,
                  pins=dict(binary_sha256=BASELINE, index_sha256=digest(shared.FIXED_INDEX.read_bytes())))
    pins = read(PREVIOUS / 'inputs-sha256.json')
    for source in (Path(__file__), HERE / 'cases.json', PREVIOUS / 'verify.py', PREVIOUS / 'inputs-sha256.json'):
        pins[source.relative_to(ROOT).as_posix()] = digest(source.read_bytes())
    pins.update({'decomp/recovered/' + item['path']: item['sha256'] for layer in layers for item in layer['sources']})
    data, pin_data = base.encode(report), base.encode(pins)
    if args.install:
        require(not ready and not proof_path.exists() and not pins_path.exists(), 'Already installed')
        project['pascal_layers'].extend(layers)
        proof_path.write_bytes(data)
        pins_path.write_bytes(pin_data)
        manifest_path.write_bytes(base.v.ENC(project))
    else:
        require(ready == layers and proof_path.read_bytes() == data and pins_path.read_bytes() == pin_data,
                'Different installed unit-counter proof')
    print(f'{len(bodies)} exact Delphi finalizers, {total} source-owned bytes')


if __name__ == '__main__':
    main()
