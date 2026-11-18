"""Verify editable Delphi context-menu, docking and ListView hint handlers."""
import argparse
from collections import defaultdict
import importlib.util
import json
from pathlib import Path
import re
import shutil
import tempfile

HERE = Path(__file__).resolve().parent
BASE = HERE.parent / 'vcl-winapi-dispatch-20261118'
spec = importlib.util.spec_from_file_location('_vcl_context_dmt', BASE/'verify.py')
base = importlib.util.module_from_spec(spec)
spec.loader.exec_module(base)
from address_link import decode, image_bytes, relocation_types, replay_link
from graph_link import code_symbols

D, ROOT, vcl, read, sha = base.D, base.ROOT, base.vcl, base.read, base.sha
GEOMETRY = HERE.parent / 'classes-geometry-20261118'
DMT = base.winapi.dynamic
MODULE = 'vcl-context-dispatch'
CATALOG = D/'reference/library_matches.json'
NATIVE_FINALLY = base.base.NATIVE_FINALLY


def native_evidence(native, index, manifest, contract):
    metadata = base.base.carrier.base.menu.routing.parent.metadata(native)
    return DMT.native_evidence(HERE, contract, native, index, manifest, metadata)


def prove(native, compiled, map_text, manifest, rows):
    names = defaultdict(set)
    for entry in vcl.base.b.b.b.map_entries(map_text, compiled):
        if entry['segment'] == 1:
            names[entry['symbol']].add(entry['address'])

    def address(symbol):
        at, = names[symbol]
        return at

    owners = {}
    for unit in ('ComCtrls', 'Controls', 'Classes'):
        owners.update(code_symbols(map_text, compiled, unit, allow_methods=True))
    compiled_finally = address('System.@HandleFinally')

    def body(at):
        return vcl.prior.managed.bounded(compiled, at, owners[at]['upper_bound'], compiled_finally)

    accepted = {r['va']:r for layer in [manifest['pascal'], *manifest['pascal_layers']]
                if layer.get('module') != MODULE for r in layer['functions']}
    classes_proof = {r['va']:r for r in read(GEOMETRY/'proof.json')['functions']}
    batch = {r['va']:r['symbol'] for r in rows}
    library = read(CATALOG)
    assert library['input_sha256'] == sha(native.__data__)
    catalog = {(r['symbol'],int(r['address'],16)) for k in ('matches','identities') for r in library[k]}
    relc, reln = relocation_types(compiled), relocation_types(native)
    boundaries = {}
    results = []
    for row in rows:
        at, va = address(row['symbol']), row['va']
        cv, nv = vcl.prior.class_identity(compiled, native, row['cls'])
        assert nv == row['vmt']
        assert DMT.ptr(compiled, cv-40) == DMT.ptr(native, nv-40) == row['width']
        compiled_entry = DMT.dmt(compiled, cv, relc)[row['slot']]
        assert compiled_entry['va'] == at
        assert DMT.dmt(native, nv, reln)[row['slot']]['cell'] == row['native_dmt_cell']

        known = {}
        for target, kind, symbol, *details in row['dependencies']:
            if target in boundaries:
                saved = boundaries[target]
                assert saved['symbol'] == symbol and saved['kind'] == kind
                ca = saved['compiled_va']
            else:
                evidence = dict(kind=kind, symbol=symbol)
                if kind == 'installed':
                    size, digest = details
                    item = accepted[target]
                    assert (item['map_symbol'],item['size'],item['baseline_sha256']) == (symbol,size,digest)
                    assert sha(image_bytes(native,target,size)) == digest
                    ca = address(symbol)
                    evidence.update(size=size, sha256=digest)
                elif kind == 'classes_geometry':
                    item = classes_proof[target]
                    assert item['map_symbol'] == accepted[target]['map_symbol'] == symbol
                    raw = image_bytes(native,target,item['size'])
                    assert sha(raw) == item['native_sha256'] == accepted[target]['baseline_sha256']
                    ca, = [value for value in names[symbol] if body(value)[0] == raw]
                    patches = vcl.base.p.prove_body(body(ca)[0],ca,compiled,raw,target,native,{})
                    assert all(p['evidence'] == 'same_internal_instruction' for p in patches)
                    evidence.update(exact_source_abi=item['abi'], sha256=sha(raw))
                elif kind == 'batch':
                    assert batch[target] == symbol
                    ca = address(symbol)
                elif kind == 'catalog':
                    assert (symbol,target) in catalog
                    ca = address(symbol)
                elif kind == 'import_thunk':
                    dll, export = details
                    ca = address(symbol)
                    proven, identity = vcl.prior.terminals(compiled,native,{symbol:ca},dict(terminals=[
                        dict(symbol=symbol,va=target,evidence=[
                            dict(kind='complete6byte_import_thunk_identity',dll=dll,entry=export)])]))
                    assert proven == {ca:target}
                    evidence['identity'] = identity
                else:
                    raise ValueError(f'Unsupported boundary {kind} at {target:#x}')
                boundaries[target] = dict(evidence,native_va=target,compiled_va=ca)
            assert ca not in known
            known[ca] = target

        raw = bytes.fromhex(row['native'])
        code, graph = body(at)
        patches = vcl.base.p.prove_body(code,at,compiled,raw,va,native,known,finally_handlers=(NATIVE_FINALLY,))
        assert {p['native_target'] for p in patches if p['evidence']=='pinned_symbol_binding'} == set(known.values())
        link = dict(row,name=row['method'],map_symbol=row['symbol'],compiled_va=at,code=code.hex(),
                    compiled_sha256=sha(code),graph=graph,patches=patches,compiled_dmt_cell=compiled_entry['cell'],
                    instruction_sizes=[i.size for i in decode(code,at)],
                    compiled_finally_handlers=[compiled_finally] if graph['frames'] else [],
                    status='full_pascal_exact')
        assert replay_link(code,at,compiled,va,vcl.proof(link)) == raw
        results.append(link)
    size, indexed = sum(r['size'] for r in results), sum(r['indexed_bytes'] for r in results)
    return dict(schema=1,module=MODULE,functions=results,matched_count=len(results),full_native_bytes=size,
                indexed_bytes=indexed,outside_index_bytes=size-indexed,abi=dict(boundaries=list(boundaries.values())),
                source_edit_completed=False,runtime_tested=False)


def main():
    parser = argparse.ArgumentParser()
    phase = parser.add_mutually_exclusive_group()
    phase.add_argument('--native-evidence',type=Path)
    phase.add_argument('--freeze-install',action='store_true')
    args = parser.parse_args()
    contract_file = HERE/'contract.json'
    contract = read(contract_file)
    native,index,manifest,_ = vcl.base.p.inputs()
    rows = native_evidence(native,index,manifest,contract)
    if args.native_evidence:
        with args.native_evidence.open('xb') as output:
            output.write(vcl.ENC(rows))
        return

    units = {row['unit']:base.base.bodies_for_unit(row['unit']) for row in rows}
    for row in rows:
        _, definitions = units[row['unit']]
        body, = definitions[row['method']]
        assert not re.search(r'(?im)^\s*(asm|assembler)\b',body)
    inherited = read(BASE/'inputs-sha256.json')
    for key,digest in read(GEOMETRY/'inputs-sha256.json').items():
        assert key not in inherited or inherited[key] == digest, key
        inherited[key] = digest
    paths = {HERE/'verify.py',contract_file,BASE/'inputs-sha256.json',GEOMETRY/'inputs-sha256.json',
             GEOMETRY/'proof.json',CATALOG,*(source for source,_ in units.values())}

    def pins():
        for key,digest in inherited.items():
            assert sha((D/key).read_bytes()) == digest, key
        return {**inherited, **{p.relative_to(D).as_posix():sha(p.read_bytes()) for p in paths}}

    before = pins()
    if not args.freeze_install:
        assert before == read(HERE/'inputs-sha256.json')
    seed, = [r for r in manifest['pascal_layers'] if r.get('module') == DMT.full.SEED]
    archives = ROOT/'.local'/MODULE
    archives.mkdir(exist_ok=True)
    out = Path(tempfile.mkdtemp(prefix='proof-',dir=archives))
    source = seed['source_directory']
    for name in sorted({source,*seed['unit_directories']}):
        shutil.copytree(D/'recovered'/name,out/name,
                        ignore=shutil.ignore_patterns('build','__pycache__','*.dcu','*.drc'))
    settings = vcl.settings(manifest)
    settings.update({key:seed[key] for key in ('source_directory','unit_directories','entry_point','output_image')})
    compiled = vcl.base.carrier_compile.compile_carrier(out,settings)
    for unit in units:
        assert any(p.stat().st_size>1024 for p in out.rglob(unit+'.dcu'))
    map_path = out/source/'build'/Path(seed['entry_point']).with_suffix('.map')
    report = prove(native,compiled,map_path.read_text(),manifest,rows)
    encoded = vcl.ENC(report)
    (out/'proof.json').write_bytes(encoded)
    assert pins() == before
    layer = base.base.carrier.base.shared.layer_for(seed,native,manifest,report['functions'])
    layer.update(module=MODULE,claim=contract['claim'])
    for item,result in zip(layer['functions'],report['functions']):
        item['unit'] = result['unit']
    installed = [r for r in manifest['pascal_layers'] if r.get('module') == MODULE]
    if args.freeze_install:
        assert not installed
        for filename,data in [('inputs-sha256.json',vcl.ENC(before)),('proof.json',encoded)]:
            with (HERE/filename).open('xb') as output:
                output.write(data)
        manifest['pascal_layers'].append(layer)
        (D/'recovered/project.json').write_bytes((json.dumps(manifest,indent=2)+'\n').encode())
    else:
        assert installed == [json.loads(vcl.ENC(layer))]
        assert (HERE/'proof.json').read_bytes() == encoded
    print(json.dumps(dict(passed=True,bodies=len(rows),bytes=report['full_native_bytes'],archive=str(out))))


if __name__ == '__main__':
    main()
