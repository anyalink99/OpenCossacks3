"""Freshly compile one carrier per exact recipe and replay each selected ordinary Pascal layer."""
import argparse
from collections import defaultdict
from pathlib import Path
import tempfile
import sys

ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT/'decomp/experiments/variants-array-info-owner-20261121'))
import importlib.util
p=ROOT/'decomp/experiments/variants-array-info-owner-20261121/verify.py'
spec=importlib.util.spec_from_file_location('_group_compiler',p)
base=importlib.util.module_from_spec(spec)
spec.loader.exec_module(base)
from recovery_scan_inputs import fingerprint
from recovery_scan import atomic_json

def check(project,modules,out):
    layers=[l for l in (project['pascal'],*project['pascal_layers']) if l.get('module') in modules]
    if {l['module'] for l in layers}!=set(modules): raise ValueError('Missing requested layer')
    groups=defaultdict(list)
    for layer in layers:
        recipe={k:v for k,v in layer.items() if k not in ('module','functions','skipped','claim')}
        groups[fingerprint(recipe)].append((recipe,layer))
    ledger={r['va']:r for r in base.read(ROOT/'recovery/accepted.json')['functions']}
    native=base.engine.load_image()
    results=[]
    with tempfile.TemporaryDirectory(prefix='g',dir=ROOT/'.local') as temp:
        for key,batch in groups.items():
            work=Path(temp)/str(len(results))
            compiled,text=base.shared.compile_owned(base.helper,work,batch[0][0])
            mapped=base.MapBounds(text,compiled,base.map_entries(text,compiled))
            for _,layer in batch:
                for f in layer['functions']:
                    proof=f['link_proof']
                    if proof.get('cfg_profile'): raise ValueError('Use specialized verifier for '+f['name'])
                    ca=proof['compiled_va']
                    unit=f['unit'].lower()
                    entry=mapped.for_unit(unit)[ca]
                    if (unit+'.'+entry['name'].lower())!=(f.get('map_symbol') or (unit+'.'+f['name'])).lower():
                        raise ValueError('Different MAP owner')
                    code,_=base.bounded_body(compiled,ca,entry['upper_bound'],profile='recovery',finally_handlers=proof.get('compiled_finally_handlers',()))
                    va,size=f['va'],f['size']
                    raw,_=base.bounded_body(native,va,va+size,profile='recovery',finally_handlers=(0x404d1c,) if proof.get('compiled_finally_handlers') else ())
                    if (len(code)!=size or len(raw)!=size or ledger[va]['ranges']!=[[va,va+size]]
                        or base.digest(code)!=proof['compiled_sha256'] or base.digest(raw)!=f['baseline_sha256']
                        or base.replay_link(code,ca,compiled,va,proof)!=raw):
                        raise ValueError('Different fresh body or ownership '+f['name'])
                    results.append(dict(module=layer['module'],name=f['name'],va=va,size=size,recipe=key))
    report=dict(compilations=len(groups),layers=len(layers),fresh_replays=results)
    atomic_json(out,report)
    return report

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--module',action='append',required=True)
    parser.add_argument('--out',type=Path,required=True)
    args=parser.parse_args()
    print(check(base.read(base.PROJECT/'project.json'),args.module,args.out))
