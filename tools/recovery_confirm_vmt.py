"""Fresh proof of short Delphi Self-field leaves from paired virtual method slots."""
import argparse
from collections import defaultdict
from pathlib import Path
import tempfile

from recovery_compile_group import base
from recovery_scan import atomic_json
from recovery_scan_inputs import BASELINE,ROOT,PROJECT,carrier_inventory,digest,native_inputs,names_and_bounds,read
from recovery_scan_strategies import destructor,slot


def confirm_slot(images, cls, offset, ca, va, meta):
    c,n=images
    left,right=destructor(c,cls),destructor(n,cls)
    if not left or not right or left['chain']!=right['chain'] or right['root']!=meta['vmt']: return None
    if not any(m['offset']==offset and m['address']==va for m in meta['virtual_methods']): return None
    if offset<0 or offset%4 or slot(c,left['root']+offset)!=ca or slot(n,right['root']+offset)!=va: return None
    return dict(compiled=left['root'],native=right['root'],offset=offset,chain=left['chain'])


def verify(args):
    scan=read(args.scan)
    project=base.read(PROJECT/'project.json')
    inv,_=carrier_inventory(project,[Path(r['path']) for r in scan['carriers']],set())
    items={i['key']:i for i in inv}
    layers={l.get('module'):l for l in (project['pascal'],*project['pascal_layers'])}
    native=base.engine.load_image()
    metadata=read(ROOT/'decomp/reference/delphi_metadata.json')
    assert scan['baseline']==metadata['input_sha256']==BASELINE
    names,owners,spans,_=names_and_bounds()
    occupied,_=native_inputs(native,project,args.coordination)
    seen=defaultdict(set)
    pending=defaultdict(list)
    for r in scan['results']:
        if r.get('reason')!='Independent native entry and complete owned interval required' or not 1<=r.get('size',0)<=7: continue
        if r.get('missing') or occupied.overlaps(r['va'],r['va']+r['size']): continue
        for a in r.get('anchor_witnesses',[]):
            if a['via']=='paired_vmt' and r['symbol'].split('.')[1]==a['cls'].casefold():
                seen[r['va']].add(r['symbol'])
                pending[r['carrier']].append((r,a))
    receipts={}
    refusals=[]
    fresh=0
    with tempfile.TemporaryDirectory(prefix='v',dir=ROOT/'.local') as folder:
        for carrier,candidates in sorted(pending.items(),key=lambda kv:-len({r['va'] for r,_ in kv[1]})):
            candidates=[(r,a) for r,a in candidates if r['va'] not in receipts and len(seen[r['va']])==1]
            if not candidates: continue
            item=items[carrier]
            layer=layers[item['seed']]
            home=Path(folder)/str(fresh)
            c,text=base.shared.compile_owned(base.helper,home,layer)
            fresh+=1
            entries=base.map_entries(text,c)
            lines=base.engine.line_tables(text,c)
            bounds=base.MapBounds(text,c,entries)
            for r,a in candidates:
                va=r['va']
                if va in receipts: continue
                unit,cls,method=r['symbol'].split('.')
                tables=[m for m in metadata['classes'] if m['name'].lower()==cls and m['unit'].lower()==unit]
                if len(tables)!=1: continue
                methods=bounds.for_unit(unit)
                cas=[k for k,m in methods.items() if m['name'].lower()==cls+'.'+method]
                if len(cas)!=1: continue
                ca=cas[0]
                if any(v!=va for v in names.get(r['symbol'],())): continue
                evidence=confirm_slot((c,native),cls,a['offset'],ca,va,tables[0])
                if evidence is None: continue
                assert not confirm_slot((c,native),cls,a['offset']+4,ca,va,tables[0])
                code,cg=base.graph(c,ca,methods[ca]['upper_bound'])
                data,ng=base.graph(native,va,owners[va])
                if not (code==data and len(data)==r['size']==owners[va]-va): continue
                if any(a0<va+len(data) and z>va and owner!=va for a0,z,owner in spans): continue
                instructions=base.decode(data,va)
                if len(instructions)!=2 or instructions[1].mnemonic!='ret' or instructions[1].size!=1: continue
                op=instructions[0]
                x=base.engine.capstone.x86
                fields=[o for o in op.operands if o.type==x.X86_OP_MEM]
                if len(fields)!=1 or op.mnemonic not in ('inc','dec','mov'): continue
                field=fields[0]
                if field.mem.base!=x.X86_REG_EAX or field.mem.segment or field.mem.index: continue
                if not 0<=field.mem.disp<=evidence['chain'][0][1]-field.size: continue
                path=item['units'][unit]
                parsed=base.engine.declarations.source_index(home/path)
                decl=base.engine.declarations.source_owner(parsed,lines[unit],r['symbol'],ca,len(code))
                source=(home/path).read_bytes()
                assert digest(source)==item['source_hashes'][path]
                source_lines=source.decode('latin1').splitlines()
                statement=[source_lines[n-1].strip() for n in decl['map_lines'] if source_lines[n-1].strip().lower()!='end;']
                if len(statement)!=1: continue
                import re
                pattern={'mov':r'Result\s*:=\s*(F\w+);','inc':r'Inc\((F\w+)\);','dec':r'Dec\((F\w+)\);'}[op.mnemonic]
                m=re.fullmatch(pattern,statement[0],re.I)
                if not m: continue
                patches=base.prove_body(code,ca,c,data,va,native,{})
                proof=dict(schema=1,compiled_va=ca,native_va=va,size=len(code),compiled_sha256=digest(code),
                    native_sha256=digest(data),instruction_sizes=[i.size for i in instructions],patches=patches,compiled_finally_handlers=[])
                assert base.replay_link(code,ca,c,va,proof)==data
                receipts[va]=dict(va=va,symbol=r['symbol'],native=data.hex(),compiled=code.hex(),source=path,sha256=digest(source),
                    declaration=decl,statement=statement[0],slot=evidence,abi=dict(field=m[1],offset=field.mem.disp,width=field.size,
                    instructions=[[i.mnemonic,i.op_str] for i in instructions]),seed=item['seed'],link_proof=proof,
                    graph=cg,native_graph=ng)
    for va,choices in seen.items():
        if va not in receipts: refusals.append(dict(va=va,symbols=sorted(choices)))
    result=dict(baseline=BASELINE,local_compilations=fresh,proved=list(receipts.values()),refusals=refusals,
                unique_bytes=sum(r['link_proof']['size'] for r in receipts.values()))
    atomic_json(args.out,result)
    print('Fresh VMT proofs:',len(receipts),'bodies,',result['unique_bytes'],'bytes;',fresh,'compilations',flush=True)


if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    for key in ('scan','coordination','out'): p.add_argument('--'+key,type=Path,required=True)
    verify(p.parse_args())
