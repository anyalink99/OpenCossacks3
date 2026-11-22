"""Recompile and replay stock Delphi unit counter initialization and finalization."""
import argparse
from bisect import bisect_right
from collections import defaultdict
import importlib.util
from pathlib import Path
import re
import tempfile


HERE = Path(__file__).resolve().parent
MODULE = HERE.name
PREVIOUS = HERE.parent / 'synedit-tnt-counter-finalization-20261122'
spec = importlib.util.spec_from_file_location('_verified_counter_contract', PREVIOUS / 'verify.py')
previous = importlib.util.module_from_spec(spec)
spec.loader.exec_module(previous)
ROOT, PROJECT, base, digest, read = previous.ROOT, previous.PROJECT, previous.base, previous.digest, previous.read
shared, require = previous.shared, previous.require

from address_link import decode, prove_body, replay_link
from d7_unit_lifecycle import NATIVE_STARTUP_TABLE, PROFILE, resolve_layer, select_table
from map_binding import MapBindings
from recovery_scan_inputs import BASELINE, INDEX, names_and_bounds


ROLES = (('initialization', 8), ('finalization', previous.SIZE))


def check_ownership(project, cases, ready, proof_path):
    reference = proof_path.relative_to(ROOT).as_posix()
    ledger = read(ROOT / 'recovery/accepted.json')['functions']
    occupied = [(lo, hi) for row in ledger if reference not in row['proof_sources'] for lo, hi in row['ranges']]
    occupied.extend((row['va'], row['va'] + row['size'])
                    for layer in (project['pascal'], *project['pascal_layers']) if layer not in ready
                    for row in layer['functions'])
    names, _, historical, _ = names_and_bounds()
    catalogue = {row['va']: row for row in read(INDEX)['rows']}
    require(len({entry for case in cases for entry in case[3:5]}) == 2 * len(cases), 'Duplicate paired entry')
    fixed = {}
    expected = []
    for _, unit, _, ni, nf, _ in cases:
        for (role, size), va in zip(ROLES, (ni, nf)):
            spans = [(lo, hi, owner) for lo, hi, owner in historical if va < hi and lo < va + size]
            indexed = [(part['start'], part['end']) for part in catalogue.get(va, {}).get('ranges', ())]
            candidate = [tuple(part) for part in catalogue.get(va, {}).get('candidate_ranges', ())]
            require(not spans or spans == [(va, va + size, va)], f'Different indexed interval for {unit}.{role}')
            require(not indexed or indexed == [(va, va + size)], f'Catalogued span differs for {unit}.{role}')
            require(not candidate or candidate == [(va, va + size)], f'Candidate span differs for {unit}.{role}')
            require(not indexed or bool(spans), f'Uncorroborated indexed span for {unit}.{role}')
            symbol = f'{unit.casefold()}.{role}'
            require(symbol not in names or names[symbol] == {va}, f'Different native owner for {unit}.{role}')
            require(not any(va < hi and lo < va + size for lo, hi in occupied), f'Occupied interval for {unit}.{role}')
            fixed[va] = size if spans else 0
            expected.append(dict(va=va, ranges=[[va, va + size]]))
    return fixed, sorted(expected, key=lambda target: target['va'])


def measure_carrier(project, carrier, cases, work, native, native_table, native_pairs, fixed):
    seed, = [layer for layer in project['pascal_layers'] if layer.get('module') == carrier]
    settings = {key: value for key, value in seed.items() if key not in ('module', 'functions', 'claim', 'skipped')}
    compiled, detail = base.shared.compile_owned(base.helper, work / carrier, settings)
    entries = base.map_entries(detail, compiled)
    named = defaultdict(set)
    for entry in entries:
        named[entry['segment'], entry['symbol'].casefold()].add(entry['address'])
    finally_at, = named[1, 'system.@handlefinally']
    bounds = base.MapBounds(detail, compiled, entries)
    records, bodies = [], []
    for _, unit, native_slot, ni, nf, native_counter in cases:
        slug = unit.casefold()
        source, = [item for item in settings['sources'] if Path(item['path']).name.casefold() == f'{slug}.pas']
        data = (PROJECT / source['path']).read_bytes()
        require(digest(data) == source['sha256'] and re.search(rb'(?im)^\s*unit\s+' + unit.encode('ascii') + rb'\s*;', data),
                f'Different Pascal declaration for {unit}')
        ci, = named[1, f'{slug}.{slug}']
        cf, = named[1, f'{slug}.finalization']
        table, pairs = select_table(compiled, [ci])
        slot = pairs.index((ci, cf))
        require(native_pairs[native_slot] == (ni, nf) and nf + previous.SIZE <= ni, f'Different native startup pair for {unit}')
        require(previous.counter(native, ni, nf) == native_counter, f'Different native counter for {unit}')
        compiled_counter = previous.counter(compiled, ci, cf)
        native_refs = shared.startup_ownership(native, native_table, native_slot, (ni, nf), (8, previous.SIZE))
        compiled_refs = shared.startup_ownership(compiled, table, slot, (ci, cf), (8, previous.SIZE))
        for (role, size), va, address in zip(ROLES, (ni, nf), (ci, cf)):
            upper, = [hi for lo, hi in bounds.contributions[slug] if lo <= address < hi]
            next_label = bisect_right(bounds.points, address)
            if next_label < len(bounds.points):
                upper = min(upper, bounds.points[next_label])
            final = role == 'finalization'
            handlers, native_handlers = ([finally_at], [shared.FINALLY]) if final else ([], [])
            code, fields = base.bounded_body(compiled, address, upper, profile='recovery', finally_handlers=handlers)
            original, native_fields = base.bounded_body(native, va, va + size, profile='recovery', finally_handlers=native_handlers)
            require(len(code) == len(original) == size, f'Different CFG extent for {unit}.{role}')
            bindings = {compiled_counter: native_counter}
            if final:
                bindings[finally_at] = shared.FINALLY
            patches = prove_body(code, address, compiled, original, va, native, bindings, finally_handlers=native_handlers)
            link = dict(compiled_va=address, native_va=va, size=size, compiled_sha256=digest(code),
                        native_sha256=digest(original), cfg_profile=PROFILE, unit_role=role,
                        compiled_finally_handlers=handlers, compiled_unit_index=slot, compiled_initializer=ci,
                        compiled_finalizer=cf, instruction_sizes=[item.size for item in decode(code, address)], patches=patches)
            require(replay_link(code, address, compiled, va, link) == original, f'Different byte replay for {unit}.{role}')
            records.append(dict(va=va, size=size, unit=unit, name=role.capitalize(), map_symbol=f'{unit}.{unit}',
                                indexed_bytes=fixed[va], baseline_sha256=link['native_sha256'], link_proof=link,
                                instructions=len(link['instruction_sizes']),
                                file_offset=native.get_offset_from_rva(va - project['image_base'])))
            bodies.append(dict(link, va=va, symbol=f'{unit}.{role.capitalize()}', indexed_bytes=fixed[va],
                               outside_index_bytes=size - fixed[va], code=code.hex(), native=original.hex(),
                               native_chunks=[dict(start=va, end=va + size)], status='full_pascal_exact',
                               source=dict(path=source['path'], scope=unit),
                               graph=shared.body_graph(code, address, upper, fields),
                               native_graph=shared.body_graph(original, va, va + size, native_fields),
                               ownership=dict(native_slot=native_slot, compiled_slot=slot, native_counter=native_counter,
                                              compiled_counter=compiled_counter, native_startup_references=native_refs,
                                              compiled_startup_references=compiled_refs)))
    mapped = MapBindings(detail, compiled)
    require(resolve_layer(mapped, compiled, records) == {row['va']: row['link_proof']['compiled_va'] for row in records},
            f'Different production MAP dispatch for {carrier}')
    layer = dict(settings, module=f'{MODULE}-{carrier}', functions=records,
                 claim='Delphi startup counter lifecycle with paired unit ownership and exact replay.')
    return layer, bodies


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    args = parser.parse_args()
    manifest_path = PROJECT / 'project.json'
    proof_path, pins_path = HERE / 'proof.json', HERE / 'inputs-sha256.json'
    project = read(manifest_path)
    ready = [layer for layer in project['pascal_layers'] if layer.get('module', '').startswith(MODULE + '-')]
    spec = read(HERE / 'cases.json')
    fixed, expected = check_ownership(project, spec['cases'], ready, proof_path)
    require(spec['targets'] == expected, 'Different reserved startup intervals')
    native = base.engine.load_image()
    require(digest(native.__data__) == BASELINE, 'Different pinned native input')
    native_table, native_pairs = select_table(native, [case[3] for case in spec['cases']], NATIVE_STARTUP_TABLE)
    grouped = defaultdict(list)
    for case in spec['cases']:
        grouped[case[0]].append(case)
    layers, bodies = [], []
    with tempfile.TemporaryDirectory(prefix='pairctr-', dir=ROOT / '.local') as stage:
        for carrier, cases in grouped.items():
            layer, proofs = measure_carrier(project, carrier, cases, Path(stage), native, native_table, native_pairs, fixed)
            layers.append(layer)
            bodies.extend(proofs)
    total = sum(row['size'] for row in bodies)
    indexed = sum(fixed.values())
    report = dict(module=MODULE, functions=bodies, accepted_count=len(bodies), full_native_bytes=total,
                  indexed_bytes=indexed, outside_index_bytes=total - indexed,
                  source_edit_completed=False, runtime_tested=False,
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
                'Different installed counter-pair proof')
    print(f'{len(bodies)} exact Delphi lifecycle bodies, {total} source-owned bytes ({indexed} indexed)')


if __name__ == '__main__':
    main()
