"""Compare whole-image template dependencies before and after the resource change."""
import argparse
import csv
import json
from pathlib import Path

def compare(before,after,physical):
    proof=json.loads(Path(__file__).with_name('proof.json').read_bytes())
    def mask(folder):
        summary=json.loads((folder/'summary.json').read_bytes())
        if not summary['assembly_poison_verified'] or summary['image_sha256']!=proof['image_sha256']:
            raise ValueError('Use challenged inventories of the same original')
        result=bytearray(summary['image_bytes'])
        for a,b in json.loads((folder/'copied-ranges.json').read_bytes()):
            if not 0<=a<b<=len(result) or any(result[a:b]):raise ValueError('Invalid dependency map')
            result[a:b]=bytes([1])*(b-a)
        if sum(result)!=summary['copied_bytes']:raise ValueError('Inconsistent dependency count')
        return result
    prior=mask(before);actual=mask(after);original_count=sum(prior)
    for row in proof['intervals']:
        a=row['file_offset'];b=a+row['size']
        if not all(prior[a:b]):raise ValueError('Non-original source ownership interval')
        prior[a:b]=bytes(b-a)
    if prior!=actual:raise ValueError('Whole-file template delta differs from claimed ranges')
    start=proof['section_file_offset'];size=proof['section_size']
    with (physical/'physical-ranges.csv').open(encoding='utf-8',newline='') as f:
        section=[r for r in csv.DictReader(f) if r['section']=='.rsrc']
    owned=sum(int(r['bytes']) for r in section if r['source_availability']=='source_owned_data')
    if owned!=size-sum(actual[start:start+size]):raise ValueError('Different independent physical inventory')
    return dict(section_bytes=size,section_owned=owned,section_copied=size-owned,whole_file_copied_before=original_count,
                whole_file_copied_after=sum(actual),physical_gain=original_count-sum(actual),
                exact_whole_file_interval_difference=True)
if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    for name in ('before','after','physical'):parser.add_argument(name,type=Path)
    args=parser.parse_args()
    print(json.dumps(compare(args.before,args.after,args.physical),indent=2))
