"""Lock six archived refusals per unit using ledger membership and pre-decision data only."""
from collections import Counter
from itertools import zip_longest
import json
import re

from lookup_refusal import HERE, LEDGER, read_blobs, sha

START = '5574e6d2674920b7047c7f769743734eb20d7551'
END = 'c25a18471e104f26296e2cdbdccd588e110aa68c'
ARCHIVE = 'decomp/experiments/official-vcl-142/excluded.json'
UNITS = ('Forms','Graphics','Controls')
PATTERN = re.compile(r'unresolved_address_identity: ([0-9a-f]+) -> ([0-9a-f]+) \((relative_branch|image_memory)\)')
MANIFEST = HERE/'vcl-trial-cohort.json'


def select():
    old = read_blobs(START,[ARCHIVE,LEDGER],False)
    later = read_blobs(END,[LEDGER],False)[LEDGER]
    before,after = (json.loads(data) for data in (old[LEDGER],later))
    if before['binary_sha256']!=after['binary_sha256']:
        raise ValueError('Different binaries across observation window')
    prior = {r['va'] for r in before['functions']}
    observed = {r['va'] for r in after['functions']} - prior
    rows = json.loads(old[ARCHIVE])
    names = Counter(r['symbol'] for r in rows)
    selected = []
    for unit in UNITS:
        eligible = []
        for index,r in enumerate(rows):
            match = PATTERN.fullmatch(r['error'])
            if (not match or not r['symbol'].startswith(unit+'.') or names[r['symbol']]!=1
                    or len(r['hits'])!=1 or r['hits'][0]['va'] in prior):
                continue
            va = r['hits'][0]['va']
            eligible.append(dict(row=index,symbol=r['symbol'],va=va,size=r['size'],kind=match[3],
                                 compiled=int(match[1],16),native=int(match[2],16),later_ledger=va in observed))
        # Favor gradable cases, without opening the proof paths or results. Reserve two
        # places for open cases. Interleave storage and calls in both strata.
        def interleave(items):
            kinds = [sorted((r for r in items if r['kind']==k),key=lambda r:(r['va'],r['symbol']))
                     for k in ('image_memory','relative_branch')]
            return [r for pair in zip_longest(*kinds) for r in pair if r]
        accepted = interleave([r for r in eligible if r['later_ledger']])
        pending = interleave([r for r in eligible if not r['later_ledger']])
        sample = (accepted[:4]+pending+accepted[4:])[:6]
        if len(sample)!=6 or len({r['va'] for r in sample})!=6:
            raise ValueError('Incomplete or ambiguous cohort in '+unit)
        selected.extend(sample)
    return dict(cutoff=START,observation=END,archive=ARCHIVE,archive_sha256=sha(old[ARCHIVE]),
                start_ledger_sha256=sha(old[LEDGER]),end_ledger_sha256=sha(later),
                binary=before['binary_sha256'],rows=selected)


if __name__=='__main__':
    print(json.dumps(select(),indent=2))
