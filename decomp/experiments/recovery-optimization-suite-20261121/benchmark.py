"""Time identical cold selections independently, then verify hot reuse and an historical positive."""
import argparse
from collections import defaultdict
import json
from pathlib import Path
import statistics
import subprocess
import sys

ROOT=Path(__file__).resolve().parents[3]
sys.path.insert(0,str(ROOT/'tools'))
from recovery_scan import atomic_json
from recovery_scan_inputs import fingerprint,read

def bench(args):
    out=args.out.resolve()
    out.mkdir(parents=True,exist_ok=True)
    if any(out.iterdir()): raise ValueError('Choose a new output directory for cold trials')
    trials=[]
    def run(label,workers,extra=(),cache=None,history=False):
        report=out/(label+'.json')
        coord=Path(__file__).resolve().parent.parent/'named-size-sensitivity-20261121/selection.json' if history else args.coordination
        cmd=[sys.executable,'-B',str(ROOT/'tools/recovery.py'),'scan','--workers',str(workers),
             '--carrier-root',str(args.carriers),'--coordination',str(coord),'--cache',str(out/(cache or label+'-cache')),'--out',str(report)]
        if not history and args.base: cmd+=['--replay-selection',args.base]
        if history: cmd+=['--replay-selection','fe8e046c','--named-only','--min-size','1']
        cmd+=list(map(str,extra))
        with (out/(label+'.log')).open('w') as log:
            subprocess.run(cmd,cwd=ROOT,stdout=log,stderr=subprocess.STDOUT,check=True)
        doc=read(report)
        q=doc['queue']; m=doc['metrics']
        row=dict(label=label,workers=workers,inputs=doc['inputs'],elapsed_s=m['elapsed_s'],first_ready_s=m['first_ready_s'],
                 bytes=q['ready_unique_bytes'],bytes_per_hour=round(q['ready_unique_bytes']*3600/m['elapsed_s'],1),
                 bodies=len(q['ready']),ready=[[r['va'],r['symbol'],r['native']] for r in q['ready']],
                 candidates=len(doc['results']),fresh=m['fresh_results'],cached=m['cached_refusals'],
                 producer_s=m.get('discovery_s'),workers_s=m.get('worker_s'),unassigned_slot_s=m.get('idle_slot_seconds'),
                 work_cache=m.get('work_cache'),result_identity=fingerprint(sorted([r['va'],r['carrier'],r['compiled'],r['symbol'],r['status']] for r in doc['results'])))
        trials.append(row)
        atomic_json(out/'timings.json',trials)
        print(label,row['elapsed_s'],row['fresh'],row['bytes'],flush=True)
        return row
    ref=run('reference',2,['--classic'])
    options=['--frontier',args.frontier]
    measurements=[]
    for repeat in range(args.repeats):
        for workers in ((2,1,4) if repeat%2==0 else (4,1,2)):
            measurements.append(run(f'cold-{repeat}-{workers}',workers,options))
    assert len({r['inputs'] for r in measurements})==len({r['result_identity'] for r in measurements})==1
    assert all(r['ready']==ref['ready'] for r in measurements)
    by=defaultdict(list)
    for r in measurements: by[r['workers']].append(r['elapsed_s'])
    medians={k:statistics.median(v) for k,v in by.items()}
    selection=dict(inputs=measurements[0]['inputs'],seconds=medians,recommended_workers=min(medians,key=medians.get))
    atomic_json(out/'scaling.json',selection)
    warm=run('hot',2,options,cache='cold-0-2-cache')
    assert warm['result_identity']==measurements[0]['result_identity'] and warm['fresh']==0
    plan=read(args.frontier)
    plan['evidence_hashes']['unit:controls']='changed-independent-observation-test'
    revised=out/'changed-frontier.json'
    atomic_json(revised,plan)
    changed=run('one-unit-changed',2,['--frontier',revised],cache='cold-0-2-cache')
    assert 0<changed['fresh']<warm['candidates'] and changed['ready']==warm['ready']
    hist=run('historical-classic',2,['--classic'],history=True)
    new=run('historical-optimized',2,history=True)
    assert hist['ready']==new['ready'] and new['bytes']==4 and new['ready'][0][0]==0x48adac
    return 0

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    for arg in ('coordination','carriers','frontier','out'): p.add_argument('--'+arg,type=Path,required=True)
    p.add_argument('--base',help='Select the local state before installing the experimental proofs')
    p.add_argument('--repeats',type=int,default=2)
    sys.exit(bench(p.parse_args()))
