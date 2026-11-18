"""Prove editable Delphi methods using the on-image dynamic dispatch table."""
import argparse
from collections import defaultdict
import importlib.util
import json
from pathlib import Path
import re
import shutil
import struct
import tempfile

HERE = Path(__file__).resolve().parent
FULL = HERE.parent / 'vcl-common-controls-methods-20261118'
spec = importlib.util.spec_from_file_location('_official_vcl_methods', FULL / 'verify.py')
full = importlib.util.module_from_spec(spec)
spec.loader.exec_module(full)
from address_link import decode, image_bytes, relocation_types, replay_link
from graph_link import code_symbols

D, ROOT, vcl, read, sha = full.D, full.ROOT, full.vcl, full.read, full.sha
base = full.verify
ptr = base.ptr


def dmt(image, vmt, reloc):
    table = ptr(image, vmt-48)
    assert table and reloc.get(vmt-48) == 3
    count, = struct.unpack('<H', image_bytes(image, table, 2))
    assert 0 < count <= 1024
    selectors = struct.unpack(f'<{count}h', image_bytes(image, table+2, count*2))
    addresses = table+2+count*2
    assert len(set(selectors)) == count
    entries = {}
    for i, selector in enumerate(selectors):
        cell = addresses+4*i
        assert reloc.get(cell) == 3
        entries[selector] = dict(va=ptr(image, cell), cell=cell)
    return entries


def native_evidence(here, contract, native, index, manifest, metadata):
    spans = {r['va']:r['va']+r['size'] for r in contract['methods']}
    ordered = sorted(spans.items())
    assert len(spans) == len(contract['methods'])
    assert all(end <= next_va for (_, end), (next_va, _) in zip(ordered, ordered[1:]))
    def overlaps(start, end, va):
        return start < spans[va] and va < end
    for owner, ranges in index['ranges'].items():
        assert not any(overlaps(c['start'], c['end'], va) for va in spans if va != int(owner)
                       for c in ranges['chunks'])
    for layer in [manifest['pascal'], *manifest['pascal_layers']]:
        if layer.get('module') != contract['module']:
            assert not any(overlaps(row['va'], row['va']+row['size'], va)
                           for va in spans for row in layer['functions'])
    report = (here / 'proof.json').relative_to(ROOT).as_posix()
    for row in read(ROOT / 'recovery/accepted.json')['functions']:
        if row['va'] in spans:
            owner = row['va']
            assert report in row['proof_sources'] and row['ranges'] == [[owner, spans[owner]]]
        else:
            assert not any(overlaps(start, end, va) for start, end in row['ranges'] for va in spans)
    for cls in metadata.values():
        for row in cls['virtual_methods'] + cls['dynamic_methods']:
            assert all(not va < row['address'] < end for va, end in ordered)

    native_reloc = relocation_types(native)
    dispatch = {}
    rows = []
    for item in contract['methods']:
        va, size, cls, selector = item['va'], item['size'], item['cls'], item['slot']
        info = metadata[cls]
        assert (info['vmt'], info['size']) == (item['vmt'], item['width'])
        if cls not in dispatch:
            dispatch[cls] = dmt(native, item['vmt'], native_reloc)
        record, = [r for r in info['dynamic_methods'] if r['index'] == selector]
        slot = dispatch[cls][selector]
        assert slot['va'] == record['address'] == va
        chunks = index['ranges'].get(str(va), {}).get('chunks', [])
        assert chunks == item['native_chunks']
        assert all(va <= c['start'] < c['end'] <= va+size for c in chunks)
        raw, graph = vcl.prior.managed.bounded(native, va, va+size, base.NATIVE_FINALLY)
        assert len(raw) == size
        indexed = sum(c['end']-c['start'] for c in chunks)
        rows.append(dict(item, native=raw.hex(), native_sha256=sha(raw), native_graph=graph,
                         native_dmt_cell=slot['cell'], indexed_bytes=indexed, outside_index_bytes=size-indexed))
    return rows


def prove(compiled, native, map_text, manifest, contract, rows):
    entries = vcl.base.b.b.b.map_entries(map_text, compiled)
    names = defaultdict(set)
    for row in entries:
        if row['segment'] == 1:
            names[row['symbol']].add(row['address'])
    def address(name):
        at, = names[name]
        return at
    compiled_reloc, native_reloc = relocation_types(compiled), relocation_types(native)
    classes = {}
    def class_vmt(name, width):
        if name not in classes:
            cv, nv = vcl.prior.class_identity(compiled, native, name)
            assert ptr(compiled, cv-40) == ptr(native, nv-40) == width
            assert ptr(compiled, cv-76) == cv and ptr(native, nv-76) == nv
            assert compiled_reloc.get(cv-76) == native_reloc.get(nv-76) == 3
            classes[name] = dict(compiled_vmt=cv, native_vmt=nv, size=width)
        result = classes[name]
        assert result['size'] == width
        return result['compiled_vmt'], result['native_vmt']

    catalog = read(D / 'reference/library_matches.json')
    assert sha(native.__data__) == catalog['input_sha256']
    proven_calls = {(r['symbol'],int(r['address'],16)) for kind in ('identities','matches') for r in catalog[kind]}
    candidate_callees = defaultdict(list)
    for layer in [manifest['pascal'], *manifest['pascal_layers']]:
        for row in layer['functions']:
            candidate_callees[row['va']].append(row)
    bindings, evidence = {}, []
    for row in contract['bindings']:
        target, kind, args = row['va'], row['kind'], row['args']
        if kind == 'installed':
            name, size, digest = args
            match, = [r for r in candidate_callees[target] if r.get('map_symbol') == name]
            assert (size, digest) == (match['size'], match['baseline_sha256'])
            assert sha(image_bytes(native, target, size)) == digest
            at = address(name)
        elif kind == 'catalog':
            name, = args
            assert (name,target) in proven_calls
            at = address(name)
        elif kind == 'historical':
            name, path = args
            assert vcl.historical_pair(path, name, target)
            at = address(name)
        elif kind in ('class_cell', 'class_vmt', 'vmt_slot'):
            cv, nv = class_vmt(args[0], args[-1])
            if kind == 'vmt_slot':
                off = args[1]
                at = ptr(compiled, cv+off)
                assert ptr(native, nv+off) == target
                assert compiled_reloc.get(cv+off) == native_reloc.get(nv+off) == 3
            else:
                off = -76 if kind == 'class_cell' else 0
                at = cv+off
                assert nv+off == target
        else:
            raise ValueError(f'Unknown DMT dependency kind {kind}')
        assert at not in bindings or bindings[at] == target
        bindings[at] = target
        evidence.append(dict(row, compiled_va=at))

    finally_c = address('System.@HandleFinally')
    symbols = code_symbols(map_text, compiled, contract['unit'], allow_methods=True)
    dynamic = {}
    selected = {}
    for row in rows:
        symbol = contract['unit'] + '.' + row['method']
        at, cls = address(symbol), row['cls']
        cv, nv = class_vmt(cls, row['width'])
        assert nv == row['vmt']
        if cls not in dynamic:
            dynamic[cls] = dmt(compiled, cv, compiled_reloc)
        slot = dynamic[cls][row['slot']]
        assert slot['va'] == at
        assert at not in bindings or bindings[at] == row['va']
        bindings[at] = row['va']
        selected[row['va']] = (symbol, at, slot['cell'])

    results = []
    for row in rows:
        va = row['va']
        symbol, at, cell = selected[va]
        code, graph = vcl.prior.managed.bounded(compiled, at, symbols[at]['upper_bound'], finally_c)
        raw = bytes.fromhex(row['native'])
        patches = vcl.base.p.prove_body(code, at, compiled, raw, va, native, bindings,
                                       finally_handlers=(base.NATIVE_FINALLY,))
        handlers = [finally_c] if any(q['compiled_target'] == finally_c for q in patches) else []
        link = dict(row, name=row['method'], symbol=symbol, map_symbol=symbol, compiled_va=at,
                    compiled_dmt_cell=cell, code=code.hex(), compiled_sha256=sha(code), graph=graph, patches=patches,
                    instruction_sizes=[ins.size for ins in decode(code, at)],
                    compiled_finally_handlers=handlers, status='full_pascal_exact')
        assert replay_link(code, at, compiled, va, vcl.proof(link)) == raw
        results.append(link)
    count = sum(r['size'] for r in results)
    indexed = sum(r['indexed_bytes'] for r in results)
    return dict(schema=1, module=contract['module'], functions=results, matched_count=len(results),
                full_native_bytes=count, indexed_bytes=indexed, outside_index_bytes=count-indexed,
                abi=dict(convention='Delphi register and signed 16-bit DMT selectors', bindings=evidence,
                         classes=classes), source_edit_completed=False, runtime_tested=False)


def main(here=HERE):
    parser = argparse.ArgumentParser()
    phase = parser.add_mutually_exclusive_group()
    phase.add_argument('--native-evidence', type=Path)
    phase.add_argument('--freeze-install', action='store_true')
    args = parser.parse_args()
    contract_file = here / 'contract.json'
    contract = read(contract_file)
    native, index, manifest, _ = vcl.base.p.inputs()
    metadata = base.carrier.base.menu.routing.parent.metadata(native)
    rows = native_evidence(here, contract, native, index, manifest, metadata)
    if args.native_evidence:
        with args.native_evidence.open('xb') as output:
            output.write(vcl.ENC(rows))
        return
    original, bodies = base.bodies_for_unit(contract['unit'])
    for row in rows:
        body, = bodies[row['method']]
        assert not re.search(r'(?im)^\s*(asm|assembler)\b', body)
    seed, = [r for r in manifest['pascal_layers'] if r.get('module') == full.SEED]
    carrier_pins = read(FULL / 'inputs-sha256.json')
    paths = {HERE / 'verify.py', here / 'verify.py', FULL / 'inputs-sha256.json',
             contract_file, original, D / 'reference/library_matches.json'}
    paths.update(ROOT / r['args'][1] for r in contract['bindings'] if r['kind'] == 'historical')
    def pins():
        for relative, expected in carrier_pins.items():
            assert sha((D / relative).read_bytes()) == expected, relative
        return {**carrier_pins, **{p.relative_to(D).as_posix(): sha(p.read_bytes()) for p in paths}}
    before = pins()
    if not args.freeze_install:
        assert before == read(here / 'inputs-sha256.json')
    archives = ROOT / '.local' / contract['module']
    archives.mkdir(exist_ok=True)
    out = Path(tempfile.mkdtemp(prefix='proof-', dir=archives))
    source = seed['source_directory']
    for name in sorted({source, *seed['unit_directories']}):
        shutil.copytree(D / 'recovered' / name, out / name,
                        ignore=shutil.ignore_patterns('build', '__pycache__', '*.dcu', '*.drc'))
    settings = vcl.settings(manifest)
    settings.update({key: seed[key] for key in ('source_directory','unit_directories','entry_point','output_image')})
    compiled = vcl.base.carrier_compile.compile_carrier(out, settings)
    assert any(path.stat().st_size > 1024 for path in out.rglob(contract['unit']+'.dcu'))
    map_path = out / source / 'build' / Path(seed['entry_point']).with_suffix('.map')
    report = prove(compiled, native, map_path.read_text(), manifest, contract, rows)
    encoded = vcl.ENC(report)
    (out / 'proof.json').write_bytes(encoded)
    assert pins() == before
    layer = base.carrier.base.shared.layer_for(seed, native, manifest, report['functions'])
    layer.update(module=contract['module'], claim=contract['claim'])
    for row in layer['functions']:
        row['unit'] = contract['unit']
    installed = [r for r in manifest['pascal_layers'] if r.get('module') == contract['module']]
    if args.freeze_install:
        assert not installed
        for name, data in [('inputs-sha256.json', vcl.ENC(before)), ('proof.json', encoded)]:
            with (here / name).open('xb') as output:
                output.write(data)
        manifest['pascal_layers'].append(layer)
        (D / 'recovered/project.json').write_bytes((json.dumps(manifest, indent=2)+'\n').encode())
    else:
        assert installed == [json.loads(vcl.ENC(layer))]
        assert (here / 'proof.json').read_bytes() == encoded
    print(json.dumps(dict(passed=True, bodies=len(rows), bytes=report['full_native_bytes'], archive=str(out))))


if __name__ == '__main__':
    main()
