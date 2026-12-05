"""Source revision of three TInterfacedObject template stubs into the Delphi System source (versioned System builder).

Versioned copy of delphi-system-editable-runtime-20261121/verify.py (SHA-pinned in revision-cases.json as `base_builder`;
source_owner.py copied unchanged). Coordinator decision Q-REVS-1 (wave 13, 2026-12-04 21:53; extension of the
accepted System builders and of source revision v1): the System bodies of TInterfacedObject.QueryInterface, _AddRef and
_Release (0x4076C8, 0x4076F0, 0x407704) are installed today as template stubs (game-template-bodies-87/94 and the
revision layer game-template-bodies-258). This builder compiles them from the pinned Delphi System source like the
accepted System builders and retires the stub rows (`source_revision` schema 1). Differences from the base builder:

* owner evidence: instead of the independent IDR name alone (IDR calls 0x4076C8 `TContainedObject.QueryInterface`, the
  body that is byte-identical to it), each body must be the jump target of the same IInterface IMT slot (0 QI, 1
  _AddRef, 2 _Release) of TInterfacedObject's interface table in BOTH images: the class is found by its VMT (vmtSelfPtr,
  vmtClassName `TInterfacedObject`), its interface table has exactly one entry, IID = IInterface, the same IOffset in
  both images, and each slot holds an adjustor thunk `add dword ptr [esp+4], -IOffset; jmp rel32` whose target is the
  compiled body (compiled image) and the native VA (native image). The IDR name is recorded when it agrees;
* the three VAs may overlap only the installed rows this revision retires (revision-cases.json `revises`); those rows are
  dropped from their layers at install and the new layer declares them in `source_revision`; every other ownership,
  index and interval check is the base builder's;
* the base builder's ledger/manifest hash pins of its own install base are replaced by those dynamic checks (the
  revision must install on a later base).
Everything else (fresh System compile, MAP source owner, strict body proof, replay, layer settings) is unchanged.

Revision-mode install (coordinator decision Q-INTEG11-2, 2026-12-05; like game-template-bodies verify --freeze):
`verify.py --revise` installs (the former `--install`). The case file is revision-cases.json, not cases.json: the
guarded runner (tools/recovery_batch_targets.producer_targets) reserves the native intervals of a sibling cases.json
for fresh producers and refuses accepted ones (accepted_skip), which every body of a source revision is. The batch
therefore runs as a source revision does: `recovery.py run --claim <resource claim> --maintenance -- python
<ABS>/verify.py --revise`. In place of the reservation, --revise requires that every compiled body is a retired
accepted row and that its ledger entry is exactly the body interval [va, va+size) (no byte outside the accepted
interval, no credit); verify (no flag) re-checks the frozen result as before. No other check changes.
"""
import argparse
from bisect import bisect_right
from collections import defaultdict
from hashlib import sha256
import importlib.util
import json
from pathlib import Path
import tempfile
import shutil

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
EXP=HERE.parent


def read(path):
    return json.loads(path.read_bytes())


IINTERFACE=bytes.fromhex('0000000000000000c000000000000046')
SLOTS={'system.tinterfacedobject.queryinterface':0,'system.tinterfacedobject._addref':1,'system.tinterfacedobject._release':2}


def imt_targets(image, class_name):
    """(IOffset, [slot jump targets]) of the single IInterface entry of the VMT named class_name (Q-REVS-1)."""
    base=image.OPTIONAL_HEADER.ImageBase
    data=image.get_memory_mapped_image()
    u=lambda va: int.from_bytes(data[va-base:va-base+4],'little')
    name=bytes([len(class_name)])+class_name.encode('ascii')
    found=[]
    for section in image.sections:
        if not section.Characteristics & 0x20:
            continue
        lo,hi=base+section.VirtualAddress,base+section.VirtualAddress+section.Misc_VirtualSize
        for vmt in range(lo+0x4C,hi,4):
            if u(vmt-0x4C)==vmt and lo<=u(vmt-0x2C)<hi and data[u(vmt-0x2C)-base:u(vmt-0x2C)-base+len(name)]==name:
                found.append(vmt)
    if len(found)!=1:
        raise RuntimeError('No unique VMT of '+class_name)
    table=u(found[0]-0x48)
    if u(table)!=1 or data[table+4-base:table+20-base]!=IINTERFACE:
        raise RuntimeError('Interface table of '+class_name+' is not one IInterface entry')
    vtable,ioffset=u(table+20),u(table+24)
    targets=[]
    for slot in range(3):
        thunk=u(vtable+4*slot)
        code=data[thunk-base:thunk-base+10]
        if ioffset>=0x80 or code[:5]!=bytes([0x83,0x44,0x24,0x04,(-ioffset)&0xFF]) or code[5]!=0xE9:
            raise RuntimeError('Not an adjustor thunk at %08x' % thunk)
        targets.append((thunk+10+int.from_bytes(code[6:10],'little',signed=True))&0xFFFFFFFF)
    return ioffset,targets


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
    import d7_except_link_v2 as frames
    import d7_except_link_v4 as tails
    import d7_system_compile as system_compiler
    import d7_system_install as system_installer
    source_owner=v.load('_exact_system_file_map_lines',HERE/'source_owner.py')
    from address_link import readonly_literal

    def bound(image, at, upper, profile, rt):
        if profile=='frame_stack':
            return frames.bounded(image,at,upper,rt)
        if profile=='compiler_tail':
            return tails.bounded(image,at,upper,rt)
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
        if name=='compiler_tail':
            receipt=tails.prove(code,a,compiled,raw,va,native,binds,compiled_runtimes=crt,native_runtimes=nrt)
            return tails.PROFILE,receipt,tails.replay(code,a,compiled,va,receipt)
        patches=prove_body(code,a,compiled,raw,va,native,binds,finally_handlers=(nrt['finally'],))
        receipt=dict(schema=1,native_va=va,compiled_va=a,size=len(code),compiled_sha256=v.sha(code),
                     native_sha256=v.sha(raw),instruction_sizes=[q.size for q in r['ins']],patches=patches,
                     compiled_finally_handlers=[crt['finally']] if crt['finally'] in binds else [])
        return name,receipt,replay_link(code,a,compiled,va,receipt)

    native,index,manifest,pins=v.s.base.p.inputs()
    case_path=HERE/'revision-cases.json'
    config=read(case_path)
    revises={(r['module'],r['va']) for r in config['revises']}
    retired_vas={va for _,va in revises}
    base_builder=EXP/'delphi-system-editable-runtime-20261121/verify.py'
    require(sha256(base_builder.read_bytes()).hexdigest()==config['base_builder_sha256'],'Different pinned base System builder')
    layers=[manifest['pascal'],*manifest['pascal_layers']]
    ledger_path=ROOT/'recovery/accepted.json'
    ledger=read(ledger_path)['functions']
    proof_path=HERE/'proof.json'
    proof_ref=proof_path.relative_to(ROOT).as_posix()
    pin_path=HERE/'inputs-sha256.json'
    def layer_name(selection, kind):
        root=f"{HERE.name}-{selection['serial']:02}"
        return root if kind in ('ordinary','finally') else root+'-'+kind

    layer_names={layer_name(row,c['profile']) for row in config['carriers'].values() for c in row['candidates']}
    present=[row for row in layers if row.get('module') in layer_names]
    if install:
        require(not present and not proof_path.exists() and not pin_path.exists(),'Batch already installed')
        found={(layer.get('module'),r['va']) for layer in layers if layer.get('origin')=='recovered_pascal'
               for r in layer['functions'] if (layer.get('module'),r['va']) in revises}
        require(found==revises,'Retired rows are not installed exactly once each')
    else:
        require(not any((layer.get('module'),r['va']) in revises for layer in layers if layer not in present
                        for r in layer['functions']),'Retired rows still installed')
    retained=[row for row in layers if row not in present]
    kept=lambda layer: [r for r in layer['functions'] if (layer.get('module'),r['va']) not in revises]
    installed={r['va']:r for layer in retained for r in kept(layer)}
    accepted={r['va']:r for r in ledger if proof_ref not in r['proof_sources'] and r['va'] not in retired_vas}
    if install:  # revision mode (Q-INTEG11-2): only retired accepted bodies, each exactly its ledger interval
        sizes={c['va']:c['size'] for carrier in config['carriers'].values() for c in carrier['candidates']}
        entries={r['va']:r for r in ledger}
        require(set(sizes)==retired_vas,'Revision mode installs only the retired accepted bodies')
        require(all(va in entries and entries[va]['ranges']==[[va,va+size]] for va,size in sizes.items()),
                'Revision mode: a ledger entry is not exactly its body interval')
    for r in ledger:
        if r['va'] in retired_vas:   # the retired row's ledger entry lies inside the revised body
            size={c['va']:c['size'] for _,carrier in config['carriers'].items() for c in carrier['candidates']}[r['va']]
            require(all(r['va']<=a<b<=r['va']+size for a,b in r['ranges']),'Retired ledger row outside its body')
    owned=[(a,b) for r in accepted.values() for a,b in r['ranges']]
    owned.extend((r['va'],r['va']+r['size']) for layer in retained for r in kept(layer))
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
       Path(__file__), Path(source_owner.__file__), base_builder, Path(system_compiler.__file__), Path(system_installer.__file__),
       v.D/'reference/delphi7/Source/Rtl/makefile',
       v.D/'reference/delphi7/Source/Rtl/Sys/SysInit.pas',
       v.D/'reference/delphi7/Source/Rtl/Sys/getmem.inc',
       v.D/'toolchain/c3/d7_switch_link.py',
       v.D/'recovered/pascal-save-state/C3MachineIO.pas',
       v.D/'reference/delphi7/Source/Rtl/Sys/System.pas', case_path, finally_source, Path(witnesses.__file__), Path(frames.__file__), Path(tails.__file__),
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
        directory=work/selection['folder']
        build=dict(settings)
        for k in ('compiler','library_directory'):
            build[k]=str((v.D/'recovered'/settings[k]).resolve())
        for k in ('compiler_support','libraries'):
            build[k]=[dict(r,path=str((v.D/'recovered'/r['path']).resolve())) for r in settings[k]]
        for item in settings['sources']:
            src=v.D/'recovered'/item['path']
            dest=directory/item['path']
            dest.parent.mkdir(exist_ok=True,parents=True)
            shutil.copyfile(src,dest)
            if dest.suffix.lower() in ('.inc','.pas'):
                reference=v.D/'reference/delphi7/Source/Rtl/Sys'/dest.name
                require(dest.read_bytes()==reference.read_bytes(),'Different pinned Delphi System reference')
        compiled=system_compiler.compile_pascal(directory,build)
        path=directory/settings['source_directory']/'build'/Path(settings['output_image']).with_suffix('.map')
        text=path.read_text()
        exported=v.s.base.b.b.b.map_entries(text,compiled)
        mapped,_=helper.symbols(exported)
        compiled_starts=sorted({r['address'] for r in exported if r['segment']==1})
        names=defaultdict(set)
        for row in exported:
            if row['segment']==1:
                names[row['address']].add(row['symbol'].casefold())
        imported=helper.import_thunks(compiled),helper.import_thunks(native)
        c_ioffset,c_slots=imt_targets(compiled,'TInterfacedObject')
        n_ioffset,n_slots=imt_targets(native,'TInterfacedObject')
        require(c_ioffset==n_ioffset,'Different IInterface IOffset of TInterfacedObject')
        compiled_runtimes={role:next(iter(mapped[1,name])) for role,name in witnesses.RUNTIME_NAMES.items()
                           if len(mapped[1,name])==1}
        candidates=[]
        for row in selection['candidates']:
            va,size,name=row['va'],row['size'],row['label']
            end=va+size
            require([va,end] in config['checked_sync_intervals'] and not any(a<end and va<b for a,b in owned)
                    and not any(a<end and va<b for a,b,key in indexed if key!=va), 'Overlapping installed or indexed scope')
            owned.append((va,end))
            file=row['source_file']
            p,=(Path(q['path']) for q in settings['sources'] if Path(q['path']).name.casefold()==file)
            (ca,)=mapped[1,name]
            slot=SLOTS[name]
            require(c_slots[slot]==ca and n_slots[slot]==va,'Body is not the IInterface IMT slot target in both images')
            evidence=dict(kind='TInterfacedObject_IInterface_IMT_slot',slot=slot,ioffset=n_ioffset,
                          idr_name_agrees=idr[name]=={va})
            label,=set(r['symbol'] for r in exported if r['segment']==1 and r['address']==ca and r['symbol'].casefold()==name)
            upper=compiled_starts[bisect_right(compiled_starts, ca)]
            source=source_owner.owner(batch,directory/p,text,compiled,name,ca,upper-ca)
            require((source['declaration'],source['parent'])==(row['declaration'],row['parent']),
                    'Different full Pascal System declaration or lexical owner: %r' % ((source['declaration'],source['parent']),))
            native_upper=starts[bisect_right(starts,va)]
            kind=row['profile']
            code,cg,ins,cf=bound(compiled,ca,upper,kind,compiled_runtimes)
            raw,ng,_,nf=bound(native,va,native_upper,kind,native_runtimes)
            require(len(code)==len(raw)==size and len(cf)==len(nf),'Different complete body extent')
            if kind in ('frame_stack','compiler_tail'):
                require(cg==ng,'Different complete Delphi graph')
            candidates.append(dict(row,evidence=evidence,compiled_va=ca,compiled_fields=[vars(f) for f in cf],native_fields=[vars(f) for f in nf],
                                   label=name,symbol=label,native_fields_raw=nf,compiled_fields_raw=cf,size=size,
                                   code=code,raw=raw,graph=cg,native_graph=ng,ins=ins,source=dict(source,path=p.as_posix())))
        runtime_evidence[slug]=dict(compiler_profile=system_compiler.COMPILER_PROFILE,
                                     compiled_runtime_MAP=compiled_runtimes)
        records=defaultdict(list)
        for r in candidates:
            label=r['symbol']
            va,ca,size=r['va'],r['compiled_va'],r['size']
            owner=dict(kind='exact_Delphi_System_file_and_IMT_slot',
                       source_file=r['source_file'], declaration=r['source']['declaration'], native_symbol=r['label'],
                       evidence=r['evidence'])
            require(owner is not None,'Unproved independent native owner '+label)
            binds,proofs={},{}
            for a,b in zip(r['compiled_fields_raw'],r['native_fields_raw']):
                if va<=b.target<va+size:
                    continue
                names_found=[name for name in sorted(names[a.target])
                             if mapped[1,name]=={a.target} and idr[name]=={b.target}]
                ci,ni=imported[0](a.target),imported[1](b.target)
                if a.kind==b.kind=='relative_branch' and names_found:
                    support=dict(kind='unique_paired_Delphi_routine_names',symbols=names_found)
                elif a.kind==b.kind=='relative_branch' and ci is not None and ci==ni:
                    support=dict(kind='same_Win32_import',library=ci[0].decode('ascii'),
                                 entry=ci[1].decode('ascii'))
                else:
                    continue
                require(binds.setdefault(a.target,b.target)==b.target,'Conflicting System address identity')
                proofs[a.target]=support
            kind,receipt,replayed=profile(r,compiled,binds,compiled_runtimes,native_runtimes)
            receipt['cfg_profile']=system_installer.PROFILE
            reinstalled=system_installer.replay(r['code'],ca,compiled,va,receipt)
            require(replayed==reinstalled==r['raw'],'Different entire source-owned System replay')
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
                                  claim='Complete Delphi 7 bodies with full CFG and fixed-slot replay.',functions=functions,
                                  source_revision=dict(schema=1,retires=[dict(module=m,va=a) for m,a in sorted(revises,key=lambda x:x[1])
                                                                         if a in {f['va'] for f in functions}])))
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
        for layer in manifest['pascal_layers']:
            if layer.get('origin')=='recovered_pascal':
                layer['functions']=kept(layer)
        manifest['pascal_layers'].extend(additions)
        encoded_manifest,encoded_proof,encoded_pins=map(v.ENC,(manifest,report,hashes))
        proof_path.write_bytes(encoded_proof)
        pin_path.write_bytes(encoded_pins)
        (v.D/'recovered/project.json').write_bytes(encoded_manifest)
    else:
        require(v.ENC(sorted(present,key=lambda q:q['module']))==v.ENC(sorted(additions,key=lambda q:q['module'])),
                'Different frozen batch manifest')
        require(proof_path.read_bytes()==v.ENC(report),'Different frozen source-compiled System report')
        require(read(pin_path)==hashes,'Different frozen source-compiled System inputs')
    print(f'{len(rows)} verified Delphi bodies / {full} source bytes / {full-indexed_size} outside the fixed index')


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--revise',action='store_true',help='revision-mode install (Q-INTEG11-2)')
    args=parser.parse_args()
    with tempfile.TemporaryDirectory(prefix='d7-except-') as work:
        verify(Path(work),args.revise)
