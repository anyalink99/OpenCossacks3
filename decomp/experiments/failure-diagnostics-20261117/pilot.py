"""Saved-artifact diagnostic pilot: failures plus an accepted relocation control."""
import argparse
import hashlib
import json
from pathlib import Path
import sys
import time

ROOT=Path(__file__).resolve().parents[3]
sys.path.insert(0,str(ROOT/'tools'))
from proof_diagnostics import explain, text_report

CASES=[('debug-point','decomp/experiments/script-diagnostics-20261116/deferred.json',0x51D010),
       ('debug-enter','decomp/experiments/script-diagnostics-20261116/deferred.json',0x51D0C4),
       ('accepted-relocation-control','decomp/experiments/script-diagnostics-20261116/proof.json',0x52E3E4)]


def main():
    parser=argparse.ArgumentParser(description=__doc__);parser.add_argument('--output',type=Path,required=True)
    args=parser.parse_args();output=args.output.resolve();output.relative_to((ROOT/'.local').resolve())
    output.mkdir(parents=True,exist_ok=True)
    trials=[];results=[]
    for trial in range(3):
        began=time.perf_counter()
        reports=[(name,explain(ROOT,path,target)) for name,path,target in CASES]
        texts=[text_report(r) for _,r in reports]
        trials.append(time.perf_counter()-began)
        for i,(name,r) in enumerate(reports):
            assert r['source_credit']==0
            assert r['diagnostic_status']=='partial'
            if name.startswith('debug'):
                assert r['original']['error']=='body_size_differs'
                assert r['sides']['compiled'] is None
            else:
                assert r['original']['status']=='full_pascal_exact'
                assert r['differences'] and r['recorded_bindings']
                assert r['sides']['compiled']['cfg'] and r['sides']['native']['cfg']
            if trial==0:
                (output/(name+'.json')).write_text(json.dumps(r,indent=2),encoding='utf-8')
                (output/(name+'.txt')).write_text(texts[i],encoding='utf-8')
                results.append(dict(case=name,original=r['original'],status=r['diagnostic_status'],
                    gaps=r['gaps'],differences=len(r['differences']),
                    binding_annotations=sum(len(d['recorded_bindings']) for d in r['differences']),inputs=r['inputs']))
    names=['tools/proof_diagnostics.py','tools/recovery.py','decomp/experiments/failure-diagnostics-20261117/pilot.py']
    result=dict(schema=1,source_credit=0,cases=results,trial_seconds=trials,
        tool_sha256={n:hashlib.sha256((ROOT/n).read_bytes()).hexdigest() for n in names},
        scope='Three sequential same-host render trials; file output excluded. No analyst-time or recovery-throughput measurement; no native execution.')
    (output/'summary.json').write_text(json.dumps(result,indent=2),encoding='utf-8')
    print(json.dumps(result,indent=2))


if __name__=='__main__':main()
