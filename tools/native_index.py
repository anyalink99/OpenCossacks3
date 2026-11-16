"""Read and search the versioned native discovery index; never an ownership gate."""
import argparse, hashlib, json
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
INDEX=ROOT/'decomp/reference/native_index_v2.json'
def load_index(root=None):
    root=Path(root) if root is not None else ROOT
    data=json.loads((root/'decomp/reference/native_index_v2.json').read_text(encoding='utf-8'))
    if data.get('schema') != 2: raise ValueError('Unsupported native index schema')
    for path, expected in data['input_sha256'].items():
        actual=hashlib.sha256((root/path).read_bytes()).hexdigest()
        if actual != expected: raise ValueError('Stale native index input: '+path)
    return data
def main(argv=None, root=None):
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--va',help='exact VA (hex with 0x, or decimal)')
    p.add_argument('--name'); p.add_argument('--status'); p.add_argument('--all',action='store_true',help='include established owners and all other entries in unfiltered output'); p.add_argument('--limit',type=int,default=50)
    a=p.parse_args(argv)
    if a.limit<0: p.error('--limit must be nonnegative; 0 means unlimited')
    va=int(a.va,0) if a.va else None
    rows=load_index(root)['rows']; selected=[]
    for r in rows:
        if not (a.all or a.va or a.name or a.status) and ('mapped_executable_unindexed_candidate' not in r['evidence'].get('observations',{}).get('classifications',[]) or r['ownership_status'] in ('frozen_owner','accepted_owner')): continue
        if va is not None and r['va']!=va: continue
        if a.name and not any(a.name.casefold() in n.casefold() for n in r['names']): continue
        if a.status and r['ownership_status']!=a.status and r['evidence'].get('boundary',{}).get('status')!=a.status: continue
        selected.append(r)
    print(json.dumps({'total':len(rows),'matched':len(selected),'shown':len(selected[:a.limit] if a.limit else selected),'rows':selected[:a.limit] if a.limit else selected},ensure_ascii=False,indent=2))
    return 0
if __name__=='__main__': raise SystemExit(main())
