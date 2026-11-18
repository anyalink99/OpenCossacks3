"""Verify Delphi image-list creation, dimensions and resource-backed errors."""
import argparse
from collections import defaultdict
import importlib.util
import json
from pathlib import Path
import re
import shutil
import tempfile

HERE = Path(__file__).resolve().parent
DRAG = HERE.parent/'vcl-listview-drag-images-20261118'
spec = importlib.util.spec_from_file_location('_imagelist_handle_contract',DRAG/'verify.py')
drag = importlib.util.module_from_spec(spec)
spec.loader.exec_module(drag)
from address_link import decode, image_bytes, relocation_types, replay_link, resource_string_identity
from capstone.x86_const import X86_OP_MEM
from graph_link import code_symbols

D, ROOT, vcl, read, sha = drag.D, drag.ROOT, drag.vcl, drag.read, drag.sha
PROP, FINALLY = drag.PROP, drag.FINALLY
MODULE = 'imagelist-construction'
REPORT = HERE.relative_to(ROOT).as_posix()+'/proof.json'
CARRIER = 'pascal-imagelist-construction'
ENTRY = 'ImageListCreationProbe.dpr'
CONSTS = D/'reference/delphi7/Source/Vcl/Consts.pas'
SYSTEM = D/'reference/delphi7/Source/Rtl/Sys/System.pas'
SYSINIT = D/'reference/delphi7/Source/Rtl/Sys/SysInit.pas'
OBSERVATIONS = drag.workarea.queries.OBSERVATIONS
RTL = drag.CATALOG
HINSTANCE = 0x8FD668
IMAGE_LIST_VMT = 0x488184


def property_role(name):
    return dict(unit='Controls',cls='TImageList',property=name,accessor='set',property_type=[1,'Integer'])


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
    data = {r['record_id']:r for r in read(OBSERVATIONS)['records']}
    reloc = relocation_types(native)
    rows = []
    for method in methods:
        va,size = method['va'],method['size']
        entry = data[method['observation']]
        assert entry['source']=='idr' and entry['offset_consistent'] and entry['valid_name']
        assert (entry['address'],entry['name'])==(va,method['symbol'])
        assert not any(va<r['address']<va+size for r in data.values())
        chunks = index['ranges'].get(str(va),{}).get('chunks',[])
        assert chunks==method['native_chunks']
        raw,graph = vcl.prior.managed.bounded(native,va,va+size,FINALLY)
        assert len(raw)==size and sha(raw)==method['native_sha256']
        dispatch = method['dispatch']
        boundary = dict(dispatch=dispatch)
        if dispatch=='rtti':
            assert not chunks and PROP.ptr(native,IMAGE_LIST_VMT-40)==128
            target,cell = PROP.property_slot(native,IMAGE_LIST_VMT,property_role(method['property']),reloc)
            assert target==va
            boundary['rtti_cell']=cell
        else:
            assert chunks==[dict(start=va,end=va+size)] and entry['index_owners']==[va]
            if dispatch=='vmt':
                cell=0x47E010+method['offset']
                assert reloc.get(cell)==3 and PROP.ptr(native,cell)==va
                boundary['vmt_cell']=cell
        rows.append(dict(method,native=raw.hex(),native_graph=graph,boundary=boundary,
                         indexed_bytes=size if chunks else 0,outside_index_bytes=0 if chunks else size))
    return rows


def import_identity(native,compiled,symbol,at,va,dll,name):
    bound,proof=vcl.prior.terminals(compiled,native,{symbol:at},dict(terminals=[
        dict(symbol=symbol,va=va,evidence=[dict(kind='complete6byte_import_thunk_identity',dll=dll,entry=name)])]))
    assert bound=={at:va}
    return proof


def resource_module(native,compiled,compiled_module):
    for pe,at in ((native,HINSTANCE),(compiled,compiled_module)):
        sec=pe.get_section_by_rva(at-pe.OPTIONAL_HEADER.ImageBase)
        assert sec.Name.rstrip(b'\0')==b'BSS' and sec.Characteristics&0x80000000
    init,_=vcl.prior.managed.bounded(native,0x407D98,0x407DD9,0)
    instructions={i.address:i for i in decode(init,0x407D98)}
    assert [(instructions[a].mnemonic,instructions[a].op_str) for a in (0x407DA2,0x407DA4,0x407DA9)]==[
        ('push','0'),('call','0x407cd4'),('mov','dword ptr [0x8fd668], eax')]
    reloc=relocation_types(native)
    assert reloc.get(0x407DAA)==reloc.get(0x407CD6)==3
    thunk=image_bytes(native,0x407CD4,6)
    assert thunk[:2]==b'\xff\x25'
    assert vcl.prior.imports(native)[int.from_bytes(thunk[2:],'little')]==('kernel32.dll','GetModuleHandleA')
    return dict(native=HINSTANCE,compiled=compiled_module,initialization_instruction=0x407DA9,storage_width=4)


def descriptor(pe,cell,module,text,relocations):
    assert relocations.get(cell)==3
    section=pe.get_section_by_rva(cell-pe.OPTIONAL_HEADER.ImageBase)
    assert section.Name.rstrip(b'\0')==b'DATA'
    record=PROP.ptr(pe,cell)
    owner, texts=resource_string_identity(pe,record)
    assert owner==module and set(texts.values())=={text}
    return dict(cell=cell,record=record,identifier=PROP.ptr(pe,record+4),module=owner,texts=dict(sorted(texts.items())))


def runtime_boundary(native,compiled,map_text,address,target,symbol,labels):
    at=address(symbol)
    upper=drag.workarea.queries.geometry.previous.runtime_bound(compiled,map_text,at)
    if target==0x404544:
        assert labels['system.tobject.create']=={target}
        assert at+32<=upper
        code,raw=image_bytes(compiled,at,32),image_bytes(native,target,32)
        bindings={}
        for name,va in (('System.@ClassCreate',0x4048EC),('System.@AfterConstruction',0x404944)):
            assert labels[name.lower()]=={va}
            bindings[address(name)]=va
        patches=vcl.base.p.prove_body(code,at,compiled,raw,target,native,bindings)
        assert {r['native_target'] for r in patches if r['evidence']=='pinned_symbol_binding'}==set(bindings.values())
        return at,dict(kind='retained_constructor_abi',size=32,patches=patches,source_credit=0)

    assert target==0x407AE0 and labels['system.loadstr']=={target}
    raw,gn=vcl.prior.managed.bounded(native,target,target+87,0)
    code,gc=vcl.prior.managed.bounded(compiled,at,upper,0)
    assert (len(raw),len(code))==(87,86)
    calls=(('System.FindResourceHInstance',0x406F64),('System.LoadString',0x4013D0),
           ('System.@LStrFromPCharLen',0x4054F0),('System.@LStrFromPChar',0x4055F8))
    for name,va in (calls[0],calls[2],calls[3]):
        assert labels[name.lower()]=={va}
    import_identity(native,compiled,'System.LoadString',address('System.LoadString'),0x4013D0,'user32.dll','LoadStringA')

    def shape(blob,start,callees,space,native_probe):
        instructions=list(decode(blob,start))
        if native_probe:
            spill=instructions.pop(3)
            assert (spill.address-start,spill.mnemonic,spill.op_str)==(8,'push','eax')
        positions={i.address:k for k,i in enumerate(instructions)}
        edges={dest:k for k,dest in enumerate(callees)}
        result=[]
        for i in instructions:
            a=i.op_str
            if i.mnemonic=='call':
                a=f'terminal:{edges[i.operands[0].imm]}'
            elif i.mnemonic in ('je','jge','jmp'):
                a=f'instruction:{positions[i.operands[0].imm]}'
            elif i.mnemonic=='add' and a.startswith('esp, '):
                opening=0x100000000-space+(4 if native_probe else 0)
                assert i.operands[1].imm in (opening,space)
                a='esp, scratch'
            elif i.mnemonic=='push' and a==hex(space):
                a='scratch_capacity'
            result.append((i.mnemonic,a))
        return result

    a=shape(code,at,[address(s) for s,_ in calls],1024,False)
    b=shape(raw,target,[va for _,va in calls],4096,True)
    assert a==b
    return at,dict(kind='retained_resource_loader_abi',native_graph=gn,compiled_graph=gc,
                   native_buffer=4096,compiled_buffer=1024,dependencies=list(calls),source_credit=0)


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
    labels=defaultdict(set)
    for r in read(OBSERVATIONS)['records']:
        if r['source']=='idr' and r['valid_name'] and r['offset_consistent']:
            labels[r['name'].lower()].add(r['address'])
    modules=resource_module(native,compiled,address('SysInit.HInstance',2))
    cc,nc=class_pair('TCustomImageList',104)
    ic,ni=class_pair('TImageList',128)
    assert nc==0x47E010 and ni==IMAGE_LIST_VMT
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
        code,graph=vcl.prior.managed.bounded(compiled,at,owners[at]['upper_bound'],fch)
        raw=bytes.fromhex(row['native'])
        fields=defaultdict(set)
        for i,j in zip(decode(code,at),decode(raw,va)):
            assert (i.address-at,i.size)==(j.address-va,j.size)
            for a,b in zip(i.operands,j.operands):
                if a.type==b.type==X86_OP_MEM and a.size==b.size==4 and i.disp_size==j.disp_size==4:
                    fields[b.mem.disp&0xffffffff].add(a.mem.disp&0xffffffff)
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
                elif kind=='helper':
                    ca,evidence=runtime_boundary(native,compiled,map_text,address,target,args[0],labels)
                elif kind=='resource':
                    ca,=fields[target]
                    identifier,text=args
                    a=descriptor(compiled,ca,modules['compiled'],text,relc)
                    b=descriptor(native,target,modules['native'],text,reln)
                    assert a['texts']==b['texts'] and len(text)<1024
                    evidence=dict(name=identifier,compiled=a,native=b,source_data_installed=False)
                elif kind=='mask_table':
                    a=drag.workarea.queries.layout.table(compiled,code,at,[0,1])
                    b=drag.workarea.queries.layout.table(native,raw,va,[0,1],target=target)
                    assert a['width']==b['width']==8
                    ca=a['address']
                    evidence=dict(compiled=a,native=b,source_data_installed=False)
                else:
                    raise ValueError(f'Unknown relocation boundary {kind}')
                boundaries[target]=dict(kind=kind,arguments=args,compiled_va=ca,native_va=target,evidence=evidence)
            assert ca not in known
            known[ca]=target
        slot=None
        if row['dispatch']=='rtti':
            emitted,slot=PROP.property_slot(compiled,ic,property_role(row['property']),relc)
            assert emitted==at
        if row['dispatch']=='vmt':
            slot=cc+row['offset']
            assert relc.get(slot)==3 and PROP.ptr(compiled,slot)==at
        patches=vcl.base.p.prove_body(code,at,compiled,raw,va,native,known,finally_handlers=(FINALLY,))
        assert {r['native_target'] for r in patches if r['evidence']=='pinned_symbol_binding'}==set(known.values())
        link=dict(row,name=row['method'],map_symbol=row['symbol'],compiled_va=at,code=code.hex(),
                  compiled_sha256=sha(code),graph=graph,patches=patches,compiled_entry_cell=slot,
                  instruction_sizes=[i.size for i in decode(code,at)],
                  compiled_finally_handlers=[fch] if graph['frames'] else [],status='full_pascal_exact')
        assert replay_link(code,at,compiled,va,vcl.proof(link))==raw
        results.append(link)
    size,indexed=sum(r['size'] for r in results),sum(r['indexed_bytes'] for r in results)
    return dict(schema=1,module=MODULE,functions=results,matched_count=len(results),full_native_bytes=size,
                indexed_bytes=indexed,outside_index_bytes=size-indexed,
                abi=dict(boundaries=list(boundaries.values()),resource_module=modules),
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
    entry=recover/CARRIER/ENTRY
    data=source.read_text(encoding='latin1')
    constants=CONSTS.read_text(encoding='latin1')
    assert 'function LoadResString(ResStringRec: PResStringRec): string;' in SYSTEM.read_text(encoding='latin1')
    assert 'HInstance: LongWord;' in SYSINIT.read_text(encoding='latin1')
    for row in rows:
        body,=re.findall(rf'(?ims)^(?:procedure|function) {re.escape(row["method"])}\b.*?(?=^end;)',data)
        assert not re.search(r'(?im)^\s*(asm|assembler)\b',body)
        for _,kind,*details in row['dependencies']:
            if kind=='resource':
                name,text=details
                assert name in body and re.search(rf"(?m)^\s*{name}\s*=\s*'{text}';",constants)
            if kind=='mask_table':
                assert 'Mask: array[Boolean] of Longint = (0, ILC_MASK);' in body

    seed,=[r for r in manifest['pascal_layers'] if r.get('module')==drag.workarea.queries.MODULE]
    sources=[recover/r['path'] for r in seed['sources'] if not r['path'].endswith('.dpr')]+[entry]
    inherited=read(DRAG/'inputs-sha256.json')
    paths={HERE/'verify.py',contract_file,DRAG/'inputs-sha256.json',CONSTS,SYSTEM,SYSINIT,*sources}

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
