"""Rebuild the managed Delphi startup pair in IniFiles and TypInfo."""
import argparse
from bisect import bisect_right
from collections import defaultdict
import importlib.util
from pathlib import Path
import re
import tempfile


HERE = Path(__file__).resolve().parent
PEER = HERE.parent / 'delphi-registry-close-lifecycle-20261122'
spec = importlib.util.spec_from_file_location('managed_registry_lifecycle', PEER / 'verify.py')
shared = importlib.util.module_from_spec(spec)
spec.loader.exec_module(shared)
from pascal_batch import ROOT, PROJECT, base, digest, read, recipe
from recovery_scan_inputs import BASELINE, INDEX, names_and_bounds
from address_link import ansi_literal, decode, has_relocation, image_bytes, prove_body, relocation_types, replay_link
from d7_unit_lifecycle import NATIVE_STARTUP_TABLE, PROFILE, resolve_layer, select_table
from map_binding import MapBindings


SLUG = 'pascal-rtl-ini-typinfo-lifecycle'
ENTRY = 'ManagedUnitsProbe.dpr'
INI = SLUG + '/IniFiles.pas'
TYP = 'pascal-fast-rtl-123/TypInfo.pas'
UNITS = {
    'IniFiles': dict(path=INI, slot=62, array='Values', array_va=0x8F3870, ordinal=25, values=['0', '1']),
    'TypInfo': dict(path=TYP, slot=35, array='BooleanIdents', array_va=0x8F3174, ordinal=35,
                    values=['False', 'True'], separate='DotSep', separate_va=0x8F317C),
}


def managed_array(image, init, fini, array, spec, scalar):
    relocation = relocation_types(image)
    prefix = image_bytes(image, init, 8)
    assert prefix[:2] == b'\x83\x2d' and prefix[6:] == b'\x01\xc3'
    assert image_bytes(image, fini + 17, 2) == b'\xff\x05'
    counter = shared.word(image, init + 2)
    assert counter == shared.word(image, fini + 19)
    section = shared.section(image, counter)
    assert section.Characteristics & 0x80000000 and counter % 4 == 0
    assert not has_relocation(image, counter, 4)
    if counter - image.OPTIONAL_HEADER.ImageBase < section.VirtualAddress + section.SizeOfRawData:
        assert shared.word(image, counter) == 0
    body_at = fini + spec['ordinal']
    cleanup = image_bytes(image, body_at, 16)
    assert cleanup[0] == 0xb8 and cleanup[5:12] == bytes.fromhex('b9020000008b15')
    assert shared.word(image, body_at + 1) == array
    assert shared.section(image, array).Characteristics & 0x80000000
    desc_cell = shared.word(image, body_at + 12)
    descriptor = shared.word(image, desc_cell)
    assert image_bytes(image, descriptor, 8) == b'\x0a\x06String'
    assert not has_relocation(image, descriptor, 8) and not shared.section(image, descriptor).Characteristics & 0x80000000
    fields = [init + 2, fini + 19, body_at + 1, body_at + 12, desc_cell, array, array + 4]
    cells = [array, array + 4]
    values = list(spec['values'])
    if scalar:
        assert shared.word(image, fini + 26) == scalar == array + 8
        assert shared.section(image, scalar).Characteristics & 0x80000000
        fields += [fini + 26, scalar]
        cells.append(scalar)
        values.append('.')
    assert all(relocation.get(at) == 3 for at in fields)
    for cell, value in zip(cells, values):
        literal = ansi_literal(image, shared.word(image, cell))
        assert literal == b'\xff' * 4 + len(value).to_bytes(4, 'little') + value.encode('ascii') + b'\0'
    return dict(counter=counter, array=array, scalar=scalar, desc_cell=desc_cell, descriptor=descriptor, text=values)


def symbols(rows):
    result = defaultdict(set)
    for row in rows:
        result[row['segment'], row['symbol'].casefold()].add(row['address'])
    return result


def setup_units(c, n, mapped, names, lines, cases):
    initializers = [next(iter(mapped[1, unit.casefold() + '.' + unit.casefold()])) for unit in UNITS]
    ct, cp = select_table(c, initializers)
    nt, np = select_table(n, [], NATIVE_STARTUP_TABLE)
    states = {}
    for unit, spec in UNITS.items():
        slug = unit.casefold()
        ci, = mapped[1, f'{slug}.{slug}']
        cf, = mapped[1, slug + '.finalization']
        ni, = names[slug + '.initialization']
        nf, = names[slug + '.finalization']
        cslot = cp.index((ci, cf))
        nslot = np.index((ni, nf))
        assert nslot == spec['slot']
        sizes = tuple(next(q['size'] for q in cases if q['va'] == va) for va in (ni, nf))
        compiled_refs = shared.startup_ownership(c, ct, cslot, (ci, cf), sizes)
        native_refs = shared.startup_ownership(n, nt, nslot, (ni, nf), sizes)
        array, = mapped[2, slug + '.' + spec['array'].casefold()]
        separate = 0
        if 'separate' in spec:
            separate, = mapped[2, slug + '.' + spec['separate'].casefold()]
        cs = managed_array(c, ci, cf, array, spec, separate)
        ns = managed_array(n, ni, nf, spec['array_va'], spec, spec.get('separate_va', 0))
        known = {cs[key]: ns[key] for key in ('counter', 'array', 'desc_cell')}
        if separate:
            known[separate] = spec['separate_va']
        path = PROJECT / spec['path']
        text = path.read_text(encoding='latin1')
        declaration, = re.finditer(
            rf"(?m)^  {spec['array']}: array ?\[Boolean\] of string = "
            rf"\('{spec['values'][0]}', '{spec['values'][1]}'\);$", text)
        end, = re.finditer(r'^end\.$', text, re.M)
        end_line = text.count('\n', 0, end.start()) + 1
        assert end_line in {line for at, line in lines[slug] if ci <= at < ci + 8}
        source = dict(path=spec['path'], declaration_line=text.count('\n', 0, declaration.start()) + 1,
                      map_end_line=end_line)
        if separate:
            dot, = re.finditer(r"(?m)^  DotSep: string = '\.';$", text)
            source['scalar_line'] = text.count('\n', 0, dot.start()) + 1
        states[unit] = dict(known=known, source=source, compiled=dict(table=ct, slot=cslot,
            init=ci, final=cf, references=compiled_refs, storage=cs), native=dict(table=nt, slot=nslot,
            init=ni, final=nf, references=native_refs, storage=ns))
    return states


def prove(project, settings, cases, build):
    n = base.engine.load_image()
    assert digest(n.__data__) == BASELINE
    c, text = base.shared.compile_owned(base.helper, build, settings)
    entries = base.map_entries(text, c)
    mapped = symbols(entries)
    names, _, spans, _ = names_and_bounds()
    bounds = base.MapBounds(text, c, entries)
    states = setup_units(c, n, mapped, names, base.engine.line_tables(text, c), cases)
    finally_handler, = mapped[1, 'system.@handlefinally']
    finalize_array, = mapped[1, 'system.@finalizearray']
    string_clear, = mapped[1, 'system.@lstrclr']
    assert names['system.@handlefinally'] == {shared.FINALLY}
    assert names['system.@lstrclr'] == {0x405400}
    assert read(shared.INTRINSICS)['System.@FinalizeArray'] == shared.FINALIZE_ARRAY
    for pe, at in ((c, finalize_array), (n, shared.FINALIZE_ARRAY)):
        assert image_bytes(pe, at, len(shared.FINALIZE_PREFIX)) == shared.FINALIZE_PREFIX
    known_abi = {finally_handler: shared.FINALLY, finalize_array: shared.FINALIZE_ARRAY, string_clear: 0x405400}
    report_ref = (HERE / 'proof.json').relative_to(ROOT).as_posix()
    occupied = [(a, b) for q in read(ROOT / 'recovery/accepted.json')['functions']
                if report_ref not in q['proof_sources'] for a, b in q['ranges']]
    occupied.extend((row['va'], row['va'] + row['size']) for layer in (project['pascal'], *project['pascal_layers'])
                    if layer.get('module') != HERE.name for row in layer['functions'])
    catalog = {q['va']: q for q in read(INDEX)['rows'] if q['va'] in {r['va'] for r in cases}}
    fixed = read(shared.FIXED_INDEX)['ranges']
    records, bodies = [], []
    for case in cases:
        va, size, unit, role = (case[key] for key in ('va', 'size', 'unit', 'role'))
        end = va + size
        name = unit + '.' + role.capitalize()
        assert names[name.casefold()] == {va} and str(va) not in fixed
        assert catalog[va]['candidate_ranges'] == [[va, end]]
        assert not any(a < end and va < b for a, b in occupied)
        assert not any(a < end and va < b and owner != va for a, b, owner in spans)
        state = states[unit]
        cstartup, nstartup = state['compiled'], state['native']
        key = 'init' if role == 'initialization' else 'final'
        ca = cstartup[key]
        assert nstartup[key] == va
        upper, = [hi for lo, hi in bounds.contributions[unit.casefold()] if lo <= ca < hi]
        i = bisect_right(bounds.points, ca)
        if i < len(bounds.points):
            upper = min(upper, bounds.points[i])
        code, cf = base.bounded_body(c, ca, upper, profile='recovery', finally_handlers=(finally_handler,))
        raw, nf = base.bounded_body(n, va, end, profile='recovery', finally_handlers=(shared.FINALLY,))
        assert len(code) == len(raw) == size, (name, len(code), len(raw), size)
        patches = prove_body(code, ca, c, raw, va, n, known_abi | state['known'], finally_handlers=(shared.FINALLY,))
        receipt = dict(compiled_va=ca, native_va=va, size=size, compiled_sha256=digest(code),
                       native_sha256=digest(raw), instruction_sizes=[op.size for op in decode(code, ca)],
                       compiled_finally_handlers=[finally_handler], patches=patches, cfg_profile=PROFILE, unit_role=role,
                       compiled_unit_index=cstartup['slot'], compiled_initializer=cstartup['init'],
                       compiled_finalizer=cstartup['final'])
        assert replay_link(code, ca, c, va, receipt) == raw
        records.append(dict(va=va, size=size, unit=unit, name=role.capitalize(), map_symbol=unit + '.' + unit,
            indexed_bytes=0, baseline_sha256=receipt['native_sha256'], instructions=len(receipt['instruction_sizes']),
            link_proof=receipt, file_offset=n.get_offset_from_rva(va - project['image_base'])))
        bodies.append(dict(receipt, va=va, symbol=name, native_chunks=[dict(start=va, end=end)], indexed_bytes=0,
            outside_index_bytes=size, code=code.hex(), native=raw.hex(), status='full_pascal_exact',
            source=state['source'], compiled_startup=cstartup, native_startup=nstartup,
            graph=shared.body_graph(code, ca, upper, cf), native_graph=shared.body_graph(raw, va, end, nf)))
        occupied.append((va, end))
        print('proved', hex(va), size, name, flush=True)
    assert resolve_layer(MapBindings(text, c), c, records) == {q['va']: q['link_proof']['compiled_va'] for q in records}
    return records, bodies


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    args = parser.parse_args()
    stock_ini = shared.REFERENCE / 'Common/IniFiles.pas'
    stock_typ = shared.REFERENCE / 'Common/TypInfo.pas'
    normalized = b'\n'.join(line.rstrip(b' \t') for line in stock_ini.read_bytes().splitlines()).rstrip(b'\n') + b'\n'
    assert (PROJECT / INI).read_bytes() == normalized
    assert (PROJECT / TYP).read_bytes() == stock_typ.read_bytes()
    project = read(PROJECT / 'project.json')
    cases = read(HERE / 'cases.json')
    seed, = [q for q in project['pascal_layers'] if q.get('module') == 'fast-rtl-123']
    settings = recipe(seed, SLUG, ENTRY, [SLUG + '/' + ENTRY, INI])
    assert any(q['path'] == TYP for q in settings['sources'])
    proof_path, pin_path = HERE / 'proof.json', HERE / 'inputs-sha256.json'
    previous = [layer for layer in project['pascal_layers'] if layer.get('module') == HERE.name]
    assert not args.install or not (previous or proof_path.exists() or pin_path.exists())
    with tempfile.TemporaryDirectory(prefix='rtl-managed-', dir=ROOT / '.local') as tmp:
        records, bodies = prove(project, settings, cases, Path(tmp) / 'carrier')
    total = sum(q['size'] for q in bodies)
    report = dict(module=HERE.name, accepted_count=len(bodies), full_native_bytes=total, indexed_bytes=0,
                  outside_index_bytes=total, source_edit_completed=False, runtime_tested=False, functions=bodies,
                  pins=dict(binary_sha256=BASELINE, index_sha256=digest(shared.FIXED_INDEX.read_bytes())))
    addition = dict(settings, module=HERE.name, functions=records,
                    claim='Fresh editable Delphi managed string bytes with startup table and typed ownership.')
    pins = read(PEER / 'inputs-sha256.json')
    for path in (Path(__file__), HERE / 'cases.json', PEER / 'verify.py', stock_ini, stock_typ):
        pins[path.relative_to(ROOT).as_posix()] = digest(path.read_bytes())
    pins.update({'decomp/recovered/' + s['path']: s['sha256'] for s in settings['sources']})
    data, pin_data = base.encode(report), base.encode(pins)
    if args.install:
        project['pascal_layers'].append(addition)
        manifest = base.v.ENC(project)
        proof_path.write_bytes(data)
        pin_path.write_bytes(pin_data)
        (PROJECT / 'project.json').write_bytes(manifest)
    else:
        assert previous == [addition] and proof_path.read_bytes() == data and pin_path.read_bytes() == pin_data
    print(f'{len(bodies)} verified Delphi bodies / {total} source bytes / {total} outside the fixed index')


if __name__ == '__main__':
    main()
