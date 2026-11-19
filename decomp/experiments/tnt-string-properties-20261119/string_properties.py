"""Verify serialized TNT string properties, callback and stream ownership."""
from pathlib import Path

from capstone.x86_const import X86_OP_MEM

from address_link import relocation_types
from trial import read, require, v


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
STREAM_PATH = BASE/'tnt-stream-resource-20261119/stream_resource.py'
STREAM = v.load('_tnt_property_cleanup',STREAM_PATH)
REG = STREAM.REG
SOURCE = v.D/'recovered/pascal-fast-tnt-112/TntClasses.pas'
LEGACY = BASE/'unicode-ui-20261116/proof.json'
UTF7 = BASE/'fast-tnt-125/proof.json'
UTF8 = BASE/'fast-tnt-118/proof.json'
INPUTS = (Path(__file__).resolve(),STREAM_PATH,SOURCE,LEGACY,UTF7,UTF8,*STREAM.INPUTS)
FRAMES = {
    0x8D5A30: ((0x16,0x11A,0x11E,0x150,0x157),
               (0x85,0xFD,0x101,0x10E,0x115)),
    0x8D5B8C: ((0x14,0xC0,0xC4,0xDE,0xE5),
               (0x3E,0x84,0x88,0x95,0xB3)),
    0x8D5C78: ((0x14,0xCC,0xD0,0xEA,0xF1),
               (0x4A,0x90,0x94,0xA1,0xBF)),
}


def virtual_slots(compiled,native,mapped):
    cv,nv = v.s.class_identity(compiled,native,'TTntStrings')
    for method,slot,va in (('DefineProperties',4,0x8D5788),
                           ('SaveToFile',120,0x8D5D70),('SaveToStream_BOM',136,0x8D5DD8)):
        ca, = mapped[1,('TntClasses.TTntStrings.'+method).casefold()]
        for pe,vm,address in ((compiled,cv,ca),(native,nv,va)):
            require(relocation_types(pe).get(vm+slot)==3 and v.s.ptr(pe,vm+slot)==address,
                    'TTntStrings VMT entry differs: '+method)
        yield ca,va,dict(kind='Same TTntStrings virtual method entry',method=method,slot=slot)


def property_slots(compiled,native,mapped):
    source = SOURCE.read_text(encoding='latin1')
    root, = mapped[1,'tntclasses.ttntstrings.defineproperties']
    cfields = REG.code_fields(compiled,root,94)[1]
    nfields = REG.code_fields(native,0x8D5788,94)[1]
    for text,reader,read_at,n_reader,va,name_at,writer_source in (
        ('WideStrings','ReadData',0x12,0x8D5A30,0x8D57F0,0x1D,'nil'),
        ('WideStringsW','ReadDataUTF8',0x2A,0x8D5C78,0x8D5804,0x35,'nil'),
        ('WideStrings_UTF7','ReadDataUTF7',0x42,0x8D5B8C,0x8D581C,0x4F,'WriteDataUTF7'),
    ):
        require(f"Filer.DefineProperty('{text}', {reader}, {writer_source}, False);" in source,
                'Delphi property stream callback declaration differs')
        symbol = 'TntClasses.TTntStrings.'+reader
        ca, = mapped[1,symbol.casefold()]
        require(cfields[read_at].kind==nfields[read_at].kind=='image_immediate'
                and cfields[read_at].target==ca and nfields[read_at].target==n_reader,
                'Serialized property reader pointer differs')
        raw = text.encode('ascii')
        string_record = b'\xff'*4+len(raw).to_bytes(4,'little')+raw+b'\0'
        literal = cfields[name_at].target
        require(cfields[name_at].kind==nfields[name_at].kind=='image_immediate'
                and nfields[name_at].target==va
                and v.image_bytes(compiled,literal-8,len(string_record))
                ==v.image_bytes(native,va-8,len(string_record))==string_record,
                'Complete Delphi property name differs')
        yield literal,va,dict(kind='Complete Delphi static property name',text=text)
        yield ca,n_reader,dict(kind='Checked DefineProperty callback for reader',property_name=text,operand=read_at)

    writer, = mapped[1,'tntclasses.ttntstrings.writedatautf7']
    require(cfields[0x48].kind==nfields[0x48].kind=='image_immediate'
            and cfields[0x48].target==writer and nfields[0x48].target==0x8D5E5C,
            'Serialized UTF-7 property writer pointer differs')
    yield writer,0x8D5E5C,dict(kind='Checked DefineProperty callback for writer',property_name='WideStrings_UTF7',operand=0x48)


def retained_encoders(compiled,native,mapped):
    for path,va,symbol in ((LEGACY,0x8D4888,'TntClasses.ReaderNeedsUtfHelp'),
                            (UTF7,0x8E4D40,'TntSystem.UTF7ToWideString'),
                            (UTF7,0x8E4C4C,'TntSystem.WideStringToUTF7'),
                            (UTF8,0x8E4638,'TntSystem.UTF8ToWideString')):
        row, = (row for row in read(path)['functions'] if row['va']==va)
        ca, = mapped[1,symbol.casefold()]
        raw = v.image_bytes(native,va,row['size'])
        require(row.get('map_symbol',row.get('symbol')).casefold()==symbol.casefold()
                and row['status']=='full_pascal_exact' and v.sha(raw)==row['native_sha256'],
                'Accepted stream encoder or reader helper differs')
        yield ca,va,dict(kind='Previously accepted named Pascal streaming helper',
                         symbol=symbol,size=len(raw),native_sha256=v.sha(raw))


def utf_reader_graph(pe,at,size,shapes,handler,read_list_end):
    code,fields = REG.code_fields(pe,at,size)
    relocs = relocation_types(pe)
    frames = []
    fs = set()
    for register,unlink,resume,target,continuation in shapes:
        require(code[register-4:register]==bytes.fromhex('33c05568')
                and code[register+4:register+10]==bytes.fromhex('64ff30648920')
                and code[unlink-5:unlink+4]==bytes.fromhex('33c05a595964891068')
                and relocs.get(at+register)==relocs.get(at+resume)==3,
                'UTF reader FS registration or unlink differs')
        require(fields[register].target==at+target and fields[resume].target==at+continuation
                and code[target-1:target+1]==b'\xc3\xe9' and code[target+5]==0xEB
                and fields[target+1].target==handler and fields[target+6].target==at+resume+4,
                'UTF reader handler, cleanup or continuation differs')
        fs.update((register+4,register+7,unlink))
        frames.append(dict(registration=at+register-4,unlink=at+unlink,
                           cleanup=at+resume+4,handler=at+target,continuation=at+continuation))
    _,_,_,inner,join = shapes[1]
    alternate = inner+7
    require(join==alternate+0x17 and code[alternate:alternate+6]==bytes.fromhex('8d55ec8b45f8')
            and code[join-4:join]==bytes.fromhex('84c074e9')
            and REG.direct_call(pe,at+join+3)==read_list_end and join<shapes[0][1],
            'UTF reader cleanup must skip the alternate ReadString loop and rejoin at ReadListEnd')
    decoded = v.decode(code,at)
    actual = {i.address-at for i in decoded if any(o.type==X86_OP_MEM and o.mem.segment for o in i.operands)}
    require(actual==fs and code[-1:]==b'\xc3','Unexpected UTF reader segment access or terminal')
    return code,dict(end=at+size,frames=frames,instruction_sizes=[i.size for i in decoded],
                     alternate=at+alternate,read_list_end_join=at+join)


def prove_owner(item,compiled,native,ca,bounds,mapped,index,pairs):
    va,size = item['va'],item['size']
    if va not in FRAMES:
        return REG.prove_owner(item,compiled,native,ca,bounds,mapped,index,pairs)
    chunks = index['ranges'].get(str(va),{}).get('chunks',[])
    require(chunks==item['native_chunks'] and ca+size<=bounds[ca]['upper_bound']
            and va+size==item['native_bound']
            and not any(c['start']<va+size and va<c['end'] for k,row in index['ranges'].items()
                        if int(k)!=va for c in row['chunks']), 'Full property reader overlaps another owner')
    handler, = mapped[1,'system.@handlefinally']
    if va==0x8D5A30:
        code,graph = STREAM.cleanup_graph(compiled,ca,size,FRAMES[va],handler)
        raw,native_graph = STREAM.cleanup_graph(native,va,size,FRAMES[va],STREAM.KERNEL)
    else:
        read_list_end, = mapped[1,'classes.treader.readlistend']
        code,graph = utf_reader_graph(compiled,ca,size,FRAMES[va],handler,read_list_end)
        raw,native_graph = utf_reader_graph(native,va,size,FRAMES[va],STREAM.KERNEL,0x42A0D8)
    patches = v.prove_body(code,ca,compiled,raw,va,native,pairs,finally_handlers=(STREAM.KERNEL,))
    indexed = sum(c['end']-c['start'] for c in chunks)
    symbol = item['symbol']
    row = dict(symbol=symbol,map_symbol=symbol,name=symbol.partition('.')[2],va=va,compiled_va=ca,size=size,
               indexed_bytes=indexed,outside_index_bytes=size-indexed,native_chunks=chunks,profile='ordinary',
               status='full_pascal_exact',code=code.hex(),native=raw.hex(),compiled_sha256=v.sha(code),
               native_sha256=v.sha(raw),patches=patches,graph=graph,native_graph=native_graph,
               compiled_finally_handlers=[handler],instruction_sizes=graph['instruction_sizes'])
    require(v.replay_link(code,ca,compiled,va,v.proof(row))==raw,'Complete property reader replay differs')
    return row


def bindings(compiled,native,mapped,idr,map_text,pairs,index):
    yield from virtual_slots(compiled,native,mapped)
    yield from property_slots(compiled,native,mapped)
    yield from STREAM.stream_slots(compiled,native,mapped)
    yield from STREAM.prior_stream_methods(compiled,native,mapped)
    yield from retained_encoders(compiled,native,mapped)
