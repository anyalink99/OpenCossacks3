"""Recompile installed stock units and prove the Classes class-registration entry point."""
from argparse import ArgumentParser
from copy import deepcopy
from pathlib import Path
import re
import sys
from uuid import uuid4

HERE = Path(__file__).resolve().parent
ROOT = next(parent for parent in HERE.parents if (parent/'decomp/experiments').is_dir())
EXP = ROOT/'decomp/experiments'
sys.path.insert(0, str(EXP/'controls-paired-20261119'))
from trial import digest, read, require, save, symbols, v
from call_bindings import import_thunks, requests
from registration_cells import INPUTS, registration_cells

PRODUCER = EXP/'delphi-stock-rtl-properties-20261120/verify.py'
producer = v.load('_stock_rtl_registry_producer', PRODUCER)


def direct_source(home, item, map_text, compiled, ca):
    path = home/item['source_path']
    source = path.read_text(encoding='latin1')
    implementation, = re.finditer(
        r'(?m)^'+re.escape(item['declaration'])+r'[ \t]*\n(?:[^\n]+\n)?^begin\n(?:.*\n)*?^end;',
        source,
    )
    lo = source.count('\n', 0, implementation.start()) + 1
    hi = source.count('\n', 0, implementation.end()) + 1
    text = implementation.group()
    require('RegGroups.Lock;' in text and 'RegGroups.RegisterClass(AClass);' in text and 'RegGroups.Unlock;' in text
            and not re.search(r'\b(?:asm|assembler|external|forward)\b', text, re.I),
            'Different Pascal implementation')
    unit = item['symbol'].partition('.')[0]
    require(any(ca <= at < ca+item['size'] and lo <= line <= hi
                for at, line in v.scene.line_table(map_text, compiled, unit)),
            'Detailed MAP does not place the body in its implementation')
    return dict(file=path.name, first_line=lo, end_line=hi, declaration=text.splitlines()[0].rstrip())


def verify(archive, fresh):
    native, index, manifest, pins = v.s.base.p.inputs()
    seed = producer.layer_seed(manifest)
    compiled, map_text = producer.carrier(archive, seed, fresh)
    entries = v.s.base.b.b.b.map_entries(map_text, compiled)
    mapped, idr = symbols(entries)
    for path in producer.IDR:
        for label, va in re.findall(r'^\s*0001:[\da-fA-F]+\s+(\S+)_([\da-fA-F]{8})\s*$', path.read_text(), re.M):
            idr[label.casefold()].add(int(va, 16))

    source_hashes = {entry['path']: entry['sha256'] for entry in seed['sources']}
    forecast = read(HERE/'forecast.json')['bodies']
    bodies, bounds = {}, {}
    for item in forecast:
        symbol, va, size = item['symbol'], item['va'], item['size']
        ca = item['compiled_va']
        require(mapped[1, symbol.casefold()] == {ca} and idr[symbol.casefold()] == {va},
                'Different MAP/IDR implementation for '+symbol)
        bounds.update(v.code_symbols(map_text, compiled, symbol.split('.')[0], allow_methods=True))
        bodies[symbol] = ca, v.image_bytes(compiled, ca, size), va, v.image_bytes(native, va, size)

    imports = [import_thunks(pe) for pe in (compiled, native)]
    bindings = {}
    for ca, va in requests(bodies, compiled, native):
        left, right = imports[0](ca), imports[1](va)
        candidates = sorted({entry['symbol'] for entry in entries
                             if entry['segment']==1 and entry['address']==ca
                             and mapped[1,entry['symbol'].casefold()]=={ca}
                             and idr[entry['symbol'].casefold()]=={va}})
        if left and left == right:
            bindings[ca] = va, dict(kind='Paired Win32 import', library=left[0].decode(), api=left[1].decode())
        elif candidates:
            bindings[ca] = va, dict(kind='Named native MAP/IDR target', symbols=candidates)
    for ca, va, evidence in registration_cells(compiled, native, mapped, idr, map_text):
        require(bindings.get(ca, (va, None))[0] == va, 'Conflicting Classes registration operand')
        bindings[ca] = va, evidence
    pairs = {ca: va for ca, (va, _) in bindings.items()}

    results = []
    for item in forecast:
        symbol, ca = item['symbol'], item['compiled_va']
        require(digest(archive/item['source_path']) == source_hashes[item['source_path']],
                'Changed Pascal implementation')
        source = direct_source(archive, item, map_text, compiled, ca)
        require(source['declaration'].splitlines()[0] == item['declaration'],
                'Different source implementation declaration')
        row = producer.reg.prove_owner(item, compiled, native, ca, bounds, mapped, index, pairs)
        require(row['native_sha256'] == item['native_sha256'], 'Changed native span')
        row['source'] = dict(source, path=item['source_path'])
        results.append(row)
        print(symbol, 'passed', flush=True)

    used = {patch['compiled_target'] for row in results for patch in row['patches']
            if patch['evidence'] == 'pinned_symbol_binding'}
    details = {ca: dict(evidence, compiled=ca, native=va)
               for ca, (va, evidence) in bindings.items() if ca in used}
    total = sum(row['size'] for row in results)
    indexed = sum(row['indexed_bytes'] for row in results)
    report = dict(module=HERE.name, functions=results, bindings=details,
                  sources=source_hashes, accepted_count=len(results),
                  full_native_bytes=total, indexed_bytes=indexed, outside_index_bytes=total-indexed,
                  pins={key: value for key, value in pins.items() if key!='manifest_sha256'},
                  source_edit_completed=False, runtime_tested=False)
    layer = deepcopy(seed)
    layer.update(module=HERE.name, claim='Delphi Classes class registration and ancestor traversal.', functions=[])
    ledger = read(ROOT/'recovery/accepted.json')['functions']
    proof_path = HERE/'proof.json'
    report_name = proof_path.relative_to(ROOT).as_posix()
    occupied = [(r['va'], r['va']+r['size']) for owner in [manifest['pascal'], *manifest['pascal_layers']]
                if owner.get('module') != HERE.name for r in owner['functions']]
    for r in results:
        va, size = r['va'], r['size']
        require(not any(a < va+size and va < b for a,b in occupied), 'Conflicting manifest interval')
        require(all(entry['va']==va and entry['ranges']==[[va,va+size]] and report_name in entry['proof_sources']
                    for entry in ledger if any(a < va+size and va < b for a,b in entry['ranges'])),
                'Conflicting ledger interval')
        layer['functions'].append(dict(
            unit=r['symbol'].partition('.')[0], name=r['name'], map_symbol=r['symbol'], va=va, size=size,
            indexed_bytes=r['indexed_bytes'], instructions=len(r['instruction_sizes']), link_proof=v.proof(r),
            baseline_sha256=r['native_sha256'], file_offset=native.get_offset_from_rva(va-manifest['image_base']),
        ))
    return manifest, layer, report


def inventory():
    source = EXP/'controls-paired-20261119/inputs-sha256.json'
    pinned = read(source)
    for path, expected in pinned.items():
        require(digest(v.D/path)==expected, 'Different historical input '+path)
    for path in (source, PRODUCER, PRODUCER.parent/'carrier.json', *INPUTS,
                 *producer.INPUTS, producer.REG, producer.SOURCE_CHECK, *producer.IDR,
                 HERE/'forecast.json', HERE/'verify.py', Path(sys.modules[requests.__module__].__file__)):
        pinned[path.relative_to(v.D).as_posix()] = digest(path)
    return pinned


def main():
    parser = ArgumentParser()
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument('--probe', type=Path)
    mode.add_argument('--install', type=Path)
    parser.add_argument('--reuse', action='store_true')
    args = parser.parse_args()
    archive = (args.probe or args.install or ROOT/'.local'/('drc-'+uuid4().hex[:6])).resolve()
    archive.relative_to((ROOT/'.local').resolve())
    pinned = inventory() if not args.probe else None
    manifest, layer, report = verify(archive, not (args.install or args.reuse))
    if args.probe:
        save(archive/('class-registration-'+uuid4().hex[:6]+'.json'), report)
        return
    require(inventory()==pinned, 'Changed verifier inputs')
    proof, receipt = HERE/'proof.json', HERE/'inputs-sha256.json'
    existing = [entry for entry in manifest['pascal_layers'] if entry.get('module')==HERE.name]
    if args.install:
        require(not existing and not proof.exists() and not receipt.exists(), 'Already installed')
        manifest['pascal_layers'].append(layer)
        (v.D/'recovered/project.json').write_bytes(v.ENC(manifest))
        proof.write_bytes(v.ENC(report))
        receipt.write_bytes(v.ENC(pinned))
    else:
        require(existing == [layer] and read(receipt)==pinned and proof.read_bytes()==v.ENC(report),
                'Different fresh verifier output')
    print(f"{report['accepted_count']} bodies / {report['full_native_bytes']} verified bytes")


if __name__ == '__main__':
    main()
