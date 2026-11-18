"""Verify image-list composition with typed cursor and system metric boundaries."""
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
DRAG = HERE.parent/'vcl-listview-drag-images-20261118'
spec = importlib.util.spec_from_file_location('_imagelist_handle_contract',DRAG/'verify.py')
drag = importlib.util.module_from_spec(spec)
spec.loader.exec_module(drag)
from address_link import address_fields, decode, image_bytes, relocation_types, replay_link
from graph_link import code_symbols

D, ROOT, vcl, read, sha = drag.D, drag.ROOT, drag.vcl, drag.read, drag.sha
PROP, FINALLY = drag.PROP, drag.FINALLY
MODULE = 'vcl-drag-cursor'
REPORT = HERE.relative_to(ROOT).as_posix()+'/proof.json'
CARRIER = 'pascal-vcl-142'
ENTRY = 'VCLProbe142.dpr'
OBSERVATIONS = drag.workarea.queries.OBSERVATIONS
RTL = drag.CATALOG
GEOMETRY = drag.workarea.queries.geometry
SEED = HERE.parent/'vcl-control-alignment-20261118'

def pointer_cell(pe, cell, reloc):
    assert reloc.get(cell)==3
    data=pe.get_section_by_rva(cell-pe.OPTIONAL_HEADER.ImageBase)
    target=PROP.ptr(pe,cell)
    storage=pe.get_section_by_rva(target-pe.OPTIONAL_HEADER.ImageBase)
    assert data.Name.rstrip(b'\0')==b'DATA'
    assert storage.Name.rstrip(b'\0')==b'BSS' and storage.Characteristics&0x80000000
    return target


def screen_cell(pe, cell, reloc, class_vmt, constructor, init, done, free):
    storage=pointer_cell(pe,cell,reloc)
    class_cell=class_vmt-76
    assert reloc.get(class_cell)==3 and PROP.ptr(pe,class_cell)==class_vmt
    start=init+0xEC
    block=decode(image_bytes(pe,start,22),start)
    assert [(j.mnemonic,j.op_str) for j in block]==[
        ('xor','ecx, ecx'),('mov','dl, 1'),('mov',f'eax, dword ptr [{class_cell:#x}]'),
        ('call',hex(constructor)),('mov',f'edx, dword ptr [{cell:#x}]'),('mov','dword ptr [edx], eax')]
    assert reloc.get(start+5)==reloc.get(start+16)==3
    start=done+0x15
    block=decode(image_bytes(pe,start,21),start)
    assert [(j.mnemonic,j.op_str) for j in block]==[
        ('mov',f'eax, dword ptr [{cell:#x}]'),('mov','eax, dword ptr [eax]'),('call',hex(free)),
        ('mov',f'eax, dword ptr [{cell:#x}]'),('xor','edx, edx'),('mov','dword ptr [eax], edx')]
    assert reloc.get(start+1)==reloc.get(start+13)==3
    return dict(cell=cell,storage=storage,storage_width=4,class_vmt=class_vmt,
                init_store=init+0x100,done_store=done+0x28)


def metrics_cell(pe, cell, reloc, storage, init, stub):
    assert pointer_cell(pe,cell,reloc)==storage
    assignment=init+15
    raw=image_bytes(pe,assignment,10)
    assert raw[:2]==bytes.fromhex('c705') and PROP.ptr(pe,assignment+2)==storage
    assert PROP.ptr(pe,assignment+6)==stub and reloc.get(assignment+2)==reloc.get(assignment+6)==3
    start=stub+0x22
    instructions=decode(image_bytes(pe,start,12),start)
    assert [(i.mnemonic,i.op_str) for i in instructions]==[
        ('mov',f'dword ptr [{storage:#x}], eax'),('push','ebx'),('call',f'dword ptr [{storage:#x}]')]
    assert reloc.get(start+1)==reloc.get(start+8)==3
    name=PROP.ptr(pe,stub+0x11)
    assert reloc.get(stub+0x11)==3 and image_bytes(pe,name,17)==b'GetSystemMetrics\0'
    return dict(cell=cell,storage=storage,storage_width=4,stdcall='function(Integer): Integer',
                initialization=assignment,rebind_instruction=start,stub=stub)


def cursor_lookup(native,compiled,at,upper):
    """Verify both complete register-ABI implementations of the cursor lookup."""
    target=0x47A798
    raw,native_graph=vcl.prior.managed.bounded(native,target,0x47A7D4,0)
    code,compiled_graph=vcl.prior.managed.bounded(compiled,at,upper,0)
    assert raw.hex()==(
        '5133c983faff742f8b485c890c24eb088b0c248b09890c24833c240074088b0c243b510475ea'
        '833c240075058b4860eb068b04248b48088bc15ac3')
    assert code.hex()=='33c983faff741c8b485ceb028b0985c974053b510475f585c975058b4860eb038b49088bc1c3'
    return dict(native_graph=native_graph,compiled_graph=compiled_graph,native_bytes=len(raw),compiled_bytes=len(code),
                self_register='EAX',index_register='EDX',result_register='EAX',result_type='HCURSOR',
                cursor_list_offset=92,default_cursor_offset=96,node_next_offset=0,node_index_offset=4,
                node_handle_offset=8,cr_none=-1,source_credit=0)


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
    gaps = [(a['end'],b['start']) for method in methods
            for a,b in zip(method['native_chunks'],method['native_chunks'][1:])]
    incoming = GEOMETRY.possible_incoming(native,gaps)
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
        raw,graph = vcl.prior.managed.bounded(native,va,upper,FINALLY)
        assert len(raw)==size and sha(raw)==method['native_sha256']
        padding = image_bytes(native,end,upper-end).hex() if upper>end else ''
        assert padding==method['padding'] and upper-end<=2
        missing = [(a['end'],b['start']) for a,b in zip(chunks,chunks[1:])]
        expected_gaps = [(frame['handler'],frame['continuation']) for frame in graph['frames']]
        assert missing==expected_gaps and chunks[0]['start']==va and chunks[-1]['end']==end
        frame_entries = []
        for low,high in missing:
            assert not incoming[low]
            actual = {(at,target) for at,kind in reloc.items()
                      if kind==3 and low<=(target:=PROP.ptr(native,at))<high}
            frame,=[f for f in graph['frames'] if f['handler']==low]
            assert actual=={(frame['registration']+4,low)}
            frame_entries.extend(sorted(actual))
        assert method['dispatch']=='named'
        indexed = sum(c['end']-c['start'] for c in chunks)
        rows.append(dict(method,native=raw.hex(),native_graph=graph,
                         boundary=dict(next_entry=upper,finally_entries=frame_entries),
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

    owners=code_symbols(map_text,compiled,'Controls',allow_methods=True)
    forms_owners=code_symbols(map_text,compiled,'Forms',allow_methods=True)
    relc,reln=relocation_types(compiled),relocation_types(native)
    assert class_pair('TDragImageList',124)[1]==0x4880B8
    screen_compiled,screen_native=class_pair('TScreen',160)
    assert screen_native==0x4730AC
    def cell_pair(target,variable):
        compiled_storage=address(variable,2)
        left,right=(address_fields(decode(blob,base),base,pe)
                    for blob,base,pe in ((code,at,compiled),(raw,va,native)))
        cells={a.target for a,b in zip(left,right) if b.target==target and a.offset==b.offset
               and a.kind==b.kind=='image_memory' and a.read_width==b.read_width==4}
        compiled_cell,=cells
        assert PROP.ptr(compiled,compiled_cell)==compiled_storage
        return compiled_cell,compiled_storage

    fch=address('System.@HandleFinally')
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
        code,graph = vcl.prior.managed.bounded(compiled,at,owners[at]['upper_bound'],fch)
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
                elif kind=='import_thunk':
                    symbol,dll,name=args
                    ca=address(symbol)
                    evidence=import_identity(native,compiled,symbol,ca,target,dll,name)
                elif kind=='retained_cursor_lookup':
                    symbol,=args
                    ca=address(symbol)
                    evidence=cursor_lookup(native,compiled,ca,forms_owners[ca]['upper_bound'])
                elif kind=='screen_cell':
                    ca,storage=cell_pair(target,'Forms.Screen')
                    n=screen_cell(native,target,reln,screen_native,0x479FA4,0x497140,0x4970B8,0x404574)
                    c=screen_cell(compiled,ca,relc,screen_compiled,address('Forms.TScreen.Create'),
                                  address('Controls.InitControls'),address('Controls.DoneControls'),
                                  address('System.TObject.Free'))
                    assert n['storage']==0x900038 and c['storage']==storage
                    evidence=dict(native=n,compiled=c,variable='Forms.Screen')
                elif kind=='multimon_metrics_cell':
                    ca,storage=cell_pair(target,'MultiMon.GetSystemMetrics')
                    n=metrics_cell(native,target,reln,0x8FFDB0,0x439E74,0x439880)
                    c=metrics_cell(compiled,ca,relc,storage,address('MultiMon.InitMultiMonStubs'),
                                   address('MultiMon._GetSystemMetrics'))
                    evidence=dict(native=n,compiled=c,variable='MultiMon.GetSystemMetrics')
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
    source=recover/CARRIER/'Controls.pas'
    data=source.read_text(encoding='latin1')
    for row in rows:
        body,=re.findall(rf'(?ims)^(?:procedure|function) {re.escape(row["method"])}\b.*?(?=^end;)',data)
        assert not re.search(r'(?im)^\s*(asm|assembler)\b',body)
    indexed_seed,=[r for r in manifest['pascal_layers'] if r.get('module')=='vcl-control-alignment']
    sources=[recover/r['path'] for r in indexed_seed['sources']]
    seed=indexed_seed
    inherited=read(SEED/'inputs-sha256.json')
    forms=recover/CARRIER/'Forms.pas'
    multimon=recover/CARRIER/'MultiMon.pas'
    forms_data=forms.read_text(encoding='latin1')
    metrics_data=multimon.read_text(encoding='latin1')
    assert 'Screen: TScreen;' in forms_data
    assert 'function TScreen.GetCursors(Index: Integer): HCURSOR;' in forms_data
    assert 'Screen := TScreen.Create(nil);' in data and 'Screen.Free;' in data and 'Screen := nil;' in data
    assert 'TGetSystemMetrics = function(nIndex: Integer): Integer; stdcall;' in metrics_data
    assert '@GetSystemMetrics := @_GetSystemMetrics;' in metrics_data
    assert "@GetSystemMetrics := InitAnApi(mmGetSystemMetrics, @GetSystemMetrics, 'GetSystemMetrics');" in metrics_data
    paths={HERE/'verify.py',contract_file,SEED/'inputs-sha256.json',PARENT/'verify.py',*sources}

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
    settings=vcl.settings(manifest)
    settings.update({key:seed[key] for key in ('source_directory','unit_directories','entry_point','output_image')})
    compiled=vcl.base.carrier_compile.compile_carrier(out,settings)
    assert any(p.stat().st_size>1024 for p in out.rglob('Controls.dcu'))
    report=prove(native,compiled,(out/CARRIER/'build/VCLProbe142.map').read_text(),manifest,rows)
    encoded=vcl.ENC(report)
    (out/'proof.json').write_bytes(encoded)
    assert pins()==before
    layer=PROP.core.base.carrier.base.shared.layer_for(seed,native,manifest,report['functions'])
    layer.update(module=MODULE,claim=contract['claim'])
    for row in layer['functions']:
        row['unit']='Controls'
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
