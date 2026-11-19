"""Paired archive replay; no compiler, ledger writes, source credit or checkpoint."""
import argparse
import json
from pathlib import Path
from statistics import median
import subprocess
import sys
from time import perf_counter

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
sys.path.insert(0,str(ROOT/'tools'))
from recovery_prebind import Carrier, EXP, boundary_evidence, digest, read, require


def cohort():
    for exp in ('controls-paired-20261119','batch-storage-selection-20261119'):
        path=EXP/exp
        forecasts=read(path/'forecast.json')['families']
        records=read(path/'results.json')['families']
        for f,r in zip(forecasts,records,strict=True):
            if 'stages' in r:
                require(f['rank']==r['rank'],'Controls forecast order changed')
                home=ROOT/'.local/paired19'/str(f['rank'])
                yield f,home,r['producer_receipt_sha256'],r,path
            else:
                require(f['arm']==r['arm'],'Trial forecast order changed')
                yield f,ROOT/'.local/storage-selection'/r['arm'],r['producer_sha256'],r,path


def run_arm(i,arm,negatives):
    family,home,receipt,record,path=list(cohort())[i]
    bodies={b['symbol']:b for b in family['bodies']}
    start=perf_counter()
    c=Carrier(home,receipt)
    obs={}
    attempts=0
    failures=[]
    def attempt(name,pairs):
        nonlocal attempts
        attempts+=1
        try: obs[name]=c.prove(bodies[name],pairs)
        except (ValueError,AssertionError,KeyError) as exc:
            failures.append(dict(symbol=name,error=str(exc)))
            return str(exc)
        return 'strict_pass'

    if arm=='first':
        base,prepared,plan=c.plan(list(bodies.values()))
        pairs={**base,**{ca:va for ca,(va,_) in prepared.items()}}
        for name in bodies: attempt(name,pairs)
    else:
        base,_=boundary_evidence(family,c.images,c.entries,c.mapped,c.idr,c.frozen)
        for name in bodies: attempt(name,base)
        require(not obs,'Historical first-pass outcome changed')
        def witnessed():
            known,prepared,plan=c.plan(list(bodies.values()))
            return {**known,**{ca:va for ca,(va,_) in prepared.items()}},plan
        if arm=='previous_shared':
            pairs,plan=witnessed()
        if 'stages' in record:
            for stage in record['stages'][1:]:
                if arm=='previous':
                    c=Carrier(home,receipt)
                    pairs,plan=witnessed()
                # Use only the identities available at the recorded stage, with current witnesses.
                prior=read(home/(stage['stage']+'.json'))
                available={int(ca) for ca in prior['bindings']}
                bindings={ca:va for ca,va in pairs.items() if ca in available}
                for row in stage['rows']:
                    require(attempt(row['symbol'],bindings)==row['result'],'Historical stage differs: '+row['symbol'])
        else:
            if arm=='previous':
                c=Carrier(home,receipt)
                pairs,plan=witnessed()
            for name in bodies: attempt(name,pairs)
    wall=perf_counter()-start
    require(set(obs)==set(bodies),'Incomplete archive replay')
    # Grade only after stopping the clock. No selected body's proof supplies a binding.
    reference={r['symbol']:r for r in read(path/'proof.json')['functions']}
    owners={r['va']:r for r in read(ROOT/'recovery/accepted.json')['functions']}
    for name,row in obs.items():
        require(row==reference[name],'Full proof differs: '+name)
        owner=owners[row['va']]
        require(owner['ranges']==[[row['va'],row['va']+row['size']]] and
                (path.relative_to(ROOT)/'proof.json').as_posix() in owner['proof_sources'],'Wrong ledger owner')
    controls=[]
    if negatives:
        for r in plan['bindings']:
            if r['basis'] is None: continue
            for name in r['consumers']['symbols']:
                broken=dict(pairs)
                broken[r['compiled']]=r['native']+4
                try: c.prove(bodies[name],broken)
                except ValueError as exc:
                    expected=f"unresolved_address_identity: {r['compiled']:08x} -> {r['native']:08x} "
                    require(str(exc).lower().startswith(expected),'Unexpected negative control: '+str(exc))
                else: raise AssertionError('Wrong address passed: '+name)
                controls.append(dict(symbol=name,compiled=r['compiled'],rejected_native=r['native']+4))
    return dict(arm=arm,rank=family['rank'],unit=next(iter(bodies)).split('.')[0],
                wall_seconds=wall,attempts=attempts,accepted_bytes=sum(r['size'] for r in obs.values()),
                failures=failures,producer=receipt,plan=plan,negative_controls=controls)


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--one',type=int)
    ap.add_argument('--arm',choices=('previous','previous_shared','first'))
    ap.add_argument('--negative',action='store_true')
    ap.add_argument('--out',type=Path,required=True)
    a=ap.parse_args()
    if a.one is not None:
        a.out.write_text(json.dumps(run_arm(a.one,a.arm,a.negative)),encoding='utf8')
        return
    tmp=ROOT/'.local/first-trial-comparison'
    tmp.mkdir(exist_ok=True)
    samples=[]
    for rep in range(3):
        for i in range(6):
            order=['previous','first','previous_shared']
            offset=(i+rep)%3
            for arm in order[offset:]+order[:offset]:
                out=tmp/f'{rep}-{i}-{arm}.json'
                cmd=[sys.executable,__file__,'--one',str(i),'--arm',arm,'--out',str(out)]
                if rep==0 and arm=='first': cmd.append('--negative')
                subprocess.run(cmd,check=True)
                result=read(out)
                samples.append(dict(rep=rep,family=i,arm=arm,seconds=result['wall_seconds']))
                print(rep,i,arm,round(result['wall_seconds'],3),flush=True)
    families=[]
    for i in range(6):
        new=read(tmp/f'0-{i}-first.json')
        old=read(tmp/f'0-{i}-previous.json')
        families.append(dict(unit=new['unit'],rank=new['rank'],receipt=new['producer'],bytes=new['accepted_bytes'],
            previous_attempts=old['attempts'],first_attempts=new['attempts'],bindings=new['plan']['bindings'],
            ready=new['plan']['ready'],negative_controls=new['negative_controls']))
    sums={arm:[sum(x['seconds'] for x in samples if x['rep']==rep and x['arm']==arm)
               for rep in range(3)] for arm in ('previous','previous_shared','first')}
    result=dict(families=families,samples=samples,round_seconds=sums,median_seconds={a:median(s) for a,s in sums.items()})
    a.out.write_bytes((json.dumps(result,indent=2)+'\n').encode())


if __name__=='__main__':
    main()
