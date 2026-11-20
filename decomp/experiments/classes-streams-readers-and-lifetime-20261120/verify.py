"""Verify Delphi Classes stream, filer and component lifetime code."""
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
ROOT = next(p for p in HERE.parents if (p / 'decomp/experiments').is_dir())
EXPERIMENTS = ROOT / 'decomp/experiments'
sys.path.insert(0, str(EXPERIMENTS / 'controls-paired-20261119'))
sys.path.insert(0, str(HERE))
from trial import digest, read, require, save, strict, symbols, v
from call_bindings import import_thunks, requests

IDR = tuple(EXPERIMENTS / relative for relative in (
    'official-vcl-142/native-idr-evidence.map', 'fast-tnt-125/native-idr-evidence.map', 'fast-vcl-129/native-identities.map', 'terra-vcl-20261116-c/native-idr-evidence.map',
    'fast-script-98aa/native-idr-evidence.map', 'ui-synedit-20261116c/native-identities.map',
    'ui-unicode-20261116c/native-identities.map', 'fast-rtl-123/native-identities.map',
))
SOURCE_CHECK = EXPERIMENTS / 'network-sockets-20261115/verify.py'
loader = importlib.util.spec_from_file_location('_shared_controls_source', SOURCE_CHECK)
source_check = importlib.util.module_from_spec(loader)
loader.loader.exec_module(source_check)

CARRIER = 'pascal-fast-rtl-123'
REG = EXPERIMENTS / 'tnt-unicode-registration-20261119/registration.py'
reg = v.load('_classes_cfg_owner', REG)
SYSUTILS = v.D/'recovered/pascal-fast-rtl-123/SysUtils.pas'


def int64_file_seek(compiled, native, mapped, idr):
    require('function FileSeek(Handle: Integer; const Offset: Int64; Origin: Integer): Int64;' in
            SYSUTILS.read_text(encoding='latin1'), 'Different Delphi FileSeek Int64 declaration')
    ca, va = 0x407EFC, 0x40CE08
    require(ca in mapped[1, 'sysutils.fileseek'] and idr['sysutils.fileseek'] == {va},
            'Different SysUtils FileSeek MAP or IDR entry')
    bodies = []
    for pe,at in ((compiled,ca),(native,va)):
        raw=bytearray(v.image_bytes(pe,at,56))
        require(raw[0x19:0x1C]==b'\x8d\x45\xfc' and raw[-3:]==b'\xc2\x08\x00' and
                import_thunks(pe)(reg.direct_call(pe,at+0x22))==(b'kernel32.dll',b'SetFilePointer'),
                'Different full-width FileSeek ABI or import')
        raw[0x23:0x27]=bytes(4)
        bodies.append(raw)
    require(bodies[0]==bodies[1], 'Different typed FileSeek implementation')
    return ca,va



def layer_seed(manifest):
    original = next(layer for layer in manifest['pascal_layers'] if layer.get('module') == 'fast-rtl-123')
    return {key: value for key, value in original.items()
            if key not in ('functions', 'module', 'claim', 'skipped')}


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
        directories = sorted({Path(CARRIER), *(Path(name) for name in seed.get('unit_directories', []))})
        for directory in directories:
            if any(parent in directories for parent in directory.parents):
                continue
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



def recover(home, seed, native, index, fresh, selected=None):
    rows = read(HERE / 'forecast.json')['bodies']
    if selected:
        rows = [row for row in rows if row['symbol'] in selected]
        require(len(rows) == len(selected), 'Unknown proof target')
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
        binding_evidence.setdefault(ca, dict(evidence, compiled=ca, native=va, callers=sorted(callers)))
    ca,va = int64_file_seek(compiled,native,mapped,idr)
    require(pairs.setdefault(ca,va)==va, 'Conflicting FileSeek address')
    binding_evidence[ca] = dict(kind='Full paired FileSeek Int64 wrapper and SetFilePointer API',
                                compiled=ca,native=va,width=8)
    native_entries = {at for candidates in idr.values() for at in candidates}
    for row in rows:
        start, end = row['va'], row['va']+row['size']
        require(idr[row['original_symbol']] == {start}
                and not any(start < at < end for at in native_entries), 'Ambiguous Classes native body')
    result = dict(functions=[], failures={}, bindings={})
    source_hashes = {entry['path']: entry['sha256'] for entry in seed['sources']}
    for item in rows:
        symbol, va, size = item['symbol'], item['va'], item['size']
        try:
            ca, = mapped[1, symbol.casefold()]
            path = item['source_path']
            require(digest(home / path) == source_hashes[path], 'Unpinned carrier implementation')
            source = source_check.source_owner((home / path).parent, symbol, map_text, compiled, ca, size)
            require(source['declaration'].splitlines()[0] == item['declaration'], 'Unexpected Pascal overload')
            proof = reg.prove_owner(item, compiled, native, ca, bounds, mapped, index, pairs)
            require(proof['native_sha256'] == item['native_sha256'], 'Native forecast changed')
            proof['source'] = dict(source, path=path)
            result['functions'].append(proof)
        except (AssertionError, ValueError, KeyError, StopIteration) as error:
            result['failures'][symbol] = str(error) or repr(error)
        print(symbol, result['failures'].get(symbol, 'passed'), flush=True)
    bound_operands = {patch['compiled_target'] for proof in result['functions'] for patch in proof['patches']
                      if patch['evidence'] == 'pinned_symbol_binding'}
    for ca, evidence in binding_evidence.items():
        if ca not in bound_operands:
            continue
        if 'report' in evidence:
            context = {key: value for key, value in evidence.items() if key != 'report'}
            evidence = dict(context, witness_sha256=v.sha(v.ENC(evidence['report'])),
                            compiled=ca, native=pairs[ca], witness_count=len(evidence['report']))
        result['bindings'][ca] = evidence
    return result


def inventory():
    prior = EXPERIMENTS / 'controls-paired-20261119/inputs-sha256.json'
    hashes = read(prior)
    for relative, expected in hashes.items():
        require(digest(v.D / relative) == expected, 'Changed dependency: ' + relative)
    paths = (prior, *IDR, HERE / 'verify.py', HERE / 'forecast.json', SOURCE_CHECK, REG, SYSUTILS,
             Path(sys.modules[requests.__module__].__file__))
    for path in paths:
        hashes[path.relative_to(v.D).as_posix()] = digest(path)
    return hashes


def admit(home, install):
    pinned_inputs = inventory()
    native, index, manifest, pins = v.s.base.p.inputs()
    seed = layer_seed(manifest)
    result = recover(home, seed, native, index, not install)
    require(not result['failures'], 'A Delphi body remains unproved')
    layer = deepcopy(seed)
    layer.update(module=HERE.name, claim='Delphi Classes stream, filer, component and container Pascal bodies.', functions=[])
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
            map_symbol=row['symbol'], va=va, size=size, indexed_bytes=row['indexed_bytes'],
            instructions=len(row['instruction_sizes']), link_proof=v.proof(row), baseline_sha256=row['native_sha256'],
            file_offset=native.get_offset_from_rva(va - manifest['image_base'])))
    total = sum(row['size'] for row in layer['functions'])
    indexed = sum(row['indexed_bytes'] for row in layer['functions'])
    report = dict(module=HERE.name, functions=result['functions'], bindings=result['bindings'],
                  accepted_count=len(layer['functions']), sources={entry['path']: entry['sha256'] for entry in seed['sources']},
                  pins={k: digest for k, digest in pins.items() if k != 'manifest_sha256'},
                  full_native_bytes=total, indexed_bytes=indexed, outside_index_bytes=total-indexed,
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
    parser.add_argument('--symbol', action='append')
    args = parser.parse_args()
    home = (args.probe or args.install or ROOT / '.local' / ('var-str-' + uuid4().hex[:8])).resolve()
    home.relative_to((ROOT / '.local').resolve())
    if args.probe is None:
        admit(home, args.install is not None)
        return
    native, index, manifest, _ = v.s.base.p.inputs()
    seed = layer_seed(manifest)
    result = recover(home, seed, native, index, not args.reuse, selected=args.symbol)
    save(home / ('result-' + uuid4().hex[:8] + '.json'), result)


if __name__ == '__main__':
    main()
