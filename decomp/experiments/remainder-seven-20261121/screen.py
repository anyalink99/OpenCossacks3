"""Recheck archived refusals and search from unoccupied native intervals."""
import argparse
from bisect import bisect_left,bisect_right
from collections import Counter,defaultdict
from concurrent.futures import ProcessPoolExecutor
from functools import lru_cache
import json
from pathlib import Path
import re
import sqlite3
import subprocess

import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from verify import base
from recovery_scan_inputs import carrier_inventory,native_inputs
from recovery_scan_profiles import Profiles,frames,early_finally,compiler_tail
from runtime_slots import slot
from d7_unit_lifecycle import select_table,NATIVE_STARTUP_TABLE
from address_link import image_bytes,decode,LinkFailure
import capstone

HERE=Path(__file__).resolve().parent
SCAN_HASH='498490c918c1857077b30ba070201a1952b6af4c3302f185f92944bfc5a23794'
CLASS='TSynEditMarkList'
BASE='c0047432f06a88a695d0b93244dabaf36346902e'
TOKENS=re.compile(r"'(?:''|[^'\n])*'|//[^\n]*|\{.*?\}|\(\*.*?\*\)",re.S)

@lru_cache(maxsize=64)
def sections(path):
    text=path.read_text(encoding='latin1')
    clean=TOKENS.sub(lambda m:'\n'*m[0].count('\n')+' ',text)
    lines=clean.splitlines()
    out={}
    for idx,s in enumerate(lines,1):
        match=re.fullmatch(r'\s*(initialization|finalization)\s*',s,re.I)
        if match:
            out.setdefault(match[1].lower(),[]).append(idx)
    ends=[i for i,s in enumerate(lines,1) if re.fullmatch(r'\s*end\.\s*',s,re.I)]
    return out,ends,lines

def source_section(path,kind,refs):
    blocks,ends,lines=sections(path)
    starts=blocks.get(kind,[])
    if len(starts)!=1 or len(ends)!=1:
        return dict(status='no_unique_explicit_section',map_lines=refs)
    first=starts[0]
    last=min([n for seq in blocks.values() for n in seq if n>first]+ends)
    hits=[n for n in refs if first<n<last and lines[n-1].strip() and
          not re.fullmatch(r'(?i)(begin|end;?)',lines[n-1].strip())]
    status='explicit_section_with_statement_line' if hits and all(first<=n<=last for n in refs) else 'no_exclusive_statement_lines'
    return dict(status=status,section=[first,last],map_lines=refs,statement_lines=hits)

def desc(i):
    return [i.address,i.mnemonic,i.op_str,bytes(i.bytes).hex()]

def walk(image,start,end,handlers):
    try:
        code,_=base.bounded_body(image,start,end,profile='recovery',finally_handlers=handlers)
    except (ValueError,IndexError,KeyError) as e:
        tb=e.__traceback__
        while tb and tb.tb_frame.f_code is not base.bounded_body.__code__:
            tb=tb.tb_next
        loc=tb.tb_frame.f_locals if tb else {}
        i=loc.get('ins')
        reason=str(e)
        site=loc.get('at')
        if reason.startswith('compiled_cfg_gap_'):
            site=int(reason.split()[-1],16)
        near=[]
        if site is not None:
            near=[desc(j) for _,j in sorted(loc.get('visited',{}).items()) if site-16<=j.address<=site+12]
        return dict(reason=reason,entry=start,upper=end,site=site,instruction=desc(i) if i and i.address==site else None,near=near)
    ordered=decode(code,start)
    return dict(entry=start,upper=end,end=start+len(code),last=desc(ordered[-1]),
                last_return=next((desc(i) for i in reversed(ordered) if i.mnemonic.startswith('ret')),None),
                after=image_bytes(image,start+len(code),min(12,end-start-len(code))).hex() if start+len(code)<end else '')

def init(snapshot,graph):
    global native,names,owners,spans,starts,blocked,eligible,links,registered,span_starts,span_max,native_table,unlabelled
    native=base.engine.load_image()
    names,owners,spans,starts=base.names_and_bounds()
    span_starts=[s[0] for s in spans]
    span_max=[]
    for a,b,o in spans:
        span_max.append(max(b,span_max[-1] if span_max else 0))
    from project_manifest import load_git
    proj=load_git(base.ROOT,BASE)
    blocked,_=native_inputs(native,proj,Path(snapshot),selection_ref=BASE)
    ledger=json.loads(subprocess.check_output(['git','show',BASE+':recovery/accepted.json'],cwd=base.ROOT))
    native_table=select_table(native,(),NATIVE_STARTUP_TABLE)[1]
    db=sqlite3.connect(Path(graph).resolve().as_uri()+'?mode=ro&immutable=1',uri=True)
    provenance=dict(db.execute('select * from provenance'))
    for p in ('decomp/game/cossacks.exe','decomp/reference/native_index_v2.json','decomp/reference/delphi_metadata.json'):
        if base.digest((base.ROOT/p).read_bytes())!=provenance[p.replace('/','\\')]:
            raise ValueError('Different graph input: '+p)
    installed=sorted((a,b) for r in ledger['functions'] for a,b in r['ranges'])
    from recovery_scan_inputs import Intervals
    union=Intervals(installed)
    ex=[(native.OPTIONAL_HEADER.ImageBase+s.VirtualAddress,native.OPTIONAL_HEADER.ImageBase+s.VirtualAddress+s.Misc_VirtualSize)
        for s in native.sections if s.Characteristics&0x20000000]
    eligible={}
    for va,end in owners.items():
        j=bisect_right(union.ends,va)
        if not (0<j<len(union.starts) and va<end<=union.starts[j] and not blocked.overlaps(va,end)):
            continue
        if any(a<=va<end<=b for a,b in ex) and not conflicts(va,end):
            eligible[va]=(union.ends[j-1],union.starts[j])
    links={}
    for at,site,target in db.execute("select owner,site,target from operand where kind='call'"):
        if target not in eligible or target in links or target<=site<owners[target] or at==target:
            continue
        raw=image_bytes(native,site,5)
        if raw[0]==0xe8 and site+5+int.from_bytes(raw[1:],'little',signed=True)==target:
            links[target]=dict(kind='direct_call',owner=at,site=site)
    for vmt,off,target in db.execute('select vmt,offset,target from vslot'):
        if target in eligible and target not in links and slot(native,vmt+off)==target:
            links[target]=dict(kind='vmt',vmt=vmt,offset=off)
    db.close()
    registered={r['va'] for r in ledger['functions']}
    labelled={t for name,targets in names.items() if not re.search(r'(?:^|\.)(?:sub_|loc_|unknown)',name) for t in targets}
    unlabelled=defaultdict(set)
    for va in links.keys()-labelled:
        size=owners[va]-va
        if 8<=size<48:
            unlabelled[image_bytes(native,va,size)].add(va)

def conflicts(va,end):
    i=bisect_left(span_starts,end)-1
    hits=[]
    while i>=0 and span_max[i]>va:
        a,b,o=spans[i]
        if b>va and va!=o: hits.append((a,b,o))
        i-=1
    return hits

def run(task):
    item,rows=task
    image,text,entries=base.engine.read_carrier(item)
    tables=base.MapBounds(text,image,entries)
    lines=base.engine.line_tables(text,image)
    known=base.engine.unique_bindings(entries,names)
    h=tuple(a for a,b in known.items() if b==0x404d1c)
    handlers=[h,(0x404d1c,) if h else ()]
    profiles=Profiles(image,native,entries,known)
    out=[]
    bounds={}
    for unit in item['units']:
        try: bounds[unit]=tables.for_unit(unit)
        except LinkFailure: continue
    cached=lru_cache(maxsize=512)(lambda side,at,hi:walk((image,native)[side],at,hi,handlers[side]))
    lifecycle_table=None
    vmt=None
    for row in rows:
        reason=row['reason']
        name,ca,va=row['symbol'],row['compiled'],row['va']
        unit=name.partition('.')[0]
        top=bounds[unit][ca]['upper_bound']
        nt=owners.get(va) or starts[bisect_right(starts,va)]
        data={}
        if reason.startswith(('graph_','compiled_cfg_')) or reason=='Native size or ownership differs':
            left=cached(0,ca,top)
            right=cached(1,va,nt)
            if reason=='Native size or ownership differs':
                end=right['end']
                data=dict(kind='extent',compiled=left,native=right,collisions=conflicts(va,end),
                          size_differs=left['end']-ca!=end-va,next_native_entry=starts[bisect_right(starts,va)],
                          native_trailing_bytes=image_bytes(native,end,min(12,starts[bisect_right(starts,va)]-end)).hex() if end<starts[bisect_right(starts,va)] else '')
            else:
                tried=[]
                options=profiles.options(ca,top)
                if reason=='graph_segment_or_seh_reference':
                    options=tuple(dict.fromkeys((*options,frames,early_finally,compiler_tail)))
                for module in options:
                    a=profiles.bounds(module,0,ca,top)
                    b=profiles.bounds(module,1,va,nt)
                    tried.append(dict(profile=module.PROFILE,compiled_size=len(a[0]) if a else None,
                        native_size=len(b[0]) if b else None,equal_shape=bool(a and b and a[1]==b[1] and len(a[0])==len(b[0]))))
                data=dict(kind='cfg',compiled=left,native=right,profiles=tried,original_profile_refusal=row.get('profile_refusal'))
                if any(p['equal_shape'] for p in tried):
                    path=item['units'][unit]
                    original=name if unit!='c3stockvariants' else 'variants.'+name.split('.',1)[1]
                    unique=names.get(original)=={va} and sum(q['name'].lower()==name.split('.',1)[1] for q in bounds[unit].values())==1
                    def declaration(size):
                        parsed=base.engine.source(base.PROJECT/path,item['source_hashes'][path])
                        return base.engine.declarations.source_owner(parsed,lines[unit],name,ca,size)
                    try:
                        ans=profiles.resolve(ca,top,va,nt,known,lambda *_: None,1,lambda size: va+size==owners.get(va),declaration)
                        data['profile_replay']=dict(status=ans['status'],missing=ans['missing']) if ans else dict(status='extent_or_profile_mismatch')
                    except (ValueError,IndexError,KeyError) as exc:
                        data['profile_replay']=dict(status=str(exc))
                    data['independent_name']=unique
        elif reason.startswith('MAP does not'):
            final=cached(0,ca,top)
            refs=sorted({n for at,n in lines[unit] if ca<=at<final['end']})
            data=dict(kind='source',**source_section(base.PROJECT/item['units'][unit],name.rsplit('.',1)[1],refs))
            if lifecycle_table is None: lifecycle_table=select_table(image,())[1]
            native_unit='variants' if unit=='c3stockvariants' else unit
            native_inits=names.get(native_unit+'.initialization',set())
            comp_inits={e['address'] for e in entries if e['segment']==1 and e['symbol'].lower()==unit+'.'+unit}
            def row_for(table,initials):
                return [list(pair) for pair in table if pair[0] in initials]
            ls=row_for(lifecycle_table,comp_inits)
            rs=row_for(native_table,native_inits)
            data.update(compiled_unit_slots=ls,native_unit_slots=rs,compiled_finalizer_match=len(ls)==1 and ls[0][1]==ca,
                        native_finalizer_match=len(rs)==1 and rs[0][1]==va)
        elif name.endswith('tsyneditmarklist.destroy'):
            if vmt is None:
                def witness(pe):
                    vmts=base.v.s.base.meta.vmts(pe,CLASS)
                    if len(vmts)!=1: return dict(vmts=vmts)
                    addr=vmts[0]
                    return dict(vmt=addr,chain=base.paired.class_chain(base.v,pe,addr),target=slot(pe,addr-4))
                left,right=witness(image),witness(native)
                vmt=dict(compiled=left,native=right,slot=-4)
            left,right=vmt['compiled'],vmt['native']
            data=dict(kind='vmt',**vmt,
                chain_equal='chain' in left and left['chain']==right.get('chain'),
                compiled_matches=left.get('target')==ca,native_matches=right.get('target')==va,
                real_target_installed=right.get('target') in registered)
        if data: out.append(dict(va=va,ca=ca,symbol=name,original_reason=reason,**data))
    gap=[]
    anonymous=defaultdict(set)
    prefix_lengths=defaultdict(set)
    for code in unlabelled: prefix_lengths[code[:8]].add(len(code))
    for unit,methods in bounds.items():
        path=item['units'][unit]
        if unit=='c3stockvariants':
            if (base.PROJECT/path).read_bytes()!=base.STOCK.read_bytes().replace(b'unit Variants;',b'unit C3StockVariants;',1): continue
            native_unit='variants'
        else: native_unit=unit
        counts=Counter(m['name'].lower() for m in methods.values())
        for ca,m in methods.items():
            method=m['name'].lower()
            symbol=native_unit+'.'+method
            top=m['upper_bound']
            if top-ca>=8:
                prefix=image_bytes(image,ca,8)
                for n in prefix_lengths.get(prefix,()):
                    if n<=top-ca:
                        raw=image_bytes(image,ca,n)
                        if raw in unlabelled:
                            try: candidate,_=base.bounded_body(image,ca,top,profile='recovery',finally_handlers=h)
                            except (ValueError,KeyError,IndexError): continue
                            if candidate==raw:
                                for hit in unlabelled[raw]: anonymous[hit].add(symbol)
            targets=names.get(symbol,set())
            for va in sorted(t for t in targets if t in links):
                size=owners[va]-va
                result=dict(va=va,compiled=ca,symbol=symbol,size=size,gap=eligible[va],reference=links[va])
                if len(targets)!=1 or counts[method]!=1:
                    result['status']='ambiguous_name'
                elif size>=48:
                    result['status']='named_above_cutoff'
                else:
                    try:
                        code,_=base.bounded_body(image,ca,m['upper_bound'],profile='recovery',finally_handlers=h)
                        raw,_=base.bounded_body(native,va,owners[va],profile='recovery',finally_handlers=handlers[1])
                        if len(code)!=size or len(raw)!=size: raise ValueError('extent_mismatch')
                        decl=base.engine.declarations.source_owner(base.engine.source(base.PROJECT/path,item['source_hashes'][path]),lines[unit],unit+'.'+method,ca,size)
                        _,decs=base.engine.source(base.PROJECT/path,item['source_hashes'][path])
                        srcrow,=[r for r in decs[method] if r['first_line']==decl['first_line']]
                        body=re.sub(r'^\s*(?:(?:cdecl|stdcall|register|overload|inline|safecall|pascal)\s*;\s*)+','',srcrow['body'],flags=re.I)
                        if base.engine.declarations.SCAFFOLD.fullmatch(body.strip()): raise ValueError('constant_or_empty_scaffold')
                        patches=base.prove_body(code,ca,image,raw,va,native,known,finally_handlers=handlers[1])
                        proof=dict(schema=1,compiled_va=ca,native_va=va,size=size,compiled_sha256=base.digest(code),native_sha256=base.digest(raw),instruction_sizes=[i.size for i in decode(code,ca)],compiled_finally_handlers=list(h),patches=patches)
                        if base.replay_link(code,ca,image,va,proof)!=raw: raise ValueError('different_replay')
                        result.update(status='strict_replay',declaration=decl['declaration'])
                    except (ValueError,KeyError,IndexError) as exc: result['status']=str(exc)
                gap.append(result)
    return dict(carrier=item['key'],history=out,gaps=gap,anonymous={str(a):sorted(v) for a,v in sorted(anonymous.items())},gap_indexed=len(eligible),gap_referenced=len(links),
                short_referenced=sum(owners[at]-at<48 for at in links))

if __name__=='__main__':
    parser=argparse.ArgumentParser()
    for name in ('scan','graph','snapshot','out'): parser.add_argument('--'+name,required=True,type=Path)
    args=parser.parse_args()
    scan=base.read(args.scan)
    if base.digest(args.scan.read_bytes())!=SCAN_HASH or scan['baseline']!=base.BASELINE: raise ValueError('Different archive')
    project=base.read(base.PROJECT/'project.json')
    items,_=carrier_inventory(project,[Path(c['path']) for c in scan['carriers']],set())
    by_key={c['key']:c for c in items}
    groups=defaultdict(list)
    for r in scan['results']: groups[r['carrier']].append(r)
    tasks=[(by_key[c['carrier']],groups[c['carrier']]) for c in scan['carriers']]
    results=[]
    with ProcessPoolExecutor(max_workers=2,initializer=init,initargs=(args.snapshot,args.graph)) as pool:
        for i,res in enumerate(pool.map(run,tasks),1):
            results.append(res)
            print(f'{i}/{len(tasks)} carriers',flush=True)
    args.out.write_bytes(base.encode(dict(scan_sha256=SCAN_HASH,baseline=base.BASELINE,remote_main=base.read(args.snapshot)['remote_main'],results=results)))
