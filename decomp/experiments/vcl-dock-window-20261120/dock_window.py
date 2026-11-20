"""Bind VCL dock manager initialization, z-order constants and desktop drawing."""
from pathlib import Path

from address_link import address_fields, closed_cfg, relocation_types
from capstone.x86_const import X86_OP_MEM
from trial import read, require, v


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
REG_PATH = BASE / 'tnt-unicode-registration-20261119/registration.py'
DMT_PATH = BASE / 'vcl-control-message-dispatch-20261118/verify.py'
REG = v.load('_dock_window_extent',REG_PATH)
DMT = v.load('_dock_window_message_entries',DMT_PATH)
CARRIER = v.D / 'recovered/pascal-vcl-142'
SOURCE = CARRIER / 'Controls.pas'
INPUTS = (Path(__file__).resolve(),REG_PATH,DMT_PATH,SOURCE)
DRAW = 0x48C5F8
KERNEL = 0x404D1C


def owners(compiled,native,mapped):
    for row in read(HERE/'forecast.json')['bodies']:
        name = row['symbol']
        cls,slot = row['dispatch']['cls'],row['dispatch']['slot']
        ca, = mapped[1,name.casefold()]
        va = row['va']
        vmts = v.s.class_identity(compiled,native,cls)
        for pe,vm,at in zip((compiled,native),vmts,(ca,va)):
            require(DMT.dmt(pe,vm,relocation_types(pe))[slot]['va']==at,'VCL docking dynamic owner differs')
        yield ca,va,dict(kind='Matched VCL dynamic owner',cls=cls,selector=slot,vmts=vmts)


def bindings(compiled,native,mapped,idr,map_text,pairs,index):
    yield from owners(compiled,native,mapped)
    source = SOURCE.read_text(encoding='latin1')
    require('DefaultDockTreeClass: TDockTreeClass = TDockTree;' in source and
            'WindowPos: array[Boolean] of Word = (HWND_BOTTOM, HWND_TOP);' in source,
            'Default docking class or window stacking array source differs')
    class_vmts = v.s.class_identity(compiled,native,'TDockTree')
    table_c, = mapped[2,'controls.windowpos']
    type_c, = mapped[2,'controls.defaultdocktreeclass']
    for pe,vm,type_at,table_at in (
        (compiled,class_vmts[0],type_c,table_c),(native,class_vmts[1],0x8F3E58,0x8F3F1C),
    ):
        refs = relocation_types(pe)
        require(refs.get(type_at)==3 and v.s.ptr(pe,type_at)==vm and refs.get(vm-76)==3 and
                v.s.ptr(pe,vm-76)==vm and v.image_bytes(pe,table_at,4)==bytes.fromhex('01000000'),
                'Dock manager default class or Word window order operands differ')
    yield type_c,0x8F3E58,dict(kind='DefaultDockTreeClass initialized to TDockTree',vmts=class_vmts)
    yield table_c,0x8F3F1C,dict(kind='RTL z-order Word table for SetWindowPos',values=[1,0])


def dock_graph(pe,at,size,handler):
    code,fields = REG.code_fields(pe,at,size)
    refs=relocation_types(pe)
    numeric=(0x75,0x98,0xBA,0xD9)
    segments = {*range(0x24,0x28),*range(0x32,0x36),0x5A,0x5D,0x105}
    ins = v.decode(code,at)
    require({i.address-at for i in ins if any(o.type==X86_OP_MEM and o.mem.segment for o in i.operands)}==segments and
            code[0x24:0x28]==code[0x32:0x36]==b'\xa5'*4 and code[-1:]==b'\xc3',
            'Both branches must copy the complete TRect')
    require(all(code[off:off+5]==bytes.fromhex('6849005a00') and at+off+1 not in refs for off in numeric),
            'The four PatBlt raster-operation operands must remain numeric')
    require(code[0x52:0x56]==bytes.fromhex('33c05568') and code[0x5A:0x60]==bytes.fromhex('64ff30648920') and
            code[0x100:0x109]==bytes.fromhex('33c05a595964891068') and
            refs.get(at+0x56)==refs.get(at+0x109)==3 and fields[0x56].target==at+0x11B and
            fields[0x109].target==at+0x122 and code[0x11A:0x11C]==b'\xc3\xe9' and
            fields[0x11C].target==handler and fields[0x121].target==at+0x10D and code[0x120]==0xEB,
            'DefaultDockImage desktop device-context cleanup frame differs')
    closed_cfg(ins,at,address_fields(ins,at,pe),(handler,))
    return code,dict(end=at+size,frames=[dict(registration=at+0x52,unlink=at+0x105,cleanup=at+0x10D,
                                             handler=at+0x11B,continuation=at+0x122)],
                     instruction_sizes=[i.size for i in ins],numeric_raster_operations=list(numeric))


def prove_owner(item,compiled,native,ca,bounds,mapped,index,pairs):
    va,size=item['va'],item['size']
    if va!=DRAW:
        return REG.prove_owner(item,compiled,native,ca,bounds,mapped,index,pairs)
    chunks=index['ranges'].get(str(va),{}).get('chunks',[])
    require(chunks==item['native_chunks'] and ca+size<=bounds[ca]['upper_bound'] and va+size==item['native_bound'] and
            not any(c['start']<va+size and va<c['end'] for k,r in index['ranges'].items()
                    if int(k)!=va for c in r['chunks']), 'DefaultDockImage crosses another owner')
    handler, = mapped[1,'system.@handlefinally']
    code,graph=dock_graph(compiled,ca,size,handler)
    raw,native_graph=dock_graph(native,va,size,KERNEL)
    patches=v.prove_body(code,ca,compiled,raw,va,native,pairs,finally_handlers=(KERNEL,))
    symbol=item['symbol']
    indexed=sum(c['end']-c['start'] for c in chunks)
    row=dict(symbol=symbol,map_symbol=symbol,name=symbol.partition('.')[2],va=va,compiled_va=ca,size=size,
             indexed_bytes=indexed,outside_index_bytes=size-indexed,native_chunks=chunks,profile='ordinary',
             status='full_pascal_exact',code=code.hex(),native=raw.hex(),compiled_sha256=v.sha(code),
             native_sha256=v.sha(raw),patches=patches,graph=graph,native_graph=native_graph,
             compiled_finally_handlers=[handler],instruction_sizes=graph['instruction_sizes'])
    require(v.replay_link(code,ca,compiled,va,v.proof(row))==raw,'Docking feedback replay differs')
    return row
