"""Verify Delphi image-list lifecycle methods and drag-image completion."""
import argparse
from collections import defaultdict
import importlib.util
import json
from pathlib import Path
import re
import shutil
import tempfile

HERE = Path(__file__).resolve().parent
PRIOR = HERE.parent/'imagelist-construction-20261118'
spec = importlib.util.spec_from_file_location('_imagelist_resource_proof',PRIOR/'verify.py')
prior = importlib.util.module_from_spec(spec)
spec.loader.exec_module(prior)
from address_link import address_fields,decode,image_bytes,relocation_types,replay_link
from graph_link import code_symbols

D,ROOT,vcl,read,sha = prior.D,prior.ROOT,prior.vcl,prior.read,prior.sha
MODULE = 'imagelist-lifecycle'
REPORT = HERE.relative_to(ROOT).as_posix()+'/proof.json'
FINALLY,PROP = prior.FINALLY,prior.PROP


def native_evidence(native,index,manifest,methods):
    spans = {r['va']:r['va']+r['size'] for r in methods}
    ordered=sorted(spans.items())
    assert len(spans)==len(methods) and all(high<=lo for (_,high),(lo,_) in zip(ordered,ordered[1:]))

    def overlaps(lo,hi,owner=None):
        return any(lo<end and va<hi for va,end in ordered if va!=owner)

    for owner,r in index['ranges'].items():
        assert not any(overlaps(c['start'],c['end'],int(owner)) for c in r['chunks'])
    for layer in [manifest['pascal'],*manifest['pascal_layers']]:
        if layer.get('module')!=MODULE:
            assert not any(overlaps(r['va'],r['va']+r['size']) for r in layer['functions'])
    for r in read(ROOT/'recovery/accepted.json')['functions']:
        va=r['va']
        if va in spans:
            assert REPORT in r['proof_sources'] and r['ranges']==[[va,spans[va]]]
        else:
            assert not any(overlaps(lo,hi) for lo,hi in r['ranges'])
    observations={r['record_id']:r for r in read(prior.OBSERVATIONS)['records']}
    reloc=relocation_types(native)
    results=[]
    for row in methods:
        va,size=row['va'],row['size']
        observed=observations[row['observation']]
        assert observed['source']=='idr' and observed['valid_name'] and observed['offset_consistent']
        assert (observed['address'],observed['name'])==(va,row['symbol'])
        assert observed['index_owners']==[va]
        assert index['ranges'][str(va)]['chunks']==row['native_chunks']==[dict(start=va,end=spans[va])]
        raw,graph=vcl.prior.managed.bounded(native,va,spans[va],FINALLY)
        assert len(raw)==size and sha(raw)==row['native_sha256']
        boundary={}
        if row['dispatch']=='vmt':
            slot=row['vmt']+row['offset']
            assert reloc.get(slot)==3 and PROP.ptr(native,slot)==va
            boundary['native_vmt_cell']=slot
        results.append(dict(row,native=raw.hex(),native_graph=graph,indexed_bytes=size,outside_index_bytes=0,**boundary))
    return results


def prove(native,compiled,map_text,manifest,rows):
    entries=defaultdict(set)
    for r in vcl.base.b.b.b.map_entries(map_text,compiled):
        entries[r['symbol'],r['segment']].add(r['address'])

    def address(symbol,segment=1):
        at,=entries[symbol,segment]
        return at

    def class_pair(name,width):
        cv,nv=vcl.prior.class_identity(compiled,native,name)
        assert PROP.ptr(native,nv-40)==PROP.ptr(compiled,cv-40)==width
        return cv,nv

    symbols={}
    for unit in ('ImgList','Controls'):
        symbols.update(code_symbols(map_text,compiled,unit,allow_methods=True))
    relc,reln=relocation_types(compiled),relocation_types(native)
    finally_c=address('System.@HandleFinally')
    modules=prior.resource_module(native,compiled,address('SysInit.HInstance',2))
    labels=defaultdict(set)
    for r in read(prior.OBSERVATIONS)['records']:
        if r['source']=='idr' and r['valid_name'] and r['offset_consistent']:
            labels[r['name'].lower()].add(r['address'])
    old=read(prior.RTL)
    assert old['input_sha256']==sha(native.__data__)
    catalogue={(r['symbol'],int(r['address'],16)) for name in ('matches','identities') for r in old[name]}
    installed={r['va']:r for layer in [manifest['pascal'],*manifest['pascal_layers']]
               if layer.get('module')!=MODULE for r in layer['functions']}
    batch={r['va']:r['symbol'] for r in rows}
    boundaries={}
    results=[]
    for row in rows:
        va,at=row['va'],address(row['symbol'])
        cv,nv=class_pair(row['cls'],row['width'])
        assert nv==row['vmt']
        meta={}
        if row['dispatch']=='vmt':
            slot=cv+row['offset']
            assert relc.get(slot)==3 and PROP.ptr(compiled,slot)==at
            meta['compiled_vmt_cell']=slot
        code,graph=vcl.prior.managed.bounded(compiled,at,symbols[at]['upper_bound'],finally_c)
        raw=bytes.fromhex(row['native'])
        known={}
        for target,kind,*args in row['dependencies']:
            if target in boundaries:
                saved=boundaries[target]
                assert saved['kind']==kind and saved['args']==args
                ca=saved['compiled_va']
            else:
                evidence={}
                if kind=='installed':
                    symbol,size,digest=args
                    old=installed[target]
                    assert (old['map_symbol'],old['size'],old['baseline_sha256'])==(symbol,size,digest)
                    assert sha(image_bytes(native,target,size))==digest
                    ca=address(symbol)
                    evidence.update(size=size,sha256=digest)
                elif kind=='batch':
                    symbol,=args
                    assert batch[target]==symbol
                    ca=address(symbol)
                elif kind=='catalog':
                    symbol,=args
                    assert (symbol,target) in catalogue
                    ca=address(symbol)
                elif kind=='historical':
                    symbol,path=args
                    assert vcl.historical_pair(path,symbol,target)
                    ca=address(symbol)
                    evidence['path']=path
                elif kind=='import_thunk':
                    symbol,dll,export=args
                    ca=address(symbol)
                    evidence=prior.import_identity(native,compiled,symbol,ca,target,dll,export)
                elif kind=='helper':
                    ca,evidence=prior.runtime_boundary(native,compiled,map_text,address,target,args[0],labels)
                elif kind=='class_cell':
                    cls,width=args
                    base_c,base_n=class_pair(cls,width)
                    ca=base_c-76
                    assert target==base_n-76 and relc.get(ca)==reln.get(target)==3
                    assert (PROP.ptr(compiled,ca),PROP.ptr(native,target))==(base_c,base_n)
                    evidence.update(compiled_vmt=base_c,native_vmt=base_n,instance_width=width)
                elif kind=='resource':
                    a=address_fields(decode(code,at),at,compiled)
                    b=address_fields(decode(raw,va),va,native)
                    ca,={f.target for f,g in zip(a,b) if f.offset==g.offset and g.target==target and
                         f.kind==g.kind=='image_memory' and f.read_width==g.read_width==4}
                    identifier,text=args
                    left=prior.descriptor(compiled,ca,modules['compiled'],text,relc)
                    right=prior.descriptor(native,target,modules['native'],text,reln)
                    assert left['texts']==right['texts']
                    evidence.update(name=identifier,compiled=left,native=right,source_data_installed=False)
                else:
                    raise ValueError(f'Unsupported relocation {kind}')
                boundaries[target]=dict(kind=kind,args=args,native_va=target,compiled_va=ca,evidence=evidence)
            assert ca not in known
            known[ca]=target
        patches=vcl.base.p.prove_body(code,at,compiled,raw,va,native,known,finally_handlers=(FINALLY,))
        assert {p['native_target'] for p in patches if p['evidence']=='pinned_symbol_binding'}==set(known.values())
        proof=dict(row,name=row['method'],map_symbol=row['symbol'],compiled_va=at,code=code.hex(),graph=graph,
                   compiled_sha256=sha(code),patches=patches,**meta,
                   instruction_sizes=[i.size for i in decode(code,at)],
                   compiled_finally_handlers=[finally_c] if graph['frames'] else [],status='full_pascal_exact')
        assert replay_link(code,at,compiled,va,vcl.proof(proof))==raw
        results.append(proof)
    size=sum(r['size'] for r in results)
    return dict(schema=1,module=MODULE,functions=results,matched_count=len(results),full_native_bytes=size,
                indexed_bytes=size,outside_index_bytes=0,abi=dict(boundaries=list(boundaries.values())),
                source_edit_completed=False,runtime_tested=False)


def main():
    parser=argparse.ArgumentParser()
    phase=parser.add_mutually_exclusive_group()
    phase.add_argument('--native-evidence',type=Path)
    phase.add_argument('--freeze-install',action='store_true')
    args=parser.parse_args()
    contract_file=HERE/'contract.json'
    contract=read(contract_file)
    native,index,manifest,_=vcl.base.p.inputs()
    rows=native_evidence(native,index,manifest,contract['methods'])
    if args.native_evidence:
        with args.native_evidence.open('xb') as out:
            out.write(vcl.ENC(rows))
        return

    recovered=D/'recovered'
    imglist=recovered/'pascal-fast-vcl-117/ImgList.pas'
    controls,definitions=PROP.core.base.bodies_for_unit('Controls')
    source=imglist.read_text(encoding='latin1')
    constants=prior.CONSTS.read_text(encoding='latin1')
    for row in rows:
        if row['unit']=='ImgList':
            body,=re.findall(rf'(?ims)^(?:procedure|function|destructor) {re.escape(row["method"])}\b.*?(?=^end;)',source)
        else:
            body,=definitions[row['method']]
        assert not re.search(r'(?im)^\s*(asm|assembler)\b',body)
        for _,kind,*details in row['dependencies']:
            if kind=='resource':
                ident,text=details
                assert ident in body and re.search(rf"(?m)^\s*{ident}\s*=\s*'{text}';",constants)

    seed,=[r for r in manifest['pascal_layers'] if r.get('module')==prior.MODULE]
    sources=[recovered/r['path'] for r in seed['sources']]
    inherited=read(PRIOR/'inputs-sha256.json')
    pins_paths={HERE/'verify.py',contract_file,PRIOR/'inputs-sha256.json',imglist,controls,*sources}
    pins_paths.update(ROOT/r[3] for body in rows for r in body['dependencies'] if r[1]=='historical')

    def pins():
        for key,digest in inherited.items():
            assert sha((D/key).read_bytes())==digest,key
        return {**inherited,**{p.relative_to(D).as_posix():sha(p.read_bytes()) for p in pins_paths}}

    before=pins()
    if not args.freeze_install:
        assert before==read(HERE/'inputs-sha256.json')
    archives=ROOT/'.local'/MODULE
    archives.mkdir(exist_ok=True)
    out=Path(tempfile.mkdtemp(prefix='proof-',dir=archives))
    for path in sources:
        destination=out/path.relative_to(recovered)
        destination.parent.mkdir(exist_ok=True,parents=True)
        shutil.copyfile(path,destination)
    settings=vcl.settings(manifest)
    settings.update({key:seed[key] for key in ('source_directory','unit_directories','entry_point','output_image')})
    compiled=vcl.base.carrier_compile.compile_carrier(out,settings)
    for unit in ('ImgList','Controls'):
        assert any(p.stat().st_size>1024 for p in out.rglob(unit+'.dcu'))
    map_path=out/seed['source_directory']/'build'/Path(seed['entry_point']).with_suffix('.map')
    report=prove(native,compiled,map_path.read_text(),manifest,rows)
    encoded=vcl.ENC(report)
    (out/'proof.json').write_bytes(encoded)
    assert pins()==before
    layer=PROP.core.base.carrier.base.shared.layer_for(seed,native,manifest,report['functions'])
    layer.update(module=MODULE,claim=contract['claim'])
    for item,result in zip(layer['functions'],report['functions']):
        item['unit']=result['unit']
    installed=[r for r in manifest['pascal_layers'] if r.get('module')==MODULE]
    if args.freeze_install:
        assert not installed
        for name,data in [('inputs-sha256.json',vcl.ENC(before)),('proof.json',encoded)]:
            with (HERE/name).open('xb') as f:
                f.write(data)
        manifest['pascal_layers'].append(layer)
        (recovered/'project.json').write_bytes((json.dumps(manifest,indent=2)+'\n').encode())
    else:
        assert installed==[json.loads(vcl.ENC(layer))]
        assert (HERE/'proof.json').read_bytes()==encoded
    print(json.dumps(dict(passed=True,bodies=len(rows),bytes=report['full_native_bytes'],archive=str(out))))


if __name__=='__main__':
    main()
