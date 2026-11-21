"""Re-examine six graph leads with historical named boundaries, RTTI and initializer evidence."""
import argparse
from collections import defaultdict
from functools import lru_cache
import json
from pathlib import Path
import re
import sqlite3

import backtest as archive
from backtest import CUTOFF, FORECAST, HERE, OFFICIAL, ROOT, git_blob, read, require, sha, strict, v
from address_link import relocation_types
from recovery_map_bounds import MapBounds
from recovery_pe_index import load_indexed_pe

DATA_NAMES = ('Controls.NewStyleControls', 'MultiMon.EnumDisplayMonitors')

@lru_cache(maxsize=None)
def historical(path):
    return json.loads(git_blob(path))

def one(values, reason):
    values = set(values)
    require(len(values)==1, reason)
    return values.pop()

def historical_sources(paths):
    for path in paths:
        raw = (ROOT/path).read_bytes().replace(b'\r\n', b'\n')
        require(raw == git_blob(path).replace(b'\r\n', b'\n'), 'Changed historical evidence: '+path)

def donor_details(con, lead, owners, layers):
    details = []
    for addr in lead['caller_candidates']:
        owner = owners[addr]
        token = one((s for s in owner['proof_sources'] if s.startswith('recovered/project.json:set')),
                    'Ambiguous historical donor layer')
        ordinal = int(token.rsplit('set',1)[1])
        layer_ref = layers[ordinal-1]
        path = 'decomp/recovered/'+layer_ref['path']
        require(sha(git_blob(path))==layer_ref['sha256'], 'Historical layer digest differs')
        layer = historical(path)
        fn, = (f for f in layer['functions'] if f['va']==addr)
        sites = [s for s, in con.execute('select distinct site from operand where owner=? and target=? order by site',
                                         (addr,lead['native'])) if any(lo<=s<hi for lo,hi in owner['ranges'])]
        proof = fn.get('link_proof',{})
        patches = [p for p in proof.get('patches',[]) if p['native_target']==lead['native']]
        details.append(dict(va=addr,sites=sites,layer=path,carrier=layer['source_directory'],
                            symbol=fn.get('map_symbol'),previous_compiled_targets=sorted({p['compiled_target'] for p in patches}),
                            evidence_kinds=sorted({p['evidence'] for p in patches})))
    return details

def named_entries(mapped, full_idr, requested):
    # Require the independent IDR offset to agree with the native address, not only its printed suffix.
    by_name = defaultdict(set)
    for off,name,addr in re.findall(r'^\s*0001:([\da-fA-F]+)\s+(\S+)_([\da-fA-F]{8})\s*$',full_idr,re.M):
        if 0x401000 + int(off,16) == int(addr,16):
            by_name[name.casefold()].add(int(addr,16))
    result = {}
    support='decomp/experiments/3ds-support-47/proof.json'
    menu='decomp/experiments/unicode-ui-20261116b/proof.json'
    boundaries=defaultdict(list)
    for symbol,addr in historical(support)['binding_names'].items():
        boundaries[symbol.casefold()].append((addr,symbol,support))
    for row in historical(menu)['native_boundaries']:
        if row.get('kind')=='independent_IDR_named_ABI' and row.get('symbol'):
            boundaries[row['symbol'].casefold()].append((row['native_va'],row['symbol'],menu))
    for key,claims in sorted(boundaries.items()):
        addresses=mapped.get((1,key),set())
        if len(addresses)!=1 or len(by_name[key])!=1:
            continue
        ca,na=next(iter(addresses)),next(iter(by_name[key]))
        if ca not in requested or {addr for addr,_,_ in claims}!={na}:
            continue
        result[ca,na]=dict(name=claims[0][1],kind='unique qualified MAP + offset-checked historical IDR + historical named boundary',
                           historical_boundary=sorted({f for _,_,f in claims}))
    return result

def class_entry(images,header):
    compiled,native=images
    rel=relocation_types(compiled)
    if rel.get(header)!=3 or v.s.ptr(compiled,header)!=header+76 or rel.get(header+32)!=3:
        return {}
    name_at = v.s.ptr(compiled,header+32)
    size = v.image_bytes(compiled,name_at,1)[0]
    encoded = v.image_bytes(compiled,name_at+1,size)
    if not re.fullmatch(rb'[A-Za-z_][A-Za-z_0-9]*',encoded):
        return {}
    name=encoded.decode('ascii')
    c_vmts,n_vmts=(v.s.base.meta.vmts(pe,name) for pe in images)
    if len(c_vmts)!=1 or len(n_vmts)!=1:
        return {}
    cv,nv = v.s.class_identity(compiled,native,name)
    require(cv==header+76,'Class header does not match discovered name')
    sides = []
    for pe,vmt in zip(images,(cv,nv)):
        rel = relocation_types(pe)
        require(rel.get(vmt-76)==rel.get(vmt-44)==3 and v.s.ptr(pe,vmt-76)==vmt,'Class header relocation differs')
        at = v.s.ptr(pe,vmt-44)
        require(v.image_bytes(pe,at,1+size)==bytes([size])+encoded,'Class name differs')
        sides.append(dict(header=vmt-76,vmt=vmt,name_address=at,instance_size=v.s.ptr(pe,vmt-40)))
    return {(cv-76,nv-76):dict(name=name,kind='unique named Delphi class header, VMT self pointer',
                                sides=sides)}

def data_entries(images,entries,index,text,home):
    compiled,native = images
    grouped = defaultdict(set)
    for e in entries:
        grouped[e['symbol']].add(e['address'])
    names = {k:next(iter(z)) for k,z in grouped.items() if len(z)==1}
    controls_bindings,controls_facts,_ = v.extra.pin(compiled,native,names,index,v.s,entries,text)
    mon_bindings,mon_facts = v.multimon_state.pin(compiled,native,names,index,v.s,entries,
                        (home/'pascal-vcl-142/MultiMon.pas').read_text(encoding='latin1'),
                        git_blob('decomp/experiments/official-vcl-142/native-idr-evidence.map').decode('latin1'))
    result = {}
    for name,bindings,facts,left,right in (
        (DATA_NAMES[0],controls_bindings,controls_facts,'compiled_cells','native_cells'),
        (DATA_NAMES[1],mon_bindings,mon_facts,'compiled_import_cells','native_import_cells')):
        record, = (f for f in facts if f.get('symbol')==name)
        ca,na = one(record[left],'Ambiguous compiled reference cell'),one(record[right],'Ambiguous native reference cell')
        require(bindings[ca]==na and names[name]==record['compiled_va'],'Reference cell owner differs')
        for pe,cell,var in zip(images,(ca,na),(record['compiled_va'],record['native_va'])):
            require(relocation_types(pe).get(cell)==3 and v.s.ptr(pe,cell)==var,'Wrong pointer cell')
        result[ca,na]=dict(name=name,kind='unique relocated cell referencing initializer-proven storage',
                           historical_initializer=record,compiled_variable=record['compiled_va'],native_variable=record['native_va'])
    return result

def measure(graph,home,out):
    forecast = read(FORECAST)
    require(sha(FORECAST.read_bytes())==archive.SHA,'Changed queue')
    historical_sources(['decomp/experiments/official-vcl-142/'+x for x in ('extra_anchors.py','multimon_state.py',
                       'native-idr-evidence.map')]+['decomp/recovered/pascal-vcl-121/'+x for x in
                       ('Controls.pas','ComCtrls.pas','Forms.pas')]+['decomp/recovered/pascal-fast-sysutils-106/SysUtils.pas'])
    frozen = historical(OFFICIAL)
    stem = archive.frozen_files(home,forecast,frozen)
    images = (load_indexed_pe(stem.with_suffix('.dll').read_bytes()),
              load_indexed_pe((ROOT/'decomp/game/cossacks.exe').read_bytes()))
    text=stem.with_suffix('.map').read_text(encoding='cp1252')
    entries=v.s.base.b.b.b.map_entries(text,images[0])
    mapped,partial_idr=archive.symbols(entries)
    index=read(ROOT/'decomp/reference/native_ranges.json')
    corpus=git_blob('derived/cossacks_idr.map')
    old_report=read(HERE/'backtest.json')
    requested={r['compiled'] for r in old_report['frontier']}
    evidence=named_entries(mapped,corpus.decode('latin1'),requested)
    for ca in sorted(requested):
        evidence.update(class_entry(images,ca))
    evidence.update(data_entries(images,entries,index,text,home))
    alternatives=defaultdict(set)
    for ca,na in evidence:
        alternatives[ca].add(na)
    require(all(len(values)==1 for values in alternatives.values()),'Evidence providers disagree')
    # The hypotheses never provide the evidence addresses. Compare only after deriving both sides.
    leads=[r for r in old_report['frontier'] if r['caller_candidates']]
    require(len(leads)==6,'The graph cohort changed')
    answers={}
    owners={r['va']:r for r in historical('recovery/accepted.json')['functions']}
    layers=historical('decomp/recovered/project-manifest.json')['pascal_layers']
    graph_db=sqlite3.connect(graph.resolve().as_uri()+'?mode=ro',uri=True)
    require(dict(graph_db.execute('select key,value from provenance'))['decomp\\game\\cossacks.exe']
            ==frozen['pins']['binary_sha256'],'Wrong graph')
    for lead in leads:
        ca,na=lead['compiled'],lead['native']
        record=evidence.get((ca,na))
        if record:
            require((ca+4,na) not in evidence and (ca,na+4) not in evidence,'Mutated pair matched')
            answers[ca]=na
        lead['matched']=record
        lead['old_donors']=donor_details(graph_db,lead,owners,layers)
    graph_db.close()
    bounds=MapBounds(text,images[0],entries)
    sources=v.source_entries()
    def prove(b,pairs):
        name=b['symbol']
        try:
            impl=[s for s in sources.get(name.lower(),[]) if not re.search(r'\bforward\s*;',s,re.I)]
            require(len(impl)==1 and not re.search(r'\b(?:asm|assembler)\b',impl[0],re.I),'Unresolved Pascal implementation')
            proof=strict(b,images,index,bounds.for_unit(name.partition('.')[0]),mapped,partial_idr,pairs,[])
            return dict(proof_sha256=sha(json.dumps(proof,sort_keys=True,separators=(',',':')).encode()))
        except (ValueError,KeyError,AssertionError) as exc:
            return dict(error=str(exc) or repr(exc))
    remaining=[dict(compiled=r['compiled'],native=r['native'],evidence=evidence[r['compiled'],r['native']])
               for r in old_report['frontier'] if not r['caller_candidates'] and (r['compiled'],r['native']) in evidence]
    all_pairs=answers|{r['compiled']:r['native'] for r in remaining}
    cases={}
    for family in forecast['families']:
        for b in family['bodies']:
            cases.setdefault(b['va'],(family,b))
    rows=[]
    for family,b in cases.values():
        base={int(k):val for k,val in family['base'].items()}
        prep=base|{int(k):val for k,val in family['prepared'].items()}
        matches={x['compiled']:x['native'] for x in b['bindings'] if answers.get(x['compiled'])==x['native']}
        require(all(k not in prep or prep[k]==val for k,val in matches.items()),'Historical binding conflict')
        row=dict(symbol=b['symbol'],va=b['va'],size=b['size'],included=list(matches),
                 new_to_base=sorted(matches.keys()-base.keys()),new_to_prepared=sorted(matches.keys()-prep.keys()))
        for arm,pairs in [('base',base),('prepared',prep)]:
            row[arm]=prove(b,pairs)
            row[arm+'_six']=prove(b,pairs|matches) if matches.keys()-pairs.keys() else row[arm]
        broad={x['compiled']:x['native'] for x in b['bindings'] if all_pairs.get(x['compiled'])==x['native']}
        require(all(k not in prep or prep[k]==value for k,value in broad.items()),'Conflicting broader match')
        row['other_matches']=sorted(broad.keys()-matches.keys())
        row['other_new_to_prepared']=sorted(broad.keys()-matches.keys()-prep.keys())
        row['prepared_all']=prove(b,prep|broad) if broad.keys()-matches.keys()-prep.keys() else row['prepared_six']
        rows.append(row)
    saved={r['va']:r for r in read(archive.RESULT)['records']}
    for r in rows:
        for arm in ('base','prepared'):
            expected=saved[r['va']][arm]
            require(all(r[arm].get(k)==expected.get(k) for k in ('error','proof_sha256')),'Baseline replay differs')
    summary=dict(total=len(rows),affected=sum(bool(r['included']) for r in rows),graph_leads=len(leads),confirmed=len(answers))
    for arm in ('base','prepared'):
        summary['new_pairs_'+arm]=len({x for r in rows for x in r['new_to_'+arm]})
        summary[arm+'_success']=sum('proof_sha256' in r[arm] for r in rows)
        wins=[r for r in rows if 'error' in r[arm] and 'proof_sha256' in r[arm+'_six']]
        summary[arm+'_additional_bodies']=len(wins)
        summary[arm+'_additional_bytes']=sum(r['size'] for r in wins)
    summary['other_pairs_tested']=len(old_report['frontier'])-len(leads)
    summary['other_pairs_confirmed']=len(remaining)
    summary['other_new_to_prepared']=len({x for r in rows for x in r['other_new_to_prepared']})
    extra_wins=[r for r in rows if 'error' in r['prepared_six'] and 'proof_sha256' in r['prepared_all']]
    summary['other_additional_bodies']=len(extra_wins)
    summary['other_additional_bytes']=sum(r['size'] for r in extra_wins)
    out.write_text(json.dumps(dict(cutoff=CUTOFF,forecast_sha256=archive.SHA,full_idr_sha256=sha(corpus),summary=summary,
                                  leads=leads,other_matches=remaining,cases=rows),indent=2)+'\n',encoding='utf-8')
    print(summary)

if __name__=='__main__':
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--graph',required=True,type=Path)
    ap.add_argument('--carrier',required=True,type=Path)
    ap.add_argument('--out',required=True,type=Path)
    opts=ap.parse_args()
    measure(opts.graph,opts.carrier,opts.out)
