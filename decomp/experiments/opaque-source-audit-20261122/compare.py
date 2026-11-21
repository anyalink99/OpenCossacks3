"""Prove that the recorded source-owned intervals equal the entire fall in opaque dependence."""
import argparse
import json
from pathlib import Path
HERE=Path(__file__).resolve().parent
def read(path):return json.loads(path.read_bytes())

def mask(folder,size):
    result=bytearray(size)
    end=0
    for a,b in read(folder/'copied-ranges.json'):
        if not end<=a<b<=size:raise ValueError('Invalid copied interval list')
        end=b;result[a:b]=b'\1'*(b-a)
    return result

def compare(before,after):
    first,last=[read(d/'summary.json') for d in (before,after)]
    proof=read(HERE/'proof.json')
    if not (first['assembly_poison_verified'] and last['assembly_poison_verified'] and
            first['image_sha256']==last['image_sha256']==proof['image_sha256']):
        raise ValueError('Both inventories must challenge the same pinned native image')
    size=first['image_bytes'];start=mask(before,size);remaining=mask(after,size)
    if (sum(start),sum(remaining))!=(first['copied_bytes'],last['copied_bytes']):
        raise ValueError('Summary and interval list disagree')
    for r in proof['rows']:
        a=r['offset'];b=a+r['size']
        if not all(start[a:b]) or b>size:raise ValueError('An owned interval was already installed')
        start[a:b]=bytes(b-a)
    if start!=remaining or first['copied_bytes']-last['copied_bytes']!=proof['physical_bytes']:
        raise ValueError('Observed changes differ from the complete ownership proof')
    return dict(copied_before=first['copied_bytes'],copied_after=last['copied_bytes'],
                recovered_bytes=proof['physical_bytes'],remaining_matches=last['matched_union_bytes'],
                remaining_without_match=last['unmatched_copied_bytes'],exact_interval_difference=True)
if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('before',type=Path);p.add_argument('after',type=Path);args=p.parse_args()
    print(json.dumps(compare(args.before,args.after),indent=2))
