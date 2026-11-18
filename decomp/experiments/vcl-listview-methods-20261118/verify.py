"""Verify source-pinned VCL virtual methods from explicit native class contracts."""
import argparse
from collections import defaultdict
import importlib.util
import json
from pathlib import Path
import re
import shutil
import tempfile

HERE = Path(__file__).resolve().parent
CARRIER_PROOF = HERE.parent / 'static-list-notifications-20261118'
spec = importlib.util.spec_from_file_location('_vcl_action_carrier', CARRIER_PROOF / 'verify.py')
carrier = importlib.util.module_from_spec(spec)
spec.loader.exec_module(carrier)
from address_link import decode, image_bytes, relocation_types, replay_link
from graph_link import code_symbols

D, ROOT, vcl = carrier.D, carrier.ROOT, carrier.vcl
read, sha, ptr = carrier.read, carrier.sha, carrier.ptr
NATIVE_FINALLY = carrier.base.shared.FINALLY


def bodies_for_unit(unit):
    original = D / 'reference/delphi7/Source/Vcl' / (unit + '.pas')
    source = D / 'recovered/pascal-vcl-142' / original.name
    assert source.read_bytes() == original.read_bytes()
    code = re.split(r'(?im)^implementation\s*$', source.read_text(encoding='latin1'))[1]
    heads = list(re.finditer(r'(?im)^(?:class\s+)?(?:procedure|function|constructor|destructor)\s+([\w.]+)', code))
    bodies = defaultdict(list)
    for i, match in enumerate(heads):
        upper = heads[i+1].start() if i+1 < len(heads) else len(code)
        bodies[match[1]].append(code[match.start():upper])
    return original, bodies


def owner_contract(here, contract, native, index, manifest, classes):
    spans = {row['va']: row['va'] + row['size'] for row in contract['methods']}
    ordered = sorted(spans.items())
    assert len(ordered) == len(contract['methods'])
    assert all(end <= next_va for (_, end), (next_va, _) in zip(ordered, ordered[1:]))
    def overlaps(start, end, va):
        return start < spans[va] and va < end
    for owner, info in index['ranges'].items():
        assert not any(overlaps(c['start'], c['end'], va) for va in spans if va != int(owner)
                       for c in info['chunks'])
    for layer in [manifest['pascal'], *manifest['pascal_layers']]:
        if layer.get('module') != contract['module']:
            assert not any(overlaps(r['va'], r['va']+r['size'], va)
                           for va in spans for r in layer['functions'])
    source = (here / 'proof.json').relative_to(ROOT).as_posix()
    for row in read(ROOT / 'recovery/accepted.json')['functions']:
        if row['va'] in spans:
            assert source in row['proof_sources'] and row['ranges'] == [[row['va'], spans[row['va']]]]
        else:
            assert not any(overlaps(start, end, va) for va in spans for start, end in row['ranges'])
    for owner in classes.values():
        for entry in owner['virtual_methods'] + owner['dynamic_methods']:
            assert all(not va < entry['address'] < end for va, end in ordered)
    rows = []
    for rec in contract['methods']:
        va, size = rec['va'], rec['size']
        meta = classes[rec['cls']]
        assert (meta['vmt'], meta['size']) == (rec['vmt'], rec['width'])
        assert ptr(native, rec['vmt'] + rec['slot']) == va
        chunks = index['ranges'].get(str(va), {}).get('chunks', [])
        assert chunks == rec['native_chunks'] and all(va <= c['start'] < c['end'] <= va+size for c in chunks)
        code, cfg = vcl.prior.managed.bounded(native, va, va+size, NATIVE_FINALLY)
        assert len(code) == size
        indexed = sum(c['end']-c['start'] for c in chunks)
        rows.append(dict(rec, native=code.hex(), native_sha256=sha(code), native_graph=cfg,
                         indexed_bytes=indexed, outside_index_bytes=size-indexed))
    return rows


def prove(compiled, native, map_text, manifest, contract, rows):
    entries = vcl.base.b.b.b.map_entries(map_text, compiled)
    code_names = defaultdict(set)
    for row in entries:
        if row['segment'] == 1:
            code_names[row['symbol']].add(row['address'])
    def address(symbol):
        at, = code_names[symbol]
        return at

    class_pairs = {}
    def class_vmt(name, width):
        if name not in class_pairs:
            cv, nv = vcl.prior.class_identity(compiled, native, name)
            assert ptr(compiled, cv-40) == ptr(native, nv-40) == width
            assert ptr(compiled, cv-76) == cv and ptr(native, nv-76) == nv
            assert compiled_reloc.get(cv-76) == native_reloc.get(nv-76) == 3
            class_pairs[name] = dict(compiled_vmt=cv, native_vmt=nv, size=width)
        row = class_pairs[name]
        assert row['size'] == width
        return row['compiled_vmt'], row['native_vmt']

    compiled_reloc, native_reloc = relocation_types(compiled), relocation_types(native)
    bindings, evidence = {}, []
    for witness in contract['bindings']:
        target, kind, arguments = witness['va'], witness['kind'], witness['args']
        if kind == 'installed':
            symbol, size, digest = arguments
            match, = [r for layer in [manifest['pascal'], *manifest['pascal_layers']] for r in layer['functions']
                      if r['va'] == target and r['map_symbol'] == symbol]
            assert (match['size'], match['baseline_sha256']) == (size, digest)
            assert sha(image_bytes(native, target, size)) == digest
            at = address(symbol)
        elif kind == 'historical':
            symbol, path = arguments
            assert vcl.historical_pair(path, symbol, target)
            at = address(symbol)
        elif kind in ('class_cell', 'class_vmt', 'vmt_slot'):
            name, width = arguments[0], arguments[-1]
            cv, nv = class_vmt(name, width)
            if kind == 'vmt_slot':
                slot = arguments[1]
                at = ptr(compiled, cv+slot)
                assert ptr(native, nv+slot) == target
                assert compiled_reloc.get(cv+slot) == native_reloc.get(nv+slot) == 3
            else:
                offset = -76 if kind == 'class_cell' else 0
                at = cv+offset
                assert nv+offset == target
        elif kind == 'catalog':
            symbol, = arguments
            catalog = read(D / 'reference/library_matches.json')
            assert sha(native.__data__) == catalog['input_sha256']
            assert any(r['symbol'] == symbol and int(r['address'], 16) == target
                       for category in ('matches', 'identities') for r in catalog[category])
            at = address(symbol)
        else:
            raise ValueError(f'Unsupported VCL binding: {kind}')
        assert at not in bindings or bindings[at] == target
        bindings[at] = target
        evidence.append(dict(witness, compiled_va=at))

    finally_c = address('System.@HandleFinally')
    symbols = code_symbols(map_text, compiled, contract['unit'], allow_methods=True)
    for row in rows:
        symbol = contract['unit'] + '.' + row['method']
        cv, nv = class_vmt(row['cls'], row['width'])
        slot = row['slot']
        at = address(symbol)
        assert ptr(compiled, cv+slot) == at and nv == row['vmt']
        assert compiled_reloc.get(cv+slot) == native_reloc.get(nv+slot) == 3
        assert at not in bindings or bindings[at] == row['va']
        bindings[at] = row['va']
    results = []
    for row in rows:
        symbol = contract['unit'] + '.' + row['method']
        at, va = address(symbol), row['va']
        code, cfg = vcl.prior.managed.bounded(compiled, at, symbols[at]['upper_bound'], finally_c)
        raw = bytes.fromhex(row['native'])
        patches = vcl.base.p.prove_body(code, at, compiled, raw, va, native, bindings,
                                       finally_handlers=(NATIVE_FINALLY,))
        has_finally = any(p['compiled_target'] == finally_c for p in patches)
        link = dict(row, name=row['method'], symbol=symbol, map_symbol=symbol, compiled_va=at,
                    code=code.hex(), compiled_sha256=sha(code), graph=cfg, patches=patches,
                    instruction_sizes=[ins.size for ins in decode(code, at)],
                    compiled_finally_handlers=[finally_c] if has_finally else [], status='full_pascal_exact')
        assert replay_link(code, at, compiled, va, vcl.proof(link)) == raw
        results.append(link)
    count = sum(r['size'] for r in results)
    indexed = sum(r['indexed_bytes'] for r in results)
    abi = dict(convention='Delphi register with declared stack arguments', classes=class_pairs,
               bindings=evidence, methods=[dict(name=r['method'], offset=r['slot']) for r in rows])
    return dict(schema=1, module=contract['module'], functions=results, matched_count=len(results),
                full_native_bytes=count, indexed_bytes=indexed, outside_index_bytes=count-indexed,
                abi=abi, source_edit_completed=False, runtime_tested=False)


def main(here=HERE):
    parser = argparse.ArgumentParser()
    phase = parser.add_mutually_exclusive_group()
    phase.add_argument('--native-evidence', type=Path)
    phase.add_argument('--freeze-install', action='store_true')
    args = parser.parse_args()
    contract_file = here / 'contract.json'
    contract = read(contract_file)
    native, index, manifest, _ = vcl.base.p.inputs()
    classes = carrier.base.menu.routing.parent.metadata(native)
    rows = owner_contract(here, contract, native, index, manifest, classes)
    if args.native_evidence:
        with args.native_evidence.open('xb') as output:
            output.write(vcl.ENC(rows))
        return

    original, bodies = bodies_for_unit(contract['unit'])
    for row in rows:
        body, = bodies[row['method']]
        assert not re.search(r'(?im)^\s*(asm|assembler)\b', body)
    seed, = [r for r in manifest['pascal_layers'] if r.get('module') == carrier.MODULE]
    carrier_pins = read(CARRIER_PROOF / 'inputs-sha256.json')
    paths = {HERE / 'verify.py', here / 'verify.py', CARRIER_PROOF / 'inputs-sha256.json', contract_file, original}
    for row in contract['bindings']:
        if row['kind'] == 'historical':
            paths.add(ROOT / row['args'][1])
        elif row['kind'] == 'catalog':
            paths.add(D / 'reference/library_matches.json')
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
    for name in [seed['source_directory'], *seed['unit_directories']]:
        shutil.copytree(D / 'recovered' / name, out / name,
                        ignore=shutil.ignore_patterns('build', '__pycache__', '*.dcu', '*.drc'))
    settings = vcl.settings(manifest)
    settings.update({key: seed[key] for key in ('source_directory', 'unit_directories', 'entry_point', 'output_image')})
    compiled = vcl.base.carrier_compile.compile_carrier(out, settings)
    assert any(path.stat().st_size > 1024 for path in out.rglob(contract['unit'] + '.dcu'))
    map_path = out / seed['source_directory'] / 'build' / Path(seed['entry_point']).with_suffix('.map')
    report = prove(compiled, native, map_path.read_text(), manifest, contract, rows)
    encoded = vcl.ENC(report)
    (out / 'proof.json').write_bytes(encoded)
    assert pins() == before
    layer = carrier.base.shared.layer_for(seed, native, manifest, report['functions'])
    layer.update(module=contract['module'], claim=contract['claim'])
    for row in layer['functions']:
        row['unit'] = contract['unit']
    installed = [r for r in manifest['pascal_layers'] if r.get('module') == contract['module']]
    if args.freeze_install:
        assert not installed
        for filename, data in [('inputs-sha256.json', vcl.ENC(before)), ('proof.json', encoded)]:
            with (here / filename).open('xb') as output:
                output.write(data)
        manifest['pascal_layers'].append(layer)
        (D / 'recovered/project.json').write_bytes((json.dumps(manifest, indent=2) + '\n').encode())
    else:
        assert installed == [json.loads(vcl.ENC(layer))]
        assert (here / 'proof.json').read_bytes() == encoded
    print(json.dumps(dict(passed=True, bodies=len(rows), bytes=report['full_native_bytes'], archive=str(out))))


if __name__ == '__main__':
    main()
