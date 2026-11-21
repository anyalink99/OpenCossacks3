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


def verify(work, install, producer):
    spec=importlib.util.spec_from_file_location('_except_shared',EXP/'delphi-file-dialog-20261120/verify.py')
    shared=importlib.util.module_from_spec(spec)
    spec.loader.exec_module(shared)
    helper=shared.load(shared.RTL,'_prove_delphi_multiframe')
    v=helper.v
    require=helper.require
    batch=v.load('_except_pascal_signatures',EXP/'rtl-probe123-batch-20261120/verify.py')
    witnesses=v.load('_except_address_witnesses',HERE/'witnesses.py')
    import d7_switch_link as link

    native,index,manifest,pins=v.s.base.p.inputs()
    case_path=HERE/'cases.json'
    config=read(case_path)
    layers=[manifest['pascal'],*manifest['pascal_layers']]
    ledger_path=ROOT/'recovery/accepted.json'
    ledger=read(ledger_path)['functions']
    proof_path=HERE/'proof.json'
    proof_ref=proof_path.relative_to(ROOT).as_posix()
    pin_path=HERE/'inputs-sha256.json'
    layer_names={f"{HERE.name}-{row['serial']:02}" for row in config['carriers'].values()}
    present=[row for row in layers if row.get('module') in layer_names]
    if install:
        require(not present and not proof_path.exists() and not pin_path.exists(),'Batch already installed')
        require(sha256(ledger_path.read_bytes()).hexdigest()==config['ledger_sha256']
                and sha256((v.D/'recovered/project-manifest.json').read_bytes()).hexdigest()==config['manifest_sha256'],
                'Different local ownership base')
    if producer:
        require(install,'Sealed producer input is only for initial installation')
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
       Path(__file__), EXP/'delphi-exception-data-bindings-20261121/witnesses.py',
       v.D/'reference/delphi7/Source/Rtl/Sys/System.pas', case_path, HERE/'scopes.py', Path(witnesses.__file__), Path(link.__file__), Path(shared.__file__),
       Path(batch.__file__), v.D/'reference/library_matches.json', v.D/'reference/delphi_metadata.json', *maps,
       v.D/'toolchain/c3/d7_switch_install.py',
       EXP/'save-replay-01/runtime_identity.py', EXP/'official-vcl-142/object_globals.py',
       EXP/'delphi-editor-marks-and-socket-lists-20261121/witnesses.py',
       EXP/'delphi-vcl-drawing-and-window-finally-20261121/witnesses.py',
       Path(helper.source_check.vcl.scene.__file__),
    }
    for slug,selection in config['carriers'].items():
        seed=next(r for r in layers if r.get('module')==selection['seed'])
        settings={k:x for k,x in seed.items() if k not in ('module','functions','claim','skipped')}
        directory=(producer or work)/selection['folder']
        if producer:
            stem=directory/slug/'build'/Path(settings['output_image']).stem
            for suffix,expected in selection['producer'].items():
                require(sha256(stem.with_suffix(suffix).read_bytes()).hexdigest()==expected,'Different sealed Delphi producer')
            for f in settings['sources']:
                path=f['path']
                require(sha256((directory/path).read_bytes()).hexdigest()==f['sha256']
                        ==sha256((v.D/'recovered'/path).read_bytes()).hexdigest(),'Different editable input')
            compiled=v.load_pe(stem.with_suffix('.dll').read_bytes())
            text=stem.with_suffix('.map').read_text()
        else:
            compiled,text=shared.compile_owned(helper,directory,settings)
        exported=v.s.base.b.b.b.map_entries(text,compiled)
        mapped,_=helper.symbols(exported)
        compiled_runtimes={role:next(iter(mapped[1,name])) for role,name in witnesses.RUNTIME_NAMES.items()
                           if len(mapped[1,name])==1}
        candidates=[]
        for row in selection['candidates']:
            va,size,name=row['va'],row['size'],row['label']
            end=va+size
            require([va,end] in config['checked_sync_intervals'] and not any(a<end and va<b for a,b in owned)
                    and not any(a<end and va<b for a,b,key in indexed if key!=va), 'Overlapping installed or indexed scope')
            owned.append((va,end))
            ca=row['compiled_va']
            require(ca in mapped[1,name] and (len(mapped[1,name])==1 or 'declaration' in row),
                    'Different detailed MAP overload entry')
            label,=set(r['symbol'] for r in exported if r['segment']==1 and r['address']==ca and r['symbol'].casefold()==name)
            unit=label.split('.')[0]
            upper=v.code_symbols(text,compiled,unit,allow_methods=True)[ca]['upper_bound']
            native_upper=starts[bisect_right(starts,va)]
            code,cg,ins,cf=link.bounded(compiled,ca,upper,(compiled_runtimes['finally'],))
            raw,ng,_,nf=link.bounded(native,va,native_upper,(native_runtimes['finally'],))
            require(len(code)==len(raw)==size and cg==ng,'Different complete switch extent')
            p,=(Path(q['path']) for q in settings['sources'] if Path(q['path']).stem.casefold()==unit.casefold()
                and q['path'].casefold().endswith('.pas'))
            source=batch.source_owner(batch.source_index(directory/p),
                       helper.source_check.vcl.scene.line_table(text,compiled,unit),name,ca,size)
            require(source['declaration']==row.get('declaration',source['declaration']),
                    'Different scoped Pascal signature')
            candidates.append(dict(row,compiled_va=ca,compiled_fields=[vars(f) for f in cf],native_fields=[vars(f) for f in nf],
                                   label=name,symbol=label,native_fields_raw=nf,compiled_fields_raw=cf,size=size,
                                   code=code,raw=raw,graph=cg,native_graph=ng,ins=ins,source=dict(source,path=p.as_posix())))
        _,_,verified_runtimes,abi,peer,own=witnesses.recover(v,helper,compiled,native,text,index,stock,idr,
                                                    accepted,installed,candidates,selection['allowed_parents'])
        require(verified_runtimes==compiled_runtimes,'Different runtime MAP scope')
        runtime_evidence[slug]=abi
        records=[]
        for r in candidates:
            label=r['symbol']
            va,ca,size=r['va'],r['compiled_va'],r['size']
            owner=own(va,ca,r['label'])
            require(owner is not None,'Unproved independent native owner '+label)
            binds,proofs={},{}
            for a,b in zip(r['compiled_fields_raw'],r['native_fields_raw']):
                if va<=b.target<va+size:
                    continue
                support=peer(a,b)
                if support:
                    require(binds.setdefault(a.target,b.target)==b.target,'Conflicting address identity')
                    proofs[a.target]=support
            receipt=link.prove(r['code'],ca,compiled,r['raw'],va,native,binds,
                               compiled_finally=(compiled_runtimes['finally'],),native_finally=(native_runtimes['finally'],))
            require(link.replay(r['code'],ca,compiled,va,receipt)==r['raw'],'Different entire fixed-slot replay')
            chunks=index['ranges'].get(str(va),{}).get('chunks',[])
            require(all(va<=q['start']<q['end']<=va+size for q in chunks),'Incomplete historical body ownership')
            covered=sum(q['end']-q['start'] for q in chunks)
            unit,name=label.split('.',1)
            records.append(dict(va=va,size=size,unit=unit,name=name,map_symbol=label,indexed_bytes=covered,
                                file_offset=native.get_offset_from_rva(va-manifest['image_base']),
                                instructions=len(r['ins']),baseline_sha256=receipt['native_sha256'],link_proof=receipt))
            rows.append(dict(va=va,size=size,compiled_va=ca,symbol=label,code=r['code'].hex(),native=r['raw'].hex(),
                             compiled_sha256=receipt['compiled_sha256'],native_sha256=receipt['native_sha256'],
                             source=r['source'],indexed_bytes=covered,outside_index_bytes=size-covered,native_chunks=chunks,
                             profile=link.PROFILE,patches=receipt['patches'],graph=r['graph'],native_graph=r['native_graph'],
                             ownership=owner,bindings=proofs,status='full_pascal_exact'))
        settings.update(module=f"{HERE.name}-{selection['serial']:02}",
                        claim='Guarded Delphi switch input tables and exact fixed-slot graph replay.', functions=records)
        additions.append(settings)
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
        (v.D/'recovered/project.json').write_bytes(v.ENC(manifest))
        proof_path.write_bytes(v.ENC(report))
        pin_path.write_bytes(v.ENC(hashes))
    else:
        require(present==additions,'Different frozen exception manifest')
        require(proof_path.read_bytes()==v.ENC(report),'Different frozen exception report')
        require(read(pin_path)==hashes,'Different frozen exception inputs')
    print(f'{len(rows)} verified Delphi bodies / {full} source bytes / {full-indexed_size} outside the fixed index')


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install',action='store_true')
    parser.add_argument('--producer',type=Path)
    args=parser.parse_args()
    with tempfile.TemporaryDirectory(prefix='d7-except-') as work:
        verify(Path(work),args.install,args.producer)
