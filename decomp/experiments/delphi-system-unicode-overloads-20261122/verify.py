"""Verify Delphi's four-argument UTF-8 and WideChar conversion routines."""
import argparse
from bisect import bisect_right
from collections import defaultdict
import importlib.util
from pathlib import Path
import re
import tempfile


HERE = Path(__file__).resolve().parent
PEER = HERE.parent / 'delphi-system-unit-startup-20261122'
spec = importlib.util.spec_from_file_location('system_source_compiler', PEER / 'verify.py')
system = importlib.util.module_from_spec(spec)
spec.loader.exec_module(system)
from pascal_batch import ROOT, PROJECT, base, digest, read
from recovery_scan_inputs import BASELINE, names_and_bounds
from address_link import decode, prove_body, replay_link
from map_binding import MapBindings
from recovery_unicode_transition import AFTER, BEFORE, SLOTS, STOCK, digest as layer_digest


SOURCE = 'pascal-system-file-allocator/System.pas'
shared = system.shared


def ownership(source, detailed_lines, at, size, name, extent):
    pattern = rf'^function {name}\(Dest: [^;]+; MaxDest[^;]+; Source: [^;]+; {extent}: Cardinal\): Cardinal;$'
    header, = re.finditer(pattern, source, re.M)
    tail = source[header.end():]
    following = re.search(r'^function ', tail, re.M)
    assert following is not None
    body = tail[:following.start()]
    assert not re.search(r'^\s*asm\s*$', body, re.M | re.I)
    first = source.count('\n', 0, header.start()) + 1
    last = first + body.count('\n')
    map_lines = sorted({line for pc, line in detailed_lines if at <= pc < at + size})
    assert len(map_lines) >= 20 and all(first < line <= last for line in map_lines)
    return dict(path=SOURCE, declaration=header.group(), first_line=first, last_line=last, map_lines=map_lines)


def prove(project, settings, cases, work):
    native = base.engine.load_image()
    assert digest(native.__data__) == BASELINE
    compiled, text = system.compile_owned(work, settings)
    entries = base.map_entries(text, compiled)
    mapped = defaultdict(set)
    for item in entries:
        if item['segment'] == 1:
            mapped[item['symbol'].casefold()].add(item['address'])
    bounds = base.MapBounds(text, compiled, entries)
    names, owners, spans, _ = names_and_bounds()
    source = (work / SOURCE).read_text(encoding='latin1')
    lines = base.engine.line_tables(text, compiled)['system']
    fixed = read(shared.FIXED_INDEX)['ranges']
    proof_ref = (HERE / 'proof.json').relative_to(ROOT).as_posix()
    occupied = [(a, b) for q in read(ROOT / 'recovery/accepted.json')['functions']
                if proof_ref not in q['proof_sources'] for a, b in q['ranges']]
    occupied.extend((q['va'], q['va'] + q['size']) for layer in (project['pascal'], *project['pascal_layers'])
                    if layer.get('module') != HERE.name for q in layer['functions']
                    if not (layer.get('origin') == 'stock_dcu' and layer.get('source_directory') == STOCK
                            and q['va'] in SLOTS and q['size'] == SLOTS[q['va']][0]))
    resolver = MapBindings(text, compiled)
    records, report = [], []
    for case in cases:
        va, size, name, extent = (case[key] for key in ('va', 'size', 'name', 'extent_parameter'))
        end = va + size
        label = 'System.' + name
        assert names[label.casefold()] == {va} and owners[va] == end
        assert fixed[str(va)]['chunks'] == [dict(start=va, end=end)]
        assert not any(a < end and va < b for a, b in occupied)
        assert not any(a < end and va < b and owner != va for a, b, owner in spans)
        ca, = mapped[label.casefold()]
        assert (size, ca) == SLOTS[va]
        upper, = [hi for lo, hi in bounds.contributions['system'] if lo <= ca < hi]
        i = bisect_right(bounds.points, ca)
        if i < len(bounds.points):
            upper = min(upper, bounds.points[i])
        code, cfields = base.bounded_body(compiled, ca, upper, profile='recovery')
        raw, nfields = base.bounded_body(native, va, end, profile='recovery')
        assert len(code) == len(raw) == size and code == raw
        assert all(f.relative and ca <= f.target < ca + size for f in cfields)
        assert all(f.relative and va <= f.target < end for f in nfields)
        instructions = decode(code, ca)
        assert code[-3:] == b'\xc2\x04\x00'
        assert any('[ebp + 8]' in ins.op_str for ins in instructions)
        assert not any(ins.mnemonic == 'call' for ins in instructions)
        declaration = ownership(source, lines, ca, size, name, extent)
        patches = prove_body(code, ca, compiled, raw, va, native, {})
        receipt = dict(compiled_va=ca, native_va=va, size=size, compiled_sha256=digest(code),
                       native_sha256=digest(raw), cfg_profile=system.d7_system_install.PROFILE,
                       compiled_finally_handlers=[], patches=patches,
                       instruction_sizes=[ins.size for ins in instructions])
        assert replay_link(code, ca, compiled, va, receipt) == raw
        record = dict(va=va, size=size, unit='System', name=name, map_symbol=label,
                      indexed_bytes=size, baseline_sha256=receipt['native_sha256'],
                      instructions=len(receipt['instruction_sizes']), link_proof=receipt,
                      file_offset=native.get_offset_from_rva(va - project['image_base']))
        assert resolver.resolve(record) == ca
        records.append(record)
        report.append(dict(receipt, va=va, symbol=label, indexed_bytes=size, outside_index_bytes=0,
                           native_chunks=[dict(start=va, end=end)], code=code.hex(), native=raw.hex(),
                           status='full_pascal_exact', source=declaration,
                           abi=dict(registers=['EAX Destination', 'EDX Destination capacity', 'ECX Source'],
                                    stack_parameter=extent, callee_pops=4, result='EAX'),
                           graph=shared.body_graph(code, ca, upper, cfields),
                           native_graph=shared.body_graph(raw, va, end, nfields)))
        occupied.append((va, end))
        print('proved', hex(va), size, label, flush=True)
    return records, report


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
    stock, = [layer for layer in project['pascal_layers'] if layer.get('source_directory') == STOCK]
    assert stock['origin'] == 'stock_dcu'
    if args.install:
        assert layer_digest(stock) == BEFORE
    else:
        assert not any(row['va'] in SLOTS for row in stock['functions'])
    with tempfile.TemporaryDirectory(prefix='system-unicode-', dir=ROOT / '.local') as tmp:
        records, rows = prove(project, settings, cases, Path(tmp) / 'carrier')
    total = sum(r['size'] for r in rows)
    report = dict(module=HERE.name, accepted_count=len(rows), functions=rows, full_native_bytes=total,
                  indexed_bytes=total, outside_index_bytes=0, source_edit_completed=False, runtime_tested=False,
                  stock_transition=dict(before=BEFORE, after=AFTER, retired_slots=sorted(SLOTS)),
                  pins=dict(binary_sha256=BASELINE, index_sha256=digest(shared.FIXED_INDEX.read_bytes())))
    layer = dict(settings, module=HERE.name, functions=records,
                 claim='Editable stock Delphi conversion overloads with no external address dependencies.')
    pins = read(PEER / 'inputs-sha256.json')
    for path in (Path(__file__), HERE / 'cases.json', PEER / 'verify.py', ROOT / 'tools/recovery_unicode_transition.py'):
        pins[path.relative_to(ROOT).as_posix()] = digest(path.read_bytes())
    data, pin_data = base.encode(report), base.encode(pins)
    if args.install:
        new = {record['va']: record for record in records}
        retired = [row for row in stock['functions'] if row['va'] in SLOTS]
        assert {row['va'] for row in retired} == SLOTS.keys()
        assert all(all(row[key] == new[row['va']][key] for key in ('size','file_offset','baseline_sha256','map_symbol'))
                   for row in retired)
        stock['functions'] = [row for row in stock['functions'] if row['va'] not in SLOTS]
        assert layer_digest(stock) == AFTER
        project['pascal_layers'].append(layer)
        manifest = base.v.ENC(project)
        proof_path.write_bytes(data)
        pin_path.write_bytes(pin_data)
        (PROJECT / 'project.json').write_bytes(manifest)
    else:
        assert previous == [layer] and proof_path.read_bytes() == data and pin_path.read_bytes() == pin_data
    print(f'{len(rows)} verified Delphi bodies / {total} indexed source bytes')


if __name__ == '__main__':
    main()
