"""Verify the exact Pascal overload called by the accepted TMenu property setter."""
import argparse
from copy import deepcopy
from pathlib import Path
import re
import sys
from uuid import uuid4

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
PRIOR = HERE.parent / 'vcl-menu-bidi-20261119'
sys.path[:0] = [str(PRIOR), str(HERE.parent / 'controls-paired-20261119')]
from trial import digest, read, require, strict, symbols, v

from overload import menu_bindings

prior = v.load('_menu_bidi_setter_verifier', PRIOR / 'verify.py')
direct_path = HERE.parent / 'vcl-direct-call-closure-20261119/direct_call.py'
direct = v.load('_menu_bidi_direct', direct_path)
SYMBOL = 'Menus.TMenu.ParentBiDiModeChanged'
VA = 0x4853F4
SIZE = 37
PROOF = HERE / 'proof.json'
PINS = HERE / 'inputs-sha256.json'


def inventory():
    old = prior.inventory()
    require(old == read(PRIOR / 'inputs-sha256.json'), 'Accepted setter pins changed')
    paths = (Path(__file__).resolve(), PRIOR / 'proof.json', PRIOR / 'inputs-sha256.json', direct_path, direct.BASE)
    return {**old, **{path.relative_to(v.D).as_posix(): digest(path) for path in paths}}


def recover(home, fresh):
    pinned = inventory()
    native, index, manifest, pins = v.s.base.p.inputs()
    seed = prior.layer_seed(manifest)
    compiled, map_text = prior.carrier(home, seed, fresh)
    entries = v.s.base.b.b.b.map_entries(map_text, compiled)
    mapped, idr = symbols(entries)
    for path in prior.IDR:
        for name, addr in re.findall(r'^\s*0001:[0-9A-Fa-f]+\s+(\S+)_([0-9A-Fa-f]{8})\s*$', path.read_text(), re.M):
            idr[name.casefold()].add(int(addr, 16))
    (ca, native_va, overload), = menu_bindings(compiled, native, map_text, mapped, idr, {})
    require(native_va == VA and overload['size'] == SIZE, 'Unexpected overload target')
    setter, = read(PRIOR / 'proof.json')['functions']
    start = setter['va']
    call, = [field for field in setter['native_graph']['fields']
             if field['kind'] == 'relative_branch' and field['target'] == VA and field['width'] == 4]
    instruction = start + call['offset'] - 1
    row = dict(symbol=SYMBOL, va=VA, size=SIZE, caller=dict(caller=start, caller_end=start + setter['size'],
        prior_proof=(PRIOR / 'proof.json').relative_to(ROOT).as_posix(), at=instruction,
        bytes=bytes.fromhex(setter['native'])[instruction - start:instruction - start + 5].hex()))
    dispatch = direct.DirectCallExtentProof(compiled, native, index, mapped, idr).dispatch(row, ca)
    mapped[1, SYMBOL.casefold()] = {ca}
    idr[SYMBOL.casefold()] = {VA}
    pairs = {at: evidence['native'] for at, evidence in overload['calls'].items()}
    bounds = v.code_symbols(map_text, compiled, 'Menus', allow_methods=True)
    proof = strict(row, (compiled, native), index, bounds, mapped, idr, pairs, [])
    require(proof['compiled_sha256'] == overload['compiled_sha256'] and proof['native_sha256'] == overload['native_sha256'],
            'Compiled or native overload bytes differ from independent evidence')
    path = 'pascal-fast-vcl-129/Menus.pas'
    hashes = {item['path']: item['sha256'] for item in seed['sources']}
    require(digest(home / path) == hashes[path], 'Unpinned menu implementation')
    proof.update(dispatch=dispatch, source=dict(overload['source'], path=path))
    report = dict(module=HERE.name, functions=[proof], bindings=overload['calls'], overload=overload,
        accepted_count=1, full_native_bytes=SIZE, indexed_bytes=SIZE, outside_index_bytes=0, sources=hashes,
        pins={key: digest for key, digest in pins.items() if key != 'manifest_sha256'},
        source_edit_completed=False, runtime_tested=False)
    installed = dict(unit='Menus', name=proof['name'], map_symbol=SYMBOL, va=VA, size=SIZE, indexed_bytes=SIZE,
        instructions=len(proof['instruction_sizes']), link_proof=v.proof(proof),
        baseline_sha256=proof['native_sha256'], file_offset=native.get_offset_from_rva(VA - manifest['image_base']))
    active = [manifest['pascal'], *manifest['pascal_layers']]
    layer = deepcopy(seed)
    layer.update(module=HERE.name, claim='No-argument TMenu overload from an accepted direct caller.', functions=[installed])
    expected = PROOF.relative_to(ROOT).as_posix()
    for item in read(ROOT / 'recovery/accepted.json')['functions']:
        if any(lo < VA + SIZE and VA < hi for lo, hi in item['ranges']):
            require(item['va'] == VA and item['ranges'] == [[VA, VA + SIZE]] and expected in item['proof_sources'],
                    'Conflicting menu owner in ledger')
    for candidate in active:
        if candidate.get('module') == HERE.name:
            continue
        require(not any(item['va'] < VA + SIZE and VA < item['va'] + item['size'] for item in candidate['functions']),
                'Conflicting installed menu owner')
    require(inventory() == pinned, 'Proof inputs changed during validation')
    return report, layer, manifest, pinned


def main():
    parser = argparse.ArgumentParser()
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument('--probe', type=Path)
    mode.add_argument('--install', type=Path)
    args = parser.parse_args()
    home = (args.probe or args.install or ROOT / '.local' / ('menu-bidi-handler-' + uuid4().hex[:8])).resolve()
    home.relative_to((ROOT / '.local').resolve())
    report, layer, manifest, pins = recover(home, args.install is None)
    if args.probe is None:
        existing = [item for item in manifest['pascal_layers'] if item.get('module') == HERE.name]
        if args.install:
            require(not existing and not PROOF.exists() and not PINS.exists(), 'Already installed')
            manifest['pascal_layers'].append(layer)
            (v.D / 'recovered/project.json').write_bytes(v.ENC(manifest))
            PROOF.write_bytes(v.ENC(report))
            PINS.write_bytes(v.ENC(pins))
        else:
            require(existing == [layer] and PROOF.read_bytes() == v.ENC(report) and read(PINS) == pins,
                    'Fresh overload proof differs')
    print('1 body / 37 verified bytes')


if __name__ == '__main__':
    main()
