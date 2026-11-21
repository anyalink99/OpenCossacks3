"""Verify typed Delphi toolbar, exception, socket and common-control bodies."""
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
    cores=EXP/'delphi-compiler-exception-tails-20261121'
    witnesses=v.load('_stock_body_scoped_addresses',cores/'witnesses.py')
    finally_source=EXP/'delphi-vcl-drawing-and-window-finally-20261121/finally_extents.py'
    ordinary_finally=v.load('_stock_body_forward_finally',finally_source)
    from address_link import address_fields, prove_body, replay_link
    from graph_link import bounded_body
    scoped=v.load('_remaining_delphi_abi_checks',HERE/'abi_witness.py')
    previous_path=EXP/'delphi-bookmarks-and-rtl-20261121/ordinary_tail_witness.py'
    previous=v.load('_retained_common_controls_state',previous_path)
    ctor_path=EXP/'delphi-window-component-constructors-batch-20261121/constructor_abi.py'
    ctor=v.load('_full_class_constructor_D7_ABI',ctor_path)
    list_witness_path=EXP/'delphi-editor-marks-and-socket-lists-20261121/witnesses.py'
    list_witness=v.load('_retained_typed_callers',list_witness_path)
    loader_path=EXP/'vcl-listbox-text-20261119/listbox.py'
    from address_link import image_bytes
    from runtime_slots import call

    def close_side(image, at, upper, name, runtime_map, creation, clr):
        if name=='constructor':
            code,graph,fields=ctor.bounded(image,at,upper,70,runtime_map['finally'],*creation)
            return code,graph,v.decode(code,at),fields
        if name=='socket':
            return scoped.socket_body(require,image,at,upper,runtime_map['finally'],clr)
        if name=='controls':
            return scoped.controls_body(require,image,at,upper)
        require(name=='ordinary','Unexpected exact body profile')
        code,fields=bounded_body(image,at,upper,profile='recovery')
        instructions=v.decode(code,at)
        graph=dict(instruction_sizes=[q.size for q in instructions],extent=len(code),
                   fields=[dict(vars(f),target=f.target-at if at<=f.target<at+len(code) else None) for f in fields])
        return code,graph,instructions,fields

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
        return f"{HERE.name}-{selection['serial']:02}"

    layer_names={layer_name(row,c['profile']) for row in config['carriers'].values() for c in row['candidates']}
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
       Path(__file__), Path(scoped.__file__), previous_path, ctor_path, list_witness_path, loader_path,
       v.D/'toolchain/c3/d7_switch_link.py',
       v.D/'reference/delphi7/Source/Rtl/Win/CommCtrl.pas',
       v.D/'recovered/pascal-save-state/C3MachineIO.pas',
       v.D/'reference/delphi7/Source/Rtl/Sys/System.pas', case_path, finally_source, Path(witnesses.__file__),
       v.D/'toolchain/c3/address_link.py', v.D/'toolchain/c3/graph_link.py', Path(shared.__file__),
       Path(batch.__file__), v.D/'reference/library_matches.json', v.D/'reference/delphi_metadata.json', *maps,
       v.D/'toolchain/c3/d7_except_cfg_v2.py', v.D/'toolchain/c3/d7_except_install_v2.py',
       v.D/'toolchain/c3/d7_except_emitted_tails.py', v.D/'toolchain/c3/d7_except_install_v4.py',
       EXP/'delphi-early-finally-unwind-20261121/witnesses.py',
       EXP/'delphi-exception-data-bindings-20261121/witnesses.py',
       EXP/'save-replay-01/runtime_identity.py', EXP/'official-vcl-142/object_globals.py',
       EXP/'delphi-editor-marks-and-socket-lists-20261121/witnesses.py',
       EXP/'delphi-vcl-drawing-and-window-finally-20261121/witnesses.py',
       Path(helper.source_check.vcl.scene.__file__),
    }
    inputs.update(v.D/'recovered'/q for q in config['source_pins'])
    for slug,selection in config['carriers'].items():
        settings=selection['settings']
        for new, old in selection['source_derivation'].items():
            source=(v.D/'recovered'/old).read_bytes()
            authored=(v.D/'recovered'/new).read_bytes()
            require(authored!=source and Path(new).name==Path(old).name and Path(new).suffix.lower() in ('.dpr','.pas'),
                    'Different editable Delphi source derivation')
        directory=work/selection['folder']
        compiled,text=shared.compile_owned(helper,directory,settings)
        exported=v.s.base.b.b.b.map_entries(text,compiled)
        mapped,_=helper.symbols(exported)
        compiled_runtimes={role:next(iter(mapped[1,name])) for role,name in witnesses.RUNTIME_NAMES.items()
                           if len(mapped[1,name])==1}
        creation=v.ctor.runtime_pairs(text,compiled,native,v.D)
        c_ctor,n_ctor=zip(*(creation[q] for q in ('System.@ClassCreate','System.@AfterConstruction')))
        (clr_c,)=mapped[1,'system.@lstrclr']
        (clr_n,)=idr['system.@lstrclr']
        candidates=[]
        for row in selection['candidates']:
            va,size,name=row['va'],row['size'],row['label']
            end=va+size
            require([va,end] in config['checked_sync_intervals'] and not any(a<end and va<b for a,b in owned)
                    and not any(a<end and va<b for a,b,key in indexed if key!=va), 'Overlapping installed or indexed scope')
            owned.append((va,end))
            unit=name.split('.',1)[0]
            p,=(Path(q['path']) for q in settings['sources'] if Path(q['path']).stem.casefold()==unit
                and q['path'].lower().endswith('.pas'))
            refs=helper.source_check.vcl.scene.line_table(text,compiled,unit)
            signature=batch.source_index(directory/p)
            matches=[]
            for a in sorted(mapped[1,name]):
                try:
                    typed=batch.source_owner(signature,refs,name,a,size)
                except batch.Refused:
                    continue
                if (typed['declaration'],typed['parent'])==(row['declaration'],row['parent']):
                    matches.append((a,typed))
            (ca,source),=matches
            label,=set(r['symbol'] for r in exported if r['segment']==1 and r['address']==ca and r['symbol'].casefold()==name)
            upper=v.code_symbols(text,compiled,unit,allow_methods=True)[ca]['upper_bound']
            native_upper=starts[bisect_right(starts,va)]
            kind=row['profile']
            code,cg,ins,cf=close_side(compiled,ca,upper,kind,compiled_runtimes,c_ctor,clr_c)
            raw,ng,_,nf=close_side(native,va,native_upper,kind,native_runtimes,n_ctor,clr_n)
            require(len(code)==len(raw)==size and len(cf)==len(nf),'Different complete body extent')
            require(cg==ng,'Different complete Delphi ABI graph')
            candidates.append(dict(row,compiled_va=ca,compiled_fields=[vars(f) for f in cf],native_fields=[vars(f) for f in nf],
                                   label=name,symbol=label,native_fields_raw=nf,compiled_fields_raw=cf,size=size,
                                   code=code,raw=raw,graph=cg,native_graph=ng,ins=ins,source=dict(source,path=p.as_posix())))
        _,_,verified_runtimes,abi,peer,own=witnesses.recover(v,helper,compiled,native,text,index,stock,idr,
                                                    accepted,installed,candidates,selection['allowed_parents'])
        require(verified_runtimes==compiled_runtimes,'Different runtime MAP scope')
        runtime_evidence[slug]=abi
        r,=candidates
        dialect=r['profile']
        source=(directory/r['source']['path']).read_text(encoding='latin1')
        ownership={}
        extra={}
        if dialect=='ordinary':
            owner,extra=scoped.toolbar(v,helper,compiled,native,mapped,idr,accepted,installed,r,source,list_witness.paired_fields)
            ownership[r['va']]=owner
        elif dialect=='socket':
            c_load,n_load,proof=list_witness.retained_resource_loader(v,EXP,compiled,native,mapped,idr,index)
            extra[c_load,n_load]=proof
            require('result := WSSocket(Id_PF_INET, ASocketType, AProtocol);' in source
                    and 'raise EIdInvalidSocket.Create(RSCannotAllocateSocket);' in source,
                    'Different typed socket constructor and managed exception source')
        elif dialect=='controls':
            a,b=next(iter(mapped[1,'commctrl.initcomctl'])),0x43A9C8
            kept=installed[b]
            require(accepted[b]['ranges']==[[b,b+55]] and kept['size']==55
                    and v.sha(image_bytes(compiled,a,55))==kept['link_proof']['compiled_sha256']
                    and v.sha(image_bytes(native,b,55))==kept['baseline_sha256']
                    and call(compiled,r['compiled_va']+12)==a and call(native,r['va']+12)==b,
                    'Different already proved CommCtrl procedure-cell producer')
            kinds=dict(compiled_fields_raw=address_fields(v.decode(image_bytes(compiled,a,55),a),a,compiled),
                       native_fields_raw=address_fields(v.decode(image_bytes(native,b,55),b),b,native))
            extra=previous.common_controls(v,helper,compiled,native,mapped,idr,dict(kinds,compiled_va=a,va=b),source)
            extra[a,b]=dict(kind='same_sourced_common_control_state_producer',owner=b,
                            code_sha256=kept['baseline_sha256'])
        else:
            require('constructor Exception.CreateHelp(const Msg: string; AHelpContext: Integer);' in source,
                    'Different help-context constructor source declaration')
        records=defaultdict(list)
        for r in candidates:
            label=r['symbol']
            va,ca,size=r['va'],r['compiled_va'],r['size']
            owner=ownership.get(va) or own(va,ca,r['label'])
            require(owner is not None,'Unproved independent native owner '+label)
            binds,proofs={},{}
            for a,b in zip(r['compiled_fields_raw'],r['native_fields_raw']):
                if va<=b.target<va+size:
                    continue
                pair=(a.target,b.target)
                support=extra.get(pair) or peer(a,b)
                if not support and a.relative and b.relative and pair in creation.values():
                    support=dict(kind='paired_Delphi_constructor_runtime',
                                 symbol=next(k for k,x in creation.items() if x==pair))
                if support:
                    require(binds.setdefault(a.target,b.target)==b.target,'Conflicting address identity')
                    proofs[a.target]=support
            unresolved=[(a.offset,hex(a.target),hex(b.target)) for a,b in zip(r['compiled_fields_raw'],r['native_fields_raw'])
                        if not va<=b.target<va+size and a.target not in binds]
            require(not unresolved,'Unproved address operands: '+str(unresolved))
            kind=r['profile']
            finalizers=(native_runtimes['finally'],) if kind=='socket' else ()
            patches=prove_body(r['code'],ca,compiled,r['raw'],va,native,binds,finally_handlers=finalizers)
            receipt=dict(schema=1,native_va=va,compiled_va=ca,size=len(r['code']),compiled_sha256=v.sha(r['code']),
                         native_sha256=v.sha(r['raw']),instruction_sizes=[q.size for q in r['ins']],patches=patches,
                         compiled_finally_handlers=[compiled_runtimes['finally']] if finalizers else [])
            replayed=replay_link(r['code'],ca,compiled,va,receipt)
            require(replayed==r['raw'],'Different entire fixed-slot replay')
            chunks=index['ranges'].get(str(va),{}).get('chunks',[])
            require(all(va<=q['start']<q['end']<=va+size for q in chunks),'Incomplete historical body ownership')
            covered=sum(q['end']-q['start'] for q in chunks)
            unit,name=label.split('.',1)
            group=r['profile'] if r['profile'] in ('frame_stack','compiler_tail') else 'ordinary'
            records[group].append(dict(va=va,size=size,unit=unit,name=name,map_symbol=label,indexed_bytes=covered,
                                file_offset=native.get_offset_from_rva(va-manifest['image_base']),
                                instructions=len(r['ins']),baseline_sha256=receipt['native_sha256'],link_proof=receipt))
            rows.append(dict(va=va,size=size,compiled_va=ca,symbol=label,code=r['code'].hex(),native=r['raw'].hex(),
                             compiled_sha256=receipt['compiled_sha256'],native_sha256=receipt['native_sha256'],
                             source=r['source'],indexed_bytes=covered,outside_index_bytes=size-covered,native_chunks=chunks,
                             profile=kind,patches=receipt['patches'],graph=r['graph'],native_graph=r['native_graph'],
                             ownership=owner,bindings=proofs,status='full_pascal_exact'))
        for kind,functions in records.items():
            additions.append(dict(settings,module=layer_name(selection,kind),
                                  claim='Complete Delphi 7 bodies with full CFG, typed ABI and fixed-slot replay.',functions=functions))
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
