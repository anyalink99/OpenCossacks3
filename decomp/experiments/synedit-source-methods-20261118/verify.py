"""Prove editable SynEdit 2.0.6 bodies from its pinned source carrier."""
import argparse
import importlib.util
import json
from pathlib import Path
import re
import shutil
import tempfile

HERE = Path(__file__).resolve().parent
BASE = HERE.parent / 'tnt-wide-controls-and-classes-20261118'
SYNEDIT = HERE.parent / 'synedit-78'
spec = importlib.util.spec_from_file_location('_synedit_group_proofs',BASE/'verify.py')
shared = importlib.util.module_from_spec(spec)
spec.loader.exec_module(shared)
multi = shared.multi
D, ROOT, vcl, read, sha = shared.D, shared.ROOT, shared.vcl, shared.read, shared.sha
synedit = shared.load('_synedit_stock_carrier',SYNEDIT/'build.py')


def main(here=HERE):
    parser = argparse.ArgumentParser()
    phase = parser.add_mutually_exclusive_group()
    phase.add_argument('--native-evidence', type=Path)
    phase.add_argument('--freeze-install', action='store_true')
    args = parser.parse_args()
    contract_file = here/'contract.json'
    contract = read(contract_file)
    native,index,manifest,_ = vcl.base.p.inputs()
    metadata=multi.base.carrier.base.menu.routing.parent.metadata(native)
    batches=list(multi.native_batches(here,contract,native,index,manifest,metadata))
    if args.native_evidence:
        with args.native_evidence.open('xb') as output:
            output.write(vcl.ENC([row for _,rows in batches for row in rows]))
        return
    recovered = D/'recovered'
    upstream_meta = recovered/synedit.UNIT/'upstream.json'
    origin = read(upstream_meta)
    assert origin['version']=='SynEdit2.0.6' and origin['source_changes']==[]
    upstream = {r['path']:r['sha256'] for r in origin['files']}
    seed, = [r for r in manifest['pascal_layers'] if r.get('module')==synedit.MODULE]
    stock_sources = {r['path']:r['sha256'] for r in seed['sources']}
    assert contract['source_directory']==synedit.UNIT+'/upstream'
    units=sorted({group['unit'] for group,_ in batches})
    parsed={}
    paths={HERE/'verify.py',here/'verify.py',contract_file,upstream_meta,
           BASE/'inputs-sha256.json',SYNEDIT/'inputs-sha256.json',SYNEDIT/'build.py'}
    for unit in units:
        rel=f'upstream/{unit}.pas'
        source=recovered/synedit.UNIT/rel
        assert sha(source.read_bytes())==upstream[rel]==stock_sources[f'{synedit.UNIT}/{rel}']
        parsed[unit]=shared.source_bodies(source)
        paths.add(source)
    for group,rows in batches:
        paths.update(ROOT/r['args'][1] for r in group['bindings'] if r['kind']=='historical')
        for row in rows:
            body,=parsed[group['unit']][row['method']]
            assert not re.search(r'(?im)^\s*(asm|assembler)\b',body)
    pinned={}
    for proof in (BASE,SYNEDIT):
        for key,digest in read(proof/'inputs-sha256.json').items():
            assert key not in pinned or pinned[key]==digest,key
            pinned[key]=digest
    def pins():
        for key,digest in pinned.items():
            assert sha((D/key).read_bytes())==digest,key
        return {**pinned,**{p.relative_to(D).as_posix():sha(p.read_bytes()) for p in paths}}
    before=pins()
    if not args.freeze_install:
        assert before==read(here/'inputs-sha256.json')
    destination=ROOT/'.local'/contract['module']
    destination.mkdir(exist_ok=True)
    out=Path(tempfile.mkdtemp(prefix='proof-',dir=destination))
    for subdir in (synedit.UNIT,synedit.RESOURCES):
        shutil.copytree(recovered/subdir,out/subdir,
                        ignore=shutil.ignore_patterns('build','__pycache__','*.dcu','*.drc'))
    settings=synedit.settings(manifest)
    compiled=synedit.base.carrier_compile.compile_carrier(out,settings)
    for unit in units:
        assert any(path.stat().st_size>1024 for path in out.rglob(unit+'.dcu'))
    map_path=out/synedit.UNIT/'build'/Path(settings['entry_point']).with_suffix('.map')
    report=multi.prove_batches(compiled,native,map_path.read_text(),manifest,contract['module'],batches)
    assert report['matched_count']==len(contract['methods'])
    encoded=vcl.ENC(report)
    (out/'proof.json').write_bytes(encoded)
    assert pins()==before
    layer=multi.base.carrier.base.shared.layer_for(seed,native,manifest,report['functions'])
    layer.update(module=contract['module'],claim=contract['claim'])
    for row,body in zip(layer['functions'],report['functions']):
        row['unit']=body['unit']
    installed=[r for r in manifest['pascal_layers'] if r.get('module')==contract['module']]
    if args.freeze_install:
        assert not installed
        for filename,data in [('inputs-sha256.json',vcl.ENC(before)),('proof.json',encoded)]:
            with (here/filename).open('xb') as output:
                output.write(data)
        manifest['pascal_layers'].append(layer)
        (recovered/'project.json').write_bytes((json.dumps(manifest,indent=2)+'\n').encode())
    else:
        assert installed==[json.loads(vcl.ENC(layer))]
        assert (here/'proof.json').read_bytes()==encoded
    print(json.dumps(dict(passed=True,bodies=report['matched_count'],bytes=report['full_native_bytes'],archive=str(out))))


if __name__=='__main__':
    main()
