"""Fresh Delphi ABI, source ownership, full exception CFG and exact replay."""
import argparse
from bisect import bisect_right
from collections import defaultdict
from hashlib import sha256
import importlib.util
import json
from pathlib import Path
import tempfile

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
EXP=HERE.parent


def read(path):
    return json.loads(path.read_bytes())


def verify(work, install):
    spec=importlib.util.spec_from_file_location('_except_shared',EXP/'delphi-file-dialog-20261120/verify.py')
    shared=importlib.util.module_from_spec(spec)
    spec.loader.exec_module(shared)
    helper=shared.load(shared.RTL,'_prove_delphi_multiframe')
    v=helper.v
    require=helper.require
    batch=v.load('_except_pascal_signatures',EXP/'rtl-probe123-batch-20261120/verify.py')
    cores=EXP/'delphi-indy-service-lookups-20261121'
    witnesses=v.load('_winsock_existing_address_witnesses',cores/'witnesses.py')
    winsock_scope=EXP/'delphi-winsock-lifecycle-batch-20261121/winsock_scope.py'
    constructor_scope=EXP/'delphi-window-component-constructors-batch-20261121/constructor_abi.py'
    winsock=v.load('_winsock_lifecycle_scopes',winsock_scope)
    indy=v.load('_indy_scoped_instance_and_unit_lifecycle',HERE/'typed_lifecycle.py')
    ctor=v.load('_indy_stack_constructor_abi',constructor_scope)
    lifecycle_source=v.load('_winsock_pascal_lifecycle_lines',EXP/'delphi-unit-lifecycle-20261121/verify.py')
    from d7_unit_lifecycle import PROFILE as LIFECYCLE, select_table
    finally_source=EXP/'delphi-vcl-drawing-and-window-finally-20261121/finally_extents.py'
    ordinary_finally=v.load('_stock_body_forward_finally',finally_source)
    from address_link import address_fields, prove_body, replay_link
    from graph_link import bounded_body
    import d7_except_link_v2 as frames
    import d7_switch_link as switches

    def bound(image, at, upper, profile, rt):
        if profile=='frame_stack':
            return frames.bounded(image,at,upper,rt)
        if profile=='guarded_switch':
            return switches.bounded(image,at,upper,(rt['finally'],))
        if profile=='finally':
            code,graph=ordinary_finally.bounded(image,at,upper,rt['finally'])
        else:
            require(profile=='ordinary','Unsupported split graph profile')
            code,fields=bounded_body(image,at,upper,profile='recovery')
            graph=dict(entry=at,end=at+len(code),upper_bound=upper,fields=[vars(field) for field in fields])
        instructions=v.decode(code,at)
        return code,graph,instructions,address_fields(instructions,at,image)

    def profile(r, compiled, binds, crt, nrt):
        a,code,va,raw=r['compiled_va'],r['code'],r['va'],r['raw']
        name=r['profile']
        if name=='frame_stack':
            receipt=frames.prove(code,a,compiled,raw,va,native,binds,compiled_runtimes=crt,native_runtimes=nrt)
            return frames.PROFILE,receipt,frames.replay(code,a,compiled,va,receipt)
        if name=='guarded_switch':
            receipt=switches.prove(code,a,compiled,raw,va,native,binds,compiled_finally=(crt['finally'],),
                                   native_finally=(nrt['finally'],))
            return switches.PROFILE,receipt,switches.replay(code,a,compiled,va,receipt)
        patches=prove_body(code,a,compiled,raw,va,native,binds,finally_handlers=(nrt['finally'],))
        receipt=dict(schema=1,native_va=va,compiled_va=a,size=len(code),compiled_sha256=v.sha(code),
                     native_sha256=v.sha(raw),instruction_sizes=[q.size for q in r['ins']],patches=patches,
                     compiled_finally_handlers=[crt['finally']] if crt['finally'] in binds else [])
        return name,receipt,replay_link(code,a,compiled,va,receipt)

    native,index,manifest,pins=v.s.base.p.inputs()
    case_path=HERE/'cases.json'
    config=read(case_path)
    layers=[manifest['pascal'],*manifest['pascal_layers']]
    ledger_path=ROOT/'recovery/accepted.json'
    ledger=read(ledger_path)['functions']
    proof_path=HERE/'proof.json'
    proof_ref=proof_path.relative_to(ROOT).as_posix()
    pin_path=HERE/'inputs-sha256.json'
    def layer_name(selection, kind):
        root=f"{HERE.name}-{selection['serial']:02}"
        return root if kind in ('ordinary','finally') else root+'-'+kind

    layer_names={layer_name(row,'lifecycle' if c.get('role') else 'ordinary')
                 for row in config['carriers'].values() for c in row['candidates']}
    present=[row for row in layers if row.get('module') in layer_names]
    if install:
        require(not present and not proof_path.exists() and not pin_path.exists(),'Batch already installed')
        require(sha256(ledger_path.read_bytes()).hexdigest()==config['ledger_sha256']
                and sha256((v.D/'recovered/project-manifest.json').read_bytes()).hexdigest()==config['manifest_sha256'],
                'Different local ownership base')
    retained=[row for row in layers if row not in present]
    installed={r['va']:r for layer in retained for r in layer['functions']}
    accepted={r['va']:r for r in ledger if proof_ref not in r['proof_sources']}
    owned=[(a,b) for r in accepted.values() for a,b in r['ranges']]
    owned.extend((r['va'],r['va']+r['size']) for layer in retained for r in layer['functions'])
    indexed=[(r['start'],r['end'],int(va)) for va,p in index['ranges'].items() for r in p['chunks']]
    maps=[ROOT/p for p in config['native_maps']]
    idr=defaultdict(set)
    for path in maps:
        for symbol,va in shared.IDR_LINE.findall(path.read_text(encoding='latin1')):
            idr[symbol.casefold()].add(int(va,16))
    starts=sorted({at for addresses in idr.values() for at in addresses}|{int(va) for va in index['ranges']})
    stock=read(v.D/'reference/library_matches.json')
    native_runtimes=witnesses.NATIVE_RUNTIMES
    additions,rows=[],[]
    runtime_evidence={}
    inputs={
       Path(__file__), winsock_scope, constructor_scope, Path(indy.__file__), Path(lifecycle_source.__file__),
       Path(v.ctor.__file__), EXP/'glscene-lifecycle-20261025/constructor_bounds.py',
       EXP/'delphi-unit-managed-storage-20261121/proof.json',
       cores/'winsock_types.py', EXP/'zlib-104/verify.py',
       EXP/'delphi-exception-data-bindings-20261121/witnesses.py',
       v.D/'toolchain/c3/d7_unit_lifecycle.py', v.D/'toolchain/c3/d7_unit_lifecycle_install.py',
       v.D/'reference/delphi7/Source/Rtl/Sys/System.pas', case_path, finally_source, Path(witnesses.__file__), Path(frames.__file__), Path(switches.__file__),
       v.D/'toolchain/c3/address_link.py', v.D/'toolchain/c3/graph_link.py', Path(shared.__file__),
       Path(batch.__file__), v.D/'reference/library_matches.json', v.D/'reference/delphi_metadata.json', *maps,
       v.D/'toolchain/c3/d7_except_cfg_v2.py', v.D/'toolchain/c3/d7_except_install_v2.py',
       EXP/'save-replay-01/runtime_identity.py', EXP/'official-vcl-142/object_globals.py',
       EXP/'delphi-editor-marks-and-socket-lists-20261121/witnesses.py',
       EXP/'delphi-vcl-drawing-and-window-finally-20261121/witnesses.py',
       Path(helper.source_check.vcl.scene.__file__),
    }
    for slug,selection in config['carriers'].items():
        seed=next(r for r in layers if r.get('module')==selection['seed'])
        settings={k:x for k,x in seed.items() if k not in ('module','functions','claim','skipped')}
        directory=work/selection['folder']
        compiled,text=shared.compile_owned(helper,directory,settings)
        exported=v.s.base.b.b.b.map_entries(text,compiled)
        mapped,_=helper.symbols(exported)
        compiled_runtimes={role:next(iter(mapped[1,name])) for role,name in witnesses.RUNTIME_NAMES.items()
                           if len(mapped[1,name])==1}
        runtime=v.ctor.runtime_pairs(text,compiled,native,v.D)
        creation=tuple(zip(*(runtime[s] for s in ('System.@ClassCreate','System.@AfterConstruction'))))
        candidates=[]
        for row in selection['candidates']:
            va,size,name=row['va'],row['size'],row['label']
            end=va+size
            require([va,end] in config['checked_sync_intervals'] and not any(a<end and va<b for a,b in owned)
                    and not any(a<end and va<b for a,b,key in indexed if key!=va), 'Overlapping installed or indexed scope')
            owned.append((va,end))
            ca,=mapped[1,name]
            label,=set(r['symbol'] for r in exported if r['segment']==1 and r['address']==ca and r['symbol'].casefold()==name)
            unit=label.split('.')[0]
            role=row.get('role')
            if role:
                require(role in ('initialization','finalization'),'Different lifecycle role')
                upper=min(q['address'] for q in exported if q['segment']==1 and q['address']>ca)
            else:
                upper=v.code_symbols(text,compiled,unit,allow_methods=True)[ca]['upper_bound']
            native_upper=starts[bisect_right(starts,va)]
            kind=row['profile']
            if kind=='constructor':
                require(not role,'Constructor cannot own a unit lifecycle role')
                code,cg,cf=ctor.bounded(compiled,ca,upper,size,compiled_runtimes['finally'],*creation[0])
                raw,ng,nf=ctor.bounded(native,va,native_upper,size,native_runtimes['finally'],*creation[1])
                ins=v.decode(code,ca)
                require(cg==ng,'Different Indy constructor ABI or CFG')
            else:
                code,cg,ins,cf=bound(compiled,ca,upper,kind,compiled_runtimes)
                raw,ng,_,nf=bound(native,va,native_upper,kind,native_runtimes)
            require(len(code)==len(raw)==size and len(cf)==len(nf),'Different complete body extent')
            if kind in ('frame_stack','guarded_switch'):
                require(cg==ng,'Different complete Delphi graph')
            p,=(Path(q['path']) for q in settings['sources'] if Path(q['path']).stem.casefold()==unit.casefold()
                and q['path'].casefold().endswith('.pas'))
            refs=helper.source_check.vcl.scene.line_table(text,compiled,unit)
            source=(lifecycle_source.source_scope((directory/p).read_text(encoding='latin1'),refs,ca,size,role)
                    if role else batch.source_owner(batch.source_index(directory/p),refs,name,ca,size))
            candidates.append(dict(row,compiled_va=ca,compiled_fields=[vars(f) for f in cf],native_fields=[vars(f) for f in nf],
                                   label=name,symbol=label,native_fields_raw=nf,compiled_fields_raw=cf,size=size,
                                   code=code,raw=raw,graph=cg,native_graph=ng,ins=ins,source=dict(source,path=p.as_posix())))
        _,_,verified_runtimes,abi,peer,own=witnesses.recover(v,helper,compiled,native,text,index,stock,idr,
                                                    accepted,installed,candidates,selection['allowed_parents'])
        require(verified_runtimes==compiled_runtimes,'Different runtime MAP scope')
        runtime_evidence[slug]=dict(exception_runtimes=abi,construction_runtimes=runtime)
        sources={Path(row['path']).stem.casefold():directory/row['path'] for row in settings['sources']}
        prior,_=winsock.facts(v,helper,compiled,native,mapped,idr,sources)
        table=next(pair for pair,row in prior.items() if row['kind']=='complete_typed_ordinal_table')
        extra,owners,life=indy.recover(v,helper,compiled,native,mapped,idr,sources['idglobal'].parent,table)
        records=defaultdict(list)
        for r in candidates:
            label=r['symbol']
            va,ca,size=r['va'],r['compiled_va'],r['size']
            owner=owners.get(va) or own(va,ca,r['label'])
            require(owner is not None,'Unproved independent native owner '+label)
            binds,proofs={},{}
            for a,b in zip(r['compiled_fields_raw'],r['native_fields_raw']):
                if va<=b.target<va+size:
                    continue
                pair=(a.target,b.target)
                support=extra.get(pair) or prior.get(pair) or peer(a,b)
                if not support and a.relative and b.relative and pair in runtime.values():
                    support=dict(kind='paired_Delphi_class_ABI_runtime',
                                 symbol=next(k for k,x in runtime.items() if x==pair))
                if support:
                    require(binds.setdefault(a.target,b.target)==b.target,'Conflicting address identity')
                    proofs[a.target]=support
            kind,receipt,replayed=profile(r,compiled,binds,compiled_runtimes,native_runtimes)
            require(replayed==r['raw'],'Different entire fixed-slot replay')
            chunks=index['ranges'].get(str(va),{}).get('chunks',[])
            require(all(va<=q['start']<q['end']<=va+size for q in chunks),'Incomplete historical body ownership')
            covered=sum(q['end']-q['start'] for q in chunks)
            unit,name=label.split('.',1)
            group='ordinary'
            map_symbol=label
            if role:=r.get('role'):
                group='lifecycle'
                map_symbol=unit+'.'+unit
                name=role.capitalize()
                li=life[unit.casefold()]['compiled_index']
                cp=life[unit.casefold()]['compiled_pair']
                require(ca==cp[0 if role=='initialization' else 1],'Different compiled lifecycle extent')
                receipt.update(cfg_profile=LIFECYCLE,compiled_initializer=cp[0],compiled_finalizer=cp[1],
                               compiled_unit_index=li,unit_role=role)
                kind=LIFECYCLE
            records[group].append(dict(va=va,size=size,unit=unit,name=name,map_symbol=map_symbol,indexed_bytes=covered,
                                file_offset=native.get_offset_from_rva(va-manifest['image_base']),
                                instructions=len(r['ins']),baseline_sha256=receipt['native_sha256'],link_proof=receipt))
            rows.append(dict(va=va,size=size,compiled_va=ca,symbol=(unit+'.'+name),code=r['code'].hex(),native=r['raw'].hex(),
                             compiled_sha256=receipt['compiled_sha256'],native_sha256=receipt['native_sha256'],
                             source=r['source'],indexed_bytes=covered,outside_index_bytes=size-covered,native_chunks=chunks,
                             profile=kind,patches=receipt['patches'],graph=r['graph'],native_graph=r['native_graph'],
                             ownership=owner,bindings=proofs,status='full_pascal_exact'))
        for kind,functions in records.items():
            additions.append(dict(settings,module=layer_name(selection,kind),
                                  claim='Complete Delphi 7 bodies with full CFG and fixed-slot replay.',functions=functions))
        inputs.update(v.D/'recovered'/r['path'] for r in settings['sources'])
    full=sum(q['size'] for q in rows)
    indexed_size=sum(q['indexed_bytes'] for q in rows)
    source_hashes={r['path']:r['sha256'] for addition in additions for r in addition['sources']}
    report=dict(module=HERE.name,accepted_count=len(rows),functions=rows,full_native_bytes=full,
                indexed_bytes=indexed_size,outside_index_bytes=full-indexed_size,sources=source_hashes,
                pins={key:value for key,value in pins.items() if key!='manifest_sha256'},
                stock_runtime_abi=runtime_evidence,source_edit_completed=False,runtime_tested=False)
    hashes={'decomp/'+key:value for key,value in helper.inventory().items()}
    hashes.update({p.relative_to(ROOT).as_posix():sha256(p.read_bytes()).hexdigest() for p in inputs})
    if install:
        manifest['pascal_layers'].extend(additions)
        encoded_manifest,encoded_proof,encoded_pins=map(v.ENC,(manifest,report,hashes))
        proof_path.write_bytes(encoded_proof)
        pin_path.write_bytes(encoded_pins)
        (v.D/'recovered/project.json').write_bytes(encoded_manifest)
    else:
        require(v.ENC(sorted(present,key=lambda q:q['module']))==v.ENC(sorted(additions,key=lambda q:q['module'])),
                'Different frozen batch manifest')
        require(proof_path.read_bytes()==v.ENC(report),'Different frozen exception report')
        require(read(pin_path)==hashes,'Different frozen exception inputs')
    print(f'{len(rows)} verified Delphi bodies / {full} source bytes / {full-indexed_size} outside the fixed index')


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install',action='store_true')
    args=parser.parse_args()
    with tempfile.TemporaryDirectory(prefix='d7-except-') as work:
        verify(Path(work),args.install)
