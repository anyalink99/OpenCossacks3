"""Deduplicated indexed source coverage, independent of module integration."""
import argparse,json
from pathlib import Path
from fixed_image import ROOT,pascal_sets
from address_link import sha

def read(path):return json.loads(path.read_text(encoding='utf-8'))
def union(intervals):
    out=[]
    for lo,hi in sorted(tuple(r)for r in intervals):
        if hi<=lo:continue
        if out and lo<=out[-1][1]:out[-1][1]=max(hi,out[-1][1])
        else:out.append([lo,hi])
    return out
def size(intervals):return sum(hi-lo for lo,hi in union(intervals))
def measure(experiments=()):
    path=ROOT/'reference/native_ranges.json';index=read(path);manifest=read(ROOT/'recovered/project.json')
    previous=read(ROOT/'experiments/camera-motion-20261016/coverage-report.json')
    assert sha(path.read_bytes())==previous['pins']['index_sha256']
    ledger=list(previous['ledger']);production=[];stock=[]
    def add(row,source,dest):
        va=row['va'];length=row.get('size',row.get('native_bytes',row.get('declared_bytes')))
        assert isinstance(length,int) and length>0
        proved=[(va,va+length)]
        indexed=[(max(va,c['start']),min(va+length,c['end']))for c in index['ranges'].get(str(va),{}).get('chunks',[])
                 if va<c['end']and va+length>c['start']]
        dest.append({'va':va,'source':source,'indexed_ranges':indexed,'proved_ranges':proved})
    for n,settings in enumerate(pascal_sets(manifest)):
        for row in settings['functions']:add(row,'recovered/project.json:set%d'%n,stock if settings.get('origin')=='stock_dcu'else production)
    ledger+=production
    for path in experiments:
        report=read(path)
        if 'pins'in report:assert report['pins']['index_sha256']==previous['pins']['index_sha256']
        for row in report['functions']:
            if row.get('status','').endswith('_exact'):add(row,str(path),ledger)
    indexed=size([r for row in ledger for r in row['indexed_ranges']]);full=size([r for row in ledger for r in row['proved_ranges']])
    denominator=previous['denominator'];assert denominator=={'bodies':22368,'indexed_bytes':2997258}
    return {'denominator':denominator,'index_sha256':sha((ROOT/'reference/native_ranges.json').read_bytes()),
     'manifest_sha256':sha((ROOT/'recovered/project.json').read_bytes()),
     'source':{'unique_bodies':len({r['va']for r in ledger}),'unique_indexed_bodies':len({r['va']for r in ledger if r['indexed_ranges']}),
               'indexed_bytes':indexed,'full_proved_bytes':full,'outside_index_bytes':full-indexed,'byte_percentage':indexed*100/denominator['indexed_bytes']},
     'production':{'unique_bodies':len({r['va']for r in production}),'indexed_bytes':size([r for row in production for r in row['indexed_ranges']]),
                   'full_proved_bytes':size([r for row in production for r in row['proved_ranges']])},
     'stock_dcu':{'unique_bodies':len({r['va']for r in stock}),'indexed_bytes':size([r for row in stock for r in row['indexed_ranges']])},
     'threshold_1_5_met_exact':indexed*200>=denominator['indexed_bytes']*3,'threshold_indexed_bytes':44959,
     'claim':'Deduplicated source-only VA/interval ledger. Integration gives no new total credit. ASM, runtime identities, placeholders and stock DCU excluded.',
     'ledger':ledger}
def main():
    ap=argparse.ArgumentParser();ap.add_argument('--experiment',type=Path,action='append',default=[]);ap.add_argument('--output',type=Path,required=True);args=ap.parse_args()
    result=measure(args.experiment);args.output.write_bytes((json.dumps(result,indent=2)+'\n').encode('utf-8'))
    print(json.dumps({k:v for k,v in result.items()if k!='ledger'}))
if __name__=='__main__':main()
