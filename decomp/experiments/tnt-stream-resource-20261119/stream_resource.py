"""Verify BOM stream ownership, resource loading and Delphi code-page state."""
from pathlib import Path
import re

from capstone.x86_const import X86_OP_MEM
from address_link import relocation_types
from trial import read, require, v


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
PREVIOUS = BASE/'tnt-string-list-20261119'
LIST_PATH = PREVIOUS/'string_list.py'
LIST = v.load('_tnt_string_error_dependencies',LIST_PATH)
REG = LIST.REG
CLASS_FILE = v.D/'recovered/pascal-fast-tnt-112/TntClasses.pas'
ACCEPTED = BASE/'fast-tnt-112/proof.json'
FILE_CTOR = BASE/'tnt-file-primitives-20261119/proof.json'
INPUTS = (Path(__file__).resolve(),LIST_PATH,PREVIOUS/'proof.json',ACCEPTED,FILE_CTOR,*LIST.INPUTS)

RESOURCE_ERROR = 0x8D72EC
KERNEL = 0x404D1C
FRAMES = {
    0x8D58AC: ((0x1B,0x14F,0x153,0x175,0x17C),
               (0x31,0x132,0x136,0x143,0x14A)),
    0x8E4518: ((0x2B,0xE5,0xE9,0xF9,0x100),),
}


def owned_source(source_check,path,item,map_text,compiled):
    ca,size = item['compiled_va'],item['size']
    if item['va']!=RESOURCE_ERROR:
        return source_check.source_owner(path.parent,item['symbol'],map_text,compiled,ca,size)
    source = path.read_text(encoding='latin1')
    declaration = item['declaration']
    start = source.index(declaration,source.lower().index('\nimplementation'))
    match = re.match(re.escape(declaration)+r'\s*begin\s*Error\(WideLoadResString\(Msg\), Data\);\s*end;',
                     source[start:])
    require(match,'PResStringRec overload must be the complete Pascal wrapper')
    lo = source.count('\n',0,start)+1
    hi = source.count('\n',0,start+match.end())+1
    lines = [line for address,line in v.scene.line_table(map_text,compiled,'TntWideStrings')
             if ca<=address<ca+size]
    require(lines and all(lo<=line<=hi for line in lines),'MAP does not select the PResStringRec overload')
    return dict(file=path.name,first_line=lo,end_line=hi,declaration=declaration)


def stream_slots(compiled,native,mapped):
    for klass,method,slot,va in (
        ('TAnsiStringsForWideStringsAdapter','AdapterCodePage',140,0x8D5410),
        ('TTntStrings','LoadFromFile',108,0x8D5830),
        ('TTntStrings','LoadFromStream_BOM',132,0x8D58AC),
    ):
        ca, = mapped[1,('TntClasses.'+klass+'.'+method).casefold()]
        cv,nv = v.s.class_identity(compiled,native,klass)
        for pe,vm,at in ((compiled,cv,ca),(native,nv,va)):
            require(relocation_types(pe).get(vm+slot)==3 and v.s.ptr(pe,vm+slot)==at,
                    'VMT source override differs: '+method)
        yield ca,va,dict(kind='Same Delphi class and virtual method slot',name=klass,slot=slot)
    cv,nv = v.s.class_identity(compiled,native,'TTntFileStream')
    cell = v.scene.class_cell(compiled,cv-76,native,nv-76)
    require(cell and nv-76==0x8D4230,'TTntStrings file stream class differs')
    yield cv-76,nv-76,cell


def prior_stream_methods(compiled,native,mapped):
    for proof,va,name in (
        (ACCEPTED,0x8D6624,'TntClasses.AutoDetectCharacterSet'),
        (ACCEPTED,0x8D70FC,'TntWideStrings.TWideStrings.BeginUpdate'),
        (ACCEPTED,0x8D71B8,'TntWideStrings.TWideStrings.EndUpdate'),
        (ACCEPTED,0x8E5014,'TntSystem.StrSwapByteOrder'),
        (FILE_CTOR,0x8D5214,'TntClasses.TTntFileStream.Create'),
    ):
        row, = (r for r in read(proof)['functions'] if r['va']==va)
        require(row.get('map_symbol',row.get('symbol')).casefold()==name.casefold()
                and row['status']=='full_pascal_exact','Accepted TNT stream binding differs')
        ca, = mapped[1,name.casefold()]
        raw = v.image_bytes(native,va,row['size'])
        require(v.sha(raw)==row['native_sha256'],'Accepted TNT stream bytes changed: '+name)
        yield ca,va,dict(kind='Accepted named stream, BOM or update routine',symbol=name,
                         native_sha256=v.sha(raw),size=len(raw))


def code_page(compiled,native,mapped):
    source = LIST.SYSTEM.read_text(encoding='latin1')
    require('Result := GDefaultSystemCodePage;' in source and
            'GDefaultSystemCodePage := StartupDefaultUserCodePage;' in source and
            'GDefaultSystemCodePage := CP_THREAD_ACP' in source, 'Code page reader or initializer changed')
    c_slot, = mapped[2,'tntsystem.gdefaultsystemcodepage']
    ca, = mapped[1,'tntsystem.defaultsystemcodepage']
    records = []
    for pe,getter,slot,store,thread_store in (
        (compiled,ca,c_slot,0x4833FA,0x4834DF),
        (native,0x8E4510,0x905CDC,0x8E513E,0x8E5223),
    ):
        relocs = relocation_types(pe)
        require(v.image_bytes(pe,getter,6)==b'\xa1'+slot.to_bytes(4,'little')+b'\xc3'
                and relocs.get(getter+1)==relocs.get(store)==relocs.get(thread_store)==3
                and v.image_bytes(pe,store-6,1)==b'\xa1' and v.image_bytes(pe,store-1,1)==b'\xa3'
                and relocs.get(store-5)==3 and v.s.ptr(pe,store)==slot and v.s.ptr(pe,thread_store)==slot
                and v.image_bytes(pe,thread_store-2,2)==b'\xc7\x05'
                and v.image_bytes(pe,thread_store+4,4)==b'\x03\0\0\0',
                'Default code page must read the same startup-initialized and CP_THREAD_ACP slot')
        data = pe.get_section_by_rva(slot-pe.OPTIONAL_HEADER.ImageBase)
        require(data.Characteristics&0x80000000 and not data.Characteristics&0x20000000,
                'Default code page is not writable data')
        records.append(dict(getter=getter,storage=slot,from_startup=store,thread_page=thread_store))
    yield c_slot,0x905CDC,dict(kind='TNT default code page storage and its startup writes',records=records)
    yield ca,0x8E4510,dict(kind='Complete Delphi code page load and return',records=records)


def cleanup_graph(pe,at,size,frame_shapes,handler):
    code,fields = REG.code_fields(pe,at,size)
    relocs = relocation_types(pe)
    fs = set()
    frames = []
    for register,unlink,resume,target,continuation in frame_shapes:
        require(code[register-4:register]==bytes.fromhex('33c05568')
                and code[unlink-5:unlink+4]==bytes.fromhex('33c05a595964891068')
                and code[register+4:register+10]==bytes.fromhex('64ff30648920')
                and relocs.get(at+register)==relocs.get(at+resume)==3,
                'Delphi stream registration or unlink differs')
        require(fields[register].target==at+target and fields[resume].target==at+continuation
                and code[target-1:target+1]==b'\xc3\xe9'
                and fields[target+1].target==handler and code[target+5]==0xEB
                and fields[target+6].target==at+resume+4 and continuation==target+7,
                'Delphi stream cleanup entry or original handler differs')
        fs.update((register+4,register+7,unlink))
        frames.append(dict(registration=at+register-4,unlink=at+unlink,cleanup=at+resume+4,
                           handler=at+target,continuation=at+continuation))
    decoded = v.decode(code,at)
    actual = {ins.address-at for ins in decoded if any(o.type==X86_OP_MEM and o.mem.segment for o in ins.operands)}
    require(actual==fs and code[-1:]==b'\xc3','Unexpected segment access or terminal')
    if len(frames)==2:
        require(frames[0]['registration']<frames[1]['registration']<frames[1]['unlink']<
                frames[1]['continuation']<frames[0]['unlink'],'Inner stream cleanup must finish before outer release')
    return code,dict(end=at+len(code),frames=frames,instruction_sizes=[i.size for i in decoded])


def prove_owner(item,compiled,native,ca,bounds,mapped,index,pairs):
    va,size = item['va'],item['size']
    if va not in FRAMES:
        return REG.prove_owner(item,compiled,native,ca,bounds,mapped,index,pairs)
    chunks = index['ranges'].get(str(va),{}).get('chunks',[])
    require(item['native_chunks']==chunks and item['native_bound']==va+size
            and ca+size<=bounds[ca]['upper_bound']
            and not any(c['start']<va+size and va<c['end'] for k,row in index['ranges'].items()
                        if int(k)!=va for c in row['chunks']),'Stream cleanup range crosses a distinct owner')
    handler, = mapped[1,'system.@handlefinally']
    code,graph = cleanup_graph(compiled,ca,size,FRAMES[va],handler)
    raw,native_graph = cleanup_graph(native,va,size,FRAMES[va],KERNEL)
    patches = v.prove_body(code,ca,compiled,raw,va,native,pairs,finally_handlers=(KERNEL,))
    indexed = sum(c['end']-c['start'] for c in chunks)
    symbol = item['symbol']
    proof = dict(symbol=symbol,map_symbol=symbol,name=symbol.partition('.')[2],va=va,compiled_va=ca,size=size,
                 indexed_bytes=indexed,outside_index_bytes=size-indexed,native_chunks=chunks,profile='ordinary',
                 status='full_pascal_exact',code=code.hex(),native=raw.hex(),compiled_sha256=v.sha(code),
                 native_sha256=v.sha(raw),patches=patches,graph=graph,native_graph=native_graph,
                 compiled_finally_handlers=[handler],instruction_sizes=graph['instruction_sizes'])
    require(v.replay_link(code,ca,compiled,va,v.proof(proof))==raw,'Complete stream source replay differs')
    return proof


def bindings(compiled,native,mapped,idr,map_text,pairs,index):
    yield from stream_slots(compiled,native,mapped)
    yield from prior_stream_methods(compiled,native,mapped)
    yield from LIST.retained(compiled,native,mapped)
    yield from code_page(compiled,native,mapped)
    for ca,va,evidence in LIST.resource_loader(compiled,native,mapped,idr,pairs,index):
        for patch in evidence['patches']:
            if patch['evidence']=='pinned_symbol_binding':
                source,target=patch['compiled_target'],patch['native_target']
                require(pairs.setdefault(source,target)==target,'Resource resolver address changed')
        yield ca,va,evidence
    yield from LIST.errors(compiled,native,mapped,idr,pairs,index)
