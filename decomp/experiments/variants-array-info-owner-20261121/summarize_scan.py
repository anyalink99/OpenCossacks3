"""Summarize first rejections from the frozen 39-carrier scan."""
import argparse
from collections import Counter, defaultdict
import hashlib
import json
from pathlib import Path


def summarize(path):
    raw=path.read_bytes()
    doc=json.loads(raw)
    groups=defaultdict(list)
    per_va=defaultdict(set)
    reasons=Counter()
    compatible=set()
    near=set()
    for row in doc['results']:
        reason=row.get('reason','').split(':')[0]
        if reason.startswith(('graph_','compiled_cfg_')):
            group='cfg'
        elif reason.startswith('Implementation includes'):
            group='asm_or_external'
        elif reason.startswith('Independent native entry'):
            group='unproved_native_identity_or_extent'
        elif reason.startswith('MAP does not identify'):
            group='source_declaration'
        elif reason.startswith('Native size'):
            group='size_or_overlapping_owner'
        elif reason.startswith('Conflicting or repeated'):
            group='operand_conflict'
        else:
            group=row['status']+' '+reason
        groups[group].append(row)
        per_va[row['va']].add(group)
        reasons[reason]+=1
        if reason.startswith('Independent native') and not row.get('missing'):
            near.add((row['va'],row['symbol'],row['compiled'],row['size']))
        if row['symbol']=='syneditmiscclasses.tsyneditmarklist.destroy' and reason.startswith('Independent native'):
            compatible.add(row['va'])
    return dict(sha256=hashlib.sha256(raw).hexdigest(),exe=doc['baseline'],carriers=len(doc['carriers']),
                ready=doc['queue']['ready_unique_bytes'],rows=len(doc['results']),distinct_va=len(per_va),
                groups={k:dict(rows=len(v),distinct_va=len({r['va'] for r in v})) for k,v in sorted(groups.items())},
                multiple_groups={hex(a):sorted(s) for a,s in per_va.items() if len(s)>1},
                reasons=dict(sorted(reasons.items())),synedit_destructor_possible_entries=len(compatible),
                no_missing_operands=[dict(va=a,symbol=n,compiled=ca,size=size) for a,n,ca,size in sorted(near)])


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('report',type=Path)
    print(json.dumps(summarize(parser.parse_args().report),indent=2))
