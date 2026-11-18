"""Verify the editable Delphi owned-list constructors and their inheritance."""
import argparse
import importlib.util
import json
from pathlib import Path
import re
import shutil
import tempfile

HERE = Path(__file__).resolve().parent
COLLECTION = HERE.parent/'list-action-collections-20261118'
spec=importlib.util.spec_from_file_location('_existing_list_proofs',COLLECTION/'verify.py')
collection=importlib.util.module_from_spec(spec)
spec.loader.exec_module(collection)
from address_link import decode, image_bytes, relocation_types, replay_link
from graph_link import code_symbols

D,ROOT,vcl=collection.D,collection.ROOT,collection.vcl
read,sha,ptr=collection.read,collection.sha,vcl.prior.ptr
MODULE='list-action-ownership'
REPORT=HERE.relative_to(ROOT).as_posix()+'/proof.json'
CARRIER='pascal-list-ownership'
ENTRY='ListOwnershipProbe.dpr'
RTL='pascal-fast-rtl-123'
FRAME=D/'experiments/save-replay-19/framed_constructor.py'
ctor=vcl.load('_list_ownership_constructor_profiles',FRAME)
METHODS={
    'Classes.TOwnedCollection.Create':(0x426144,65,65,0x425BD4),
    'ListActns.TListControlItems.Create':(0x44B7A8,71,71,0x426144),
    'ListActns.TStaticListAction.Create':(0x44BF8C,95,0,0x44B7F0),
}
ANCESTORS={
    'TOwnedCollection':'TCollection',
    'TListControlItems':'TOwnedCollection',
    'TStaticListItems':'TListControlItems',
    'TStaticListAction':'TCustomListAction',
}
RUNTIME=(0x4048EC,0x404944)


def native_evidence(native,index,manifest,classes):
    spans={va:va+size for va,size,_,_ in METHODS.values()}
    ordered=sorted(spans.items())
    assert all(end<=lo for (_,end),(lo,_) in zip(ordered,ordered[1:]))
    def overlaps(start,end,va):
        return start<spans[va] and va<end
    for owner,info in index['ranges'].items():
        assert not any(overlaps(c['start'],c['end'],va) for c in info['chunks'] for va in spans if int(owner)!=va)
    for layer in [manifest['pascal'],*manifest['pascal_layers']]:
        if layer.get('module')!=MODULE:
            assert not any(overlaps(r['va'],r['va']+r['size'],va) for r in layer['functions'] for va in spans)
    for r in read(ROOT/'recovery/accepted.json')['functions']:
        if r['va'] in spans:
            assert REPORT in r['proof_sources'] and r['ranges']==[[r['va'],spans[r['va']]]]
        else:
            assert not any(overlaps(lo,hi,va) for lo,hi in r['ranges'] for va in spans)
    for cls in classes.values():
        for entry in cls['virtual_methods']+cls['dynamic_methods']:
            assert all(not va<entry['address']<end for va,end in ordered)
    for name,parent in ANCESTORS.items():
        vmt=classes[name]['vmt']
        assert ptr(native,ptr(native,vmt-36))==classes[parent]['vmt']
    assert ptr(native,classes['TStaticListAction']['vmt']+44)==0x44BF8C
    result={}
    for name,(va,size,indexed,parent) in METHODS.items():
        code,graph=ctor.constructor_body(native,va,va+size,RUNTIME)
        assert len(code)==size
        chunks=index['ranges'].get(str(va),{}).get('chunks',[])
        assert chunks==([dict(start=va,end=va+indexed)] if indexed else [])
        direct=[i.operands[0].imm for i in decode(code,va)
                if i.mnemonic=='call' and i.op_str.startswith('0x')]
        assert direct[:2]==[RUNTIME[0],parent] and direct[-1]==RUNTIME[1]
        result[name]=dict(va=va,size=size,native=code.hex(),native_sha256=sha(code),native_graph=graph,
                          indexed_bytes=indexed,outside_index_bytes=size-indexed,native_chunks=chunks)
    assert [i.operands[0].imm for i in decode(bytes.fromhex(result['ListActns.TStaticListAction.Create']['native']),0x44BF8C)
            if i.mnemonic=='call' and i.op_str.startswith('0x')] == [RUNTIME[0],0x44B7F0,0x44B7A8,RUNTIME[1]]
    return result


def prove(native,compiled,map_text,manifest,classes,rows):
    entries=vcl.base.b.b.b.map_entries(map_text,compiled)
    def address(symbol):
        at, = {r['address'] for r in entries if r['symbol']==symbol and r['segment']==1}
        return at
    rv=ctor.runtime_pairs(map_text,compiled,native,D)
    expected=('System.@ClassCreate','System.@AfterConstruction')
    runtime=tuple(rv[name][0] for name in expected)
    assert tuple(rv[name][1] for name in expected)==RUNTIME
    bindings=dict(rv.values())
    for symbol,nva in [('Classes.TCollection.Create',0x425BD4),('ListActns.TCustomListAction.Create',0x44B7F0)]:
        existing,=[r for layer in manifest['pascal_layers'] for r in layer['functions']
                   if r['va']==nva and r['map_symbol']==symbol]
        assert sha(image_bytes(native,nva,existing['size']))==existing['baseline_sha256']
        bindings[address(symbol)]=nva
    names={}
    reloc_c,reloc_n=relocation_types(compiled),relocation_types(native)
    for name in sorted(set(ANCESTORS)|set(ANCESTORS.values())):
        cv,nv=vcl.prior.class_identity(compiled,native,name)
        assert nv==classes[name]['vmt'] and ptr(compiled,cv-40)==classes[name]['size']
        assert ptr(compiled,cv-76)==cv and ptr(native,nv-76)==nv
        assert reloc_c.get(cv-76)==reloc_n.get(nv-76)==3
        bindings[cv-76]=nv-76
        names[name]=dict(compiled_vmt=cv,native_vmt=nv,size=classes[name]['size'])
    for child,parent in ANCESTORS.items():
        assert ptr(compiled,ptr(compiled,names[child]['compiled_vmt']-36))==names[parent]['compiled_vmt']
    assert ptr(compiled,names['TStaticListAction']['compiled_vmt']+44)==address('ListActns.TStaticListAction.Create')
    for symbol in rows:
        bindings[address(symbol)]=rows[symbol]['va']
    symbols={k:v for unit in ('Classes','ListActns') for k,v in code_symbols(map_text,compiled,unit,allow_methods=True).items()}
    results=[]
    for symbol,row in rows.items():
        at,va=address(symbol),row['va']
        code,graph=ctor.constructor_body(compiled,at,symbols[at]['upper_bound'],runtime)
        raw=bytes.fromhex(row['native'])
        patches=vcl.base.p.prove_body(code,at,compiled,raw,va,native,bindings)
        result=dict(row,name=symbol.split('.',1)[1],symbol=symbol,map_symbol=symbol,compiled_va=at,
                    code=code.hex(),compiled_sha256=sha(code),graph=graph,patches=patches,
                    instruction_sizes=[i.size for i in decode(code,at)],compiled_finally_handlers=[],
                    status='full_pascal_exact')
        assert replay_link(code,at,compiled,va,vcl.proof(result))==raw
        results.append(result)
    full=sum(r['size'] for r in results)
    indexed=sum(r['indexed_bytes'] for r in results)
    return dict(schema=1,module=MODULE,functions=results,matched_count=len(results),full_native_bytes=full,
                indexed_bytes=indexed,outside_index_bytes=full-indexed,
                abi=dict(convention='Delphi constructor register and stack convention',classes=names,
                         class_runtime=rv,collection_owner='borrowed owning component, owned collection items'),
                source_edit_completed=False,runtime_tested=False)


def main():
    parser=argparse.ArgumentParser()
    phase=parser.add_mutually_exclusive_group()
    phase.add_argument('--native-evidence',type=Path)
    phase.add_argument('--freeze-install',action='store_true')
    args=parser.parse_args()
    native,index,manifest,_=vcl.base.p.inputs()
    classes=collection.menu.routing.parent.metadata(native)
    rows=native_evidence(native,index,manifest,classes)
    if args.native_evidence:
        with args.native_evidence.open('xb') as output:
            output.write(vcl.ENC(rows))
        return
    recovered=D/'recovered'
    carrier=recovered/CARRIER/ENTRY
    original={'Classes':D/'reference/delphi7/Source/Rtl/Common/Classes.pas',
              'ListActns':D/'reference/delphi7/Source/Vcl/ListActns.pas'}
    for unit,source in original.items():
        directory=RTL if unit=='Classes' else vcl.UNIT
        current=recovered/directory/(unit+'.pas')
        assert current.read_bytes()==source.read_bytes()
        text=current.read_text(encoding='latin1')
        for symbol in METHODS:
            if not symbol.startswith(unit+'.'):
                continue
            name=symbol.split('.',1)[1]
            body,=re.findall(rf'(?ms)^constructor {re.escape(name)}\b.*?(?=^end;)',text)
            assert not re.search(r'(?im)^\s*(asm|assembler)\b',body)
    seed,=[r for r in manifest['pascal_layers'] if r.get('module')==vcl.MODULE]
    rtl,=[r for r in manifest['pascal_layers'] if r.get('module')=='fast-classes-141']
    inherited=read(COLLECTION/'inputs-sha256.json')
    source_rows={r['path']:r for layer in (seed,rtl) for r in layer['sources']}
    for path,row in source_rows.items():
        key='recovered/'+path
        assert key not in inherited or inherited[key]==row['sha256']
        inherited[key]=row['sha256']
    paths=[HERE/'verify.py',COLLECTION/'inputs-sha256.json',FRAME,carrier,*original.values()]
    def pins():
        for key,digest in inherited.items():
            assert sha((D/key).read_bytes())==digest,key
        return {**inherited,**{p.relative_to(D).as_posix():sha(p.read_bytes()) for p in paths}}
    before=pins()
    if not args.freeze_install:
        assert before==read(HERE/'inputs-sha256.json')
    archives=ROOT/'.local'/MODULE
    archives.mkdir(exist_ok=True)
    out=Path(tempfile.mkdtemp(prefix='proof-',dir=archives))
    for directory in (RTL,vcl.UNIT,CARRIER):
        shutil.copytree(recovered/directory,out/directory,
                        ignore=shutil.ignore_patterns('build','__pycache__','*.dcu','*.drc'))
    settings=vcl.settings(manifest)
    settings.update(source_directory=CARRIER,unit_directories=[RTL,vcl.UNIT],
                    entry_point=ENTRY,output_image='ListOwnershipProbe.dll')
    compiled=vcl.base.carrier_compile.compile_carrier(out,settings)
    for unit in original:
        assert any(p.stat().st_size>1024 for p in out.rglob(unit+'.dcu'))
    map_text=(out/CARRIER/'build/ListOwnershipProbe.map').read_text()
    report=prove(native,compiled,map_text,manifest,classes,rows)
    encoded=vcl.ENC(report)
    (out/'proof.json').write_bytes(encoded)
    assert pins()==before
    layer=collection.shared.layer_for(seed,native,manifest,report['functions'])
    source_rows[f'{CARRIER}/{ENTRY}']=dict(path=f'{CARRIER}/{ENTRY}',sha256=sha(carrier.read_bytes()))
    layer.update(module=MODULE,claim='Owned Delphi collection and static list action constructors',
                 source_directory=CARRIER,unit_directories=[RTL,vcl.UNIT],entry_point=ENTRY,
                 output_image='ListOwnershipProbe.dll',sources=list(source_rows.values()))
    for row,body in zip(layer['functions'],report['functions']):
        row['unit']=body['symbol'].split('.',1)[0]
    installed=[r for r in manifest['pascal_layers'] if r.get('module')==MODULE]
    if args.freeze_install:
        assert not installed
        for name,data in [('inputs-sha256.json',vcl.ENC(before)),('proof.json',encoded)]:
            with (HERE/name).open('xb') as output:
                output.write(data)
        manifest['pascal_layers'].append(layer)
        (recovered/'project.json').write_bytes((json.dumps(manifest,indent=2)+'\n').encode())
    else:
        assert installed==[json.loads(vcl.ENC(layer))]
        assert (HERE/'proof.json').read_bytes()==encoded
    print(json.dumps(dict(passed=True,bodies=len(rows),bytes=report['full_native_bytes'],archive=str(out))))


if __name__=='__main__':
    main()
