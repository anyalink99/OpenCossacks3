"""Fresh Delphi proofs for guarded dispatch tables and complete finally frames."""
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
CASES=HERE/'cases.json'


def read(path):
    return json.loads(path.read_bytes())


def verify(work,install,producer):
    spec=importlib.util.spec_from_file_location('_delphi_switch_shared',EXP/'delphi-file-dialog-20261120/verify.py')
    shared=importlib.util.module_from_spec(spec)
    spec.loader.exec_module(shared)
    h=shared.load(shared.RTL,'_synedit_switch_proof')
    v,require=h.v,h.require
    batch=v.load('_proof_pascal_signatures',EXP/'rtl-probe123-batch-20261120/verify.py')
    witnesses=v.load('_switch_body_scope_and_abi',HERE/'witnesses.py')
    prior=v.load('_installed_paired_delphi_fields',EXP/'delphi-editor-marks-and-socket-lists-20261121/witnesses.py')
    import d7_switch_link as link

    native,index,manifest,pins=v.s.base.p.inputs()
    config=read(CASES)
    all_layers=[manifest['pascal'],*manifest['pascal_layers']]
    ledger_path=ROOT/'recovery/accepted.json'
    ledger=read(ledger_path)['functions']
    proof_path=HERE/'proof.json'
    proof_ref=proof_path.relative_to(ROOT).as_posix()
    pin_path=HERE/'inputs-sha256.json'
    layer_ids={f"{HERE.name}-{p['serial']:02}" for p in config['carriers'].values()}
    present=[q for q in all_layers if q.get('module') in layer_ids]
    if install:
        require(not present and not proof_path.exists() and not pin_path.exists(),'Batch already installed')
        require(sha256(ledger_path.read_bytes()).hexdigest()==config['ledger_sha256']
                and sha256((v.D/'recovered/project-manifest.json').read_bytes()).hexdigest()==config['manifest_sha256'],
                'Different local ownership base')
    if producer:
        require(install,'Previously produced artifacts are only available for initial sealed installation')
    owned=[(a,b) for r in ledger if proof_ref not in r['proof_sources'] for a,b in r['ranges']]
    owned.extend((r['va'],r['va']+r['size']) for p in all_layers if p not in present for r in p['functions'])
    owned.extend(config['active_intervals'])
    indexed=[(r['start'],r['end'],int(va)) for va,p in index['ranges'].items() for r in p['chunks']]
    maps=[ROOT/path for path in config['native_maps']]
    idr=defaultdict(set)
    for path in maps:
        for label,va in shared.IDR_LINE.findall(path.read_text(encoding='latin1')):
            idr[label.casefold()].add(int(va,16))
    starts=sorted({at for values in idr.values() for at in values}|{int(va) for va in index['ranges']})
    stock=read(v.D/'reference/library_matches.json')
    installed={r['va']:r for p in all_layers if p not in present for r in p['functions']}
    accepted={r['va']:r for r in ledger}
    additions,rows=[],[]
    source_hashes={}
    for slug,selection in config['carriers'].items():
        seed=next(q for q in all_layers if q.get('module')==selection['seed'])
        settings={k:x for k,x in seed.items() if k not in ('module','functions','claim','skipped')}
        directory=(producer or work)/selection['folder']
        if producer:
            stem=directory/slug/'build'/Path(settings['output_image']).stem
            for suffix,digest in selection['producer'].items():
                require(sha256(stem.with_suffix(suffix).read_bytes()).hexdigest()==digest, 'Different sealed producer')
            for f in settings['sources']:
                p=f['path']
                require(sha256((directory/p).read_bytes()).hexdigest()==f['sha256']
                        ==sha256((v.D/'recovered'/p).read_bytes()).hexdigest(),'Different editable input')
            compiled=v.load_pe(stem.with_suffix('.dll').read_bytes())
            text=stem.with_suffix('.map').read_text()
        else:
            compiled,text=shared.compile_owned(h,directory,settings)
        entries=v.s.base.b.b.b.map_entries(text,compiled)
        mapped,_=h.symbols(entries)
        cfinally,=mapped[1,'system.@handlefinally']
        nfinally=batch.FINALLY
        by_address=defaultdict(set)
        for r in entries:
            by_address[r['address']].add((r['segment'],r['symbol']))
        ca_sources={}
        for f in settings['sources']:
            p=Path(f['path'])
            if p.suffix.casefold()=='.pas':
                ca_sources[p.stem.casefold()]=p
        originals={}
        for q in selection['candidates']:
            label,va=q['symbol'],q['va']
            unit=label.split('.')[0]
            ca,=mapped[1,label.casefold()]
            ct=v.code_symbols(text,compiled,unit,allow_methods=True)[ca]['upper_bound']
            nt=starts[bisect_right(starts,va)]
            code,cg,ins,cf=link.bounded(compiled,ca,ct,(cfinally,))
            raw,ng,_,nf=link.bounded(native,va,nt,(nfinally,))
            require(cg==ng,'Different complete switch graph for '+label)
            end=va+len(raw)
            require(not any(a<end and va<b for a,b in owned)
                    and not any(a<end and va<b for a,b,key in indexed if key!=va)
                    and any(a<=va<end<=b for a,b in config['claim_scan_scope']),
                    'Different full local ownership '+label)
            owned.append((va,end))
            p=ca_sources[unit.casefold()]
            files=batch.source_index(directory/p)
            lines=h.source_check.vcl.scene.line_table(text,compiled,unit)
            src=batch.source_owner(files,lines,label.casefold(),ca,len(code))
            originals[va]=dict(label=label,ca=ca,va=va,code=code,raw=raw,cg=cg,ng=ng,ins=ins,
                               cf=cf,nf=nf,source=dict(src,path=p.as_posix()))
        context=dict(v=v,h=h,m=mapped,compiled=compiled,native=native,originals=originals,index=index,
                     idr=idr,installed=installed,accepted=accepted,prior=prior,root=directory,slug=slug,by=by_address)
        owners,extra=witnesses.recover(context)
        basic={}
        for row in stock['matches']+stock['identities']:
            name=row['symbol'].casefold()
            if len(mapped[1,name])==1:
                basic.setdefault(next(iter(mapped[1,name])),set()).add(int(row['address'],16))
        importers=h.import_thunks(compiled),h.import_thunks(native)
        records=[]
        for va,q in originals.items():
            ca,cbytes,nbytes=q['ca'],q['code'],q['raw']
            pairs,bases={},{}
            for a,b in zip(q['cf'],q['nf']):
                if va<=b.target<va+len(nbytes):
                    continue
                binding=extra.get((a.target,b.target))
                if not binding and a.relative:
                    cimp,nimp=(f(x) for f,x in zip(importers,(a.target,b.target)))
                    if cimp and cimp==nimp:
                        binding=dict(kind='paired_import_thunk',import_module=cimp[0].decode(),symbol=cimp[1].decode())
                    elif basic.get(a.target)=={b.target}:
                        binding=dict(kind='pinned_runtime_catalog')
                    else:
                        labels=sorted(label for seg,label in by_address[a.target] if seg==1
                                      and mapped[1,label.casefold()]=={a.target} and idr[label.casefold()]=={b.target})
                        if labels:
                            binding=dict(kind='unique_compiled_and_native_maps',symbols=labels)
                        else:
                            peer=installed.get(b.target)
                            if peer and b.target in accepted and (1,peer.get('map_symbol')) in by_address[a.target]:
                                size=peer['size']
                                require(accepted[b.target]['ranges']==[[b.target,b.target+size]]
                                        and peer['baseline_sha256']==v.sha(v.image_bytes(native,b.target,size)),
                                        'Different installed native dependency')
                                prior.paired_fields(v,compiled,native,a.target,b.target,size)
                                binding=dict(kind='installed_exact_pascal_dependency',symbol=peer['map_symbol'],
                                             native_sha256=peer['baseline_sha256'])
                if binding:
                    require(pairs.setdefault(a.target,b.target)==b.target,'Conflicting compiled address identity')
                    bases[a.target]=binding
            receipt=link.prove(cbytes,ca,compiled,nbytes,va,native,pairs,
                               compiled_finally=(cfinally,),native_finally=(nfinally,))
            require(link.replay(cbytes,ca,compiled,va,receipt)==nbytes,'Different complete switch replay')
            chunks=index['ranges'].get(str(va),{}).get('chunks',[])
            require(all(va<=r['start']<r['end']<=va+len(nbytes) for r in chunks),'Incomplete historical index ownership')
            units,method=q['label'].split('.',1)
            nindexed=sum(r['end']-r['start'] for r in chunks)
            rec=dict(va=va,size=len(nbytes),unit=units,name=method,map_symbol=q['label'],indexed_bytes=nindexed,
                     file_offset=native.get_offset_from_rva(va-manifest['image_base']),
                     instructions=len(q['ins']),baseline_sha256=receipt['native_sha256'],link_proof=receipt)
            records.append(rec)
            rows.append(dict(va=va,size=len(nbytes),compiled_va=ca,symbol=q['label'],code=cbytes.hex(),native=nbytes.hex(),
                             compiled_sha256=receipt['compiled_sha256'],native_sha256=receipt['native_sha256'],
                             source=q['source'],indexed_bytes=nindexed,outside_index_bytes=len(nbytes)-nindexed,
                             native_chunks=chunks,profile=link.PROFILE,patches=receipt['patches'],graph=q['cg'],
                             native_graph=q['ng'],bindings=bases,ownership=owners[va],status='full_pascal_exact'))
        settings.update(module=f"{HERE.name}-{selection['serial']:02}",claim='Full guarded Delphi switch and frame proofs.',
                        functions=records)
        additions.append(settings)
        source_hashes.update({q['path']:q['sha256'] for q in settings['sources']})
    full=sum(r['size'] for r in rows)
    indexed_size=sum(r['indexed_bytes'] for r in rows)
    report=dict(module=HERE.name,accepted_count=len(rows),functions=rows,full_native_bytes=full,
                indexed_bytes=indexed_size,outside_index_bytes=full-indexed_size,sources=source_hashes,
                pins={k:x for k,x in pins.items() if k!='manifest_sha256'},
                source_edit_completed=False,runtime_tested=False)
    files=[Path(__file__),CASES,Path(witnesses.__file__),Path(link.__file__),Path(prior.__file__),
           Path(shared.__file__),Path(batch.__file__),v.D/'reference/library_matches.json',
           v.D/'reference/delphi_metadata.json',HERE/'check_installation.py',
           v.D/'toolchain/c3/d7_switch_install.py',*maps]
    hashes={'decomp/'+key:value for key,value in h.inventory().items()}
    hashes.update({p.relative_to(ROOT).as_posix():sha256(p.read_bytes()).hexdigest() for p in files})
    if install:
        manifest['pascal_layers'].extend(additions)
        (v.D/'recovered/project.json').write_bytes(v.ENC(manifest))
        proof_path.write_bytes(v.ENC(report))
        pin_path.write_bytes(v.ENC(hashes))
    else:
        require(present==additions,'Frozen Delphi switch manifest differs')
        require(proof_path.read_bytes()==v.ENC(report),'Frozen Delphi switch report differs')
        frozen=read(pin_path)
        require(frozen==hashes,'Frozen Delphi switch input hashes differ: '+','.join(
                sorted(key for key in frozen.keys()|hashes.keys() if frozen.get(key)!=hashes.get(key))))
    print(f'{len(rows)} verified Delphi bodies / {full} source bytes / {full-indexed_size} outside the fixed index')


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install',action='store_true')
    parser.add_argument('--producer',type=Path)
    args=parser.parse_args()
    with tempfile.TemporaryDirectory(prefix='syn-switch-') as work:
        verify(Path(work),args.install,args.producer)
