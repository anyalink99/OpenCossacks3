"""Build and prove VCL class methods that share the same Win32 carrier."""
import argparse
from collections import defaultdict
import importlib.util
import json
from pathlib import Path
import re
import shutil
import tempfile

HERE = Path(__file__).resolve().parent
WINAPI = HERE.parent / 'vcl-control-winapi-messages-20261118'
spec = importlib.util.spec_from_file_location('_vcl_winapi_contract', WINAPI / 'verify.py')
winapi = importlib.util.module_from_spec(spec)
spec.loader.exec_module(winapi)
D, ROOT, vcl, read, sha = winapi.D, winapi.ROOT, winapi.vcl, winapi.read, winapi.sha
base = winapi.virtual


def groups(contract):
    methods = defaultdict(list)
    ordered = sorted(contract['methods'], key=lambda row:row['va'])
    assert all(lo['va']+lo['size'] <= hi['va'] for lo,hi in zip(ordered,ordered[1:]))
    for row in ordered:
        methods[row['unit'],row['dispatch']].append(row)
    assert {f'{unit}:{dispatch}' for unit,dispatch in methods} == set(contract['group_bindings'])
    for (unit,dispatch), rows in sorted(methods.items()):
        assert dispatch in ('vmt','dmt')
        yield dict(module=contract['module'],unit=unit,dispatch=dispatch,methods=rows,
                   bindings=contract['group_bindings'][f'{unit}:{dispatch}'])


def native_batches(here, contract, native, index, manifest, metadata):
    for group in groups(contract):
        own = winapi.dynamic.native_evidence if group['dispatch'] == 'dmt' else base.owner_contract
        yield group, own(here,group,native,index,manifest,metadata)


def prove_batches(compiled, native, map_text, manifest, module, batches):
    results, abi = [], {}
    for group,rows in batches:
        report = winapi.prove(compiled,native,map_text,manifest,group,rows)
        for body in report['functions']:
            assert body['unit'] == group['unit'] and body['dispatch'] == group['dispatch']
            results.append(body)
        abi[f'{group["unit"]}:{group["dispatch"]}'] = report['abi']
    results.sort(key=lambda r:r['va'])
    size = sum(r['size'] for r in results)
    indexed = sum(r['indexed_bytes'] for r in results)
    return dict(schema=1,module=module,functions=results,matched_count=len(results),full_native_bytes=size,
                indexed_bytes=indexed,outside_index_bytes=size-indexed,abi=abi,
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
    metadata = base.carrier.base.menu.routing.parent.metadata(native)
    batches = list(native_batches(HERE,contract,native,index,manifest,metadata))
    if args.native_evidence:
        with args.native_evidence.open('xb') as output:
            output.write(vcl.ENC([row for _,rows in batches for row in rows]))
        return
    unit_names = sorted({group['unit'] for group,_ in batches})
    source_catalog = {unit:base.bodies_for_unit(unit) for unit in unit_names}
    for group,rows in batches:
        _,bodies = source_catalog[group['unit']]
        for row in rows:
            body, = bodies[row['method']]
            assert not re.search(r'(?im)^\s*(asm|assembler)\b',body)

    seed, = [r for r in manifest['pascal_layers'] if r.get('module') == winapi.dynamic.full.SEED]
    prior_pins = read(WINAPI/'inputs-sha256.json')
    paths = {HERE/'verify.py',WINAPI/'inputs-sha256.json',contract_file}
    paths.update(original for original,_ in source_catalog.values())
    for group,_ in batches:
        paths.update(ROOT/r['args'][1] for r in group['bindings'] if r['kind'] == 'historical')
    def pins():
        for relative,expected in prior_pins.items():
            assert sha((D/relative).read_bytes()) == expected, relative
        return {**prior_pins,**{p.relative_to(D).as_posix():sha(p.read_bytes()) for p in paths}}

    before = pins()
    if not args.freeze_install:
        assert before == read(HERE/'inputs-sha256.json')
    archives = ROOT/'.local'/contract['module']
    archives.mkdir(exist_ok=True)
    out = Path(tempfile.mkdtemp(prefix='proof-',dir=archives))
    source = seed['source_directory']
    for name in sorted({source,*seed['unit_directories']}):
        shutil.copytree(D/'recovered'/name,out/name,
                        ignore=shutil.ignore_patterns('build','__pycache__','*.dcu','*.drc'))
    settings = vcl.settings(manifest)
    settings.update({key:seed[key] for key in ('source_directory','unit_directories','entry_point','output_image')})
    compiled = vcl.base.carrier_compile.compile_carrier(out,settings)
    for unit in unit_names:
        assert any(path.stat().st_size>1024 for path in out.rglob(unit+'.dcu'))
    map_path = out/source/'build'/Path(seed['entry_point']).with_suffix('.map')
    report = prove_batches(compiled,native,map_path.read_text(),manifest,contract['module'],batches)
    assert report['matched_count']==len(contract['methods'])
    encoded = vcl.ENC(report)
    (out/'proof.json').write_bytes(encoded)
    assert pins()==before
    layer=base.carrier.base.shared.layer_for(seed,native,manifest,report['functions'])
    layer.update(module=contract['module'],claim=contract['claim'])
    for row,body in zip(layer['functions'],report['functions']):
        row['unit']=body['unit']
    installed=[r for r in manifest['pascal_layers'] if r.get('module')==contract['module']]
    if args.freeze_install:
        assert not installed
        for filename,data in [('inputs-sha256.json',vcl.ENC(before)),('proof.json',encoded)]:
            with (HERE/filename).open('xb') as output:
                output.write(data)
        manifest['pascal_layers'].append(layer)
        (D/'recovered/project.json').write_bytes((json.dumps(manifest,indent=2)+'\n').encode())
    else:
        assert installed==[json.loads(vcl.ENC(layer))]
        assert (HERE/'proof.json').read_bytes()==encoded
    print(json.dumps(dict(passed=True,bodies=report['matched_count'],bytes=report['full_native_bytes'],archive=str(out))))


if __name__=='__main__':
    main()
