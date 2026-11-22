"""Verify the editable Delphi System unit's Windows startup and shutdown."""
import argparse
from bisect import bisect_right
from collections import defaultdict
import importlib.util
from pathlib import Path
import re
import shutil
import tempfile


HERE = Path(__file__).resolve().parent
EXPERIMENTS = HERE.parent
PEER = EXPERIMENTS / 'delphi-registry-close-lifecycle-20261122'
WITNESS = EXPERIMENTS / 'delphi-system-file-allocator-20261121/system_witness.py'


def load(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


shared = load('registry_lifecycle_witness', PEER / 'verify.py')
witness = load('system_storage_witness', WITNESS)
from pascal_batch import ROOT, PROJECT, base, digest, read
from recovery_scan_inputs import BASELINE, INDEX, names_and_bounds
from address_link import decode, has_relocation, image_bytes, prove_body, relocation_types, replay_link
from call_bindings import import_thunks
from d7_unit_lifecycle import NATIVE_STARTUP_TABLE, select_table
import d7_system_compile
import d7_system_install
from map_binding import MapBindings


NI, NF = 0x407C00, 0x407BAC
SIZES = {NI: 211, NF: 83}
DATA = {
    15: ('filemode', 0x8F200C, 1, 2),
    22: ('raiseexceptionproc', 0x8FD014, 4, 0),
    32: ('rtlunwindproc', 0x8FD018, 4, 0),
    42: ('test8086', 0x8FD04E, 1, 0),
    49: ('dispcallbyidproc', 0x8FD000, 4, 0),
    109: ('cmdline', 0x8FD040, 4, 0),
    119: ('cmdshow', 0x8FD03C, 4, 0),
    158: ('defaultusercodepage', 0x8FD5C0, 4, 0),
    206: ('mainthreadid', 0x8FD034, 4, 0),
}
RUNTIME = {
    0x401DA4: 'uninitallocator',
    0x403848: '@close',
    0x4043B0: '@isnecwindows',
    0x4043E0: '@fpumaskinit',
    0x4044A4: '@fpuinit',
    0x404D1C: '@handlefinally',
    0x406710: '@dispcallbyiderror',
    0x401460: 'getcmdshow',
    0x407B38: 'lcidtocodepage',
}
APIS = {
    0x401310: b'RaiseException',
    0x401320: b'RtlUnwind',
    0x401388: b'GetCommandLineA',
    0x401448: b'GetVersion',
    0x4013C0: b'GetThreadLocale',
    0x401440: b'GetCurrentThreadId',
}


def compile_owned(work, settings):
    build = dict(settings)
    for key in ('compiler', 'library_directory'):
        build[key] = str((PROJECT / settings[key]).resolve())
    for key in ('compiler_support', 'libraries'):
        build[key] = [dict(row, path=str((PROJECT / row['path']).resolve())) for row in settings[key]]
    for row in settings['sources']:
        path = Path(row['path'])
        target = work / path
        target.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(PROJECT / path, target)
        if path.suffix.casefold() != '.dpr':
            assert target.read_bytes() == (shared.REFERENCE / 'Sys' / path.name).read_bytes()
    compiled = d7_system_compile.compile_pascal(work, build)
    map_text = (work / settings['source_directory'] / 'build/D7SystemProbe.map').read_text()
    return compiled, map_text


def require(condition, message):
    if not condition:
        raise ValueError(message)


def initialized(image, at, size):
    section = shared.section(image, at)
    assert section.Characteristics & 0x80000000 and not section.Characteristics & 0x20000000
    assert shared.section(image, at + size - 1) is section
    assert not has_relocation(image, at, size)
    rva = at - image.OPTIONAL_HEADER.ImageBase
    if rva < section.VirtualAddress + section.SizeOfRawData:
        return int.from_bytes(image_bytes(image, at, size), 'little')
    return 0


def data_bindings(compiled, native, source, mapped, names, ci, cf):
    peers, _ = witness.bindings(compiled, native, mapped, names, source, require)
    result = {}
    evidence = []
    assert re.search(r'TTextRec\s*=\s*packed record[^\n]+460 bytes[^\n]+\n\s*Handle:\s*Integer;[^\n]*\n\s*Mode:\s*Word;', source)
    assert 'fmClosed = $D7B0;' in source
    for offset, (name, expected, width, default) in DATA.items():
        ca, = mapped[2, 'system.' + name] | mapped[3, 'system.' + name]
        for image, start, address in ((compiled, ci, ca), (native, NI, expected)):
            assert relocation_types(image).get(start + offset) == 3
            assert shared.word(image, start + offset) == address
            assert initialized(image, address, width) == default
        result[ca] = expected
        evidence.append(dict(name=name, native_va=expected, compiled_va=ca, width=width, initial_value=default))
    for offset in (179, 196):
        assert result[shared.word(compiled, ci + offset)] == shared.word(native, NI + offset) == 0x8FD5C0
    for name, cleanup, initialization in (('input', 26, 79), ('output', 36, 88), ('erroutput', 46, 97)):
        ca, va = shared.word(compiled, cf + cleanup), shared.word(native, NF + cleanup)
        assert peers[ca, va]['symbol'] == name and peers[ca, va]['extent'] == 460
        assert shared.word(compiled, ci + initialization) == ca + 4
        assert shared.word(native, NI + initialization) == va + 4
        result[ca], result[ca + 4] = va, va + 4
        evidence.append(dict(name=name, native_va=va, compiled_va=ca, width=460, mode_offset=4))
    c, n = shared.word(compiled, ci + 2), shared.word(native, NI + 2)
    assert (c, n) == (shared.word(compiled, cf + 19), shared.word(native, NF + 19)) and n == 0x8FD5BC
    for pe, at in ((compiled, c), (native, n)):
        assert initialized(pe, at, 4) == 0
    result[c] = n
    evidence.append(dict(name='startup_counter', native_va=n, compiled_va=c, width=4, initial_value=0))
    return result, evidence


def prove(project, settings, cases, work):
    native = base.engine.load_image()
    assert digest(native.__data__) == BASELINE
    compiled, text = compile_owned(work, settings)
    entries = base.map_entries(text, compiled)
    mapped = defaultdict(set)
    for row in entries:
        mapped[row['segment'], row['symbol'].casefold()].add(row['address'])
    names, _, spans, _ = names_and_bounds()
    ci, = mapped[1, 'system.system']
    cf, = mapped[1, 'system.finalization']
    ct, cp = select_table(compiled, [ci])
    nt, np = select_table(native, [NI], NATIVE_STARTUP_TABLE)
    cslot, nslot = cp.index((ci, cf)), np.index((NI, NF))
    assert nslot == 1
    sizes = (SIZES[NI], SIZES[NF])
    cref = shared.startup_ownership(compiled, ct, cslot, (ci, cf), sizes)
    nref = shared.startup_ownership(native, nt, nslot, (NI, NF), sizes)
    source = work / settings['source_directory'] / 'System.pas'
    pascal = source.read_text(encoding='latin1')
    known, storage = data_bindings(compiled, native, pascal, mapped, names, ci, cf)
    for va, method in RUNTIME.items():
        label = 'system.' + method
        assert names[label] == {va}
        ca, = mapped[1, label]
        known[ca] = va
    ch, = mapped[1, 'system.@handlefinally']
    bounds = base.MapBounds(text, compiled, entries)
    lines = base.engine.line_tables(text, compiled)['system']
    catalog = {q['va']: q for q in read(INDEX)['rows'] if q['va'] in SIZES}
    fixed = read(shared.FIXED_INDEX)['ranges']
    proof_ref = (HERE / 'proof.json').relative_to(ROOT).as_posix()
    occupied = [(a, b) for q in read(ROOT / 'recovery/accepted.json')['functions']
                if proof_ref not in q['proof_sources'] for a, b in q['ranges']]
    occupied.extend((row['va'], row['va'] + row['size']) for layer in (project['pascal'], *project['pascal_layers'])
                    if layer.get('module') != HERE.name for row in layer['functions'])
    pin_map = MapBindings(text, compiled)
    imports = import_thunks(compiled), import_thunks(native)
    records, reports = [], []
    for q in cases:
        va, size, role = (q[k] for k in ('va', 'size', 'role'))
        end = va + size
        assert size == SIZES[va] and names['system.' + role] == {va}
        assert catalog[va]['candidate_ranges'] == [[va, end]] and str(va) not in fixed
        assert not any(a < end and va < b for a, b in occupied)
        assert not any(a < end and va < b for a, b, _ in spans)
        ca, symbol = (ci, 'System.System') if role == 'initialization' else (cf, 'System.Finalization')
        upper, = [hi for lo, hi in bounds.contributions['system'] if lo <= ca < hi]
        i = bisect_right(bounds.points, ca)
        if i < len(bounds.points):
            upper = min(upper, bounds.points[i])
        generated, cfields = base.bounded_body(compiled, ca, upper, profile='recovery', finally_handlers=(ch,))
        original, nfields = base.bounded_body(native, va, end, profile='recovery', finally_handlers=(shared.FINALLY,))
        assert len(generated) == len(original) == size, (role, len(generated), len(original))
        assert [(f.offset, f.width, f.kind) for f in cfields] == [(f.offset, f.width, f.kind) for f in nfields]
        import_evidence = {}
        for a, b in zip(cfields, nfields):
            if b.target in APIS:
                name = APIS[b.target]
                assert imports[0](a.target) == imports[1](b.target) == (b'kernel32.dll', name)
                assert known.setdefault(a.target, b.target) == b.target
                import_evidence[name.decode('ascii')] = [a.target, b.target]
        declared, = re.finditer(r'^' + role + '$', pascal, re.M)
        first_line = pascal.count('\n', 0, declared.start()) + 1
        map_lines = sorted({line for at, line in lines if ca <= at < ca + size and line >= first_line})
        assert len(map_lines) >= (12 if role == 'initialization' else 4)
        patches = prove_body(generated, ca, compiled, original, va, native, known, finally_handlers=(shared.FINALLY,))
        receipt = dict(compiled_va=ca, native_va=va, size=size, compiled_sha256=digest(generated),
                       native_sha256=digest(original), cfg_profile=d7_system_install.PROFILE,
                       compiled_finally_handlers=[ch], instruction_sizes=[op.size for op in decode(generated, ca)],
                       patches=patches)
        assert replay_link(generated, ca, compiled, va, receipt) == original
        record = dict(va=va, size=size, name=role.capitalize(), unit='System', map_symbol=symbol,
                      indexed_bytes=0, instructions=len(receipt['instruction_sizes']),
                      baseline_sha256=receipt['native_sha256'], link_proof=receipt,
                      file_offset=native.get_offset_from_rva(va - project['image_base']))
        assert pin_map.resolve(record) == ca
        records.append(record)
        reports.append(dict(receipt, va=va, symbol='System.' + role.capitalize(), indexed_bytes=0,
                            outside_index_bytes=size, native_chunks=[dict(start=va, end=end)], status='full_pascal_exact',
                            code=generated.hex(), native=original.hex(), imports=import_evidence, storage=storage,
                            source=dict(path=source.relative_to(work).as_posix(), first_line=first_line, map_lines=map_lines),
                            graph=shared.body_graph(generated, ca, upper, cfields),
                            native_graph=shared.body_graph(original, va, end, nfields),
                            startup=dict(compiled_table=ct, native_table=nt, compiled_index=cslot, native_index=nslot,
                                         compiled_pointer_sites=cref, native_pointer_sites=nref)))
        occupied.append((va, end))
        print('proved', hex(va), size, reports[-1]['symbol'], flush=True)
    return records, reports


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    args = parser.parse_args()
    project = read(PROJECT / 'project.json')
    seed, = [q for q in project['pascal_layers'] if q.get('module') == 'delphi-system-file-allocator-20261121']
    settings = {key: val for key, val in seed.items() if key not in ('module', 'functions', 'claim', 'skipped')}
    cases = read(HERE / 'cases.json')
    proof_path, pin_path = HERE / 'proof.json', HERE / 'inputs-sha256.json'
    previous = [q for q in project['pascal_layers'] if q.get('module') == HERE.name]
    assert not args.install or not (previous or proof_path.exists() or pin_path.exists())
    with tempfile.TemporaryDirectory(prefix='system-startup-', dir=ROOT / '.local') as tmp:
        records, rows = prove(project, settings, cases, Path(tmp) / 'producer')
    total = sum(q['size'] for q in rows)
    report = dict(module=HERE.name, accepted_count=len(rows), functions=rows, full_native_bytes=total,
                  indexed_bytes=0, outside_index_bytes=total, source_edit_completed=False, runtime_tested=False,
                  pins=dict(binary_sha256=BASELINE, index_sha256=digest(shared.FIXED_INDEX.read_bytes())))
    layer = dict(settings, module=HERE.name, functions=records,
                 claim='Source-compiled System startup and shutdown verified through unit slots, ABI and byte replay.')
    pins = read(PEER / 'inputs-sha256.json')
    reset = (Path(__file__), HERE / 'cases.json', PEER / 'verify.py', WITNESS,
             Path(d7_system_compile.__file__), Path(d7_system_install.__file__))
    for path in reset:
        pins[path.relative_to(ROOT).as_posix()] = digest(path.read_bytes())
    for item in settings['sources']:
        path = Path(item['path'])
        pins['decomp/recovered/' + path.as_posix()] = item['sha256']
        if path.suffix.casefold() != '.dpr':
            stock = shared.REFERENCE / 'Sys' / path.name
            pins[stock.relative_to(ROOT).as_posix()] = digest(stock.read_bytes())
    data, pin_data = base.encode(report), base.encode(pins)
    if args.install:
        project['pascal_layers'].append(layer)
        manifest = base.v.ENC(project)
        proof_path.write_bytes(data)
        pin_path.write_bytes(pin_data)
        (PROJECT / 'project.json').write_bytes(manifest)
    else:
        assert previous == [layer] and proof_path.read_bytes() == data and pin_path.read_bytes() == pin_data
    print(f'{len(rows)} verified Delphi bodies / {total} source bytes / {total} outside the fixed index')


if __name__ == '__main__':
    main()
