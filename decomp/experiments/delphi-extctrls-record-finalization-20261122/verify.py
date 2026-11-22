"""Prove Delphi managed-record array cleanup in already bound startup units."""
import argparse
from bisect import bisect_right
from collections import defaultdict
import importlib.util
from pathlib import Path
import re
import tempfile


HERE = Path(__file__).resolve().parent
PEER = HERE.parent / 'delphi-registry-close-lifecycle-20261122'
spec = importlib.util.spec_from_file_location('registry_startup_witness', PEER / 'verify.py')
shared = importlib.util.module_from_spec(spec)
spec.loader.exec_module(shared)
from pascal_batch import ROOT, PROJECT, base, digest, read
from recovery_scan_inputs import BASELINE, INDEX, names_and_bounds
from address_link import ansi_literal, decode, has_relocation, image_bytes, prove_body, relocation_types, replay_link
from d7_unit_lifecycle import NATIVE_STARTUP_TABLE, PROFILE, resolve_layer, select_table
from map_binding import MapBindings


UNITS = {
    'ExtCtrls': dict(path='pascal-vcl-142/ExtCtrls.pas', array='ColorToPretyName',
                     count=47, source_name='clName', native_array=0x8F36B0, native_slot=59, initializer=0x445FAC),
}


def descriptor(image, cell):
    """Read managed record RTTI and its one field of RTL AnsiString type."""
    types = relocation_types(image)
    at = shared.word(image, cell)
    prefix = b'\x0e\x0eTIdentMapEntry'
    raw = image_bytes(image, at, len(prefix) + 16)
    assert raw.startswith(prefix)
    offset = len(prefix)
    assert raw[offset:offset + 8] == bytes.fromhex('0800000001000000')
    assert raw[offset + 12:] == bytes.fromhex('04000000')
    member = shared.word(image, at + offset + 8)
    text_type = shared.word(image, member)
    assert all(types.get(site) == 3 for site in (cell, at + offset + 8, member))
    assert image_bytes(image, text_type, 8) == b'\x0a\x06String'
    assert not has_relocation(image, text_type, 8)
    return dict(cell=cell, record_type=at, member_cell=member, member_type=text_type)


def entries(image, array, count):
    relocation = relocation_types(image)
    section = shared.section(image, array)
    assert section.Characteristics & 0x80000000
    assert shared.section(image, array + count * 8 - 1) is section
    result = []
    for i in range(count):
        at = array + i * 8
        value, pointer = shared.word(image, at), shared.word(image, at + 4)
        assert not has_relocation(image, at, 4)
        if pointer:
            assert relocation.get(at + 4) == 3
            raw = ansi_literal(image, pointer)
            assert raw is not None
            name = raw[8:-1].decode('ascii')
        else:
            assert not has_relocation(image, at + 4, 4)
            name = None
        result.append([value, name])
    return result


def storage(image, init, fini, array, count):
    relocations = relocation_types(image)
    raw = image_bytes(image, fini, 69)
    assert raw[17:19] == b'\xff\x05' and raw[25] == 0xb8 and raw[30] == 0xb9 and raw[35:37] == b'\x8b\x15'
    assert shared.word(image, fini + 26) == array
    assert shared.word(image, fini + 31) == count
    assert image_bytes(image, init, 2) == b'\x83\x2d'
    counter = shared.word(image, fini + 19)
    assert shared.word(image, init + 2) == counter
    section = shared.section(image, counter)
    assert section.Characteristics & 0x80000000 and counter % 4 == 0
    assert all(relocations.get(at) == 3 for at in (fini + 19, fini + 26, fini + 37, init + 2))
    return dict(counter=counter, data=array, descriptor=descriptor(image, shared.word(image, fini + 37)))


def prove(case, project, seed, accepted, native, names, work):
    unit = case['unit']
    slug = unit.casefold()
    meta = UNITS[unit]
    va, size = case['va'], case['size']
    assert size == 69 and names[slug + '.finalization'] == {va}
    catalog, = (q for q in read(INDEX)['rows'] if q['va'] == va)
    assert catalog['candidate_ranges'] == [[va, va + size]]
    assert str(va) not in read(shared.FIXED_INDEX)['ranges']
    _, _, spans, _ = names_and_bounds()
    assert not any(a < va + size and va < b for a, b, owner in spans)
    ni = meta['initializer']
    prior, = [row for row in seed['functions'] if row['va'] == ni]
    old = prior['link_proof']
    assert old['cfg_profile'] == PROFILE and old['unit_role'] == 'initialization'
    assert accepted[ni]['ranges'] == [[ni, ni + prior['size']]]
    settings = {key: val for key, val in seed.items() if key not in ('module', 'functions', 'claim', 'skipped')}
    source, = [q for q in settings['sources'] if q['path'] == meta['path']]
    relevant = (PROJECT / source['path']).read_text(encoding='latin1')
    decl, = re.finditer(rf"(?m)^\s*{meta['array']}: array\[0\.\.{meta['count'] - 1}\] of TIdentMapEntry = \(", relevant)
    items = relevant[decl.end():].split(');', 1)[0]
    assert len(re.findall(r'\(Value:', items)) == meta['count']
    assert items.count('Name: ' + meta['source_name']) == meta['count']

    compiled, map_text = base.shared.compile_owned(base.helper, work, settings)
    entries_compiled = base.map_entries(map_text, compiled)
    named = defaultdict(set)
    for row in entries_compiled:
        named[row['segment'], row['symbol'].casefold()].add(row['address'])
    ci, = named[1, slug + '.' + slug]
    cf, = named[1, slug + '.finalization']
    array, = named[2, slug + '.' + meta['array'].casefold()]
    ct, cps = select_table(compiled, [ci])
    nt, nps = select_table(native, [ni], NATIVE_STARTUP_TABLE)
    cslot = cps.index((ci, cf))
    nslot = nps.index((ni, va))
    assert nslot == meta['native_slot']
    assert (ci, cf, cslot) == (old['compiled_initializer'], old['compiled_finalizer'], old['compiled_unit_index'])
    init_code = image_bytes(compiled, ci, prior['size'])
    assert replay_link(init_code, ci, compiled, ni, old) == image_bytes(native, ni, prior['size'])
    cs = storage(compiled, ci, cf, array, meta['count'])
    ns = storage(native, ni, va, meta['native_array'], meta['count'])
    cdata = entries(compiled, array, meta['count'])
    ndata = entries(native, meta['native_array'], meta['count'])
    assert cdata == ndata
    assert all(name is None for _, name in ndata)
    sizes = (prior['size'], size)
    cr = shared.startup_ownership(compiled, ct, cslot, (ci, cf), sizes)
    nr = shared.startup_ownership(native, nt, nslot, (ni, va), sizes)

    cf_handle, = named[1, 'system.@handlefinally']
    cf_finalize, = named[1, 'system.@finalizearray']
    assert names['system.@handlefinally'] == {shared.FINALLY}
    assert read(shared.INTRINSICS)['System.@FinalizeArray'] == shared.FINALIZE_ARRAY
    for image, target in ((compiled, cf_finalize), (native, shared.FINALIZE_ARRAY)):
        assert image_bytes(image, target, len(shared.FINALIZE_PREFIX)) == shared.FINALIZE_PREFIX
    known = {cf_handle: shared.FINALLY, cf_finalize: shared.FINALIZE_ARRAY,
             cs['counter']: ns['counter'], cs['data']: ns['data'],
             cs['descriptor']['cell']: ns['descriptor']['cell']}
    bounds = base.MapBounds(map_text, compiled, entries_compiled)
    upper, = [hi for lo, hi in bounds.contributions[slug] if lo <= cf < hi]
    i = bisect_right(bounds.points, cf)
    if i < len(bounds.points):
        upper = min(upper, bounds.points[i])
    cbody, cfields = base.bounded_body(compiled, cf, upper, profile='recovery', finally_handlers=(cf_handle,))
    nbody, nfields = base.bounded_body(native, va, va + size, profile='recovery', finally_handlers=(shared.FINALLY,))
    assert len(cbody) == len(nbody) == size
    patches = prove_body(cbody, cf, compiled, nbody, va, native, known, finally_handlers=(shared.FINALLY,))
    receipt = dict(compiled_va=cf, native_va=va, size=size, compiled_sha256=digest(cbody),
                   native_sha256=digest(nbody), cfg_profile=PROFILE, unit_role='finalization',
                   compiled_finally_handlers=[cf_handle], compiled_unit_index=cslot,
                   compiled_initializer=ci, compiled_finalizer=cf,
                   instruction_sizes=[op.size for op in decode(cbody, cf)], patches=patches)
    assert replay_link(cbody, cf, compiled, va, receipt) == nbody
    record = dict(va=va, size=size, unit=unit, name='Finalization', map_symbol=unit + '.' + unit,
                  baseline_sha256=receipt['native_sha256'], indexed_bytes=0, link_proof=receipt,
                  file_offset=native.get_offset_from_rva(va - project['image_base']),
                  instructions=len(receipt['instruction_sizes']))
    assert resolve_layer(MapBindings(map_text, compiled), compiled, [record]) == {va: cf}
    public = dict(receipt, va=va, symbol=unit + '.Finalization', indexed_bytes=0, outside_index_bytes=size,
                  native_chunks=[dict(start=va, end=va + size)], code=cbody.hex(), native=nbody.hex(),
                  status='full_pascal_exact', graph=shared.body_graph(cbody, cf, upper, cfields),
                  native_graph=shared.body_graph(nbody, va, va + size, nfields),
                  source=dict(path=source['path'], scope=meta['array'],
                              declaration_line=relevant.count('\n', 0, decl.start()) + 1),
                  ownership=dict(carrier=seed['module'], distinct_record_count=meta['count'], entries=ndata,
                                 initial_proof=accepted[ni]['proof_sources'], compiled_table=ct, native_table=nt,
                                 native_unit_index=nslot, compiled_unit_index=cslot,
                                 compiled_startup_references=cr, native_startup_references=nr,
                                 compiled_storage=cs, native_storage=ns))
    print('proved', hex(va), size, public['symbol'], flush=True)
    return dict(settings, module=HERE.name + '-' + slug, functions=[record],
                claim='Editable managed record array cleanup bound by the admitted paired startup slot.'), public


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    args = parser.parse_args()
    project = read(PROJECT / 'project.json')
    cases = read(HERE / 'cases.json')
    module_names = {HERE.name + '-' + case['unit'].casefold() for case in cases}
    prior = [row for row in project['pascal_layers'] if row.get('module') in module_names]
    proof_path, pin_path = HERE / 'proof.json', HERE / 'inputs-sha256.json'
    assert not args.install or not (prior or proof_path.exists() or pin_path.exists())
    proof_ref = proof_path.relative_to(ROOT).as_posix()
    accepted = {row['va']: row for row in read(ROOT / 'recovery/accepted.json')['functions']
                if proof_ref not in row['proof_sources']}
    occupied = [(a, b) for row in accepted.values() for a, b in row['ranges']]
    occupied.extend((row['va'], row['va'] + row['size']) for layer in (project['pascal'], *project['pascal_layers'])
                    if layer not in prior for row in layer['functions'])
    names, _, _, _ = names_and_bounds()
    native = base.engine.load_image()
    assert digest(native.__data__) == BASELINE
    layers, bodies = [], []
    with tempfile.TemporaryDirectory(prefix='managed-records-', dir=ROOT / '.local') as tmp:
        for case in cases:
            start, end = case['va'], case['va'] + case['size']
            assert not any(a < end and start < b for a, b in occupied)
            occupied.append((start, end))
            initializer = UNITS[case['unit']]['initializer']
            seed, = (layer for layer in project['pascal_layers']
                     if any(row['va'] == initializer for row in layer['functions']))
            layer, body = prove(case, project, seed, accepted, native, names, Path(tmp) / case['unit'])
            layers.append(layer)
            bodies.append(body)
    total = sum(row['size'] for row in bodies)
    report = dict(module=HERE.name, accepted_count=len(bodies), full_native_bytes=total, indexed_bytes=0,
                  outside_index_bytes=total, source_edit_completed=False, runtime_tested=False, functions=bodies,
                  pins=dict(binary_sha256=BASELINE, index_sha256=digest(shared.FIXED_INDEX.read_bytes())))
    pins = read(PEER / 'inputs-sha256.json')
    for path in (Path(__file__), HERE / 'cases.json', PEER / 'verify.py'):
        pins[path.relative_to(ROOT).as_posix()] = digest(path.read_bytes())
    for layer in layers:
        pins.update({'decomp/recovered/' + s['path']: s['sha256'] for s in layer['sources']})
    data, pin_data = base.encode(report), base.encode(pins)
    if args.install:
        project['pascal_layers'].extend(layers)
        manifest = base.v.ENC(project)
        proof_path.write_bytes(data)
        pin_path.write_bytes(pin_data)
        (PROJECT / 'project.json').write_bytes(manifest)
    else:
        assert prior == layers and proof_path.read_bytes() == data and pin_path.read_bytes() == pin_data
    print(f'{len(bodies)} verified Delphi bodies / {total} source bytes / {total} outside the fixed index')


if __name__ == '__main__':
    main()
