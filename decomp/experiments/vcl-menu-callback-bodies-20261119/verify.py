"""Install the independently bounded VCL menu callback bodies."""
import argparse
from copy import deepcopy
from pathlib import Path
import sys
from uuid import uuid4


HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(HERE.parent / 'controls-paired-20261119'))
from trial import digest, read, require, save, v


LOOKUP = HERE.parent / 'vcl-menu-lookup-context-20261119'
MUTATION = HERE.parent / 'vcl-menu-item-ownership-20261119'
SOURCE = 'pascal-fast-vcl-129/Menus.pas'
lookup = v.load('_menu_callback_lookup', LOOKUP / 'verify.py')
mutation = v.load('_menu_callback_ownership', MUTATION / 'verify.py')


def inventory():
    hashes = {}
    for verifier, directory in ((lookup, LOOKUP), (mutation, MUTATION)):
        for relative, expected in verifier.inventory().items():
            require(hashes.setdefault(relative, expected) == expected, 'Conflicting proof input ' + relative)
        proof = directory / 'proof.json'
        hashes[proof.relative_to(v.D).as_posix()] = digest(proof)
    hashes[HERE.relative_to(v.D).as_posix() + '/verify.py'] = digest(Path(__file__))
    return hashes


def recover(home, seed, native, index, fresh):
    compiled, map_text = lookup.carrier(home, seed, fresh)
    mapped, _ = lookup.symbols(v.s.base.b.b.b.map_entries(map_text, compiled))
    methods = (
        (lookup, 'Menus.TMenu.FindItem.Find', 'Menus.Find', False),
        (mutation, 'Menus.TMenuItem.SubItemChanged', 'Menus.TMenuItem.SubItemChanged', True),
    )
    rows = []
    for verifier, symbol, source_name, has_map_symbol in methods:
        result = verifier.recover(home, seed, native, index, False)
        require(not result['failures'], 'Linked caller did not verify: ' + str(result['failures']))
        ca, code, va, baseline = verifier.callback_consumers(compiled, native, mapped, index)[symbol]
        binding = result['bindings'][ca]
        size = len(code)
        chunk = dict(start=va, end=va + size)
        require(index['ranges'][str(va)]['chunks'] == [chunk] and len(baseline) == size,
                'Unexpected callback extent')
        require(not any(c['start'] < va + size and c['end'] > va for key, owner in index['ranges'].items()
                        if int(key) != va for c in owner['chunks']), 'Overlapping original callback owner')
        require(binding['native_sha256'] == v.sha(baseline) and binding['compiled_sha256'] == v.sha(code),
                'Verified callback bytes changed')
        source = lookup.source_check.source_owner((home / SOURCE).parent, source_name, map_text, compiled, ca, size)
        row = dict(symbol=symbol, name=symbol.partition('.')[2], va=va, compiled_va=ca, size=size,
                   indexed_bytes=size, outside_index_bytes=0, native_chunks=[chunk], profile='ordinary',
                   source=dict(source, path=SOURCE), status='full_pascal_exact',
                   code=code.hex(), native=baseline.hex(), compiled_sha256=v.sha(code), native_sha256=v.sha(baseline),
                   instruction_sizes=[ins.size for ins in v.decode(code, ca)], compiled_finally_handlers=[],
                   patches=binding['patches'], graph=binding['compiled_graph'], native_graph=binding['native_graph'],
                   callback_binding=binding)
        if has_map_symbol:
            row['map_symbol'] = symbol
        require(v.replay_link(code, ca, compiled, va, v.proof(row)) == baseline, 'Callback replay differs')
        rows.append(row)
        print(symbol, 'passed', flush=True)
    return rows


def admit(home, install, probe):
    pinned = inventory()
    native, index, manifest, pins = v.s.base.p.inputs()
    seed = lookup.layer_seed(manifest)
    functions = recover(home, seed, native, index, not install)
    if probe:
        save(home / 'callbacks.json', functions)
        return
    existing = [layer for layer in manifest['pascal_layers'] if layer.get('module') == HERE.name]
    layer = {key: deepcopy(value) for key, value in seed.items() if key not in ('functions', 'claim', 'module', 'skipped')}
    layer.update(module=HERE.name, claim='Complete source-owned VCL callback bodies', functions=[])
    occupied = [(row['va'], row['va'] + row['size']) for other in (manifest['pascal'], *manifest['pascal_layers'])
                if other.get('module') != HERE.name for row in other.get('functions', ())]
    for row in functions:
        va, size = row['va'], row['size']
        require(not any(a < va + size and b > va for a, b in occupied), 'Installed callback overlap')
        occupied.append((va, va + size))
        installed = dict(unit='Menus', name=row['name'], va=va, size=size, indexed_bytes=size,
                         instructions=len(row['instruction_sizes']), link_proof=v.proof(row),
                         baseline_sha256=row['native_sha256'],
                         file_offset=native.get_offset_from_rva(va - manifest['image_base']))
        if 'map_symbol' in row:
            installed['map_symbol'] = row['map_symbol']
        layer['functions'].append(installed)
    total = sum(row['size'] for row in functions)
    report = dict(module=HERE.name, functions=functions, accepted_count=len(functions), full_native_bytes=total,
                  indexed_bytes=total, outside_index_bytes=0, source_edit_completed=False, runtime_tested=False,
                  sources={entry['path']: entry['sha256'] for entry in seed['sources']},
                  pins={key: value for key, value in pins.items() if key != 'manifest_sha256'})
    proof_path, pins_path = HERE / 'proof.json', HERE / 'inputs-sha256.json'
    require(inventory() == pinned, 'Proof inputs changed during verification')
    if install:
        require(not existing and not proof_path.exists() and not pins_path.exists(), 'Already installed')
        manifest['pascal_layers'].append(layer)
        (v.D / 'recovered/project.json').write_bytes(v.ENC(manifest))
        proof_path.write_bytes(v.ENC(report))
        pins_path.write_bytes(v.ENC(pinned))
    else:
        require(existing == [layer] and read(pins_path) == pinned and proof_path.read_bytes() == v.ENC(report),
                'Fresh callback proof differs')
    print(f'{len(functions)} bodies / {total} verified bytes')


def main():
    parser = argparse.ArgumentParser()
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument('--probe', type=Path)
    mode.add_argument('--install', type=Path)
    args = parser.parse_args()
    home = (args.probe or args.install or ROOT / '.local' / (HERE.name + '-' + uuid4().hex[:8])).resolve()
    home.relative_to((ROOT / '.local').resolve())
    admit(home, args.install is not None, args.probe is not None)


if __name__ == '__main__':
    main()
