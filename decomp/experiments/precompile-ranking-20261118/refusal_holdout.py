"""Freeze a disjoint VCL142 sample and both historical comparators before scoring."""
from collections import Counter, defaultdict
from itertools import zip_longest
import json
import re

from dependency_rank import rank_dependencies
from lookup_refusal import HERE, LEDGER, read_blobs, sha
from snapshot import Snapshot, decision
from vcl_trial_cohort import END, MANIFEST, PATTERN
from vcl_trial_plan import predict

HOLDOUT = HERE/'refusal-holdout.json'


def lock():
    snap = Snapshot(decision('click'))
    previous = json.loads(MANIFEST.read_bytes())
    excluded = {r['va'] for r in previous['rows']}
    occupied = [span for ledger in (snap.local,snap.remote) for r in ledger['functions'] for span in r['ranges']]
    occupied += [span for c in snap.claims if c['status']=='active' for t in c['targets'] for span in t['ranges']]
    counts = Counter(r['symbol'] for r in snap.rows)
    observed = {r['va'] for r in json.loads(read_blobs(END,[LEDGER],False)[LEDGER])['functions']}
    buckets = defaultdict(lambda:defaultdict(list))
    for index,row in enumerate(snap.rows):
        m = PATTERN.fullmatch(row['error'])
        if (not m or counts[row['symbol']]!=1 or len(row['hits'])!=1
                or not re.fullmatch(r'[A-Za-z_]\w*(?:\.[A-Za-z_]\w*)+',row['symbol'])):
            continue
        va = row['hits'][0]['va']
        if va in excluded or any(a<va+row['size'] and va<b for a,b in occupied):
            continue
        case = dict(row=index,symbol=row['symbol'],va=va,size=row['size'],kind=m[3],compiled=int(m[1],16),
                    native=int(m[2],16),later_ledger=va in observed)
        buckets[va in observed][row['symbol'].partition('.')[0],m[3]].append(case)
    selected = []
    seen = set()
    for label,limit in ((True,24),(False,40)):
        groups = [sorted(v,key=lambda r:sha(r['symbol'].encode())) for _,v in sorted(buckets[label].items())]
        for chunk in zip_longest(*groups):
            for r in chunk:
                if r and r['va'] not in seen and len(selected)<limit:
                    selected.append(r)
                    seen.add(r['va'])
    if len(selected)!=40:
        raise ValueError('Insufficient eligible controls')
    # The established selector ranks storage families only. Leave unranked
    # entries in a common size/VA fallback for comparison on the whole sample.
    families = snap.ranking()
    plans,_ = rank_dependencies(snap,families)
    rank = {(b['va'],b['symbol']):p['rank'] for p in plans for b in p['bodies']}
    byte_key = lambda r:(-r['size'],r['va'])
    baseline = predict(dict(archive_sha256=snap.archive_digest,binary=snap.local['binary_sha256'],rows=selected))
    old_names = {r['symbol']:r['name'] for r in baseline['cases']}
    for r in selected:
        r['old_family_rank'] = rank.get((r['va'],r['symbol']))
        r['old_prediction'] = old_names[r['symbol']]
    return dict(cutoff=snap.head,observation=END,archive_sha256=snap.archive_digest,binary=snap.local['binary_sha256'],
                rows=selected,by_bytes=[r['symbol'] for r in sorted(selected,key=byte_key)],
                by_previous=[r['symbol'] for r in sorted(selected,key=lambda r:(r['old_family_rank'] or 10**9,*byte_key(r)))])


if __name__=='__main__':
    print(json.dumps(lock(),indent=2))
