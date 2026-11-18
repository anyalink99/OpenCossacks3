"""Prove the editable D3 image-list stream retry and error path."""
import argparse
from collections import defaultdict
import importlib.util
import json
from pathlib import Path
import re
import sys
import shutil
import tempfile

HERE = Path(__file__).resolve().parent
PARENT = HERE.parent/'imagelist-construction-20261118'
COPY = HERE.parent/'imagelist-copy-and-stream-20261118'
DRAG = HERE.parent/'vcl-listview-drag-images-20261118'
spec = importlib.util.spec_from_file_location('_imagelist_handle_contract',DRAG/'verify.py')
drag = importlib.util.module_from_spec(spec)
spec.loader.exec_module(drag)
from address_link import address_fields, decode, image_bytes, relocation_types, replay_link
from graph_link import code_symbols

D, ROOT, vcl, read, sha = drag.D, drag.ROOT, drag.vcl, drag.read, drag.sha
PROP, FINALLY = drag.PROP, drag.FINALLY
MODULE = 'imagelist-d3-stream'
REPORT = HERE.relative_to(ROOT).as_posix()+'/proof.json'
CARRIER = 'pascal-imagelist-construction'
ENTRY = 'ImageListCreationProbe.dpr'
OBSERVATIONS = drag.workarea.queries.OBSERVATIONS
RTL = drag.CATALOG
GEOMETRY = drag.workarea.queries.geometry
from image_list_d3_bounds import bounded

spec = importlib.util.spec_from_file_location('_imagelist_d3_resources',PARENT/'verify.py')
construction = importlib.util.module_from_spec(spec)
spec.loader.exec_module(construction)
CLASSES = D/'reference/delphi7/Source/Rtl/Common/Classes.pas'
CONSTS = construction.CONSTS
SYSTEM = construction.SYSTEM

def incoming_read_data(native, tail_start, end):
    assert (tail_start,end)==(0x47F67C,0x47F7E2)
    entry=0x47F7E4
    instructions=decode(image_bytes(native,entry,0x11),entry)
    call=instructions[-1]
    assert (call.address,call.size,call.mnemonic,call.op_str)==(0x47F7F0,5,'call','0x47e4d8')
    return call.address<0x47F7F1<call.address+call.size


def stream_adapter(native,compiled,address,catalog):
    """Check the stock constructor ABI and complete body with zero source credit."""
    symbol='Classes.TStreamAdapter.Create'
    at=address(symbol)
    target,size=0x42EECC,72
    native_code=image_bytes(native,target,size)
    compiled_code=image_bytes(compiled,at,size)
    assert native_code.endswith(bytes.fromhex('5f5e5b5dc20400'))
    assert native_code[0x21:0x2A]==bytes.fromhex('89770c8a4508884710')
    bindings={}
    for name,va in [('System.@ClassCreate',0x4048EC),('System.@AfterConstruction',0x404944)]:
        assert (name,va) in catalog
        bindings[address(name)]=va
    bindings[address('System.TObject.Create')]=0x404544
    patches=vcl.base.p.prove_body(compiled_code,at,compiled,native_code,target,native,bindings)
    assert {p['native_target'] for p in patches if p['evidence']=='pinned_symbol_binding'}==set(bindings.values())
    return at,dict(size=size,stream_offset=12,ownership_offset=16,ownership_width=1,
                   size_of_stack_arguments=4,patches=patches,source_credit=0)


def native_evidence(native,index,manifest,methods):
    spans = {r['va']:r['va']+r['size'] for r in methods}
    ordered = sorted(spans.items())
    assert len(spans)==len(methods) and all(end<=lo for (_,end),(lo,_) in zip(ordered,ordered[1:]))

    def overlaps(lo,hi,owner=None):
        return any(lo<end and va<hi for va,end in ordered if va!=owner)

    for va,r in index['ranges'].items():
        assert not any(overlaps(c['start'],c['end'],int(va)) for c in r['chunks'])
    for layer in [manifest['pascal'],*manifest['pascal_layers']]:
        if layer.get('module')!=MODULE:
            assert not any(overlaps(r['va'],r['va']+r['size']) for r in layer['functions'])
    for r in read(ROOT/'recovery/accepted.json')['functions']:
        va = r['va']
        if va in spans:
            assert REPORT in r['proof_sources'] and r['ranges']==[[va,spans[va]]]
        else:
            assert not any(overlaps(lo,hi) for lo,hi in r['ranges'])
    observations = read(OBSERVATIONS)['records']
    data = {r['record_id']:r for r in observations}
    reloc = relocation_types(native)
    tails = [(method['native_chunks'][-1]['end'], method['va']+method['size'])
             for method in methods if method['native_chunks'][-1]['end'] < method['va']+method['size']]
    incoming = GEOMETRY.possible_incoming(native, tails)
    rows = []
    for method in methods:
        va,size = method['va'],method['size']
        end,upper = va+size,method['native_bound']
        entry,next_entry = data[method['observation']],data[method['next_observation']]
        for witness in (entry,next_entry):
            assert witness['source']=='idr' and witness['offset_consistent'] and witness['valid_name']
        assert (entry['address'],entry['name'])==(va,method['symbol'])
        assert (next_entry['address'],next_entry['name'])==(upper,method['next_symbol'])
        assert not any(va<r['address']<upper for r in observations)
        chunks = index['ranges'].get(str(va),{}).get('chunks',[])
        assert chunks==method['native_chunks'] and all(va<=c['start']<c['end']<=end for c in chunks)
        raw,graph = bounded(native,va,upper,FINALLY)
        assert len(raw)==size and sha(raw)==method['native_sha256']
        padding = image_bytes(native,end,upper-end).hex() if upper>end else ''
        assert padding==method['padding'] and upper-end<=2
        tail_start = chunks[-1]['end']
        internal_edges = []
        if tail_start < end:
            assert incoming[tail_start]==[(0x47F7F1,0x47F7DF)]
            assert incoming_read_data(native, tail_start, end)
            assert not any(va<=at<end for at,target in incoming[tail_start])
            internal_edges = incoming[tail_start]
        from_relocations = {(at,target) for at,kind in reloc.items()
                            if kind==3 and va<=(target:=PROP.ptr(native,at))<end}
        expected = {(frame['registration']+4,frame['handler']) for frame in graph['frames']}
        expected.update((frame['cleanup']-4,frame['continuation']) for frame in graph['frames'])
        assert from_relocations==expected
        indexed = sum(c['end']-c['start'] for c in chunks)
        rows.append(dict(method,native=raw.hex(),native_graph=graph,
                         boundary=dict(next_entry=upper,finally_entries=sorted(expected),
                                       excluded_embedded_opcodes=internal_edges),
                         indexed_bytes=indexed,outside_index_bytes=size-indexed))
    return rows


def import_identity(native,compiled,symbol,at,va,dll,name):
    bound,proof=vcl.prior.terminals(compiled,native,{symbol:at},dict(terminals=[
        dict(symbol=symbol,va=va,evidence=[dict(kind='complete6byte_import_thunk_identity',dll=dll,entry=name)])]))
    assert bound=={at:va}
    return proof


def prove(native,compiled,map_text,manifest,rows):
    names=defaultdict(set)
    for entry in vcl.base.b.b.b.map_entries(map_text,compiled):
        names[entry['symbol'],entry['segment']].add(entry['address'])

    def address(symbol,segment=1):
        at,=names[symbol,segment]
        return at

    def class_pair(cls,width):
        cv,nv=vcl.prior.class_identity(compiled,native,cls)
        assert PROP.ptr(native,nv-40)==PROP.ptr(compiled,cv-40)==width
        return cv,nv

    owners=code_symbols(map_text,compiled,'ImgList',allow_methods=True)
    relc,reln=relocation_types(compiled),relocation_types(native)
    _,nc=class_pair('TCustomImageList',104)
    assert nc==0x47E010
    fch=address('System.@HandleFinally')
    labels=defaultdict(set)
    for entry in read(OBSERVATIONS)['records']:
        if entry['source']=='idr' and entry['valid_name'] and entry['offset_consistent']:
            labels[entry['name'].lower()].add(entry['address'])
    sysinit=construction.resource_module(native,compiled,address('SysInit.HInstance',2))
    installed={r['va']:r for layer in [manifest['pascal'],*manifest['pascal_layers']]
               if layer.get('module')!=MODULE for r in layer['functions']}
    library=read(RTL)
    assert library['input_sha256']==sha(native.__data__)
    catalog={(r['symbol'],int(r['address'],16)) for key in ('matches','identities') for r in library[key]}
    batch={r['va']:r['symbol'] for r in rows}
    boundaries={}
    results=[]
    for row in rows:
        va,at=row['va'],address(row['symbol'])
        code,graph = bounded(compiled,at,owners[at]['upper_bound'],fch)
        raw=bytes.fromhex(row['native'])
        assert len(code)==len(raw)
        known={}
        for target,kind,*args in row['dependencies']:
            if target in boundaries:
                ca=boundaries[target]['compiled_va']
                assert boundaries[target]['kind']==kind and boundaries[target]['arguments']==args
            else:
                if kind=='batch':
                    symbol,=args
                    assert batch[target]==symbol
                    ca=address(symbol)
                    evidence={}
                elif kind=='installed':
                    symbol,size,digest=args
                    saved=installed[target]
                    assert (saved['map_symbol'],saved['size'],saved['baseline_sha256'])==(symbol,size,digest)
                    assert sha(image_bytes(native,target,size))==digest
                    ca=address(symbol)
                    evidence=dict(size=size,sha256=digest)
                elif kind=='catalog':
                    symbol,=args
                    assert (symbol,target) in catalog
                    ca=address(symbol)
                    evidence={}
                elif kind=='retained_object_constructor':
                    ca,evidence=construction.runtime_boundary(native,compiled,map_text,address,target,args[0],labels)
                elif kind=='retained_stream_adapter':
                    ca,evidence=stream_adapter(native,compiled,address,catalog)
                elif kind=='resource':
                    name,value,native_cell=args
                    assert native_cell==target and name=='SImageReadFail'
                    left,right=(address_fields(decode(blob,base),base,pe)
                                for blob,base,pe in ((code,at,compiled),(raw,va,native)))
                    ca,=[a.target for a,b in zip(left,right) if b.target==target and
                         a.offset==b.offset and a.kind==b.kind=='image_memory' and a.read_width==b.read_width==4]
                    native_text=construction.descriptor(native,target,sysinit['native'],value,reln)
                    compiled_text=construction.descriptor(compiled,ca,sysinit['compiled'],value,relc)
                    assert native_text['texts']==compiled_text['texts']
                    evidence=dict(name=name,native=native_text,compiled=compiled_text,source_data_installed=False)
                elif kind=='import_thunk':
                    symbol,dll,name=args
                    ca=address(symbol)
                    evidence=import_identity(native,compiled,symbol,ca,target,dll,name)
                elif kind in ('class_cell','vmt_slot'):
                    cls,*offset,width=args
                    cv,nv=class_pair(cls,width)
                    delta=-76 if kind=='class_cell' else offset[0]
                    assert relc.get(cv+delta)==reln.get(nv+delta)==3
                    if kind=='class_cell':
                        assert nv+delta==target
                        assert PROP.ptr(compiled,cv+delta)==cv and PROP.ptr(native,nv+delta)==nv
                    else:
                        assert PROP.ptr(native,nv+delta)==target
                    ca=cv+delta if kind=='class_cell' else PROP.ptr(compiled,cv+delta)
                    evidence=dict(native_class=nv,compiled_class=cv,instance_width=width)
                else:
                    raise ValueError(f'Unknown relocation boundary {kind}')
                boundaries[target]=dict(kind=kind,arguments=args,compiled_va=ca,native_va=target,evidence=evidence)
            assert ca not in known
            known[ca]=target
        patches=vcl.base.p.prove_body(code,at,compiled,raw,va,native,known,finally_handlers=(FINALLY,))
        assert {r['native_target'] for r in patches if r['evidence']=='pinned_symbol_binding'}==set(known.values())
        link=dict(row,name=row['method'],map_symbol=row['symbol'],compiled_va=at,code=code.hex(),
                  compiled_sha256=sha(code),graph=graph,patches=patches,
                  instruction_sizes=[i.size for i in decode(code,at)],
                  compiled_finally_handlers=[fch] if graph['frames'] else [],status='full_pascal_exact')
        assert replay_link(code,at,compiled,va,vcl.proof(link))==raw
        results.append(link)
    size,indexed=sum(r['size'] for r in results),sum(r['indexed_bytes'] for r in results)
    return dict(schema=1,module=MODULE,functions=results,matched_count=len(results),full_native_bytes=size,
                indexed_bytes=indexed,outside_index_bytes=size-indexed,
                abi=dict(boundaries=list(boundaries.values())),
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
        with args.native_evidence.open('xb') as output:
            output.write(vcl.ENC(rows))
        return

    recover=D/'recovered'
    source=recover/'pascal-fast-vcl-117/ImgList.pas'
    data=source.read_text(encoding='latin1')
    for row in rows:
        body,=re.findall(rf'(?ims)^(?:procedure|function) {re.escape(row["method"])}\b.*?(?=^end;)',data)
        assert not re.search(r'(?im)^\s*(asm|assembler)\b',body)
    assert "SImageReadFail = 'Failed to read ImageList data from stream';" in CONSTS.read_text(encoding='latin1')
    assert 'constructor TStreamAdapter.Create(Stream: TStream;' in CLASSES.read_text(encoding='latin1')
    assert 'procedure _RaiseExcept;' in SYSTEM.read_text(encoding='latin1')
    indexed_seed,=[r for r in manifest['pascal_layers'] if r.get('module')=='imagelist-construction']
    sources=[recover/r['path'] for r in indexed_seed['sources']]
    seed=indexed_seed
    inherited=read(PARENT/'inputs-sha256.json')
    paths={HERE/'verify.py',HERE/'image_list_d3_bounds.py',contract_file,
           PARENT/'inputs-sha256.json',PARENT/'verify.py',COPY/'inputs-sha256.json',CLASSES,CONSTS,SYSTEM,*sources}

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
    for path in sources:
        destination=out/path.relative_to(recover)
        destination.parent.mkdir(exist_ok=True)
        shutil.copyfile(path,destination)
    directories=[CARRIER,'pascal-vcl-142','pascal-fast-vcl-117']
    settings=vcl.settings(manifest)
    settings.update(source_directory=CARRIER,unit_directories=directories,entry_point=ENTRY,output_image='ImageListCreationProbe.dll')
    compiled=vcl.base.carrier_compile.compile_carrier(out,settings)
    assert any(p.stat().st_size>1024 for p in out.rglob('ImgList.dcu'))
    report=prove(native,compiled,(out/CARRIER/'build/ImageListCreationProbe.map').read_text(),manifest,rows)
    encoded=vcl.ENC(report)
    (out/'proof.json').write_bytes(encoded)
    assert pins()==before
    layer=PROP.core.base.carrier.base.shared.layer_for(seed,native,manifest,report['functions'])
    layer.update(module=MODULE,claim=contract['claim'],source_directory=CARRIER,unit_directories=directories,
                 entry_point=ENTRY,output_image='ImageListCreationProbe.dll',
                 sources=[dict(path=p.relative_to(recover).as_posix(),sha256=sha(p.read_bytes())) for p in sources])
    for row in layer['functions']:
        row['unit']='ImgList'
    installed=[r for r in manifest['pascal_layers'] if r.get('module')==MODULE]
    if args.freeze_install:
        assert not installed
        for filename,contents in [('inputs-sha256.json',vcl.ENC(before)),('proof.json',encoded)]:
            with (HERE/filename).open('xb') as output:
                output.write(contents)
        manifest['pascal_layers'].append(layer)
        (recover/'project.json').write_bytes((json.dumps(manifest,indent=2)+'\n').encode())
    else:
        assert installed==[json.loads(vcl.ENC(layer))]
        assert (HERE/'proof.json').read_bytes()==encoded
    print(json.dumps(dict(passed=True,bodies=len(rows),bytes=report['full_native_bytes'],archive=str(out))))


if __name__=='__main__':
    main()
