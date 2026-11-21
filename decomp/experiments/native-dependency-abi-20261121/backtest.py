"""Blind replay of a historical VCL queue using independently accepted callers as witnesses."""
import argparse
from collections import Counter, defaultdict
import hashlib
import json
from pathlib import Path
import re
import sqlite3
import subprocess
import sys
import time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0,str(ROOT/'tools'))
from recovery_prebind import read, require, strict, symbols, v
from recovery_installed_witnesses import InstalledWitnesses
from recovery_map_bounds import MapBounds
from recovery_pe_index import load_indexed_pe

FORECAST = HERE.parent/'heldout-carriers-20261119/prediction.json'
RESULT = FORECAST.with_name('heldout.json')
SHA = '658b7dead90211507dc9657b8f63c478248512c752ef08a1626ab4bfd87e6a60'
CUTOFF = '837b45adb6b5f42a3c74ab9be7df5e64d8ba4eff'
OFFICIAL = 'decomp/experiments/official-vcl-142/proof.json'

def sha(data):
    return hashlib.sha256(data).hexdigest()

def git_blob(path):
    return subprocess.check_output(['git','show',CUTOFF+':'+path],cwd=ROOT)

def frozen_files(home, forecast, frozen):
    # Artifact-only replay of a previous compilation. Do not reissue a compiler receipt.
    raw = (home/'producer.json').read_bytes()
    require(sha(raw)==forecast['producer'],'Archived producer receipt differs')
    receipt = json.loads(raw)
    for name,digest in {**receipt['artifacts'], **frozen['sources']}.items():
        require(sha((home/name).read_bytes())==digest,'Archived input differs: '+name)
    for name,digest in frozen['sources'].items():
        require(sha((ROOT/'decomp/recovered'/name).read_bytes())==digest,'Source differs: '+name)
    for path,key in [('decomp/game/cossacks.exe','binary_sha256'),('decomp/reference/native_ranges.json','index_sha256')]:
        require(sha((ROOT/path).read_bytes())==frozen['pins'][key],path)
    return home/'pascal-vcl-142/build/VCLProbe142'

def dependencies(con, native, eligible, cohort):
    rows=con.execute("""select distinct owner from operand where target=? and kind in
                        ('call','jump','memory','address_expression','image_immediate_candidate','indirect_call','indirect_jump')""",(native,))
    return {va for (va,) in rows if va in eligible and va not in cohort}

def replay(database,home,output):
    started=time.monotonic()
    raw=FORECAST.read_bytes()
    require(sha(raw)==SHA,'Changed preselected historical queue')
    forecast=json.loads(raw)
    require(forecast['selection']['head']==CUTOFF,'Changed historical cutoff')
    frozen=json.loads(git_blob(OFFICIAL))
    image=frozen['pins']['binary_sha256']
    stem=frozen_files(home,forecast,frozen)
    con=sqlite3.connect(database.resolve().as_uri()+'?mode=ro',uri=True)
    pins=dict(con.execute('select key,value from provenance'))
    require(pins['decomp\\game\\cossacks.exe']==image,'Graph image differs')
    built=load_indexed_pe(stem.with_suffix('.dll').read_bytes())
    native=load_indexed_pe((ROOT/'decomp/game/cossacks.exe').read_bytes())
    text=stem.with_suffix('.map').read_text(encoding='cp1252')
    entries=v.s.base.b.b.b.map_entries(text,built)
    mapped,idr=symbols(entries)
    bounds=MapBounds(text,built,entries)
    specs=v.source_entries()
    index=read(ROOT/'decomp/reference/native_ranges.json')
    config=read(ROOT/'decomp/recovered/project.json')['pascal']
    donors=InstalledWitnesses(ROOT,CUTOFF,image,config,frozen['sources'])
    donors.load()
    cases={}
    for family in forecast['families']:
        for b in family['bodies']:
            cases.setdefault(b['va'],(b,{int(k):val for k,val in family['base'].items()},
                                        {int(k):val for k,val in family['prepared'].items()}))
    cohort=set(cases)
    wanted=set()
    for b,base,prepared in cases.values():
        for x in b['bindings']:
            ca,va=x['compiled'],x['native']
            if ca not in base and 'unresolved' in x['statuses']:
                wanted.add((ca,va))
    # Graph is used for incoming edges only. The training cutoff supplies all donors;
    # a site must also lie inside its exact historical owner and match the archived patch.
    eligible=set(donors.owners)
    targets={va:dependencies(con,va,eligible,cohort) for _,va in wanted}
    all_edges={va:{(a,s) for a,s in con.execute('select owner,site from operand where target=?',(va,))
                       if a in targets[va]} for va in targets}
    def graph_find(provider,pairs_to_find,edges_by_target):
        def supported_donors(pair):
            return {addr for addr,site in edges_by_target[pair[1]] if
                    any(a<=site<b for a,b in provider.owners[addr]['ranges'])}
        buckets=defaultdict(set)
        for pair in sorted(pairs_to_find):
            allowed=supported_donors(pair)
            if allowed:
                buckets[frozenset(allowed)].add(pair)
        answers={}
        for allowed,pairs in buckets.items():
            for ca,va,ref in provider.find((built,native),mapped,pairs,exclude=set(provider.owners)-allowed):
                path,locator=ref.split(':',1)[1].split('#')
                row,j=map(int,re.fullmatch(r'/functions/(\d+)/link_proof/patches/(\d+)',locator).groups())
                layer=provider.blobs[path][1]['functions'][row]
                patch=layer['link_proof']['patches'][j]
                owner=layer['va']
                # Graph operand and proved operand must refer to the very same instruction.
                offset=patch['offset']
                insns=v.decode(v.image_bytes(native,owner,layer['size']),owner)
                site=next(i.address for i in insns if i.address<=owner+offset<i.address+i.size)
                if (owner,site) in edges_by_target[va]:
                    answers[ca,va]=dict(donor=owner,site=site,proof=ref)
        return answers
    answers=graph_find(donors,wanted,all_edges)
    # Compare the existing exhaustive accepted-donor search with graph narrowing.
    exhaustive={(a,b) for a,b,_ in donors.find((built,native),mapped,wanted,exclude=cohort)}
    def trial(b,pairs):
        name=b['symbol']
        impl=[s for s in specs.get(name.lower(),[]) if not re.search(r'\bforward\s*;',s,re.I)]
        try:
            require(len(impl)==1 and not re.search(r'\b(?:asm|assembler)\b',impl[0],re.I),'Unresolved Pascal implementation')
            proof=strict(b,(built,native),index,bounds.for_unit(name.partition('.')[0]),mapped,idr,pairs,[])
        except (ValueError,KeyError,AssertionError) as err:
            return dict(error=str(err) or repr(err))
        return dict(proof_sha256=sha(json.dumps(proof,sort_keys=True,separators=(',',':')).encode()))
    report=[]
    used=set()
    for b,base,prepared in cases.values():
        extra={x['compiled']:x['native'] for x in b['bindings'] if
               (x['compiled'],x['native']) in answers and x['compiled'] not in base}
        original=trial(b,base)
        extended=trial(b,base|extra) if extra else original
        prepared_base=base|prepared
        require(all(k not in prepared_base or prepared_base[k]==val for k,val in extra.items()),'Conflicting evidence')
        old=trial(b,prepared_base)
        new=trial(b,prepared_base|extra) if extra.keys()-prepared_base.keys() else old
        negatives=[]
        if 'error' in original and 'proof_sha256' in extended:
            for ca,va in extra.items():
                bad=trial(b,base|extra|{ca:va+4})
                require('error' in bad,'Mutated binding passed strict replay')
                negatives.append(dict(compiled=ca,native=va,error=bad['error']))
        used.update(extra.items())
        report.append(dict(symbol=b['symbol'],va=b['va'],size=b['size'],baseline=original,
                           graph=extended,prepared=old,prepared_graph=new,extra=extra,negative=negatives))
    # Only now read the saved benchmark outcomes, never as forecast or donor evidence.
    expected={r['va']:r for r in read(RESULT)['records']}
    for r in report:
        for arm,key in [('baseline','base'),('prepared','prepared')]:
            observed=r[arm]
            old=expected[r['va']][key]
            require(observed.get('error')==old.get('error') and
                    observed.get('proof_sha256')==old.get('proof_sha256'),'Historical replay differs: '+r['symbol'])
    def wins(a,b):
        passed=[r for r in report if 'error' in r[a] and 'proof_sha256' in r[b]]
        return dict(bodies=len(passed),bytes=sum(r['size'] for r in passed))
    summary=dict(cases=len(report),baseline_refusals=sum('error' in r['baseline'] for r in report),
                 unresolved_pairs=len(wanted),pairs_with_independent_graph_neighbours=sum(bool(targets[va]) for _,va in wanted),
                 replayed_pairs=len(answers),used_pairs=len(used),exhaustive_pairs=len(exhaustive),
                 graph_only_pairs=len(answers.keys()-exhaustive),exhaustive_only_pairs=len(exhaustive-answers.keys()),
                 graph_vs_base=wins('baseline','graph'),graph_vs_prepared=wins('prepared','prepared_graph'),
                 historical_verdicts_matched=2*len(report),seconds=round(time.monotonic()-started,2))
    # Independent known-answer control, kept out of the blind cohort and its counters.
    control_rev='a8a21f9dbdf372990ee32becbccc1fd1680a701b'
    control=InstalledWitnesses(ROOT,control_rev,image,config,frozen['sources'])
    control.load()
    known={(0x4c5608,0x8fbe74),(0x4c5618,0x8fbe88)}
    def control_edges(pairs):
        return {na:{(owner,site) for owner,site in con.execute(
            'select owner,site from operand where target=?',(na,)) if owner in control.owners}
                for _,na in pairs}
    ok=graph_find(control,known,control_edges(known))
    require(set(ok)==known and {x['donor'] for x in ok.values()}=={0x47a0fc},'Positive graph control differs')
    wrong={(ca,na+4) for ca,na in known}
    require(not graph_find(control,wrong,control_edges(wrong)),'Substituted control passed')
    summary['known_answer_control']=dict(revision=control_rev,positive_pairs=len(ok),negative_pairs=len(wrong),
                                        witnesses=list(ok.values()))
    summary['historical_prepared_passes']=sum('proof_sha256' in r['prepared'] for r in report)
    summary['vslot_targets_in_wanted']=sum(bool(con.execute('select 1 from vslot where target=? limit 1',(na,)).fetchone()) for _,na in wanted)
    frontier=[dict(compiled=ca,native=na,caller_candidates=sorted(targets[na])) for ca,na in sorted(wanted)]
    output.write_text(json.dumps(dict(summary=summary,revision=CUTOFF,forecast_sha256=SHA,
                          frontier=frontier,accepted_witnesses=[dict(compiled=a,native=b,**ref) for (a,b),ref in sorted(answers.items())],
                          cases=report),indent=2)+'\n',encoding='utf-8')
    print(summary,flush=True)

if __name__=='__main__':
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--graph',type=Path,required=True)
    ap.add_argument('--carrier',type=Path,required=True)
    ap.add_argument('--out',type=Path,required=True)
    args=ap.parse_args()
    replay(args.graph,args.carrier,args.out)
