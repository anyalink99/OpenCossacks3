"""Verify Delphi Math and Classes on their pinned source carriers."""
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
from call_bindings import import_thunks, requests

IDR = tuple(HERE.parent / relative for relative in (
    'fast-vcl-129/native-identities.map', 'terra-vcl-20261116-c/native-idr-evidence.map',
    'fast-script-98aa/native-idr-evidence.map', 'ui-synedit-20261116c/native-identities.map',
    'ui-unicode-20261116c/native-identities.map', 'fast-rtl-123/native-identities.map',
    'fast-classes-141/native-identities.map',
))
SOURCE_CHECK = HERE.parent / 'network-sockets-20261115/verify.py'
loader = importlib.util.spec_from_file_location('_shared_controls_source', SOURCE_CHECK)
source_check = importlib.util.module_from_spec(loader)
loader.loader.exec_module(source_check)


def carrier(home, seed, fresh):
    source_directory = seed['source_directory']
    config = {k: value for k, value in seed.items() if k not in ('functions', 'module', 'claim', 'skipped')}
    tool_root = v.D / 'recovered'
    for key in ('compiler', 'library_directory'):
        config[key] = str((tool_root / config[key]).resolve())
    for key in ('libraries', 'compiler_support'):
        config[key] = [dict(item, path=str((tool_root / item['path']).resolve())) for item in config.get(key, [])]
    require(config['compiler_profile'] == v.base.carrier_compile.PROFILE, 'Unexpected compiler profile')
    paths = (home / source_directory / 'build' / seed['output_image'],
             home / source_directory / 'build' / (Path(seed['entry_point']).stem + '.map'))
    receipt = home / 'producer.json'
    if fresh:
        require(not home.exists(), 'Carrier work directory already exists')
        for directory in dict.fromkeys((source_directory, *seed.get('unit_directories', []))):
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


def recover(home, seed, rows, native, index, fresh):
    compiled, map_text = carrier(home, seed, fresh)
    entries = v.s.base.b.b.b.map_entries(map_text, compiled)
    mapped, idr = symbols(entries)
    for path in IDR:
        for name, addr in re.findall(r'^\s*0001:[0-9A-Fa-f]+\s+(\S+)_([0-9A-Fa-f]{8})\s*$', path.read_text(), re.M):
            idr[name.casefold()].add(int(addr, 16))
    units = {row['symbol'].partition('.')[0] for row in rows}
    bounds = {}
    for unit in sorted(units):
        bounds.update(v.code_symbols(map_text, compiled, unit, allow_methods=True))
    consumer_bytes = {}
    for row in rows:
        name, va, size = row['symbol'], row['va'], row['size']
        ca, = mapped[1, name.casefold()]
        consumer_bytes[name] = ca, v.image_bytes(compiled, ca, size), va, v.image_bytes(native, va, size)
    entry_names = defaultdict(set)
    for entry in entries:
        if entry['segment'] == 1:
            entry_names[entry['address']].add(entry['symbol'].casefold())
    thunk_id = import_thunks(compiled), import_thunks(native)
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
    result = dict(functions=[], failures={}, bindings=binding_evidence)
    source_hashes = {entry['path']: entry['sha256'] for entry in seed['sources']}
    for item in rows:
        symbol, va, size = item['symbol'], item['va'], item['size']
        try:
            ca, = mapped[1, symbol.casefold()]
            path = item['source_path']
            require(digest(home / path) == source_hashes[path], 'Unpinned carrier implementation')
            source = source_check.source_owner((home / path).parent, symbol, map_text, compiled, ca, size)
            require(source == item['source'], 'MAP points to different Pascal source')
            proof = strict(item, (compiled, native), index, bounds, mapped, idr, pairs, [])
            require(proof['native_sha256'] == item['native_sha256'], 'Native forecast changed')
            proof['source'] = dict(source, path=path)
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
    paths = (prior, *IDR, HERE / 'verify.py', HERE / 'forecast.json', SOURCE_CHECK,
             Path(sys.modules[requests.__module__].__file__))
    for path in paths:
        hashes[path.relative_to(v.D).as_posix()] = digest(path)
    return hashes


def prove(home, fresh, selected=None):
    native, index, manifest, pins = v.s.base.p.inputs()
    findings = []
    for family in read(HERE / 'forecast.json')['families']:
        name = family['carrier']
        rows = [row for row in family['bodies'] if selected is None or row['symbol'] in selected]
        if not rows:
            continue
        seed = next(layer for layer in manifest['pascal_layers'] if layer['source_directory'] == name)
        findings.append((seed, recover(home / name, seed, rows, native, index, fresh)))
    if selected is not None:
        total = sum(len(result['functions']) + len(result['failures']) for _, result in findings)
        require(total == len(selected), 'Unrecognised RTL target')
    return native, manifest, pins, findings


def admit(home, install):
    hashes = inventory()
    native, manifest, pins, findings = prove(home, not install)
    require(not any(result['failures'] for _, result in findings), 'An RTL body remains unproved')
    proof_file = HERE / 'proof.json'
    pin_file = HERE / 'inputs-sha256.json'
    report_path = proof_file.relative_to(ROOT).as_posix()
    ledger = read(ROOT / 'recovery/accepted.json')['functions']
    siblings = [manifest['pascal'], *manifest['pascal_layers']]
    existing = [layer for layer in siblings if layer.get('module', '').startswith(HERE.name + '-')]
    occupied = [(row['va'], row['va'] + row['size']) for layer in siblings if layer not in existing
                for row in layer['functions']]
    sources, bindings, products, functions = {}, {}, [], []
    for seed, result in findings:
        carrier_key = seed['source_directory']
        layer = deepcopy(seed)
        layer.update(module=HERE.name + '-' + carrier_key.removeprefix('pascal-'),
                     claim='Delphi Math conversions and Classes collection ownership.', functions=[])
        for row in result['functions']:
            va, size = row['va'], row['size']
            require(not any(lo < va + size and va < hi for lo, hi in occupied), 'Installed owner overlaps RTL body')
            for entry in ledger:
                if any(lo < va + size and va < hi for lo, hi in entry['ranges']):
                    require(entry['va'] == va and entry['ranges'] == [[va, va + size]]
                            and report_path in entry['proof_sources'], 'Ledger owner overlaps body')
            occupied.append((va, va + size))
            layer['functions'].append(dict(unit=row['symbol'].partition('.')[0], name=row['name'],
                map_symbol=row['symbol'], va=va, size=size, indexed_bytes=size,
                instructions=len(row['instruction_sizes']), link_proof=v.proof(row),
                baseline_sha256=row['native_sha256'], file_offset=native.get_offset_from_rva(va - manifest['image_base'])))
            functions.append(dict(row, carrier=carrier_key))
        for item in seed['sources']:
            require(sources.get(item['path'], item['sha256']) == item['sha256'], 'Inconsistent source dependency')
            sources[item['path']] = item['sha256']
        bindings[carrier_key] = result['bindings']
        products.append(layer)
    total = sum(row['size'] for row in functions)
    report = dict(module=HERE.name, functions=functions, bindings=bindings, sources=sources,
                  accepted_count=len(functions), pins={k: h for k, h in pins.items() if k != 'manifest_sha256'},
                  full_native_bytes=total, indexed_bytes=total, outside_index_bytes=0,
                  source_edit_completed=False, runtime_tested=False)
    require(inventory() == hashes, 'Proof inputs changed')
    if install:
        require(not existing and not proof_file.exists() and not pin_file.exists(), 'Already installed')
        manifest['pascal_layers'].extend(products)
        (v.D / 'recovered/project.json').write_bytes(v.ENC(manifest))
        proof_file.write_bytes(v.ENC(report))
        pin_file.write_bytes(v.ENC(hashes))
    else:
        require(existing == products and read(pin_file) == hashes and proof_file.read_bytes() == v.ENC(report),
                'Fresh RTL proof differs')
    print(f'{len(functions)} bodies / {total} verified bytes', flush=True)


def main():
    parser = argparse.ArgumentParser()
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument('--probe', type=Path)
    mode.add_argument('--install', type=Path)
    parser.add_argument('--reuse', action='store_true')
    parser.add_argument('--symbol', action='append')
    args = parser.parse_args()
    home = (args.probe or args.install or ROOT / '.local' / ('rtl-math-classes-' + uuid4().hex[:8])).resolve()
    home.relative_to((ROOT / '.local').resolve())
    if args.probe is None:
        admit(home, args.install is not None)
        return
    _, _, _, findings = prove(home, not args.reuse, set(args.symbol) if args.symbol is not None else None)
    save(home / ('result-' + uuid4().hex[:8] + '.json'),
         {seed['source_directory']: result for seed, result in findings})


if __name__ == '__main__':
    main()
