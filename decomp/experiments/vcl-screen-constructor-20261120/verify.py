"""Fresh Delphi constructor proof and installation for TScreen.Create."""
import argparse, importlib.util, json, sys
from copy import deepcopy
from pathlib import Path
from uuid import uuid4

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
EXP = ROOT / 'decomp/experiments'
sys.path.insert(0, str(EXP / 'ranking-local-20261120'))
import screen_followup as f
from recovery_family_evidence import FamilyEvidence

MODULE = HERE.name
REPORT = (HERE/'proof.json').relative_to(ROOT).as_posix()
SOURCE = 'pascal-vcl-142/Forms.pas'
EXPECTED = '7fb568129ea1efb5155328d7b6b1569b06f904ce9701b6e9b25244ed04c8ca1c'


def inventory():
    prior = f.read(EXP/'controls-paired-20261119/inputs-sha256.json')
    for path, expected in prior.items():
        f.require(f.v.sha((f.v.D/path).read_bytes()) == expected, 'Changed historical dependency: '+path)
    paths = {HERE/'verify.py', EXP/'ranking-local-20261120/forecast.json',
             EXP/'network-sockets-20261115/verify.py', f.forms.FROZEN}
    for module in tuple(sys.modules.values()):
        name = getattr(module, '__file__', None)
        if name:
            path = Path(name).resolve()
            if path.suffix == '.py' and (path.is_relative_to(EXP) or path.is_relative_to(ROOT/'tools') or path.is_relative_to(f.v.D/'toolchain')):
                paths.add(path)
    return {p.relative_to(ROOT).as_posix(): f.v.sha(p.read_bytes()) for p in sorted(paths)}


def verify(home, fresh):
    prior = f.read(EXP/'ranking-local-20261120/forecast.json')
    witness = f.Evidence(f.Snapshot(dict(prior['selection'], head=f.WITNESS, remote_main=f.WITNESS)))
    item, = [b for family in prior['options'] for b in family['bodies'] if b['symbol'] == f.CREATE]
    f.require((item['va'], item['size']) == (0x479fa4, 342), 'Changed native candidate')
    native, index, manifest, pins = f.v.s.base.p.inputs()
    frozen = f.read(f.forms.FROZEN)
    f.prepare(home, manifest, frozen['sources'], fresh=fresh)
    receipt = f.v.sha((home/'producer.json').read_bytes())
    carrier = f.Carrier(home, receipt)
    carrier.index_bounds()
    base, prepared, plan = carrier.plan([item], FamilyEvidence(carrier))
    pairs = base | {ca: na for ca, (na, _) in prepared.items()}
    missing = {(b['compiled'], b['native']) for b in plan['bindings'] if b['basis'] is None}
    f.require({na for _, na in missing} == f.CALLBACKS.keys(), 'Unexpected callback witnesses')
    added, witnesses = f.resolve_callbacks(carrier, witness, missing)
    pairs.update(added)
    proof = f.constructor_trial(carrier, item, pairs)
    f.require(proof['native_sha256'] == EXPECTED, 'Changed native body')
    seed = next(x for x in manifest['pascal_layers'] if x['source_directory'] == 'pascal-vcl-142')
    source_path = home/SOURCE
    source_hashes = {s['path']: s['sha256'] for s in seed['sources']}
    f.require(f.v.sha(source_path.read_bytes()) == source_hashes[SOURCE], 'Unpinned Pascal source')
    spec = importlib.util.spec_from_file_location('_constructor_source', EXP/'network-sockets-20261115/verify.py')
    source_checker = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(source_checker)
    at = proof['compiled_va']
    source = source_checker.source_owner(source_path.parent, f.CREATE, carrier.map_text, carrier.images[0], at, item['size'])
    f.require(source['declaration'].splitlines()[0] == 'constructor TScreen.Create(AOwner: TComponent);', 'Wrong overload')
    ca, va, size = at, item['va'], item['size']
    code, baseline = (f.v.image_bytes(image, entry, size) for image, entry in zip(carrier.images, (ca, va)))
    row = dict(proof, symbol=f.CREATE, map_symbol=f.CREATE, name='TScreen.Create',
               native_chunks=[dict(start=va, end=va+size)], indexed_bytes=size, outside_index_bytes=0,
               code=code.hex(), native=baseline.hex(), source=dict(source, path=SOURCE))
    layers = [manifest['pascal'], *manifest['pascal_layers']]
    occupied = [(q['va'], q['va']+q['size']) for layer in layers if layer.get('module') != MODULE for q in layer['functions']]
    f.require(not any(a < va+size and va < b for a,b in occupied), 'Installed overlap')
    for owner in f.read(ROOT/'recovery/accepted.json')['functions']:
        if any(a < va+size and va < b for a,b in owner['ranges']):
            f.require(owner['va'] == va and owner['ranges'] == [[va,va+size]] and REPORT in owner['proof_sources'], 'Ledger overlap')
    layer = deepcopy(seed)
    layer.update(module=MODULE, claim='VCL TScreen constructor and callback initialization.', functions=[dict(
        unit='Forms', name=row['name'], map_symbol=f.CREATE, va=va, size=size, indexed_bytes=size,
        instructions=len(row['instruction_sizes']), link_proof=f.v.proof(row), baseline_sha256=EXPECTED,
        file_offset=native.get_offset_from_rva(va-manifest['image_base']))])
    report = dict(module=MODULE, functions=[row], bindings=plan, callback_witnesses=witnesses,
                  accepted_count=1, sources=source_hashes, pins={k:v for k,v in pins.items() if k != 'manifest_sha256'},
                  full_native_bytes=size, indexed_bytes=size, outside_index_bytes=0,
                  source_edit_completed=False, runtime_tested=False)
    return manifest, layer, report


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--install', type=Path)
    args = ap.parse_args()
    home = (args.install or ROOT/'.local'/('screen-constructor-'+uuid4().hex[:8])).resolve()
    home.relative_to((ROOT/'.local').resolve())
    manifest, layer, report = verify(home, fresh=not bool(args.install))
    hashes = inventory()
    existing = [x for x in manifest['pascal_layers'] if x.get('module') == MODULE]
    if args.install:
        f.require(not existing and not (HERE/'proof.json').exists() and not (HERE/'inputs-sha256.json').exists(), 'Already installed')
        manifest['pascal_layers'].append(layer)
        (f.v.D/'recovered/project.json').write_bytes(f.v.ENC(manifest))
        (HERE/'proof.json').write_bytes(f.v.ENC(report))
        (HERE/'inputs-sha256.json').write_bytes(f.v.ENC(hashes))
    else:
        f.require(f.read(HERE/'inputs-sha256.json') == hashes, 'Proof inputs differ')
        f.require(existing == [layer] and (HERE/'proof.json').read_bytes() == f.v.ENC(report), 'Fresh proof differs')
    print('TScreen.Create: 1 body / 342 bytes verified')

if __name__ == '__main__':
    main()
