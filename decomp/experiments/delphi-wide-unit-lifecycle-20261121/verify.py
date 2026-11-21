"""Reprove Delphi unit lifecycle bodies from editable Pascal and paired startup slots."""
import argparse
import importlib.util
import json
import re
import tempfile
from collections import defaultdict
from hashlib import sha256
from pathlib import Path

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
EXP=HERE.parent


def read(path):
    return json.loads(path.read_bytes())


def source_scope(source, mapped_lines, entry, size, role):
    instances=list(re.finditer(r'^'+role+r'\s*$',source,re.I|re.M))
    if len(instances)!=1:
        raise ValueError('Different Pascal lifecycle declaration')
    start=source.count('\n',0,instances[0].start())+1
    tail=source[instances[0].end():]
    rest=re.split(r'^(?:finalization|end\.)\s*$',tail,maxsplit=1,flags=re.I|re.M)[0]
    statement=re.sub(r'\{[^}]*\}|\(\*.*?\*\)|//[^\n]*','',rest,flags=re.S)
    stop=start+rest.count('\n')+1
    hit=sorted({line for address,line in mapped_lines if entry<=address<entry+size and start<=line<=stop})
    if not re.search('[a-zA-Z]',statement) or not hit:
        raise ValueError('Lifecycle body has no active detailed MAP source statement')
    return dict(keyword=role,first_line=start,end_line=stop,map_lines=hit)


def graph(v,image,body,entry,finally_handler):
    import capstone
    from address_link import address_fields, closed_cfg
    instructions=v.decode(body,entry)
    fields=address_fields(instructions,entry,image)
    closed_cfg(instructions,entry,fields,(finally_handler,))
    starts={i.address:i for i in instructions}
    registrations={f.target for f in fields if not f.relative and f.target in starts}
    result=[]
    for ins in instructions:
        at=ins.address-entry
        after=ins.address+ins.size
        branch=ins.group(capstone.CS_GRP_JUMP)
        call=ins.group(capstone.CS_GRP_CALL)
        returned=ins.group(capstone.CS_GRP_RET)
        if branch or call:
            operand,=ins.operands
            if operand.type==capstone.x86_const.X86_OP_IMM:
                target=operand.imm&0xffffffff
                internal=target in starts
                result.append([at,('internal' if internal else 'external')+('_call' if call else '_branch'),
                               target-entry if internal else target])
                if branch and ins.address in registrations and target==finally_handler and after in starts:
                    result.append([at,'finally_dispatch_resume',after-entry])
            elif call:
                result.append([at,'verified_indirect_call_operand',ins.op_str])
        if returned:
            result.append([at,'return',ins.op_str])
        elif ins.mnemonic!='jmp':
            result.append([at,'fallthrough',after-entry])
    return dict(registered_entries=sorted(x-entry for x in registrations),
                instruction_sizes=[i.size for i in instructions],edges=result),fields


def verify(directory,install,preview):
    spec=importlib.util.spec_from_file_location('_paired_unit_probe',EXP/'delphi-file-dialog-20261120/verify.py')
    shared=importlib.util.module_from_spec(spec)
    spec.loader.exec_module(shared)
    h=shared.load(shared.RTL,'_fresh_unit_lifecycle')
    v,require=h.v,h.require
    from address_link import prove_body
    from d7_unit_lifecycle import PROFILE,NATIVE_STARTUP_TABLE,select_table,replay
    from runtime_slots import slot
    peer_source=EXP/'delphi-exception-data-bindings-20261121/witnesses.py'
    type_scopes=v.load('_packed_startup_data_scopes',HERE/'startup_witness.py')
    peer_core=v.load('_packed_startup_retained_bindings',peer_source)
    g_source=EXP/'official-vcl-127/graphics_globals.py'
    graphics=v.load('_packed_startup_graphics_inputs',g_source)
    native,index,manifest,pins=v.s.base.p.inputs()
    config=read(HERE/'cases.json')
    ledger_path=ROOT/'recovery/accepted.json'
    ledger=read(ledger_path)['functions']
    proof_path=HERE/'proof.json'
    proof_ref=proof_path.relative_to(ROOT).as_posix()
    proof_pin=HERE/'inputs-sha256.json'
    modules={f"{HERE.name}-{q['serial']:02}" for q in config['carriers'].values()}
    all_layers=[manifest['pascal'],*manifest['pascal_layers']]
    selected=[p for p in all_layers if p.get('module') in modules]
    if install:
        require(not selected and not proof_path.exists() and not proof_pin.exists(),'Lifecycle scope already installed')
        require(sha256(ledger_path.read_bytes()).hexdigest()==config['ledger_sha256']
                and sha256((v.D/'recovered/project-manifest.json').read_bytes()).hexdigest()==config['manifest_sha256'],
                'Different ownership base')
    accepted={r['va']:r for r in ledger if proof_ref not in r['proof_sources']}
    retained={r['va']:r for p in all_layers if p not in selected for r in p['functions']}
    owned=[(a,b) for r in accepted.values() for a,b in r['ranges']]
    owned.extend((r['va'],r['va']+r['size']) for r in retained.values())
    indexed=[(r['start'],r['end'],int(a)) for a,p in index['ranges'].items() for r in p['chunks']]
    maps=[ROOT/p for p in config['native_maps']]
    idr=defaultdict(set)
    for p in maps:
        for label,va in shared.IDR_LINE.findall(p.read_text(encoding='latin1')):
            idr[label.casefold()].add(int(va,16))
    stock=read(v.D/'reference/library_matches.json')
    ntable,nentries=select_table(native,(),NATIVE_STARTUP_TABLE)
    artifacts={Path(__file__),HERE/'cases.json',HERE/'startup_witness.py',peer_source,g_source,
               Path(shared.__file__),Path(h.source_check.vcl.scene.__file__),*maps,
               v.D/'reference/delphi_metadata.json',v.D/'reference/library_matches.json',
               v.D/'toolchain/c3/d7_unit_lifecycle.py',v.D/'toolchain/c3/d7_unit_lifecycle_install.py'}
    results,additions=[],[]
    for slug,carrier in config['carriers'].items():
        seed=next(r for r in all_layers if r.get('module')==carrier['seed'])
        settings={k:val for k,val in seed.items() if k not in ('module','functions','claim','skipped')}
        work=directory/carrier['folder']
        c,text=shared.compile_owned(h,work,settings)
        entries=v.s.base.b.b.b.map_entries(text,c)
        mapped,_=h.symbols(entries)
        cf,=mapped[1,'system.@handlefinally']
        recipes={}
        for row in carrier['candidates']:
            unit=row['unit'].casefold()
            cinit,=mapped[1,unit+'.'+unit]
            ninit,=idr[unit+'.initialization']
            recipes[unit]=(cinit,ninit)
        ctable,centries=select_table(c,[q[0] for q in recipes.values()])
        counters={}
        regions={}
        for unit,(cini,nini) in recipes.items():
            cnum,cpair=next((k,r) for k,r in enumerate(centries) if r[0]==cini)
            nnum,npair=next((k,r) for k,r in enumerate(nentries) if r[0]==nini)
            cells=[]
            for image,(ini,term) in ((c,cpair),(native,npair)):
                init_operand=19 if unit=='classes' else 2
                raw=v.image_bytes(image,ini+init_operand-2,8)
                tail=v.image_bytes(image,term,24)
                require(raw[:2]==bytes.fromhex('832d') and raw[6]==1 and tail[:4]==bytes.fromhex('558bec33')
                        and tail[17:19]==bytes.fromhex('ff05') and slot(image,ini+init_operand)==slot(image,term+19),
                        'Different paired compiler unit-state transition')
                cells.append(slot(image,ini+init_operand))
            counters[tuple(cells)]=dict(kind='paired_delphi_unit_counter',unit=unit,compiled_index=cnum,
                                       native_index=nnum,initialization_operand=init_operand,finalization_operand=19,width=4)
            regions[unit]=(cnum,nnum,cpair,npair)
        provisional=[]
        for row in carrier['candidates']:
            unit=row['unit']
            role=row['role']
            size=row['size']
            cnum,nnum,cpair,npair=regions[unit.casefold()]
            col=0 if role=='initialization' else 1
            ca,va=cpair[col],npair[col]
            end=va+size
            require([va,end] in config['checked_sync_intervals'] and (ca,va)==(row['ca'],row['va'])
                    and not any(a<end and va<b for a,b in owned)
                    and not any(a<end and va<b for a,b,k in indexed if k!=va),'Different startup slot ownership')
            owned.append((va,end))
            path=row['source']
            artifacts.add(v.D/'recovered'/path)
            left,right=v.image_bytes(c,ca,size),v.image_bytes(native,va,size)
            source=source_scope((work/path).read_text(encoding='latin1'),
                                h.source_check.vcl.scene.line_table(text,c,unit),ca,size,role)
            cg,cflds=graph(v,c,left,ca,cf)
            ng,nflds=graph(v,native,right,va,0x404d1c)
            require(cg['instruction_sizes']==ng['instruction_sizes'],'Different lifecycle instruction layout')
            provisional.append(dict(row,ca=ca,compiled_va=ca,label=unit.casefold()+'.'+role,
                          compiled_fields=[vars(x) for x in cflds],native_fields=[vars(x) for x in nflds],
                          left=left,right=right,compiled_graph=cg,native_graph=ng,source_scope=source,
                          cfields=cflds,nfields=nflds,compiled_unit_index=cnum,native_unit_index=nnum,
                          compiled_pair=cpair,native_pair=npair))
        _,_,runtime_evidence,abi,peer,_=peer_core.recover(v,h,c,native,text,index,stock,idr,
                                          accepted,retained,provisional,carrier['allowed_parents'])
        extra=type_scopes.facts(v,h,c,native,mapped,carrier,provisional,idr,accepted,retained)
        if slug=='pascal-vcl-window-graphics':
            names={q['symbol']:q['address'] for q in entries if mapped[q['segment'],q['symbol'].casefold()]=={q['address']}}
            g_pascal=(v.D/'recovered/pascal-vcl-142/Graphics.pas').read_text(encoding='latin1')
            g_idr=(EXP/'official-vcl-127/native-idr-evidence.map').read_text(encoding='latin1')
            proposed,bases=graphics.pin(c,native,names,index,v.s,text,g_pascal,g_idr)
            for a,b in proposed.items():
                detail=next((q for q in bases if a==q['compiled_va'] or a in q['compiled_cells']),None)
                if detail:extra[a,b]=detail
        records=[]
        for r in provisional:
            va,ca,size=r['va'],r['ca'],r['size']
            bindings={}
            evidence={}
            for a,b in zip(r['cfields'],r['nfields']):
                if va<=b.target<va+size:continue
                witness=counters.get((a.target,b.target)) or extra.get((a.target,b.target)) or peer(a,b)
                if witness:
                    require(bindings.setdefault(a.target,b.target)==b.target,'Conflicting startup operand identity')
                    evidence[a.target]=witness
            if preview:
                omitted=[(a.offset,a.kind,hex(a.target),hex(b.target)) for a,b in zip(r['cfields'],r['nfields'])
                         if a.target not in bindings and not va<=b.target<va+size]
                print('CHECK',r['label'],size,'OPEN',omitted,flush=True)
            patches=prove_body(r['left'],ca,c,r['right'],va,native,bindings,finally_handlers=(0x404d1c,))
            receipt=dict(cfg_profile=PROFILE,unit_role=r['role'],compiled_unit_index=r['compiled_unit_index'],
                         compiled_initializer=r['compiled_pair'][0],compiled_finalizer=r['compiled_pair'][1],
                         compiled_va=ca,native_va=va,size=size,compiled_sha256=v.sha(r['left']),native_sha256=v.sha(r['right']),
                         instruction_sizes=r['compiled_graph']['instruction_sizes'],compiled_finally_handlers=[cf],patches=patches)
            require(replay(r['left'],ca,c,va,receipt)==r['right'],'Different complete lifecycle replay')
            chunks=index['ranges'].get(str(va),{}).get('chunks',[])
            count=sum(q['end']-q['start'] for q in chunks)
            require(all(va<=q['start']<q['end']<=va+size for q in chunks),'Different historical lifecycle ranges')
            unit,role=r['unit'],r['role']
            symbol=unit+'.'+unit
            records.append(dict(va=va,size=size,unit=unit,name=role.capitalize(),map_symbol=symbol,
                                indexed_bytes=count,file_offset=native.get_offset_from_rva(va-manifest['image_base']),
                                instructions=len(receipt['instruction_sizes']),baseline_sha256=receipt['native_sha256'],
                                link_proof=receipt))
            results.append(dict(va=va,size=size,compiled_va=ca,symbol=unit+'.'+role.capitalize(),
                         code=r['left'].hex(),native=r['right'].hex(),indexed_bytes=count,outside_index_bytes=size-count,
                         compiled_sha256=receipt['compiled_sha256'],native_sha256=receipt['native_sha256'],native_chunks=chunks,
                         source=dict(r['source_scope'],path=r['source']),graph=r['compiled_graph'],native_graph=r['native_graph'],
                         patches=patches,bindings=evidence,compiled_startup=ctable,native_startup=ntable,
                         native_unit_index=r['native_unit_index'],native_lifecycle=list(r['native_pair']),
                         compiled_unit_index=r['compiled_unit_index'],compiled_lifecycle=list(r['compiled_pair']),
                         status='full_pascal_exact'))
        settings.update(module=f"{HERE.name}-{carrier['serial']:02}",
                        claim='Executable source statements in paired Delphi initialization and finalization slots.',
                        functions=records)
        additions.append(settings)
    full=sum(q['size'] for q in results)
    indexed_size=sum(q['indexed_bytes'] for q in results)
    report=dict(module=HERE.name,accepted_count=len(results),functions=results,full_native_bytes=full,
                indexed_bytes=indexed_size,outside_index_bytes=full-indexed_size,source_edit_completed=False,
                runtime_tested=False,pins={k:v for k,v in pins.items() if k!='manifest_sha256'})
    hashes={'decomp/'+k:value for k,value in h.inventory().items()}
    hashes.update({p.relative_to(ROOT).as_posix():sha256(p.read_bytes()).hexdigest() for p in artifacts})
    if install:
        manifest['pascal_layers'].extend(additions)
        (v.D/'recovered/project.json').write_bytes(v.ENC(manifest))
        proof_path.write_bytes(v.ENC(report))
        proof_pin.write_bytes(v.ENC(hashes))
    else:
        if preview:
            return
        require(selected==additions,'Different lifecycle manifest')
        require(proof_path.read_bytes()==v.ENC(report),'Different lifecycle proof report')
        require(read(proof_pin)==hashes,'Different lifecycle pinned inputs')
    print(f'{len(results)} verified Delphi bodies / {full} source bytes / {full-indexed_size} outside the fixed index')


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install',action='store_true')
    parser.add_argument('--preview',action='store_true')
    args=parser.parse_args()
    with tempfile.TemporaryDirectory(prefix='d7-unit-') as folder:
        verify(Path(folder),args.install,args.preview)
