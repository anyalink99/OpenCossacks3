"""Prove list-view dispatch, runtime array descriptors and the header literal."""
from pathlib import Path
import struct

from address_link import relocation_types
from trial import read, require, v


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
REG_PATH = BASE / 'tnt-unicode-registration-20261119/registration.py'
DMT_PATH = BASE / 'vcl-control-message-dispatch-20261118/verify.py'
REG = v.load('_listview_notify_extent',REG_PATH)
DMT = v.load('_listview_notify_dynamic',DMT_PATH)
SOURCE = v.D/'recovered/pascal-vcl-142/ComCtrls.pas'
RTL = v.D/'reference/delphi7/Source/Rtl/Common/TypInfo.pas'
GET_ITEM = BASE/'official-vcl-121/proof.json'
INPUTS = (Path(__file__).resolve(),REG_PATH,DMT_PATH,SOURCE,RTL,GET_ITEM)
prove_owner = REG.prove_owner


def owners(compiled,native,mapped):
    for item in read(HERE/'forecast.json')['bodies']:
        symbol=item['symbol']
        cls,kind,slot=(item['dispatch'][k] for k in ('cls','kind','slot'))
        ca,=mapped[1,symbol.casefold()]
        va=item['va']
        vmts=v.s.class_identity(compiled,native,cls)
        for pe,vm,at in zip((compiled,native),vmts,(ca,va)):
            refs=relocation_types(pe)
            if kind=='VMT':
                require(refs.get(vm+slot)==3 and v.s.ptr(pe,vm+slot)==at,'List view virtual slot differs')
            else:
                require(kind=='DMT' and DMT.dmt(pe,vm,refs)[slot]['va']==at,'List view dynamic selector differs')
        yield ca,va,dict(kind='Same named class dispatcher',symbol=symbol,cls=cls,dispatcher=kind,slot=slot,vmts=vmts)


def array_shape(pe,cell,width,variant,tag):
    refs=relocation_types(pe)
    desc=v.s.ptr(pe,cell)
    require(refs.get(cell)==3 and desc==cell+4,'Array RTTI cell no longer owns the adjacent descriptor')
    data=v.image_bytes(pe,desc,30)
    require(data[:5]==bytes((17,3))+tag and data[21:]==b'\x08ComCtrls','Unexpected anonymous dynamic array RTTI')
    size,cleanup,vt,element=struct.unpack_from('<IiiI',data,5)
    require((size,cleanup,vt)==(width,0,variant),'Array width, cleanup or Variant type differs')
    if width==4:
        require(refs.get(desc+17)==refs.get(element)==3 and
                v.image_bytes(pe,v.s.ptr(pe,element),18)==bytes.fromhex('0107496e74656765720400000080ffffff7f'),
                'Column-order array does not reference signed 32-bit Integer')
    else:
        require(element==0 and desc+17 not in refs,'TRect array element must have no managed RTTI cleanup')
    return dict(descriptor=desc,width=size,variant=vt,element=element)


def bindings(compiled,native,mapped,idr,map_text,pairs,index):
    yield from owners(compiled,native,mapped)
    source=SOURCE.read_text(encoding='latin1')
    typedef=RTL.read_text(encoding='latin1')
    require('elType2: PPTypeInfo;' in typedef and 'elSize: Longint;' in typedef and
            'ColumnOrder: array of Integer;' in source and 'Rects: array of TRect;' in source,
            'Delphi array declarations differ')
    for ca,va,width,variant,tag in (
        (0x465D18,0x454554,4,3,b'.86'),(0x46619C,0x4549D8,16,-1,b'.96'),
    ):
        a,b=(array_shape(pe,at,width,variant,tag) for pe,at in ((compiled,ca),(native,va)))
        yield ca,va,dict(kind='Scoped Delphi dynamic array RTTI with no managed element cleanup',compiled=a,native=b)
    vmts=v.s.class_identity(compiled,native,'TListItem')
    for pe,vm,at in zip((compiled,native),vmts,(0x450404,0x44E834)):
        require(at==vm-76 and relocation_types(pe).get(at)==3 and v.s.ptr(pe,at)==vm,
                'List item type-test VMT differs')
    yield 0x450404,0x44E834,dict(kind='Named TListItem class self pointer',vmts=vmts)
    require("WndClass = 'SysHeader32'" in source,'List view header source literal differs')
    for pe,at in ((compiled,0x4689D4),(native,0x457150)):
        require(v.image_bytes(pe,at-8,20)==bytes.fromhex('ffffffff0b000000')+b'SysHeader32\0',
                'List view header string storage differs')
    yield 0x4689D4,0x457150,dict(kind='Exact Delphi ANSI SysHeader32 class literal')
    symbol='ComCtrls.TWorkAreas.GetItem'
    ca,=mapped[1,symbol.casefold()]
    row,=[r for r in read(GET_ITEM)['functions'] if r['va']==0x454AC4]
    raw=v.image_bytes(native,row['va'],18)
    collection,=mapped[1,'classes.tcollection.getitem']
    require(row['map_symbol']=='ComCtrls.TCoolBands.GetItem' and row['status']=='full_pascal_exact' and
            row['size']==18 and v.sha(raw)==row['native_sha256'] and
            idr['classes.tcollection.getitem']=={0x425DE4} and
            'Result := TWorkArea(inherited GetItem(Index));' in source,
            'Folded collection getter owner or source changed')
    code=v.image_bytes(compiled,ca,18)
    patches=v.prove_body(code,ca,compiled,raw,row['va'],native,{collection:0x425DE4})
    yield ca,row['va'],dict(kind='Work-area getter aliases the accepted collection wrapper',
                            native_sha256=row['native_sha256'],patches=patches)
