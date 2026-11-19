"""Prove source-backed Delphi menu actions and window focus messages."""
import argparse
from collections import defaultdict
from copy import deepcopy
import importlib.util
from pathlib import Path
import re
import shutil
import sys
from uuid import uuid4

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(HERE.parent / 'controls-paired-20261119'))
from trial import digest, read, require, save, strict, symbols, v
from address_link import relocation_types
from call_bindings import import_thunks, requests

CARRIER = 'pascal-list-action-controls'
MENU_IDR = HERE.parent / 'fast-vcl-129/native-identities.map'


def load(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


owner = load('_menu_focus_source', HERE.parent / 'network-sockets-20261115/verify.py')
layout = load('_menu_focus_layout', HERE.parent / 'vcl-control-message-dispatch-20261118/verify.py')


def layer_seed(manifest):
    return next(layer for layer in manifest['pascal_layers'] if layer['source_directory'] == CARRIER)


def carrier(home, seed, fresh):
    config = {k: value for k, value in seed.items() if k not in ('functions', 'module', 'claim', 'skipped')}
    tool_root = v.D / 'recovered'
    for key in ('compiler', 'library_directory'):
        config[key] = str((tool_root / config[key]).resolve())
    for key in ('libraries', 'compiler_support'):
        config[key] = [dict(item, path=str((tool_root / item['path']).resolve())) for item in config.get(key, [])]
    require(config['compiler_profile'] == v.base.carrier_compile.PROFILE, 'Unexpected compiler profile')
    paths = (home / CARRIER / 'build' / seed['output_image'],
             home / CARRIER / 'build' / (Path(seed['entry_point']).stem + '.map'))
    receipt = home / 'producer.json'
    if fresh:
        require(not home.exists(), 'Carrier work directory already exists')
        for directory in (CARRIER, *seed['unit_directories']):
            shutil.copytree(v.D / 'recovered' / directory, home / directory,
                            ignore=shutil.ignore_patterns('*.dcu', '*.drc', 'build', '__pycache__'))
    source_hashes = {source['path']: digest(home / source['path']) for source in seed['sources']}
    require(source_hashes == {source['path']: source['sha256'] for source in seed['sources']}, 'Carrier source changed')
    if fresh:
        compiled = v.base.carrier_compile.compile_carrier(home, config)
    evidence = dict(sources=source_hashes, config=config, artifacts={path.name: digest(path) for path in paths})
    if fresh:
        save(receipt, evidence)
    else:
        require(read(receipt) == evidence, 'Saved DLL, MAP or configuration changed')
        compiled = v.load_pe(paths[0].read_bytes())
    return compiled, paths[1].read_text()


def recover(home, seed, native, index, fresh):
    rows = read(HERE / 'forecast.json')['bodies']
    compiled, text = carrier(home, seed, fresh)
    entries = v.s.base.b.b.b.map_entries(text, compiled)
    mapped, idr = symbols(entries)
    for symbol, va in re.findall(r'^\s*0001:[0-9A-Fa-f]+\s+(\S+)_([0-9A-Fa-f]{8})\s*$', MENU_IDR.read_text(), re.M):
        idr[symbol.casefold()].add(int(va, 16))
    consumer_bytes = {}
    for row in rows:
        name, va, size = row['symbol'], row['va'], row['size']
        ca, = mapped[1, name.casefold()]
        consumer_bytes[name] = ca, v.image_bytes(compiled, ca, size), va, v.image_bytes(native, va, size)
    entry_names = defaultdict(set)
    for entry in entries:
        if entry['segment'] == 1:
            entry_names[entry['address']].add(entry['symbol'].casefold())
    thunk_id = (import_thunks(compiled), import_thunks(native))
    pairs = {}
    binding_evidence = {}
    for (ca, va), callers in sorted(requests(consumer_bytes, compiled, native).items()):
        names = [name for name in sorted(entry_names[ca]) if mapped[1, name] == {ca} and idr[name] == {va}]
        left, right = (lookup(address) for lookup, address in zip(thunk_id, (ca, va)))
        if names:
            evidence = dict(kind='unique MAP and native IDR', names=names)
        elif left and left == right:
            evidence = dict(kind='identical import thunk', library=left[0].decode('ascii'),
                            entry=left[1].decode('ascii'))
        else:
            continue
        require(pairs.get(ca, va) == va, 'Conflicting direct branch ownership')
        pairs[ca] = va
        binding_evidence[ca] = dict(evidence, compiled=ca, native=va, callers=sorted(callers))
    bounds = {}
    for unit in ('Menus', 'Controls'):
        bounds.update(v.code_symbols(text, compiled, unit, allow_methods=True))
    cv, nv = layout.vcl.prior.class_identity(compiled, native, 'TWinControl')
    width = layout.ptr(native, nv - 40)
    tables = []
    for image, address in ((compiled, cv), (native, nv)):
        reloc = relocation_types(image)
        require(layout.ptr(image, address - 76) == address and reloc.get(address - 76) == 3,
                'Unverified TWinControl class self pointer')
        require(layout.ptr(image, address - 40) == width, 'Incompatible TWinControl layout')
        tables.append(layout.dmt(image, address, reloc))
    result = dict(functions=[], failures={}, bindings=binding_evidence)
    for item in rows:
        symbol, va, size = item['symbol'], item['va'], item['size']
        try:
            ca, = mapped[1, symbol.casefold()]
            unit = symbol.partition('.')[0]
            path, = [source['path'] for source in seed['sources']
                     if Path(source['path']).name.casefold() == f'{unit}.pas'.casefold()]
            source = owner.source_owner((home / path).parent, symbol, text, compiled, ca, size)
            source['path'] = path
            proof = strict(item, (compiled, native), index, bounds, mapped, idr, pairs, [])
            require(proof['native_sha256'] == proof['compiled_sha256'] == item['body_sha256'], 'Forecast changed')
            if 'selector' in item:
                left, right = (table[item['selector']] for table in tables)
                require((left['va'], right['va']) == (ca, va), 'Focus message slot ownership changed')
                proof['dispatch'] = dict(selector=item['selector'], class_width=width,
                                         compiled_vmt=cv, native_vmt=nv, compiled_slot=left, native_slot=right)
            proof['source'] = source
            result['functions'].append(proof)
        except (AssertionError, ValueError, KeyError, StopIteration) as error:
            result['failures'][symbol] = str(error) or repr(error)
        print(symbol, result['failures'].get(symbol, 'passed'), flush=True)
    return result


def inventory():
    prior = HERE.parent / 'controls-paired-20261119/inputs-sha256.json'
    hashes = read(prior)
    for relative, expected in hashes.items():
        require(digest(v.D / relative) == expected, 'Changed dependency: ' + relative)
    paths = (prior, MENU_IDR, HERE / 'verify.py', HERE / 'forecast.json',
             Path(owner.__file__), Path(layout.__file__), Path(layout.base.__file__),
             Path(sys.modules[requests.__module__].__file__))
    for path in paths:
        hashes[path.relative_to(v.D).as_posix()] = digest(path)
    return hashes


def admit(home, install):
    pinned_inputs = inventory()
    native, index, manifest, pins = v.s.base.p.inputs()
    seed = layer_seed(manifest)
    result = recover(home, seed, native, index, not install)
    require(not result['failures'], 'An unproved menu or focus body remains')
    layer = deepcopy(seed)
    layer.update(module=HERE.name, claim='VCL menu actions and WinControl focus dispatch.', functions=[])
    layers = [manifest['pascal'], *manifest['pascal_layers']]
    existing = [entry for entry in layers if entry.get('module') == HERE.name]
    occupied = [(row['va'], row['va'] + row['size']) for entry in layers
                if entry.get('module') != HERE.name for row in entry['functions']]
    report_path = (HERE / 'proof.json').relative_to(ROOT).as_posix()
    ledger = read(ROOT / 'recovery/accepted.json')['functions']
    for row in result['functions']:
        va, size = row['va'], row['size']
        require(not any(lo < va + size and va < hi for lo, hi in occupied), 'Installed owner overlaps body')
        for entry in ledger:
            if any(lo < va + size and va < hi for lo, hi in entry['ranges']):
                require(entry['va'] == va and entry['ranges'] == [[va, va + size]]
                        and report_path in entry['proof_sources'], 'Ledger owner overlaps body')
        occupied.append((va, va + size))
        layer['functions'].append(dict(unit=row['symbol'].partition('.')[0], name=row['name'],
            map_symbol=row['symbol'], va=va, size=size, indexed_bytes=size,
            instructions=len(row['instruction_sizes']), link_proof=v.proof(row), baseline_sha256=row['native_sha256'],
            file_offset=native.get_offset_from_rva(va - manifest['image_base'])))
    total = sum(row['size'] for row in layer['functions'])
    report = dict(module=HERE.name, functions=result['functions'], bindings=result['bindings'],
                  accepted_count=len(layer['functions']), sources={entry['path']: entry['sha256'] for entry in seed['sources']},
                  pins={k: digest for k, digest in pins.items() if k != 'manifest_sha256'},
                  full_native_bytes=total, indexed_bytes=total, outside_index_bytes=0,
                  source_edit_completed=False, runtime_tested=False)
    require(inventory() == pinned_inputs, 'Proof inputs changed')
    proof_path = HERE / 'proof.json'
    pin_path = HERE / 'inputs-sha256.json'
    if install:
        require(not existing and not proof_path.exists() and not pin_path.exists(), 'Already installed')
        manifest['pascal_layers'].append(layer)
        (v.D / 'recovered/project.json').write_bytes(v.ENC(manifest))
        proof_path.write_bytes(v.ENC(report))
        pin_path.write_bytes(v.ENC(pinned_inputs))
    else:
        require(read(pin_path) == pinned_inputs, 'Proof inputs differ')
        require(existing == [layer] and proof_path.read_bytes() == v.ENC(report), 'Fresh proof differs')
    print(f'{len(layer["functions"])} bodies / {total} verified bytes')


def main():
    parser = argparse.ArgumentParser()
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument('--probe', type=Path)
    mode.add_argument('--install', type=Path)
    parser.add_argument('--reuse', action='store_true')
    args = parser.parse_args()
    home = (args.probe or args.install or ROOT / '.local' / ('menu-focus-' + uuid4().hex[:8])).resolve()
    home.relative_to((ROOT / '.local').resolve())
    if args.probe is None:
        admit(home, args.install is not None)
        return
    native, index, manifest, _ = v.s.base.p.inputs()
    seed = layer_seed(manifest)
    result = recover(home, seed, native, index, not args.reuse)
    save(home / ('result-' + uuid4().hex[:8] + '.json'), result)


if __name__ == '__main__':
    main()
