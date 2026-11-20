"""Check dense Delphi case graphs and nested RTTI/stream ownership."""

import argparse
from hashlib import sha256
import importlib.util
import json
from pathlib import Path
import tempfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
EXP = HERE.parent
FIRST = EXP/'delphi-local-batch-20261121'
TERRA = EXP/'terra-vcl-20261116-c'
RTL = 'pascal-fast-rtl-123'
VCL = 'pascal-terra-libraries-20261116'
FINALLY = 0x404D1C


def run(work, install, producer=None):
    loader = importlib.util.spec_from_file_location('_offline_batch_shared', FIRST/'verify.py')
    common = importlib.util.module_from_spec(loader)
    loader.loader.exec_module(common)
    h,v,batch,shared = common.helper,common.v,common.batch,common.shared
    read,require = h.read,h.require
    modules = {RTL: HERE.name+'-rtl', VCL: HERE.name+'-vcl'}
    config = read(HERE/'selection.json')
    native,index,manifest,pins = v.s.base.p.inputs()
    layers = [manifest['pascal'],*manifest['pascal_layers']]
    first = read(FIRST/'proof.json')
    native_catalog = TERRA/'case-profiles.json'
    profiles = read(native_catalog)
    archive = read(TERRA/'proof.json')
    ledger = read(ROOT/'recovery/accepted.json')['functions']
    proof_path = HERE/'proof.json'
    pin_path = HERE/'inputs-sha256.json'
    relative = proof_path.relative_to(ROOT).as_posix()
    occupied = [(r['va'], r['va']+r['size']) for item in layers if item.get('module') not in modules.values()
                for r in item['functions']]
    if install:
        require(sha256((ROOT/'recovery/accepted.json').read_bytes()).hexdigest()==config['ledger_sha256']
                and sha256((v.D/'recovered/project-manifest.json').read_bytes()).hexdigest()==config['manifest_sha256'],
                'Changed local ownership base')
    if producer:
        require(install,'Saved current producer may finish installation only')
    from address_link import address_fields
    import d7_case_link as cases

    rows, additions = [], []
    files = {Path(__file__), HERE/'selection.json', FIRST/'verify.py', FIRST/'proof.json',
             TERRA/'proof.json', native_catalog, v.D/'toolchain/c3/d7_case_link.py'}
    native_ids = common.idr
    for slug, info in config['carriers'].items():
        seed = next(q for q in layers if q.get('module')==info['seed'])
        layer = {key:value for key,value in seed.items() if key not in ('functions','module','claim','skipped')}
        directory = (producer if producer else work)/info['folder']
        if producer:
            stem=directory/slug/'build'/Path(seed['output_image']).stem
            for suffix,digest in info['artifact'].items():
                require(sha256(stem.with_suffix(suffix).read_bytes()).hexdigest()==digest,'Changed producer output')
            for item in layer['sources']:
                path=item['path']
                require(sha256((directory/path).read_bytes()).hexdigest()==item['sha256']
                        ==sha256((v.D/'recovered'/path).read_bytes()).hexdigest(),'Changed producer Pascal input')
            c=v.load_pe(stem.with_suffix('.dll').read_bytes())
            text=stem.with_suffix('.map').read_text()
        else:
            c,text=shared.compile_owned(h,directory,layer)
        entries=v.s.base.b.b.b.map_entries(text,c)
        mapped,_=h.symbols(entries)
        handler,=mapped[1,'system.@handlefinally']
        bounds, sources, lines = {},{},{}
        for unit in sorted({q['symbol'].split('.')[0] for q in info['targets']}):
            bounds.update(v.code_symbols(text,c,unit,allow_methods=True))
            sources[unit]=batch.source_index(directory/slug/(unit+'.pas'))
            lines[unit]=h.source_check.vcl.scene.line_table(text,c,unit)
        layer_records = []
        for target in info['targets']:
            name,va,size,top = (target[key] for key in ('symbol','va','size','native_top'))
            end = va+size
            require(va in native_ids[name.casefold()] and not any(va<a<end for a in common.starts),
                    'Different native entry or interior owner')
            chunks=index['ranges'][str(va)]['chunks']
            require(chunks[0]['start']==va and all(ch['end']<=end for ch in chunks)
                    and not any(ch['start']<end and va<ch['end'] for key,owner in index['ranges'].items()
                                if int(key)!=va for ch in owner['chunks']), 'Different frozen native ownership')
            require(not any(lo<end and va<hi for lo,hi in occupied),'Installed interval overlaps')
            for prior in ledger:
                if any(lo<end and va<hi for lo,hi in prior['ranges']):
                    require(prior['va']==va and prior['ranges']==[[va,end]] and relative in prior['proof_sources'],
                            'Another ledger owner overlaps interval')
            unit,method=name.split('.',1)
            key=name.casefold()
            cas=sorted(mapped[1,key])
            native_aliases=sorted(native_ids[key])
            require(len(cas)==len(native_aliases),'Overload cardinality differs')
            ca=cas[native_aliases.index(va)]
            cap=bounds[ca]['upper_bound']
            source=batch.source_owner(sources[unit],lines[unit],key,ca,min(cap-ca,size))
            require(source['declaration']==target['signature'] and source['parent']==target['parent'],
                    'Different full Pascal signature or parent')
            if slug==VCL:
                expected,=(q for q in archive['zero_credit_dependencies'] if q['symbol']==name
                          and (q.get('va') or q['hits'][0]['va'])==va)
                profile=profiles[name]
                require(profile['native_upper']==top and profile['size']==size and profile['va']==va,
                        'Different archived dense owner')
                code,cg,instructions,_=cases.bounded(c,ca,cap,(handler,))
                raw,ng,*_=cases.bounded(native,va,top,(FINALLY,))
                require(ca==expected['compiled_va'] and code.hex()==expected['code']
                        and raw.hex()==expected['native'],'Dense native and Pascal inputs differ')
                bindings={p['compiled_target']:p['native_target'] for p in expected['patches']
                          if p['evidence']=='pinned_symbol_binding'}
                patches,cg,ng=cases.prove(code,ca,c,raw,va,native,bindings,finally_handlers=(FINALLY,))
                require(patches==expected['patches'],'Archived dense relocation differs')
                profile='dense_case'
                evidence=dict(witness=(TERRA/'proof.json').relative_to(ROOT).as_posix(),bindings=bindings)
            else:
                code,cg=batch.graph(h,c,ca,cap,handler,(),False,common.nested)
                raw,ng=batch.graph(h,native,va,top,FINALLY,(),False,common.nested)
                instructions=v.decode(code,ca)
                bindings,evidence=batch.candidate_targets(h,shared,entries,mapped,native_ids,c,native,
                                                          (key,ca,va,code,raw),{})
                peer,=(r for r in first['functions'] if r['va']==0x420D3C)
                a,b,peer_size=peer['compiled_va'],peer['va'],peer['size']
                l,r=v.image_bytes(c,a,peer_size),v.image_bytes(native,b,peer_size)
                require(v.sha(l)==peer['compiled_sha256'] and v.sha(r)==peer['native_sha256']
                        and v.replay_link(l,a,c,b,v.proof(peer))==r,'Accepted RTTI overload replay differs')
                bindings[a]=b
                evidence[a]=dict(witness=(FIRST/'proof.json').relative_to(ROOT).as_posix(),source=peer['source'])
                patches=v.prove_body(code,ca,c,raw,va,native,bindings,finally_handlers=(FINALLY,))
                profile='ordinary'
            require(len(code)==len(raw)==size,'Complete body length differs')
            indexed=sum(ch['end']-ch['start'] for ch in chunks)
            handlers=[handler] if any(p['native_target']==FINALLY for p in patches) else []
            row=dict(va=va,compiled_va=ca,size=size,name=method,symbol=name,map_symbol=name,
                     indexed_bytes=indexed,outside_index_bytes=size-indexed,native_chunks=chunks,
                     source=dict(source,path=f'{slug}/{unit}.pas'),graph=cg,native_graph=ng,
                     native_top=top,patches=patches,profile=profile,code=code.hex(),native=raw.hex(),
                     compiled_sha256=v.sha(code),native_sha256=v.sha(raw),compiled_finally_handlers=handlers,
                     instruction_sizes=[i.size for i in instructions],bindings=evidence,
                     status='full_pascal_exact',ownership=target['ownership'])
            link=v.proof(row)
            replay=cases.replay if profile=='dense_case' else v.replay_link
            require(replay(code,ca,c,va,link)==raw,'Exact installation replay differs')
            rec=dict(unit=unit,name=method,va=va,size=size,
                     indexed_bytes=indexed,baseline_sha256=row['native_sha256'],link_proof=link,
                     instructions=len(row['instruction_sizes']),file_offset=native.get_offset_from_rva(va-manifest['image_base']))
            if len(cas)==1:
                rec['map_symbol']=name
            occupied.append((va,end))
            layer_records.append(rec)
            rows.append(row)
        files.update(v.D/'recovered'/item['path'] for item in layer['sources'])
        layer.update(module=modules[slug],claim='Dense case and nested Delphi 7 owner proofs.',functions=layer_records)
        additions.append(layer)

    total=sum(r['size'] for r in rows)
    indexed_total=sum(r['indexed_bytes'] for r in rows)
    report=dict(module=HERE.name,accepted_count=len(rows),functions=rows,full_native_bytes=total,
                indexed_bytes=indexed_total,outside_index_bytes=total-indexed_total,
                pins={k:digest for k,digest in pins.items() if k!='manifest_sha256'},
                sources={q['path']:q['sha256'] for layer in additions for q in layer['sources']},
                source_edit_completed=False,runtime_tested=False)
    hashes={**{'decomp/'+key:val for key,val in h.inventory().items()},
            **{p.relative_to(ROOT).as_posix():sha256(p.read_bytes()).hexdigest() for p in sorted(files)}}
    present=[layer for layer in layers if layer.get('module') in modules.values()]
    if install:
        require(not present and not proof_path.exists() and not pin_path.exists(),'Batch exists')
        manifest['pascal_layers'].extend(additions)
        (v.D/'recovered/project.json').write_bytes(v.ENC(manifest))
        proof_path.write_bytes(v.ENC(report))
        pin_path.write_bytes(v.ENC(hashes))
    else:
        require(present==additions and proof_path.read_bytes()==v.ENC(report) and read(pin_path)==hashes,
                'Frozen batch evidence differs')
    print(f'{len(rows)} dense and nested Delphi bodies / {total} exact bytes, {total-indexed_total} outside index')


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install',action='store_true')
    parser.add_argument('--work',type=Path)
    parser.add_argument('--producer',type=Path)
    args=parser.parse_args()
    if args.work:
        run(args.work.resolve(),args.install,args.producer)
    else:
        with tempfile.TemporaryDirectory(prefix='d7graphs-') as folder:
            run(Path(folder),args.install,args.producer)
