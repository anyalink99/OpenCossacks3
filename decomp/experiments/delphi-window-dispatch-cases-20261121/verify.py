"""Verify matched Delphi case tables in Grids, Dialogs and Forms."""

import argparse
from hashlib import sha256
import importlib.util
import json
from pathlib import Path
import tempfile

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
EXP=HERE.parent
COMMON=EXP/'delphi-local-batch-20261121/verify.py'
CARRIER='pascal-vcl-142'


def verify(work,install,producer):
    plugin=importlib.util.spec_from_file_location('_vcl_case_shared',COMMON)
    shared=importlib.util.module_from_spec(plugin)
    plugin.loader.exec_module(shared)
    h,v,batch=shared.helper,shared.v,shared.batch
    require,read=h.require,h.read
    native,index,manifest,pins=v.s.base.p.inputs()
    code_cases=v.cases
    config=read(HERE/'selection.json')
    layers=[manifest['pascal'],*manifest['pascal_layers']]
    previous=[r for item in layers if item.get('module')!=HERE.name for r in item['functions']]
    seed=next(layer for layer in layers if layer.get('module')=='official-vcl-142')
    layer={k:value for k,value in seed.items() if k not in ('module','claim','functions','skipped')}
    proof_path=HERE/'proof.json'
    input_path=HERE/'inputs-sha256.json'
    proof_ref=proof_path.relative_to(ROOT).as_posix()
    ledger=read(ROOT/'recovery/accepted.json')['functions']
    if install:
        require(sha256((ROOT/'recovery/accepted.json').read_bytes()).hexdigest()==config['ledger_sha256'],
                'Local interval inventory differs from selection')
    if producer:
        require(install,'Use fresh compilation for accepted proof reproduction')
        stem=producer/CARRIER/'build'/Path(seed['output_image']).stem
        for suffix,digest in config['producer'].items():
            require(sha256(stem.with_suffix(suffix).read_bytes()).hexdigest()==digest,'Fresh producer has changed')
        for item in layer['sources']:
            item_path=item['path']
            require(sha256((producer/item_path).read_bytes()).hexdigest()==item['sha256']
                    ==sha256((v.D/'recovered'/item_path).read_bytes()).hexdigest(),'Changed compiler source')
        c=v.load_pe(stem.with_suffix('.dll').read_bytes())
        mt=stem.with_suffix('.map').read_text()
        work=producer
    else:
        c,mt=shared.shared.compile_owned(h,work,layer)
    entries=v.s.base.b.b.b.map_entries(mt,c)
    mapped,_=h.symbols(entries)
    cr,=mapped[1,'system.@handlefinally']
    ci,ni=h.import_thunks(c),h.import_thunks(native)
    archive_paths=[EXP/'official-vcl-142/proof.json',EXP/'terra-vcl-20261116-c/proof.json']
    archival=shared.binding_witnesses(c,native,mapped,entries,tuple(read(p) for p in archive_paths))
    rows,functions=[],[]
    for witness in config['targets']:
        name,va,size,nu=(witness[k] for k in ('symbol','va','size','native_top'))
        unit,_,label=name.partition('.')
        ca,=mapped[1,name.casefold()]
        end=va+size
        next_entry=min(at for at in shared.starts if at>va)
        require(shared.idr[name.casefold()]=={va} and end<=next_entry==nu,'Changed independently named native bound')
        require(not any(q['va']<end and va<q['va']+q['size'] for q in previous),'Installed intervals overlap')
        chunks=index['ranges'][str(va)]['chunks']
        require(chunks[0]['start']==va and all(q['end']<=end for q in chunks)
                and not any(p['start']<end and va<p['end'] for key,owner in index['ranges'].items() if int(key)!=va
                            for p in owner['chunks']),'Conflicting frozen ownership')
        for owner in ledger:
            if any(lo<end and va<hi for lo,hi in owner['ranges']):
                require(owner['ranges']==[[va,end]] and proof_ref in owner['proof_sources'],'Conflicting ledger interval')
        cu=v.code_symbols(mt,c,unit,allow_methods=True)[ca]['upper_bound']
        code,cg,ins,_=code_cases.bounded(c,ca,cu,(cr,))
        raw,ng,*_=code_cases.bounded(native,va,nu,(batch.FINALLY,))
        require(len(code)==len(raw)==size and v.sha(code)==witness['compiled_sha256']
                and v.sha(raw)==witness['native_sha256'],'Different complete case body or extent')
        path=f'{CARRIER}/{unit}.pas'
        source=batch.source_owner(batch.source_index(work/path),h.source_check.vcl.scene.line_table(mt,c,unit),
                                  name.casefold(),ca,size)
        pairs={}
        for w in witness['bindings']:
            a,b=w['compiled'],w['native']
            detail=w['witness']
            if 'map_and_idr' in detail:
                label_key=detail['map_and_idr']
                require(mapped[1,label_key]=={a} and shared.idr[label_key]=={b},'Changed named case ABI boundary')
            elif detail.get('kind')=='replayed_archival_body':
                require(set(archival[a])=={b} and detail in archival[a][b],
                        'Archived exact caller no longer replays to its native bytes')
            else:
                expected=tuple(s.encode('ascii') for s in detail['import_entry'])
                require(ci(a)==ni(b)==expected,'Changed Windows API identity or thunk')
            pairs[a]=b
        patches,cg,ng=code_cases.prove(code,ca,c,raw,va,native,pairs,finally_handlers=(batch.FINALLY,))
        indexed=sum(p['end']-p['start'] for p in chunks)
        row=dict(symbol=name,name=label,map_symbol=name,va=va,compiled_va=ca,size=size,profile='dense_case',
                 indexed_bytes=indexed,outside_index_bytes=size-indexed,native_chunks=chunks,graph=cg,native_graph=ng,
                 status='full_pascal_exact',source=dict(source,path=path),bindings=witness['bindings'],
                 code=code.hex(),native=raw.hex(),compiled_sha256=v.sha(code),native_sha256=v.sha(raw),patches=patches,
                 instruction_sizes=[i.size for i in ins],compiled_finally_handlers=[cr] if cg['seh'] else [])
        link=v.proof(row)
        require(code_cases.replay(code,ca,c,va,link)==raw,'Replayed complete case body differs')
        functions.append(dict(unit=unit,name=label,map_symbol=name,va=va,size=size,indexed_bytes=indexed,
                              instructions=len(ins),baseline_sha256=v.sha(raw),link_proof=link,
                              file_offset=native.get_offset_from_rva(va-manifest['image_base'])))
        previous.append(functions[-1])
        rows.append(row)

    total=sum(r['size'] for r in rows)
    indexed=sum(r['indexed_bytes'] for r in rows)
    layer.update(module=HERE.name,claim='Dense Windows grid, dialog and form dispatch from Delphi source.',functions=functions)
    report=dict(module=HERE.name,accepted_count=len(rows),functions=rows,full_native_bytes=total,indexed_bytes=indexed,
                outside_index_bytes=total-indexed,pins={k:v for k,v in pins.items() if k!='manifest_sha256'},
                sources={item['path']:item['sha256'] for item in layer['sources']},
                source_edit_completed=False,runtime_tested=False)
    files=[Path(__file__),COMMON,HERE/'selection.json',v.D/'toolchain/c3/d7_case_link.py',*shared.maps,*archive_paths,
           *(v.D/'recovered'/item['path'] for item in layer['sources'])]
    hashes={**{'decomp/'+k:d for k,d in h.inventory().items()},
            **{p.relative_to(ROOT).as_posix():sha256(p.read_bytes()).hexdigest() for p in files}}
    installed=[item for item in layers if item.get('module')==HERE.name]
    if install:
        require(not installed and not proof_path.exists() and not input_path.exists(),'Previously installed')
        manifest['pascal_layers'].append(layer)
        (v.D/'recovered/project.json').write_bytes(v.ENC(manifest))
        proof_path.write_bytes(v.ENC(report))
        input_path.write_bytes(v.ENC(hashes))
    else:
        require(installed==[layer] and proof_path.read_bytes()==v.ENC(report) and read(input_path)==hashes,
                'Reproduced source proof differs')
    print(f'{len(rows)} exact VCL case bodies / {total} native bytes / {total-indexed} outside index')


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install',action='store_true')
    parser.add_argument('--work',type=Path)
    parser.add_argument('--producer',type=Path)
    args=parser.parse_args()
    if args.work:
        verify(args.work,args.install,args.producer)
    else:
        with tempfile.TemporaryDirectory(prefix='d7case-') as folder:
            verify(Path(folder)/'p',args.install,args.producer)
