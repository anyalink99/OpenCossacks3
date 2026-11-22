"""Verify the stock Delphi JPEG graphic class registration and shutdown."""
import argparse
from bisect import bisect_right
from collections import defaultdict
import importlib.util
from pathlib import Path
import re
import sys
import tempfile


HERE = Path(__file__).resolve().parent
EXPERIMENTS = HERE.parent
PEER = EXPERIMENTS / 'delphi-registry-close-lifecycle-20261122'
LOADER = EXPERIMENTS / 'vcl-listbox-text-20261119/listbox.py'


def load_module(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


shared = load_module('registry_lifecycle_witness', PEER / 'verify.py')
from pascal_batch import ROOT, PROJECT, base, digest, read
from recovery_scan_inputs import BASELINE, INDEX, names_and_bounds
from address_link import ansi_literal, decode, has_relocation, image_bytes, prove_body, relocation_types, replay_link, resource_string_identity
from d7_unit_lifecycle import NATIVE_STARTUP_TABLE, PROFILE, resolve_layer, select_table
from map_binding import MapBindings


SOURCE = 'pascal-fast-script-98aa/jpeg.pas'
CONSTANTS = 'pascal-fast-script-98aa/JConsts.pas'
META = ROOT / 'decomp/reference/delphi_metadata.json'
NI, NF = 0x4E6120, 0x4E60E0
SIZES = {NI: 147, NF: 64}
RUNTIME = {
    0x404D1C: 'system.@handlefinally',
    0x405424: 'system.@lstrarrayclr',
    0x4D43CC: 'jpeg.initdefaults',
    0x435220: 'graphics.tpicture.registerfileformat',
    0x435244: 'graphics.tpicture.unregistergraphicclass',
}


def class_header(image, cell, name):
    relocations = relocation_types(image)
    table = shared.word(image, cell)
    rel = (cell, table - 44, table - 36)
    assert table - 76 == cell and all(relocations.get(at) == 3 for at in rel)
    address = shared.word(image, table - 44)
    assert image_bytes(image, address, len(name) + 1) == bytes((len(name),)) + name.encode('ascii')
    parent_cell = shared.word(image, table - 36)
    assert relocations.get(parent_cell) == 3
    parent = shared.word(image, parent_cell)
    parent_name_at = shared.word(image, parent - 44)
    assert relocations.get(parent - 44) == 3
    width = image_bytes(image, parent_name_at, 1)[0]
    parent_name = image_bytes(image, parent_name_at + 1, width).decode('ascii')
    return dict(cell=cell, table=table, size=shared.word(image, table - 40), name=name, parent=parent_name)


def data_bindings(c, n, ci, cf, mapped, source, constants):
    meta = read(META)
    assert meta['input_sha256'] == BASELINE
    known = {}
    classes = []
    for name, parent, division, offset, occurrences in (
            ('TJPEGImage', 'TGraphic', 27, 36, (36, 73)),
            ('TPicture', 'TInterfacedPersistent', 32, 63, (63, 100))):
        headers = []
        for image, init, fini in ((c, ci, cf), (n, NI, NF)):
            cell = shared.word(image, fini + division)
            assert cell == shared.word(image, init + offset)
            invariant = [fini + division, *(init + occurrence for occurrence in occurrences)]
            assert all(relocation_types(image).get(at) == 3 and shared.word(image, at) == cell for at in invariant)
            headers.append(class_header(image, cell, name))
        left, right = headers
        owner, = [r for r in meta['classes'] if r['name'] == name and r['vmt'] == right['table']]
        assert left['size'] == right['size'] == owner['size']
        assert left['parent'] == right['parent'] == owner['parent_name'] == parent
        known[left['cell']] = right['cell']
        classes.append(headers)

    literal, = re.findall(r"^\s*sJPEGImageFile = '([^']+)';$", constants, re.M)
    assert re.search(r"TPicture\.RegisterFileFormat\('jpeg', sJPEGImageFile, TJPEGImage\);", source)
    assert re.search(r"TPicture\.RegisterFileFormat\('jpg', sJPEGImageFile, TJPEGImage\);", source)
    assert 'TPicture.UnregisterGraphicClass(TJPEGImage);' in source
    cm, = mapped[2, 'sysinit.hinstance'] | mapped[3, 'sysinit.hinstance']
    assets = []
    for image, init, fini, module in ((c, ci, cf, cm), (n, NI, NF, 0x8FD668)):
        relocs = relocation_types(image)
        counter = shared.word(image, init + 23)
        assert counter == shared.word(image, fini + 19) and counter % 4 == 0
        assert image_bytes(image, init + 21, 2) == b'\x83\x2d'
        assert image_bytes(image, fini + 17, 2) == b'\xff\x05'
        section = shared.section(image, counter)
        assert section.Characteristics & 0x80000000 and not has_relocation(image, counter, 4)
        if counter - image.OPTIONAL_HEADER.ImageBase < section.VirtualAddress + section.SizeOfRawData:
            assert shared.word(image, counter) == 0
        cell = shared.word(image, init + 45)
        assert cell == shared.word(image, init + 82)
        assert all(relocs.get(at) == 3 for at in (init + 23, fini + 19, init + 45, init + 82, cell,
                                                  init + 58, init + 95))
        descriptor = shared.word(image, cell)
        assert resource_string_identity(image, descriptor) == (module, {0: literal})
        extensions = []
        for offset, expected in ((58, b'jpeg'), (95, b'jpg')):
            at = shared.word(image, init + offset)
            string = ansi_literal(image, at)
            assert string is not None and string[8:] == expected + b'\0'
            extensions.append(dict(va=at, value=expected.decode('ascii')))
        assets.append(dict(counter=counter, res_cell=cell, res_descriptor=descriptor,
                           res_module=module, text=literal, extensions=extensions))
    left, right = assets
    for key in ('counter', 'res_cell'):
        known[left[key]] = right[key]
    known.update({a['va']: b['va'] for a, b in zip(left['extensions'], right['extensions'])})
    return known, dict(class_vmt=classes, compiled_assets=left, native_assets=right)


def resource_loader(compiled, native, mapped, names, fixed):
    original_path = sys.path[:]
    sys.path.insert(0, str(EXPERIMENTS / 'controls-paired-20261119'))
    try:
        loader = load_module('jpeg_retained_resource_loader', LOADER)
        return loader.loader(compiled, native, mapped, names, fixed)
    finally:
        sys.path[:] = original_path


def prove(project, seed, settings, cases, work):
    native = base.engine.load_image()
    assert digest(native.__data__) == BASELINE
    compiled, text = base.shared.compile_owned(base.helper, work, settings)
    entries = base.map_entries(text, compiled)
    mapped = defaultdict(set)
    for row in entries:
        mapped[row['segment'], row['symbol'].casefold()].add(row['address'])
    names, _, spans, _ = names_and_bounds()
    ci, = mapped[1, 'jpeg.jpeg']
    cf, = mapped[1, 'jpeg.finalization']
    ct, cp = select_table(compiled, [ci])
    nt, np = select_table(native, [NI], NATIVE_STARTUP_TABLE)
    cslot, nslot = cp.index((ci, cf)), np.index((NI, NF))
    assert nslot == 148
    sizes = (SIZES[NI], SIZES[NF])
    cr = shared.startup_ownership(compiled, ct, cslot, (ci, cf), sizes)
    nr = shared.startup_ownership(native, nt, nslot, (NI, NF), sizes)
    source = (work / SOURCE).read_text(encoding='latin1')
    constants = (work / CONSTANTS).read_text(encoding='latin1')
    known, identity = data_bindings(compiled, native, ci, cf, mapped, source, constants)
    fixed = read(shared.FIXED_INDEX)
    left, right, loader = resource_loader(compiled, native, mapped, names, fixed)
    known[left] = right
    ch, = mapped[1, 'system.@handlefinally']
    report_ref = (HERE / 'proof.json').relative_to(ROOT).as_posix()
    accepted = {row['va']: row for row in read(ROOT / 'recovery/accepted.json')['functions']
                if report_ref not in row['proof_sources']}
    occupied = [(a, b) for row in accepted.values() for a, b in row['ranges']]
    occupied.extend((q['va'], q['va'] + q['size']) for layer in (project['pascal'], *project['pascal_layers'])
                    if layer.get('module') != HERE.name for q in layer['functions'])
    retained = []
    for va, label in RUNTIME.items():
        assert names[label] == {va}
        ca, = mapped[1, label]
        known[ca] = va
        if label.startswith(('graphics.', 'jpeg.')):
            owner, = [q for layer in project['pascal_layers'] for q in layer['functions'] if q['va'] == va]
            size = owner['size']
            assert accepted[va]['ranges'] == [[va, va + size]]
            assert digest(image_bytes(native, va, size)) == owner['baseline_sha256']
            if label.startswith('jpeg.'):
                assert any(q == owner for q in seed['functions'])
                source_receipt = owner['link_proof']
                assert source_receipt['compiled_va'] == ca
                assert replay_link(image_bytes(compiled, ca, size), ca, compiled, va, source_receipt) == image_bytes(native, va, size)
            retained.append(dict(label=label, native_va=va, size=size, owner=accepted[va]['proof_sources']))
    bounds = base.MapBounds(text, compiled, entries)
    detailed_lines = base.engine.line_tables(text, compiled)['jpeg']
    defaults, = mapped[1, 'jpeg.initdefaults']
    reference, = re.finditer(r'^procedure InitDefaults;$', source, re.M)
    first_default = source.count('\n', 0, reference.start()) + 1
    defaults_size = next(q['size'] for q in retained if q['label'] == 'jpeg.initdefaults')
    anchor_lines = sorted({line for at, line in detailed_lines if defaults <= at < defaults + defaults_size})
    assert len(anchor_lines) >= 5 and all(first_default < line < first_default + 16 for line in anchor_lines)
    catalog = {q['va']: q for q in read(INDEX)['rows'] if q['va'] in SIZES}
    records, bodies = [], []
    for case in cases:
        va, size, role = (case[key] for key in ('va', 'size', 'role'))
        end = va + size
        assert size == SIZES[va] and names['jpeg.' + role] == {va}
        assert catalog[va]['candidate_ranges'] == [[va, end]] and str(va) not in fixed['ranges']
        assert not any(a < end and va < b for a, b in occupied)
        assert not any(a < end and va < b for a, b, _ in spans)
        ca = ci if role == 'initialization' else cf
        upper, = [hi for lo, hi in bounds.contributions['jpeg'] if lo <= ca < hi]
        i = bisect_right(bounds.points, ca)
        if i < len(bounds.points):
            upper = min(upper, bounds.points[i])
        generated, cfields = base.bounded_body(compiled, ca, upper, profile='recovery', finally_handlers=(ch,))
        original, nfields = base.bounded_body(native, va, end, profile='recovery', finally_handlers=(shared.FINALLY,))
        assert len(generated) == len(original) == size
        declared, = re.finditer(r'^' + role + '$', source, re.M)
        first_line = source.count('\n', 0, declared.start()) + 1
        map_lines = sorted({line for at, line in detailed_lines if ca <= at < ca + size and line > first_line})
        # D7 places these synthesized entrypoints in the unit's MAP
        # contribution and startup table without statement line records.
        statements = source.splitlines()[first_line:first_line + (3 if role == 'initialization' else 1)]
        assert statements[0].strip() == ('InitDefaults;' if role == 'initialization' else
                                         'TPicture.UnregisterGraphicClass(TJPEGImage);')
        patches = prove_body(generated, ca, compiled, original, va, native, known, finally_handlers=(shared.FINALLY,))
        receipt = dict(compiled_va=ca, native_va=va, size=size, compiled_sha256=digest(generated),
                       native_sha256=digest(original), cfg_profile=PROFILE, unit_role=role, compiled_unit_index=cslot,
                       compiled_initializer=ci, compiled_finalizer=cf, compiled_finally_handlers=[ch],
                       instruction_sizes=[op.size for op in decode(generated, ca)], patches=patches)
        assert replay_link(generated, ca, compiled, va, receipt) == original
        records.append(dict(va=va, size=size, name=role.capitalize(), unit='jpeg', map_symbol='jpeg.jpeg',
            indexed_bytes=0, baseline_sha256=receipt['native_sha256'], instructions=len(receipt['instruction_sizes']),
            link_proof=receipt, file_offset=native.get_offset_from_rva(va - project['image_base'])))
        bodies.append(dict(receipt, va=va, symbol='jpeg.' + role.capitalize(), indexed_bytes=0,
            outside_index_bytes=size, status='full_pascal_exact', native_chunks=[dict(start=va, end=end)],
            code=generated.hex(), native=original.hex(), source=dict(path=SOURCE, first_line=first_line,
                statements=[statement.strip() for statement in statements],
                startup_map_lines=map_lines, stock_init_defaults_map_lines=anchor_lines),
            compiled_startup=dict(table=ct, slot=cslot, relocations=cr),
            native_startup=dict(table=nt, slot=nslot, relocations=nr),
            identities=identity, resource_loader=loader, accepted_dependencies=retained,
            graph=shared.body_graph(generated, ca, upper, cfields),
            native_graph=shared.body_graph(original, va, end, nfields)))
        occupied.append((va, end))
        print('proved', hex(va), size, bodies[-1]['symbol'], flush=True)
    assert resolve_layer(MapBindings(text, compiled), compiled, records) == {NI: ci, NF: cf}
    return records, bodies


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    args = parser.parse_args()
    project = read(PROJECT / 'project.json')
    seed, = [q for q in project['pascal_layers'] if q.get('module') == 'fast-script-98aa']
    settings = {key: val for key, val in seed.items() if key not in ('module', 'functions', 'claim', 'skipped')}
    cases = read(HERE / 'cases.json')
    proof_path, pin_path = HERE / 'proof.json', HERE / 'inputs-sha256.json'
    previous = [q for q in project['pascal_layers'] if q.get('module') == HERE.name]
    assert not args.install or not (previous or proof_path.exists() or pin_path.exists())
    with tempfile.TemporaryDirectory(prefix='jpeg-startup-', dir=ROOT / '.local') as tmp:
        records, bodies = prove(project, seed, settings, cases, Path(tmp) / 'carrier')
    total = sum(q['size'] for q in bodies)
    report = dict(module=HERE.name, accepted_count=len(bodies), functions=bodies, full_native_bytes=total,
                  indexed_bytes=0, outside_index_bytes=total, source_edit_completed=False, runtime_tested=False,
                  pins=dict(binary_sha256=BASELINE, index_sha256=digest(shared.FIXED_INDEX.read_bytes())))
    layer = dict(settings, module=HERE.name, functions=records,
                 claim='Editable JPEG VCL registration and shutdown with typed startup and resource witnesses.')
    pins = read(PEER / 'inputs-sha256.json')
    for path in (Path(__file__), HERE / 'cases.json', PEER / 'verify.py', LOADER, META,
                 EXPERIMENTS / 'controls-paired-20261119/trial.py'):
        pins[path.relative_to(ROOT).as_posix()] = digest(path.read_bytes())
    pins.update({'decomp/recovered/' + s['path']: s['sha256'] for s in settings['sources']})
    data, pin_data = base.encode(report), base.encode(pins)
    if args.install:
        project['pascal_layers'].append(layer)
        manifest = base.v.ENC(project)
        proof_path.write_bytes(data)
        pin_path.write_bytes(pin_data)
        (PROJECT / 'project.json').write_bytes(manifest)
    else:
        assert previous == [layer] and proof_path.read_bytes() == data and pin_path.read_bytes() == pin_data
    print(f'{len(bodies)} verified Delphi bodies / {total} source bytes / {total} outside the fixed index')


if __name__ == '__main__':
    main()
