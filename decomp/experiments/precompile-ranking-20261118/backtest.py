"""Compare two orders of the same historically available storage families."""
import argparse
from datetime import datetime
import json

from snapshot import HERE, LEDGER, Snapshot, blob, checked, datasets, git, obj, revision, sha


def by_bytes(families):
    return sorted(families, key=lambda f: (-f['bytes'], f['storage_va']))


def accepted(snap, later):
    git('merge-base','--is-ancestor',snap.head,later['commit'])
    git('merge-base','--is-ancestor',later['commit'],later['ledger_commit'])
    raw = blob(later['commit'],later['report'])
    proof = json.loads(raw)
    checked(proof['pins']['binary_sha256']==snap.local['binary_sha256'],'Outcome targets another image')
    ledger = obj(later['ledger_commit'],LEDGER)
    checked(ledger['binary_sha256']==snap.local['binary_sha256'],'Outcome ledger targets another image')
    owners = {r['va']:r for r in ledger['functions']}
    earlier = {r['va'] for l in (snap.local,snap.remote) for r in l['functions']}
    result = {}
    for f in proof['functions']:
        va = f['va']
        ranges = sorted([c['start'],c['end']] for c in f['native_chunks'])
        owner = owners[va]
        checked(f['status']=='full_pascal_exact' and later['report'] in owner['proof_sources'] and
                ranges==sorted(owner['ranges']) and sum(b-a for a,b in ranges)==f['size'],
                f'Proof or installed ranges disagree at {va:#x}')
        if va not in earlier:
            checked(va not in result,'Duplicate proof entry')
            result[va] = dict(symbol=f['symbol'],size=f['size'],ranges=ranges)
    return result,sha(raw)


def score(family, actual):
    matched = []
    observed = []
    for c in family['candidates']:
        va = c['va']
        found = actual.get(va)
        if not found or found['symbol']!=c['symbol']:
            continue
        observed.append(dict(va=va,symbol=c['symbol'],forecast_bytes=c['size'],accepted_bytes=found['size']))
        if found['ranges']==[[va,va+c['size']]]:
            matched.append(dict(va=va,symbol=c['symbol'],bytes=c['size']))
    received = sum(m['accepted_bytes'] for m in observed)
    return dict(storage_va=family['storage_va'],forecast_bodies=family['bodies'],forecast_bytes=family['bytes'],
                observed_accepted_bytes=received,observed=observed,exact_matches=matched,
                forecast_minus_accepted_bytes=family['bytes']-received if len(observed)==family['bodies'] else None,
                unlabeled_bodies=family['bodies']-len(observed))


def measured_window(snap, later, actual):
    if later['claim_commit'] is None:
        return None
    ref = later['claim_commit']
    checked(revision(ref+'^')==snap.selection['coordination'],'Snapshot includes the wrong pre-claim state')
    previous = {c['id'] for c in snap.claims}
    claim, = [c for c in obj(ref,'claims.json')['claims'] if c['id'] not in previous]
    checked(set(actual)=={t['va'] for t in claim['targets']},'Claim and accepted targets differ')
    end = int(git('show','-s','--format=%ct',later['commit']))
    seconds = end - datetime.fromisoformat(claim['created_at']).timestamp()
    checked(seconds>0,'Invalid claim-to-commit duration')
    return dict(claim_to_local_commit_seconds=round(seconds,1),observed_bytes_per_wall_hour=
                round(sum(a['size'] for a in actual.values())*3600/seconds,1))


def evaluate(case):
    snap = Snapshot(case['selection'])
    ranked = snap.ranking()
    baseline = by_bytes(ranked)
    orders = {'selector':[f['storage_va'] for f in ranked], 'bytes':[f['storage_va'] for f in baseline]}
    # Freeze both predictions before opening any subsequent ledger, claim or receipt.
    digest = sha(json.dumps(orders,sort_keys=True).encode())
    later = case['observation']
    actual, proof_digest = accepted(snap,later)
    results = {f['storage_va']:score(f,actual) for f in ranked}
    matches = [dict(**v,selector_rank=orders['selector'].index(k)+1,bytes_rank=orders['bytes'].index(k)+1)
               for k,v in results.items() if v['observed']]
    first = {k:results[v[0]] if v else None for k,v in orders.items()}
    saved = None
    if case['label']=='graphics':
        recorded = obj(later['commit'],later['report'].replace('proof.json','forecast.json'))
        checked(all(recorded[k]==snap.selection[k] for k in ('head','remote_main','coordination'))
                and recorded['total_families']==len(ranked)
                and recorded['families']==ranked[:len(recorded['families'])] and recorded['families'],
                'Archived Graphics forecast differs from replay')
        saved = True
    return dict(label=case['label'],selection=snap.selection,observation=later,
                archive_sha256=snap.archive_digest,order_sha256=digest,proof_sha256=proof_digest,
                eligible=len(ranked),accepted_new_bodies=len(actual),accepted_new_bytes=sum(a['size'] for a in actual.values()),
                top=first,matches=matches,wall_time=measured_window(snap,later,actual),saved_forecast_reproduced=saved)


def summarize(rows):
    comparable = [r for r in rows if r['matches'] and r['eligible']>1 and
                  r['top']['selector']['storage_va']!=r['top']['bytes']['storage_va']]
    return dict(snapshots=len(rows),no_eligible=sum(not r['eligible'] for r in rows),
                different_first_with_observed_family=[r['label'] for r in comparable],
                top1_observed_hits={k:sum(bool(r['top'][k]['observed']) for r in comparable)
                                    for k in ('selector','bytes')},
                top1_observed_overlap_bytes={k:sum(r['top'][k]['observed_accepted_bytes'] for r in comparable)
                                            for k in ('selector','bytes')})


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--write',action='store_true',help='Update results.json after a successful replay')
    args = parser.parse_args()
    rows = [evaluate(d) for d in datasets()]
    report = dict(summary=summarize(rows),decisions=rows)
    if args.write:
        (HERE/'results.json').write_text(json.dumps(report,indent=2)+'\n',encoding='utf-8')
    print('Snapshot       Eligible  Next proof (bodies/bytes)  Observed family ranks (selector/bytes)')
    for r in rows:
        ranks = ', '.join(f"{m['selector_rank']}/{m['bytes_rank']}" for m in r['matches']) or '-'
        print(f"{r['label']:14} {r['eligible']:8}  {r['accepted_new_bodies']:4}/{r['accepted_new_bytes']:<16} {ranks}")
    print(json.dumps(report['summary'],indent=2))


if __name__=='__main__':
    main()
