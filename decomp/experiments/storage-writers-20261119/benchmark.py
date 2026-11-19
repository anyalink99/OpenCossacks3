"""Compare saved shortlists on the 13 original addressable Controls refusals."""
from statistics import median
from time import perf_counter

from predict import HOME, RECEIPT, HERE
from score import check
from recovery_storage import Archive, EXP, read, refused_pairs, json


def run(mode,cases,report,pairs,old):
    started=perf_counter()
    archive=Archive(HOME,RECEIPT)
    ready=perf_counter()-started
    calls=passes=0
    first=None
    for row in cases:
        name=row['symbol']
        (ca,va),=pairs[name]
        if mode=='old':
            names=['Controls.'+s for s in old[name]['remaining'][:3]]
        elif mode=='map':
            names=sorted(archive.reverse[2,ca])
        else:
            q=archive.query(name,ca,va)
            names=q['map_names'] if q['status']=='corroborated_candidate' else []
        for n in names:
            a=archive.names.get((2,n.casefold()),set())
            if len(a)!=1: continue
            calls+=1
            try: check(row,report,archive,next(iter(a)),va,ca)
            except ValueError as exc:
                if not str(exc).startswith('unresolved_address_identity'): raise
                continue
            passes+=1
            if first is None: first=perf_counter()-started
            break
    return dict(mode=mode,setup_seconds=ready,first_strict_seconds=first,total_seconds=perf_counter()-started,
                strict_attempts=calls,strict_passes=passes)


if __name__=='__main__':
    olddir=EXP/'controls-paired-20261119'
    old={r['symbol']:r['probe'] for r in read(olddir/'preflight.json')['rows'] if 'native_target' in r['probe']}
    report=read(olddir/'proof.json')
    cases=[r for r in report['functions'] if r['symbol'] in old]
    pairs=refused_pairs()
    results=[]
    for order in [('old','map','writers'),('map','writers','old'),('writers','old','map')]:
        for mode in order:
            results.append(run(mode,cases,report,pairs,old))
            # Drop parsed images and decoded owner caches between measured runs.
            Archive.references.cache_clear()
            Archive.counterpart_targets.cache_clear()
            Archive.source.cache_clear()
    summary={}
    for mode in ('old','map','writers'):
        samples=[r for r in results if r['mode']==mode]
        summary[mode]={k:median(r[k] for r in samples) for k in samples[0] if k!='mode'}
    (HERE/'benchmark.json').write_bytes((json.dumps(dict(samples=results,medians=summary),indent=2)+'\n').encode())
    print(summary)
