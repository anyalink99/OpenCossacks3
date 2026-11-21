"""Measure the named scan using the ordinary CLI pipeline; instrument only candidate iteration."""
import argparse
from collections import Counter,defaultdict
import json
import os
from pathlib import Path
import subprocess
import sys
from time import perf_counter

ROOT=Path(__file__).resolve().parents[3]
sys.path.insert(0,str(ROOT/'tools'))
import recovery_scan as scanner
import recovery_scan_engine as engine
from recovery_scan_inputs import digest,read

def band(size):
    if size is None: return 'unknown'
    for upper,label in ((3,'1-3'),(7,'4-7'),(15,'8-15'),(47,'16-47')):
        if size<=upper: return label
    return '48+'

def timed_trials(item,candidates,minimum):
    # Count every preselected VA, including early continues in the original
    # checker. Exclude per-carrier MAP loading and worker startup from band time.
    run=engine.run_carrier
    counts=defaultdict(list)
    seconds=Counter()
    def instrument(archive,rows,threshold):
        def stream():
            for row in rows:
                va=row[3]
                end=engine.COMMON['owners'].get(va)
                key=band(end-va if end is not None else None)
                counts[key].append(va)
                start=perf_counter()
                yield row
                seconds[key]+=perf_counter()-start
        return run(archive,stream(),threshold)
    engine.run_carrier=instrument
    try:
        result=ORIGINAL(item,candidates,minimum)
    finally:
        engine.run_carrier=run
    dest=Path(os.environ['C3_SENSITIVITY_TIMING'])
    scanner.atomic_json(dest/(item['key']+'.json'),dict(vas=counts,seconds=seconds))
    return result

ORIGINAL=scanner.run_trials

def measure(args):
    folder=args.out
    folder.mkdir(exist_ok=True,parents=True)
    reports={}
    for cutoff in (48,4,1):
        timings=folder/f'timing-{cutoff}'
        timings.mkdir(exist_ok=True)
        os.environ['C3_SENSITIVITY_TIMING']=str(timings.resolve())
        # Spawned workers import the original scanner in their own interpreter.
        scanner.run_trials=timed_trials
        cli=argparse.ArgumentParser()
        scanner.arguments(cli)
        flags=['--carrier-root',str(args.carriers),'--coordination',str(args.snapshot),'--named-only','--retry',
               '--workers','2','--cache',str(folder/'cache'),'--min-size',str(cutoff),'--out',str(folder/f'scan-{cutoff}.json')]
        if args.base:
            flags.extend(['--replay-selection',args.base])
        resultfile=folder/f'scan-{cutoff}.json'
        scanner.scan(cli.parse_args(flags))
        output=read(resultfile)
        times=Counter()
        candidates=defaultdict(set)
        by_va={r['va']:[] for r in output['results']}
        for row in output['results']: by_va[row['va']].append(row)
        for carrier in output['carriers']:
            path=timings/(carrier['carrier']+'.json')
            if not carrier['scanned']['candidates']: continue
            block=read(path)
            times.update(block['seconds'])
            for group,vas in block['vas'].items(): candidates[group].update(vas)
        ready={r['va']:r for r in output['queue']['ready']}
        reports[str(cutoff)]=dict(seconds=output['metrics']['elapsed_s'],workers=output['metrics']['workers'],
            carriers=len(output['carriers']),carrier_keys=sorted(c['carrier'] for c in output['carriers']),
            unique_candidates=sum(map(len,candidates.values())),results=len(by_va),
            bands={k:dict(candidates=sorted(v),trial_worker_seconds=round(times[k],4),
                      returned=sorted(v & by_va.keys()),ready=sorted(v & ready.keys())) for k,v in candidates.items()},
            ready=[dict(va=r['va'],size=r['size'],symbol=r['symbol']) for r in ready.values()])
    reference=reports['1']['carrier_keys']
    if len(reference)!=39 or any(r.pop('carrier_keys')!=reference for r in reports.values()): raise ValueError('Different carrier selection')
    result=dict(baseline=output['baseline'],local_revision=subprocess.check_output(['git','rev-parse',args.base or 'HEAD'],text=True).strip(),
        snapshot_sha256=digest(args.snapshot.read_bytes()),remote=read(args.snapshot)['remote_main'],carrier_keys=reference,
        named_only=True,workers=2,cache_reuse=False,thresholds=reports)
    scanner.atomic_json(folder/'summary.json',result)
    print('COMPARISON',[(k,r['seconds'],r['unique_candidates'],len(r['ready'])) for k,r in reports.items()],flush=True)

if __name__=='__main__':
    parser=argparse.ArgumentParser()
    for name in ('snapshot','carriers','out'): parser.add_argument('--'+name,type=Path,required=True)
    parser.add_argument('--base',help='Select against this earlier manifest and ledger for a historical replay')
    measure(parser.parse_args())
