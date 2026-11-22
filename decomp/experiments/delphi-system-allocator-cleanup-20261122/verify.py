"""Prove the stock Delphi heap allocator shutdown from the GETMEM include."""
import argparse
from bisect import bisect_right
from collections import defaultdict
import importlib.util
from pathlib import Path
import re
import shutil
import tempfile


HERE = Path(__file__).resolve().parent
UNIT_PROOF = HERE.parent / 'delphi-system-unit-startup-20261122'
spec = importlib.util.spec_from_file_location('stock_system_compiler', UNIT_PROOF / 'verify.py')
system = importlib.util.module_from_spec(spec)
spec.loader.exec_module(system)
from pascal_batch import ROOT, PROJECT, base, digest, read
from recovery_scan_inputs import BASELINE, names_and_bounds
from address_link import decode, image_bytes, prove_body, relocation_types, replay_link
from call_bindings import import_thunks
from map_binding import MapBindings


shared = system.shared
word = shared.word
VA = 0x401DA4
SIZE = 255
SLUG = 'pascal-system-allocator-cleanup-profile'
SOURCE = SLUG + '/getmem.inc'
START = 0x401CCC
SYMBOL = 'System.UninitAllocator'
STORAGE = (
    ('initialized', 0x8FD5C4, 1, (8, 54)),
    ('ismultithread', 0x8FD04D, 1, (35, 216)),
    ('heaplock', 0x8FD5CC, 24, (43, 224, 234)),
    ('smalltab', 0x8FD624, 4, (60, 73)),
    ('spaceroot', 0x8FD5EC, 16, (78, 115, 125)),
    ('decommittedroot', 0x8FD5FC, 16, (135,)),
    ('committedroot', 0x8FD628, 16, (145,)),
    ('blockdescblocklist', 0x8FD5E4, 4, (155, 174, 188)),
)
IMPORTS = {
    0x40148C: b'LocalFree',
    0x40149C: b'VirtualFree',
    0x4014AC: b'EnterCriticalSection',
    0x4014B4: b'LeaveCriticalSection',
    0x4014BC: b'DeleteCriticalSection',
}


def normalized(raw):
    return b'\n'.join(line.rstrip(b' \t') for line in raw.splitlines()).rstrip(b'\n') + b'\n'


def scoped_source(name, raw):
    data = normalized(raw)
    if name == 'getmem.inc':
        for declaration, directive in ((b'procedure UninitAllocator;', b'{$O-}'),
                                       (b'procedure DeleteFree(f: PFree);', b'{$O+}')):
            assert data.count(declaration) == 1
            data = data.replace(declaration, directive + b'\n' + declaration, 1)
    return data


def compile_owned(work, settings):
    build = dict(settings)
    for key in ('compiler', 'library_directory'):
        build[key] = str((PROJECT / settings[key]).resolve())
    for key in ('compiler_support', 'libraries'):
        build[key] = [dict(row, path=str((PROJECT / row['path']).resolve())) for row in settings[key]]
    for row in settings['sources']:
        path = Path(row['path'])
        data = (PROJECT / path).read_bytes()
        reference = PROJECT / 'pascal-system-file-allocator' / path.name
        assert data == scoped_source(path.name, reference.read_bytes())
        target = work / path
        target.parent.mkdir(parents=True, exist_ok=True)
        target.write_bytes(data)
    output = system.d7_system_compile.compile_pascal(work, build)
    text = (work / SLUG / 'build/D7SystemProbe.map').read_text()
    return output, text


def direct(image, at):
    raw = image_bytes(image, at, 5)
    assert raw[:1] == b'\xe8'
    return at + 5 + int.from_bytes(raw[1:], 'little', signed=True)


def storage_bindings(c, n, ca, mapped, source):
    known = {}
    evidence = []
    types = (relocation_types(c), relocation_types(n))
    for name, va, width, sites in STORAGE:
        address, = mapped[2, 'system.' + name] | mapped[3, 'system.' + name]
        for pe, start, target, refs in ((c, ca, address, types[0]), (n, VA, va, types[1])):
            assert all(refs.get(start + off) == 3 and word(pe, start + off) == target for off in sites)
            assert system.initialized(pe, target, width) == 0
        known[address] = va
        evidence.append(dict(name=name, compiled_va=address, native_va=va, width=width, owned_offsets=list(sites)))
    cstart, = mapped[1, 'system.initallocator']
    make_empty, = mapped[1, 'system.makeempty']
    native_empty = 0x401548
    root_offsets = (('spaceRoot', 47, 48), ('decommittedRoot', 57, 58), ('committedRoot', 67, 68))
    for name, c_off, n_off in root_offsets:
        assert 'MakeEmpty(@' + name + ');' in source
        left, right = word(c, cstart + c_off), word(n, START + n_off)
        assert types[0].get(cstart + c_off) == types[1].get(START + n_off) == 3 and known[left] == right
        assert direct(c, cstart + c_off + 4) == make_empty
        assert direct(n, START + n_off + 4) == native_empty
    assert image_bytes(c, make_empty, 6) == image_bytes(n, native_empty, 6) == bytes.fromhex('8900894004c3')
    assert re.search(r'TBlockDesc = packed record\s+next: PBlockDesc;\s+prev: PBlockDesc;\s+addr: PChar;\s+size: Integer;', source)
    assert 'VirtualFree(bd.addr, 0, MEM_RELEASE);' in source
    assert 'blockDescBlockList := bdb^.next;' in source
    known[make_empty] = native_empty
    return known, dict(storage=evidence, three_list_sentinels_from=[cstart, START],
                       list_reset=[make_empty, native_empty], next_offset=0, prev_offset=4, address_offset=8)


def prove(project, settings, case, work, retain):
    n = base.engine.load_image()
    assert digest(n.__data__) == BASELINE
    c, text = compile_owned(work, settings)
    if retain:
        output = ROOT / '.local/stock-system-allocator-carrier'
        output.mkdir(exist_ok=True)
        for name in ('D7SystemProbe.dll', 'D7SystemProbe.map'):
            shutil.copyfile(work / settings['source_directory'] / 'build' / name, output / name)
    entries = base.map_entries(text, c)
    mapped = defaultdict(set)
    for item in entries:
        mapped[item['segment'], item['symbol'].casefold()].add(item['address'])
    names, _, spans, _ = names_and_bounds()
    assert names[SYMBOL.casefold()] == {VA}
    assert names['system.sub_00401ccc'] == {START}
    assert names['system.@handlefinally'] == {shared.FINALLY}
    ca, = mapped[1, SYMBOL.casefold()]
    ch, = mapped[1, 'system.@handlefinally']
    assert (case['va'], case['size']) == (VA, SIZE)
    end = VA + SIZE
    assert not any(a < end and VA < b and owner != VA for a, b, owner in spans)
    assert all(VA <= a < b <= end for a, b, owner in spans if owner == VA)
    assert names['system.sub_00401ea4'] == {end + 1}
    fixed = read(shared.FIXED_INDEX)['ranges']
    ranges = fixed[str(VA)]['chunks']
    assert ranges == [dict(start=VA, end=VA + 244), dict(start=VA + 251, end=VA + 255)]
    credited_index = sum(r['end'] - r['start'] for r in ranges)
    proof_ref = (HERE / 'proof.json').relative_to(ROOT).as_posix()
    accepted = {r['va']: r for r in read(ROOT / 'recovery/accepted.json')['functions']
                if proof_ref not in r['proof_sources']}
    previous = [layer for layer in project['pascal_layers'] if layer.get('module') != HERE.name]
    occupied = [(a, b) for r in accepted.values() for a, b in r['ranges']]
    occupied.extend((r['va'], r['va'] + r['size']) for layer in (project['pascal'], *previous)
                    for r in layer['functions'])
    assert not any(a < end and VA < b for a, b in occupied)
    parent, = [r for layer in previous for r in layer['functions'] if r['va'] == system.NF]
    pc, = mapped[1, 'system.finalization']
    pi, = mapped[1, 'system.system']
    assert accepted[system.NF]['ranges'] == [[system.NF, system.NF + parent['size']]]
    sys_source = (work / SLUG / 'System.pas').read_text(encoding='latin1')
    parent_data, _ = system.data_bindings(c, n, sys_source, mapped, names, pi, pc)
    close, = mapped[1, 'system.@close']
    assert names['system.@close'] == {0x403848}
    parent_data.update({close: 0x403848, ca: VA, ch: shared.FINALLY})
    parent_native = image_bytes(n, system.NF, parent['size'])
    parent_compiled = image_bytes(c, pc, parent['size'])
    assert digest(parent_native) == parent['baseline_sha256']
    parent_relocations = prove_body(parent_compiled, pc, c, parent_native, system.NF, n, parent_data,
                                   finally_handlers=(shared.FINALLY,))
    assert direct(c, pc + 55) == ca and direct(n, system.NF + 55) == VA

    bounds = base.MapBounds(text, c, entries)
    upper, = [hi for lo, hi in bounds.contributions['system'] if lo <= ca < hi]
    following = bisect_right(bounds.points, ca)
    if following < len(bounds.points):
        upper = min(upper, bounds.points[following])
    generated, cfields = base.bounded_body(c, ca, upper, profile='recovery', finally_handlers=(ch,))
    native, nfields = base.bounded_body(n, VA, end, profile='recovery', finally_handlers=(shared.FINALLY,))
    assert len(generated) == len(native) == SIZE, (len(generated), len(native))
    assert [(f.offset, f.width, f.kind) for f in cfields] == [(f.offset, f.width, f.kind) for f in nfields]
    source_path = work / SOURCE
    source = source_path.read_text(encoding='latin1')
    decl, = re.finditer(r'^procedure UninitAllocator;$', source, re.M)
    next_decl, = re.finditer(r'^procedure DeleteFree\(f: PFree\);$', source, re.M)
    first_line = source.count('\n', 0, decl.start()) + 1
    end_line = source.count('\n', 0, next_decl.start()) + 1
    lines = system.load('system_include_lines', HERE.parent / 'delphi-system-editable-runtime-20261121/source_owner.py')
    mapped_lines = lines.line_table(text, c, 'getmem.inc')
    owner_lines = sorted({line for at, line in mapped_lines if ca <= at < ca + SIZE})
    assert len(owner_lines) >= 15 and all(first_line <= k < end_line for k in owner_lines)
    known, evidence = storage_bindings(c, n, ca, mapped, source)
    known[ch] = shared.FINALLY
    cimport, nimport = import_thunks(c), import_thunks(n)
    imports_seen = []
    for left, right in zip(cfields, nfields):
        if right.target in IMPORTS:
            api = IMPORTS[right.target]
            assert cimport(left.target) == nimport(right.target) == (b'kernel32.dll', api)
            assert known.setdefault(left.target, right.target) == right.target
            imports_seen.append(api)
    assert set(imports_seen) == set(IMPORTS.values())
    patches = prove_body(generated, ca, c, native, VA, n, known, finally_handlers=(shared.FINALLY,))
    receipt = dict(compiled_va=ca, native_va=VA, size=SIZE, compiled_sha256=digest(generated),
                   native_sha256=digest(native), cfg_profile=system.d7_system_install.PROFILE,
                   instruction_sizes=[op.size for op in decode(generated, ca)], compiled_finally_handlers=[ch],
                   patches=patches)
    assert replay_link(generated, ca, c, VA, receipt) == native
    record = dict(va=VA, size=SIZE, name='UninitAllocator', unit='System', map_symbol=SYMBOL,
                  indexed_bytes=credited_index, instructions=len(receipt['instruction_sizes']),
                  baseline_sha256=receipt['native_sha256'], link_proof=receipt,
                  file_offset=n.get_offset_from_rva(VA - project['image_base']))
    assert MapBindings(text, c).resolve(record) == ca
    body = dict(receipt, va=VA, symbol=SYMBOL, indexed_bytes=credited_index, outside_index_bytes=SIZE - credited_index,
                native_chunks=[dict(start=VA, end=end)], frozen_index_chunks=ranges,
                code=generated.hex(), native=native.hex(), source=dict(path=SOURCE, declaration_line=first_line,
                                                                       detailed_map_lines=owner_lines),
                graph=shared.body_graph(generated, ca, upper, cfields),
                native_graph=shared.body_graph(native, VA, end, nfields),
                abi=evidence, imports=[api.decode('ascii') for api in sorted(set(imports_seen))],
                topology=dict(caller=[pc, system.NF], caller_relocations=parent_relocations,
                              next_independent_entry=end + 1),
                status='full_pascal_exact')
    print('proved', hex(VA), SIZE, SYMBOL, flush=True)
    return record, body


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    parser.add_argument('--retain-carrier', action='store_true')
    args = parser.parse_args()
    project = read(PROJECT / 'project.json')
    seed, = [row for row in project['pascal_layers'] if row.get('module') == 'delphi-system-file-allocator-20261121']
    settings = {key: val for key, val in seed.items() if key not in ('module', 'functions', 'claim', 'skipped')}
    settings['source_directory'] = SLUG
    settings['sources'] = [dict(path=SLUG + '/' + Path(row['path']).name,
        sha256=digest((PROJECT / SLUG / Path(row['path']).name).read_bytes())) for row in seed['sources']]
    case, = read(HERE / 'cases.json')
    proof_path, pin_path = HERE / 'proof.json', HERE / 'inputs-sha256.json'
    previous = [q for q in project['pascal_layers'] if q.get('module') == HERE.name]
    assert not args.install or not (previous or proof_path.exists() or pin_path.exists())
    with tempfile.TemporaryDirectory(prefix='system-allocator-', dir=ROOT / '.local') as tmp:
        record, body = prove(project, settings, case, Path(tmp) / 'producer', args.retain_carrier)
    report = dict(module=HERE.name, accepted_count=1, functions=[body], full_native_bytes=SIZE,
                  indexed_bytes=body['indexed_bytes'], outside_index_bytes=body['outside_index_bytes'],
                  source_edit_completed=False, runtime_tested=False,
                  pins=dict(binary_sha256=BASELINE, index_sha256=digest(shared.FIXED_INDEX.read_bytes())))
    layer = dict(settings, module=HERE.name, functions=[record],
                 claim='Editable Delphi heap shutdown with complete retained ABI and source-compiled fixed address proof.')
    pins = read(UNIT_PROOF / 'inputs-sha256.json')
    for path in (Path(__file__), HERE / 'cases.json', UNIT_PROOF / 'verify.py', UNIT_PROOF / 'proof.json',
                 HERE.parent / 'delphi-system-editable-runtime-20261121/source_owner.py'):
        pins[path.relative_to(ROOT).as_posix()] = digest(path.read_bytes())
    pins.update({'decomp/recovered/' + item['path']: item['sha256'] for item in settings['sources']})
    data, pin_data = base.encode(report), base.encode(pins)
    if args.install:
        project['pascal_layers'].append(layer)
        manifest = base.v.ENC(project)
        proof_path.write_bytes(data)
        pin_path.write_bytes(pin_data)
        (PROJECT / 'project.json').write_bytes(manifest)
    else:
        assert previous == [layer] and proof_path.read_bytes() == data and pin_path.read_bytes() == pin_data
    print(f'1 verified Delphi body / {SIZE} source bytes / {body["outside_index_bytes"]} outside the fixed index')


if __name__ == '__main__':
    main()
