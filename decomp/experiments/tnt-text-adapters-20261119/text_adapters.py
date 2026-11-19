"""Bind TNT wide list permutations and stream/component adapter methods."""
from pathlib import Path

from capstone.x86_const import X86_OP_MEM
from address_link import relocation_types
from trial import read, require, v


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
STREAM_PATH = BASE/'tnt-stream-resource-20261119/stream_resource.py'
STREAM = v.load('_tnt_adapter_cleanup',STREAM_PATH)
REG = STREAM.REG
SOURCE = v.D/'recovered/pascal-fast-tnt-112/TntClasses.pas'
CONTROLS = SOURCE.with_name('TntControls.pas')
CONTNRS = v.D/'reference/delphi7/Source/Rtl/Common/Contnrs.pas'
CONVERT = BASE/'fast-tnt-125/proof.json'
NOTIFY = BASE/'action-family-20261118/proof.json'
HELPER = BASE/'unicode-ui-20261116/proof.json'
INPUTS = (Path(__file__).resolve(),STREAM_PATH,SOURCE,CONTROLS,CONTNRS,CONVERT,NOTIFY,HELPER,*STREAM.INPUTS)
FRAMES = {
    0x8D55B8: ((0x1C,0xA3,0xA7,0xBC,0xC3),(0x32,0x86,0x8A,0x97,0x9E)),
    0x8D7344: ((0x1C,0xC2,0xC6,0xD8,0xDF),(0x32,0xA5,0xA9,0xB6,0xBD)),
    0x8D7890: ((0x19,0x90,0x94,0xA1,0xA8),(0x33,0x73,0x77,0x84,0x8B)),
}
CONSTRUCTOR = 0x8D69EC


def dispatch(compiled,native,mapped):
    parents = []
    for pe,vm in zip((compiled,native),v.s.class_identity(compiled,native,'TTntStrings')):
        relocs = relocation_types(pe)
        cell = v.s.ptr(pe,vm-36)
        parent = v.s.ptr(pe,cell)
        require(relocs.get(vm-36)==relocs.get(cell)==3 and parent in v.s.base.meta.vmts(pe,'TWideStrings'),
                'TTntStrings does not select the same TWideStrings ancestry')
        parents.append(parent)
    for name,slot,va in (('Exchange',80,0x8D7344),('Move',116,0x8D7890)):
        ca, = mapped[1,('tntwidestrings.twidestrings.'+name).casefold()]
        for pe,vm,address in ((compiled,parents[0],ca),(native,parents[1],va)):
            require(relocation_types(pe).get(vm+slot)==3 and v.s.ptr(pe,vm+slot)==address,
                    'TWideStrings slot differs: '+name)
        yield ca,va,dict(kind='Selected TWideStrings ancestor and virtual method',name=name,slot=slot,vmts=parents)

    symbol='tntclasses.tansistringsforwidestringsadapter.loadfromstreamex'
    ca, = mapped[1,symbol]
    for pe,vm,at in zip((compiled,native),v.s.class_identity(compiled,native,'TAnsiStringsForWideStringsAdapter'),
                        (ca,0x8D55B8)):
        require(relocation_types(pe).get(vm+128)==3 and v.s.ptr(pe,vm+128)==at,
                'Ansi adapter LoadFromStreamEx override differs')
    yield ca,0x8D55B8,dict(kind='Named ANSI adapter LoadFromStreamEx virtual override',slot=128)


def component_helper(compiled,native,mapped,idr,index):
    source=CONTROLS.read_text(encoding='latin1')
    require('inherited CreateHelper(AOwner, WideControlHelpers);' in source and 'FControl := AOwner;' in source,
            'Wide control helper base constructor source differs')
    ca, = mapped[1,'tntclasses.twidecomponenthelper.createhelper']
    caller, = mapped[1,'tntcontrols.twidecontrolhelper.create']
    records=[]
    for pe,at,target in ((compiled,caller,ca),(native,0x8E2920,CONSTRUCTOR)):
        code=v.image_bytes(pe,at+0x15,24)
        require(code[:1]==b'\xa1' and code[5:13]==bytes.fromhex('508bce33d28bc7e8')
                and code[17:22]==bytes.fromhex('8977348bc7')
                and REG.direct_call(pe,at+0x21)==target,'Wide control inherited constructor call differs')
        records.append(dict(caller=at,call=at+0x21))
    yield ca,CONSTRUCTOR,dict(kind='Inherited helper creation and subsequent FControl store',records=records)

    require('procedure TComponentList.Insert(Index: Integer; AComponent: TComponent);' in
            CONTNRS.read_text(encoding='latin1'),'Component list Insert signature differs')
    ca, = mapped[1,'contnrs.tcomponentlist.insert']
    child, = mapped[1,'contnrs.tobjectlist.insert']
    va=0x43A844
    terminal, = idr['contnrs.tobjectlist.insert']
    require(terminal==0x43A6A8 and index['ranges'][str(va)]['chunks']==[dict(start=va,end=va+6)],
            'Native component Insert owner differs')
    code,raw=(v.image_bytes(pe,at,6) for pe,at in ((compiled,ca),(native,va)))
    yield ca,va,dict(kind='Whole typed TComponentList.Insert wrapper and inherited TObjectList.Insert',
                     patches=v.prove_body(code,ca,compiled,raw,va,native,{child:terminal}))


def retained(compiled,native,mapped):
    for path,va,name in ((CONVERT,0x8E4E50,'TntSystem.StringToWideStringEx'),
                         (NOTIFY,0x42E490,'Classes.TComponent.FreeNotification'),
                         (HELPER,0x8D694C,'TntClasses.FindWideComponentHelperIndex')):
        row, = (r for r in read(path)['functions'] if r['va']==va)
        ca, = mapped[1,name.casefold()]
        raw=v.image_bytes(native,va,row['size'])
        require(row.get('map_symbol',row.get('symbol')).casefold()==name.casefold()
                and row['status']=='full_pascal_exact' and row['native_sha256']==v.sha(raw),
                'Retained component or string helper differs: '+name)
        yield ca,va,dict(kind='Accepted named adapter dependency',symbol=name,size=len(raw),native_sha256=v.sha(raw))


def prove_owner(item,compiled,native,ca,bounds,mapped,index,pairs):
    va,size=item['va'],item['size']
    chunks=index['ranges'].get(str(va),{}).get('chunks',[])
    require(chunks==item['native_chunks'] and ca+size<=bounds[ca]['upper_bound']
            and va+size==item['native_bound'] and not any(
                c['start']<va+size and va<c['end'] for k,row in index['ranges'].items() if int(k)!=va
                for c in row['chunks']),'Complete adapter extent crosses a distinct owner')
    if va==CONSTRUCTOR:
        graph_rows=[]
        bodies=[]
        for pe,at in ((compiled,ca),(native,va)):
            code=v.image_bytes(pe,at,size)
            decoded=v.decode(code,at)
            segments=[(i.address-at,i.bytes.hex()) for i in decoded
                      if any(o.type==X86_OP_MEM and o.mem.segment for o in i.operands)]
            require(segments==[(0x5D,'648f0500000000')] and code[-3:]==b'\xc2\x04\x00',
                    'Delphi helper constructor FS restore or stack argument differs')
            bodies.append(code)
            graph_rows.append(dict(end=at+size,constructor_unlink=at+0x5D,instruction_sizes=[i.size for i in decoded]))
        code,raw=bodies
        graph,native_graph=graph_rows
        handlers=()
        compiled_handlers=[]
    else:
        handler,=mapped[1,'system.@handlefinally']
        code,graph=STREAM.cleanup_graph(compiled,ca,size,FRAMES[va],handler)
        raw,native_graph=STREAM.cleanup_graph(native,va,size,FRAMES[va],STREAM.KERNEL)
        handlers=(STREAM.KERNEL,)
        compiled_handlers=[handler]
    patches=v.prove_body(code,ca,compiled,raw,va,native,pairs,finally_handlers=handlers)
    indexed=sum(c['end']-c['start'] for c in chunks)
    symbol=item['symbol']
    row=dict(symbol=symbol,map_symbol=symbol,name=symbol.partition('.')[2],va=va,compiled_va=ca,size=size,
             indexed_bytes=indexed,outside_index_bytes=size-indexed,native_chunks=chunks,profile='ordinary',
             status='full_pascal_exact',code=code.hex(),native=raw.hex(),compiled_sha256=v.sha(code),
             native_sha256=v.sha(raw),patches=patches,graph=graph,native_graph=native_graph,
             compiled_finally_handlers=compiled_handlers,instruction_sizes=graph['instruction_sizes'])
    require(v.replay_link(code,ca,compiled,va,v.proof(row))==raw,'Adapter replay differs')
    return row


def bindings(compiled,native,mapped,idr,map_text,pairs,index):
    yield from dispatch(compiled,native,mapped)
    yield from component_helper(compiled,native,mapped,idr,index)
    yield from retained(compiled,native,mapped)
    yield from STREAM.prior_stream_methods(compiled,native,mapped)
