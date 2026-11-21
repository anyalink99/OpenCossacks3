"""Build an evidence-first work queue from an authenticated EXE, calls, classes and a scan."""
import argparse
from bisect import bisect_left,bisect_right
from collections import Counter,defaultdict
from functools import lru_cache
import json
from pathlib import Path
import sqlite3
import subprocess
import sys
from time import monotonic

import recovery_scan_engine as engine
from recovery_scan import atomic_json
from recovery_scan_catalog import band
from recovery_scan_inputs import (BASELINE,PROJECT,ROOT,Intervals,carrier_inventory,digest,
                                  fingerprint,names_and_bounds,native_inputs,read)
import project_manifest
from recovery_scan_anchors import mask,pair_carrier
from address_link import image_bytes
from recovery_scan_strategies import slot

def verified_graph(path):
    db=sqlite3.connect(path.resolve().as_uri()+'?mode=ro&immutable=1',uri=True)
    pins=dict(db.execute('select key,value from provenance'))
    for rel in ('decomp/game/cossacks.exe','decomp/reference/native_index_v2.json','decomp/reference/delphi_metadata.json'):
        if pins.get(rel.replace('/','\\'))!=digest((ROOT/rel).read_bytes()): raise ValueError('Graph input changed: '+rel)
    return db

def intervals(value):
    return Intervals((a,b) for row in value['functions'] for a,b in row['ranges'])

def neighbors(old,current,owners,blocked):
    prev=intervals(old)
    new=intervals(current)
    added=[(a,b) for row in current['functions'] for a,b in row['ranges'] if prev.intersections(a,b)!=[(a,b)]]
    gaps=set()
    for a,b in added:
        i=bisect_right(new.starts,a)-1
        if i<0: continue
        if i: gaps.add((new.ends[i-1],new.starts[i]))
        if i+1<len(new.starts): gaps.add((new.ends[i],new.starts[i+1]))
    targets=set()
    order=sorted(owners)
    for a,b in gaps:
        for va in order[bisect_left(order,a):bisect_left(order,b)]:
            if owners[va]<=b and not blocked.overlaps(va,owners[va]): targets.add(va)
    return dict(changes=added,gaps=sorted(gaps),targets=sorted(targets))

def field_pairs(db,labels,owners):
    groups=defaultdict(lambda:defaultdict(set))
    for owner,site,base,idx,disp,width,access in db.execute(
        "select owner,site,base,idx,disp,width,access from operand where kind='memory' and disp>=0 and disp<4096"):
        if idx or base not in ('eax','ebx','esi','edi','edx','ecx'): continue
        for name in labels.get(owner,()):
            parts=name.split('.')
            if len(parts)!=3: continue
            key=(parts[0]+'.'+parts[1],disp,width)
            if access&1: groups[key]['read'].add(owner)
            if access&2: groups[key]['write'].add(owner)
    return [dict(cls=k[0],offset=k[1],width=k[2],read=sorted(v['read']),write=sorted(v['write']))
            for k,v in sorted(groups.items()) if v['read'] and v['write'] and len(v['read']|v['write'])>=2]

def make(args):
    started=monotonic()
    scan=read(args.scan)
    if scan['baseline']!=BASELINE: raise ValueError('Different scan baseline')
    native=engine.load_image()
    db=verified_graph(args.graph)
    names,owners,spans,starts=names_and_bounds()
    labels=defaultdict(set)
    for name,targets in names.items():
        for va in targets: labels[va].add(name)
    revision=getattr(args,'replay_selection',None)
    current=(json.loads(subprocess.check_output(['git','show',revision+':recovery/accepted.json'],cwd=ROOT))
             if revision else read(ROOT/'recovery/accepted.json'))
    manifest=project_manifest.load(PROJECT)
    selection=project_manifest.load_git(ROOT,revision) if revision else manifest
    blocked,_=native_inputs(native,selection,args.coordination,revision)
    old=(read(args.previous_ledger) if args.previous_ledger else
         json.loads(subprocess.check_output(['git','show',args.since+':recovery/accepted.json'],cwd=ROOT)))
    if old['binary_sha256']!=BASELINE: raise ValueError('Previous ledger belongs to another EXE')
    neighbor=neighbors(old,current,owners,blocked)
    accepted={r['va'] for r in current['functions']}
    installed={f['va'] for l in (selection['pascal'],*selection['pascal_layers']) for f in l['functions']}
    sections=[(native.OPTIONAL_HEADER.ImageBase+s.VirtualAddress,s.get_data()[:s.Misc_VirtualSize])
              for s in native.sections if s.Characteristics&0x20000000]
    def free(va):
        return va in owners and not blocked.overlaps(va,owners[va])
    calls=defaultdict(list)
    called_by=defaultdict(set)
    for parent,site,va in db.execute("select owner,site,target from operand where kind='call' and target is not null"):
        if parent==va: continue
        raw=image_bytes(native,site,5)
        if raw[0]!=0xe8 or site+5+int.from_bytes(raw[1:],'little',signed=True)!=va: continue
        if free(va): calls[va].append((parent,site))
        if va in accepted and free(parent): called_by[parent].add(va)
    virtual=defaultdict(list)
    for vm,off,va in db.execute('select vmt,offset,target from vslot'):
        if free(va) and slot(native,vm+off)==va: virtual[va].append([vm,off])
    archive_refs=defaultdict(list)
    for path in args.archive:
        doc=read(path)
        for rec in doc.get('bindings',{}).values():
            if not isinstance(rec,dict) or rec.get('kind')!='unique MAP and native IDR': continue
            va=rec['native']
            if not any(names.get(n.casefold())=={va} for n in rec.get('names',[])): continue
            if free(va): archive_refs[va].append([path.name,path.parent.name,rec['names']])
    targets=set(calls)|set(virtual)|set(called_by)|set(archive_refs)|set(neighbor['targets'])
    shared=defaultdict(set)
    for row in scan['results']:
        for _,addr,role in row.get('missing',[]): shared[addr,role].add(row['va'])
    dependencies=[]
    for (addr,role),vas in shared.items():
        cover=Intervals((v,owners[v]) for v in vas if v in owners)
        dependencies.append(dict(address=addr,role=role,consumers=sorted(vas),bytes=sum(b-a for a,b in zip(cover.starts,cover.ends))))
    dependencies.sort(key=lambda r:(-r['bytes'],-len(r['consumers']),r['address']))
    dependency_weight=Counter()
    for row in dependencies: dependency_weight[row['address']]+=row['bytes']
    shapes=defaultdict(list)
    for va in targets:
        if owners[va]-va<=47 and (va in calls or va in virtual):
            shapes[image_bytes(native,va,owners[va]-va)].append(va)
    # Limit the full-image frequency calculation to byte strings which have an actual producer.
    by_start=defaultdict(set)
    for code,vas in shapes.items(): by_start[code[0]].add(len(code))
    signature_owners=defaultdict(set)
    recipes=defaultdict(dict)
    items,_=carrier_inventory(manifest,[Path(c['path']) for c in scan['carriers']],set())
    if {i['key'] for i in items}!={c['carrier'] for c in scan['carriers']}: raise ValueError('Different carrier inventory')
    positive_anchors=defaultdict(set)
    anchored={}
    native_mask=lru_cache(maxsize=1024)(lambda va,size:mask(native,va,size))
    parents=defaultdict(list)
    for va,refs in calls.items():
        if owners[va]-va<8:
            for parent,site in refs: parents[parent].append((site,va))
    classes=dict(db.execute('select vmt,name from class'))
    for item in items:
        short={}
        image,text,entries=engine.read_carrier(item)
        mapped=engine.MapBounds(text,image,entries)
        for unit,path in item['units'].items():
            try: methods=mapped.for_unit(unit)
            except engine.LinkFailure: continue
            votes=set()
            source_sha=item['source_hashes'][path]
            for ca,m in methods.items():
                name=unit+'.'+m['name'].lower()
                ids=names.get(name,())
                if len(ids)==1:
                    va=next(iter(ids))
                    if va in accepted and va in owners:
                        size=owners[va]-va
                        if 4<=size<=m['upper_bound']-ca and size<=512 and image_bytes(image,ca,size)==image_bytes(native,va,size):
                            votes.add(va)
                top=m['upper_bound']
                prefix=image_bytes(image,ca,min(47,top-ca))
                for size in by_start.get(prefix[0],()):
                    if size>len(prefix): continue
                    code=prefix[:size]
                    if code not in shapes: continue
                    # Cheap lookup first; full compiled CFG must end at the same byte.
                    try: body,_=engine.bounded_body(image,ca,top,profile='recovery')
                    except ValueError: continue
                    if body==code:
                        signature_owners[code].add((name,source_sha))
                        if len(code)<8: short[ca]=dict(symbol=name,upper=top,raw=code)
                        for va in shapes[code]:
                            if ids=={va}: positive_anchors[va].add(name)
            recipes[unit][item['key']]=dict(seed=item['seed'],source_sha=source_sha,
                                            byte_matched_neighbors=len(votes),examples=sorted(votes)[:5])
        anchored[item['key']]=pair_carrier(image,native,entries,short,parents,names,owners,classes,virtual,native_mask)
    frequencies={}
    start_bytes=defaultdict(int)
    for va,end in owners.items():
        code=image_bytes(native,va,min(47,end-va))
        for length in by_start.get(code[0],()):
            if length<=len(code) and code[:length] in signature_owners: start_bytes[code[:length]]+=1
    for code,compiled_owners in signature_owners.items():
        def count(data,needle):
            position=data.find(needle); total=0
            while position!=-1:
                total+=1;position=data.find(needle,position+1)
            return total
        frequencies[code.hex()]=dict(section_occurrences=sum(count(data,code) for _,data in sections),
            native_entries=start_bytes[code],referenced_entries=sorted(shapes[code]),source_choices=sorted(compiled_owners))
    ranks={unit:sorted(options.items(),key=lambda pair:(-pair[1]['byte_matched_neighbors'],pair[0]))
           for unit,options in recipes.items()}
    work=[]
    closeness=set(neighbor['targets'])
    abi={a for a, in db.execute('select distinct owner from abi')}
    for va in sorted(targets):
        size=owners[va]-va
        incoming=calls.get(va,[])
        prior=sorted({p for p,_ in incoming if p in accepted})
        score=dependency_weight[va]+len(prior)*3+len(called_by[va])+5*(va in virtual)+8*(va in closeness)+8*bool(archive_refs.get(va))
        work.append(dict(va=va,size=size,band=band(size),score=score,names=sorted(labels[va]),abi_observed=va in abi,
                         identity_archives=archive_refs.get(va,[]),proved_body=va in accepted,installed=va in installed,
                         incoming=sorted(incoming),proved_parents=prior,proved_children=sorted(called_by[va]),vslots=virtual.get(va,[]),
                         local_gap=va in closeness,exact_named_producers=sorted(positive_anchors[va])))
    work.sort(key=lambda r:(-r['score'],r['va']))
    evidence={'va:%08x'%r['va']:fingerprint([r['size'],r['names'],r['proved_parents'],r['proved_children'],r['vslots'],r['identity_archives']]) for r in work}
    for unit,opts in ranks.items(): evidence['unit:'+unit]=fingerprint(opts)
    fields=field_pairs(db,labels,owners)
    db.close()
    states=dict(known_entries=len(owners),named_entries=len(labels),abi_observed=len(abi),
                proved_bodies=len(accepted),installed_pascal_bodies=len(installed))
    result=dict(baseline=BASELINE,states=states,worklist=work,neighbors=neighbor,dependencies=dependencies,
                anchored=anchored,carrier_costs={c['carrier']:c['elapsed_s'] for c in scan['carriers']},queues={k:[r['va'] for r in work if r['band']==k] for k in ('1-7','8-15','16-47','48+')},
                frequencies=frequencies,field_candidates=fields,profiles_by_unit=ranks,evidence_hashes=evidence,
                selection_stats=dict(eligible=len(work),archived=len(archive_refs),from_proved_parent=sum(bool(r['proved_parents']) for r in work),
                seconds=round(monotonic()-started,3)))
    atomic_json(args.out,result)
    print(json.dumps(result['selection_stats']),flush=True)
    return 0

def arguments(parser):
    for key in ('graph','scan','coordination','out'): parser.add_argument('--'+key,required=True,type=Path)
    parser.add_argument('--replay-selection',help='Pin local installed ranges for historical measurement')
    old=parser.add_mutually_exclusive_group(required=True)
    old.add_argument('--since',help='Compare installed ledger against this Git revision')
    old.add_argument('--previous-ledger',type=Path,help='Last successful installed ledger from the same scan directory')
    parser.add_argument('--archive',type=Path,action='append',default=[])

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    arguments(parser)
    make(parser.parse_args())
