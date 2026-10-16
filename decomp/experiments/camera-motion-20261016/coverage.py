"""Exact unique owned/indexed-byte ledger; stock DCU and aliases separate."""
import json,sys
from fractions import Fraction
from pathlib import Path
OUT=Path(__file__).resolve().parent;ROOT=OUT.parents[1]
sys.path.insert(0,str(ROOT/'toolchain/c3'))
import ghidra_rpc_pilot as p
from fixed_image import pascal_sets

def union(intervals):
    merged=[]
    for start,end in sorted(intervals):
        if merged and start<=merged[-1][1]:merged[-1][1]=max(end,merged[-1][1])
        else:merged.append([start,end])
    return merged
def size(intervals):return sum(b-a for a,b in union(intervals))
def main():
    _,index,manifest,pins=p.inputs();ranges=index['ranges'];ledger=[];stock=[]
    def add(va,source,proved_size=None,kind='pascal'):
        chunks=ranges[str(va)]['chunks'];owned=[(c['start'],c['end'])for c in chunks]
        if proved_size is not None:
            # Accepted experiment bodies are contiguous; retain any extra proved
            # tail but intersect credit with this function's fixed indexed owner.
            assert len(chunks)==1 and chunks[0]['start']==va
            assert proved_size>=chunks[0]['end']-va
            full=[(va,va+proved_size)]
        else:full=owned
        (stock if kind=='stock_dcu' else ledger).append({'va':va,'source':source,'indexed_ranges':owned,'proved_ranges':full})
    for n,part in enumerate(pascal_sets(manifest)):
        for row in part['functions']:add(row['va'],'recovered/project.json:set%d'%n,kind=part.get('origin','pascal'))
    production_count=len({r['va']for r in ledger});production_bytes=size([x for r in ledger for x in r['indexed_ranges']])
    for folder in ['ghidra-rpc-pilot-20261011','ghidra-rpc-medium-20261011']:
        source='experiments/'+folder+'/summary.json'
        for row in p.read(ROOT/source)['rows']:
            if row['accepted']:add(row['va'],source,row['native_size'])
    source='experiments/rea-pilot-20261012/summary.json'
    for row in p.read(ROOT/source)['rows']:
        if row['control'] or row['rea']:add(int(row['name'][4:],16),source,row['native_bytes'])
    source='experiments/workflow-audit-20261016/calibration/report.json'
    for row in p.read(ROOT/source)['functions']:
        if row['proof_status'].endswith('_exact'):add(row['va'],source,row['declared_bytes'])
    for va,n,source in [(0x5e9480,15,'experiments/recovery-pipeline-20261016/first-report.json'),
                        (0x7d95a0,17,'experiments/recovery-pipeline-20261016/division-regression.json')]:add(va,source,n)
    source='experiments/recovery-pipeline-20261016/sol-repeat/report.json'
    for row in p.read(ROOT/source)['functions']:
        if row['accepted']:add(row['va'],source,row['native_size'])
    source='experiments/complex-recovery-20261016/archive.json'
    for candidate in p.read(ROOT/source)['candidates']:
        assert candidate['proof']['status'].endswith('_exact')
        row=candidate['row'];add(row['va'],source,row['declared_bytes'])
    source='experiments/camera-presets-20261016/pass19/report.json'
    for row in p.read(ROOT/source)['functions']:
        assert row['status'].endswith('_exact');add(row['va'],source,row['declared_bytes'])
    before_count=len({r['va']for r in ledger});before_bytes=size([x for r in ledger for x in r['indexed_ranges']])
    assert (before_count,before_bytes)==(907,26132),(before_count,before_bytes)
    source='experiments/camera-motion-20261016/pass05/report.json'
    for row in p.read(ROOT/source)['functions']:
        assert row['status'].endswith('_exact');add(row['va'],source,row['native_bytes'])
    count=len({r['va']for r in ledger});indexed=size([x for r in ledger for x in r['indexed_ranges']]);full=size([x for r in ledger for x in r['proved_ranges']])
    total=sum(c['end']-c['start']for r in ranges.values()for c in r['chunks']);assert total==2997258 and len(ranges)==22368
    assert (count,indexed,full)==(916,30000,30030)
    duplicates={hex(va):[r['source']for r in ledger if r['va']==va]for va in {r['va']for r in ledger} if sum(r['va']==va for r in ledger)>1}
    result={'pins':pins,'denominator':{'bodies':len(ranges),'indexed_bytes':total},
     'production_pascal':{'bodies':production_count,'indexed_bytes':production_bytes},
     'before':{'unique_bodies':before_count,'indexed_bytes':before_bytes},
     'after':{'unique_bodies':count,'indexed_bytes':indexed,'full_proved_bytes':full,'outside_index_bytes':full-indexed,
              'byte_percentage':float(Fraction(indexed*100,total)),'percentage_fraction':str(Fraction(indexed*100,total))},
     'new':{'bodies':count-before_count,'indexed_bytes':indexed-before_bytes},
     'stock_dcu':{'unique_bodies':len({r['va']for r in stock}),'indexed_bytes':size([x for r in stock for x in r['indexed_ranges']])},
     'threshold_met_exact':indexed*100>=total,'duplicate_sources':duplicates,'ledger':ledger,
     'claim':'Source coverage ledger over accepted frozen reports; every VA/owned-byte interval credited once. Does not credit runtime bindings, opaque bodies, ASM or stock DCU.'}
    (OUT/'coverage-report.json').write_text(json.dumps(result,indent=2)+'\n',encoding='utf-8')
    print(json.dumps({k:v for k,v in result.items()if k not in ['ledger','pins','duplicate_sources']}))
if __name__=='__main__':main()
