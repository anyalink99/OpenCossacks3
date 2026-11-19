"""Prove TNT action text setters and the ANSI synchronization callbacks."""
from pathlib import Path
import re
from uuid import UUID

from address_link import relocation_types
from trial import read, require, v


HERE=Path(__file__).resolve().parent
BASE=HERE.parent
STREAM_PATH=BASE/'tnt-stream-resource-20261119/stream_resource.py'
STREAM=v.load('_tnt_action_text_cleanup',STREAM_PATH)
RTTI_PATH=BASE/'vcl-property-and-named-methods-20261118/verify.py'
RTTI=v.load('_tnt_action_text_rtti',RTTI_PATH)
REG=STREAM.REG
SOURCE=v.D/'recovered/pascal-fast-tnt-112/TntActnList.pas'
LEGACY=BASE/'unicode-ui-20261116/proof.json'
HELPERS=BASE/'fast-tnt-112/proof.json'
INPUTS=(Path(__file__).resolve(),STREAM_PATH,RTTI_PATH,SOURCE,LEGACY,HELPERS,*STREAM.INPUTS)
NESTED=(0x8D88BC,0x8D89F4)
FRAME_SHAPES=((0x15,0x9A,0x9E,0xAB,0xB2),(0x50,0x7E,0x82,0x8E,0x95))


def supports(compiled,native,mapped,idr,index):
    variants=mapped[1,'sysutils.supports']
    native_variants=idr['sysutils.supports']
    pairs={}
    for ca,va,size in ((0x40DE50,0x412B28,34),(0x40DE74,0x412B4C,134),(0x40DF0C,0x412BE4,82)):
        require(ca in variants and va in native_variants and str(va) in index['ranges'],
                'Delphi Supports overload identity differs')
        code,raw=(v.image_bytes(pe,at,size) for pe,at in ((compiled,ca),(native,va)))
        if size==34:
            require(code==raw and b'\xff\x10\x85\xc0' in raw,
                    'IInterface overload no longer issues its QueryInterface call')
        if size==134:
            for pe,at,want in ((compiled,ca,0x40DEFC),(native,va,0x412BD4)):
                literal=v.s.ptr(pe,at+0x2B)
                require(literal==want and relocation_types(pe).get(at+0x2B)==3 and
                        v.image_bytes(pe,literal,16)==UUID('00000000-0000-0000-C000-000000000046').bytes_le,
                        'Object Supports overload has a different IUnknown probe')
            pairs[0x40DEFC]=0x412BD4
        anchors=STREAM.LIST.pinned_calls(compiled,native,mapped,idr,code,raw,ca,va,pairs)
        patches=v.prove_body(code,ca,compiled,raw,va,native,anchors,finally_handlers=(STREAM.KERNEL,))
        pairs[ca]=va
        yield ca,va,dict(kind='Complete selected Delphi Supports overload',size=size,
                         native_sha256=v.sha(raw),patches=patches)


def callbacks(compiled,native,mapped):
    src=SOURCE.read_text(encoding='latin1')
    ids,=re.findall(r"ITntAction = interface\s*\['(\{[0-9A-Fa-f-]+\})'\]",src)
    guid=UUID(ids).bytes_le
    cv,nv=v.s.class_identity(compiled,native,'TTntAction')
    for label,root,helper,ansi,lit in (
        ('Caption',0x8D8B2C,0x8D88BC,0x8D883C,0x8D8B9C),
        ('Hint',0x8D8C48,0x8D89F4,0x8D8974,0x8D8CB8),
    ):
        name=label.casefold()
        c_root,=mapped[1,'tntactnlist.tntaction_set'+name]
        c_helper,=mapped[1,'tntactnlist.tcustomactionhelper.set'+name]
        c_ansi,=mapped[1,'tntactnlist.tcustomactionhelper.setansi'+name]
        c_setter,=mapped[1,'tntactnlist.ttntaction.set'+name]
        query=dict(cls='TTntAction',unit='TntActnList',property=label,accessor='set',property_type=[11,'WideString'])
        literal=[]
        records=[]
        for pe,vm,owner,target,writer in ((compiled,cv,c_root,c_helper,c_ansi),(native,nv,root,helper,ansi)):
            relocs=relocation_types(pe)
            setter,cell=RTTI.property_slot(pe,vm,query,relocs)
            require((pe is native or setter==c_setter) and REG.direct_call(pe,setter)==owner
                    and v.image_bytes(pe,setter+5,1)==b'\xc3','Published action text setter changed')
            _,outer=REG.code_fields(pe,owner,111)
            require(outer[0x33].target==target and outer[0x1A].kind=='image_immediate','Action helper call changed')
            data=outer[0x1A].target
            require(v.image_bytes(pe,data,16)==guid and relocs.get(owner+0x1A)==3,'ITntAction GUID differs')
            _,inner=REG.code_fields(pe,target,183)
            require(inner[0x5F].target==writer and inner[0x5F].kind=='image_immediate'
                    and relocs.get(target+0x5F)==3,'ANSI synchronization callback changed')
            literal.append(data)
            records.append(dict(vmt=vm,setter=setter,property_cell=cell,helper=target,ansi_callback=writer))
        require(literal[1]==lit,'Native ITntAction GUID moved')
        yield *literal,dict(kind='Exact declared ITntAction interface GUID',guid=ids)
        yield c_root,root,dict(kind='WideString action property setter root',property_name=label,records=records)
        yield c_helper,helper,dict(kind='Direct text helper call in action property setter',property_name=label,offset=0x33)
        yield c_ansi,ansi,dict(kind='Compiler ANSI synchronization callback',property_name=label,offset=0x5F)


def retained(compiled,native,mapped):
    for path,va,symbol in ((HELPERS,0x8D8888,'TntActnList.TCustomActionHelper.GetCaption'),
                            (HELPERS,0x8D89C0,'TntActnList.TCustomActionHelper.GetHint'),
                            (LEGACY,0x8D6858,'TntClasses.SetSyncedWideString'),
                            (LEGACY,0x8D8AAC,'TntActnList.FindActionHelper')):
        row,=(r for r in read(path)['functions'] if r['va']==va)
        ca,=mapped[1,symbol.casefold()]
        raw=v.image_bytes(native,va,row['size'])
        require(row.get('map_symbol',row.get('symbol')).casefold()==symbol.casefold()
                and row['status']=='full_pascal_exact' and row['native_sha256']==v.sha(raw),
                'Accepted action text dependency differs: '+symbol)
        yield ca,va,dict(kind='Accepted named action helper',symbol=symbol,size=len(raw),native_sha256=v.sha(raw))


def prove_owner(item,compiled,native,ca,bounds,mapped,index,pairs):
    va,size=item['va'],item['size']
    if va not in NESTED:
        return REG.prove_owner(item,compiled,native,ca,bounds,mapped,index,pairs)
    chunks=index['ranges'].get(str(va),{}).get('chunks',[])
    require(chunks==item['native_chunks'] and ca+size<=bounds[ca]['upper_bound']
            and va+size==item['native_bound']
            and not any(c['start']<va+size and va<c['end'] for k,r in index['ranges'].items() if int(k)!=va
                        for c in r['chunks']),'Action text method crosses a distinct owner')
    handler,=mapped[1,'system.@handlefinally']
    code,graph=STREAM.cleanup_graph(compiled,ca,size,FRAME_SHAPES,handler)
    raw,native_graph=STREAM.cleanup_graph(native,va,size,FRAME_SHAPES,STREAM.KERNEL)
    patches=v.prove_body(code,ca,compiled,raw,va,native,pairs,finally_handlers=(STREAM.KERNEL,))
    indexed=sum(c['end']-c['start'] for c in chunks)
    symbol=item['symbol']
    row=dict(symbol=symbol,map_symbol=symbol,name=symbol.partition('.')[2],va=va,compiled_va=ca,size=size,
             indexed_bytes=indexed,outside_index_bytes=size-indexed,native_chunks=chunks,profile='ordinary',
             status='full_pascal_exact',code=code.hex(),native=raw.hex(),compiled_sha256=v.sha(code),
             native_sha256=v.sha(raw),patches=patches,graph=graph,native_graph=native_graph,
             compiled_finally_handlers=[handler],instruction_sizes=graph['instruction_sizes'])
    require(v.replay_link(code,ca,compiled,va,v.proof(row))==raw,'Action text replay differs')
    return row


def bindings(compiled,native,mapped,idr,map_text,pairs,index):
    yield from supports(compiled,native,mapped,idr,index)
    yield from callbacks(compiled,native,mapped)
    yield from retained(compiled,native,mapped)
