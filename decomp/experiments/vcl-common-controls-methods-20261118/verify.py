"""Rebuild stock VCL method contracts with the full Delphi 7 carrier."""
import argparse
import importlib.util
import json
from pathlib import Path
import re
import shutil
import tempfile

HERE = Path(__file__).resolve().parent
VMT = HERE.parent / 'vcl-listview-methods-20261118'
spec = importlib.util.spec_from_file_location('_vcl_method_proofs', VMT / 'verify.py')
verify = importlib.util.module_from_spec(spec)
spec.loader.exec_module(verify)
D, ROOT, vcl = verify.D, verify.ROOT, verify.vcl
read, sha = verify.read, verify.sha
SEED = 'official-vcl-142'


def main(here=HERE):
    parser = argparse.ArgumentParser()
    phase = parser.add_mutually_exclusive_group()
    phase.add_argument('--native-evidence', type=Path)
    phase.add_argument('--freeze-install', action='store_true')
    args = parser.parse_args()
    contract_file = here / 'contract.json'
    contract = read(contract_file)
    native, index, manifest, _ = vcl.base.p.inputs()
    classes = verify.carrier.base.menu.routing.parent.metadata(native)
    rows = verify.owner_contract(here, contract, native, index, manifest, classes)
    if args.native_evidence:
        with args.native_evidence.open('xb') as output:
            output.write(vcl.ENC(rows))
        return

    original, bodies = verify.bodies_for_unit(contract['unit'])
    for row in rows:
        body, = bodies[row['method']]
        assert not re.search(r'(?im)^\s*(asm|assembler)\b', body)
    seed, = [r for r in manifest['pascal_layers'] if r.get('module') == SEED]
    carrier_pins = read(VMT / 'inputs-sha256.json')
    for row in seed['sources']:
        key = 'recovered/' + row['path']
        assert key not in carrier_pins or carrier_pins[key] == row['sha256']
        carrier_pins[key] = row['sha256']
    paths = {HERE / 'verify.py', here / 'verify.py', VMT / 'inputs-sha256.json', contract_file, original}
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
    source = seed['source_directory']
    for name in sorted({source, *seed['unit_directories']}):
        shutil.copytree(D / 'recovered' / name, out / name,
                        ignore=shutil.ignore_patterns('build', '__pycache__', '*.dcu', '*.drc'))
    settings = vcl.settings(manifest)
    settings.update({key: seed[key] for key in ('source_directory', 'unit_directories', 'entry_point', 'output_image')})
    compiled = vcl.base.carrier_compile.compile_carrier(out, settings)
    assert any(path.stat().st_size > 1024 for path in out.rglob(contract['unit'] + '.dcu'))
    map_path = out / source / 'build' / Path(seed['entry_point']).with_suffix('.map')
    report = verify.prove(compiled, native, map_path.read_text(), manifest, contract, rows)
    encoded = vcl.ENC(report)
    (out / 'proof.json').write_bytes(encoded)
    assert pins() == before
    layer = verify.carrier.base.shared.layer_for(seed, native, manifest, report['functions'])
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
