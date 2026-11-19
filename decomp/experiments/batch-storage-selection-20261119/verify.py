"""Verify the two preregistered VCL families; save each failed body on its original carrier."""
import argparse
from copy import deepcopy
from functools import cache
from pathlib import Path
import re
import sys
from time import perf_counter,time
from uuid import uuid4

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
sys.path.insert(0,str(ROOT/'tools'))
sys.path.insert(0,str(HERE.parent/'controls-paired-20261119'))
from trial import boundary_evidence, prepare, symbols, strict, forms, v, read, require, save, digest
from recovery_storage import Archive
from recovery_batch import check_bodies

FORECAST=HERE/'forecast.json'
BASE=ROOT/'.local/storage-selection'
REPORT=(HERE.relative_to(ROOT)/'proof.json').as_posix()


def family_pass(f,home,mode,previous_sha=None):
    first=mode in ('first','verify')
    if first:
        require(not home.exists(),'Existing carrier')
        started=time()
    else:
        matches=[p for p in home.glob('pass-*.json') if digest(p)==previous_sha]
        require(len(matches)==1,'Expected exact previous batch receipt')
        prev=read(matches[0])
        started=prev['started']
        require(prev['producer']==digest(home/'producer.json') and prev['forecast']==digest(FORECAST) and
                prev['arm']==f['arm'],'Changed producer or plan')
    t=perf_counter()
    native,index,m,pins=v.s.base.p.inputs()
    frozen=read(forms.FROZEN)
    built,entries,_,_=prepare(home,m,frozen['sources'],first)
    unit,={r['symbol'].partition('.')[0] for r in f['bodies']}
    folder=home/v.UNIT
    require((folder/(unit+'.dcu')).stat().st_size>1024,'Expected fresh unit')
    bounds=v.code_symbols((folder/'build'/(v.ENTRY+'.map')).read_text(),built,unit,allow_methods=True)
    mapped,idr=symbols(entries)
    images=(built,native)
    pairs,_=boundary_evidence(f,images,entries,mapped,idr,frozen)
    if mode!='first':
        from bindings import additional
        for ca,va in additional(unit,images,mapped,idr,index).items():
            require(pairs.get(ca,va)==va,'Conflicting witnessed binding')
            pairs[ca]=va
    ledger=read(ROOT/'recovery/accepted.json')['functions']
    sources=v.source_entries()
    def prove(body):
        name=body['symbol']
        impl=[s for s in sources[name.lower()] if not re.search(r'\bforward\s*;',s,re.I)]
        require(len(impl)==1 and not re.search(r'\b(?:asm|assembler)\b',impl[0],re.I),'Unresolved source: '+name)
        va,size=body['va'],body['size']
        overlaps=[r for r in ledger if any(a<va+size and va<b for a,b in r['ranges'])]
        if mode=='verify':
            require(len(overlaps)==1 and overlaps[0]['ranges']==[[va,va+size]] and
                    REPORT in overlaps[0]['proof_sources'],'Installed ownership differs')
        else:
            require(not overlaps,'Already owned')
        # Ledger validation above uses this experiment's path. The shared strict
        # checker independently verifies the index, CFG, relocations and replay.
        return strict(body,images,index,bounds,mapped,idr,pairs,[])
    @cache
    def storage():
        return Archive.from_verified(folder=folder,sources=read(home/'producer.json')['context']['copied_inputs'],
                                     built=built,native=native,index=index,entries=entries)
    label='pass-'+mode+'-'+uuid4().hex[:8]
    def persist(name,row):
        save(home/label/(name+'.json'),row)
        print(name,row.get('error','passed'),flush=True)
    rows,attempted=check_bodies(f['bodies'],prove,storage,persist,None if first else prev['rows'])
    end=time()
    result=dict(arm=f['arm'],started=started,finished=end,wall_seconds=end-started,
                execution_seconds=perf_counter()-t,compiler_launches=int(first),rows=rows,
                forecast=digest(FORECAST),producer=digest(home/'producer.json'),attempted=attempted,
                previous=previous_sha)
    path=home/(label+'.json')
    save(path,result)
    print('Receipt',path.name,digest(path),flush=True)
    return result


def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--arm',choices=('selector','dependencies'))
    ap.add_argument('--mode',choices=('first','retry'),default='first')
    ap.add_argument('--previous')
    ap.add_argument('--install', nargs=2, metavar=('SELECTOR_RECEIPT','DEPENDENCIES_RECEIPT'))
    a=ap.parse_args()
    families=read(FORECAST)['families']
    if a.arm:
        f,=[f for f in families if f['arm']==a.arm]
        family_pass(f,BASE/a.arm,a.mode,a.previous)
    else:
        from install import verify_installation
        verify_installation(HERE, families, family_pass, a.install)


if __name__=='__main__':
    main()
