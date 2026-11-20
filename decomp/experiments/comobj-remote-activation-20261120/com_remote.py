"""Verify managed MultiQI inputs and the complete remote COM body, including its finally."""
from pathlib import Path
import re
from struct import unpack

from address_link import address_fields, closed_cfg, image_bytes, readonly_literal, relocation_types, resource_string_identity
from trial import read, require, v


HERE = Path(__file__).resolve().parent
BASE = v.D/'experiments'
COM = BASE/'comobj-activation-and-id-20261120/com_activation.py'
OLE = BASE/'vcl-ole-interface-and-server-20261120/ole_server.py'
HISTORY = BASE/'object-graph-04/bindings.json'
RTL = v.D/'reference/delphi7/Source/Rtl'
COM_CONST = RTL/'Common/ComConst.pas'
ACTIVEX = RTL/'Win/ActiveX.pas'
api = v.load('_remote_com_stock_abi',COM)
ole = v.load('_remote_com_dynamic_api',OLE)
INPUTS = (HERE/'com_remote.py',COM,OLE,HISTORY,COM_CONST,ACTIVEX,*api.INPUTS)


def instructions(image, start, size, handler):
    raw = image_bytes(image,start,size)
    decoded = v.decode(raw,start)
    fields = address_fields(decoded,start,image)
    closed_cfg(decoded,start,fields,(handler,))
    return raw,decoded,dict(
        start=start,end=start+size,finally_runtime=handler,
        instructions=[[ins.address-start,ins.size] for ins in decoded],
        branch_fields=[dict(offset=field.offset,target=field.target) for field in fields if field.relative],
        finally_handler=start+0x144,cleanup_entry=start+0x128,normal_continuation=start+0x14B)


def prove_owner(item,compiled,native,ca,bounds,mapped,index,pairs):
    va,size = item['va'],item['size']
    require(bounds[ca]['upper_bound'] >= ca+size, 'MAP ends inside remote activation body')
    chunks = index['ranges'][str(va)]['chunks']
    require(chunks==item['native_chunks']==[dict(start=va,end=va+324)] and not any(
        c['start']<va+size and va<c['end'] for key,other in index['ranges'].items()
        if int(key)!=va for c in other['chunks']), 'Remote activation overlaps another owner')
    hc, = mapped[1,'system.@handlefinally']
    hn = 0x404D1C
    left,ld,lg = instructions(compiled,ca,size,hc)
    right,_rd,rg = instructions(native,va,size,hn)
    for pe,at,raw in ((compiled,ca,left),(native,va,right)):
        relocs = relocation_types(pe)
        require(raw[0x144]==0xE9 and raw[0x149:0x14B]==b'\xeb\xdd' and
                raw[0x14B:]==bytes.fromhex('5f5e5b8be55dc3') and
                relocs.get(at+0x29)==relocs.get(at+0x124)==3 and
                v.s.ptr(pe,at+0x29)==at+0x144 and v.s.ptr(pe,at+0x124)==at+0x14B,
                'Missing finally handler and exact normal or exceptional continuation')
    patches = v.prove_body(left,ca,compiled,right,va,native,pairs,finally_handlers=(hn,))
    row = dict(symbol=item['symbol'],map_symbol=item['symbol'],name='CreateRemoteComObject',
               va=va,compiled_va=ca,size=size,native_chunks=chunks,indexed_bytes=324,
               outside_index_bytes=14,profile='ordinary',status='full_pascal_exact',
               code=left.hex(),native=right.hex(),compiled_sha256=v.sha(left),
               native_sha256=v.sha(right),patches=patches,graph=lg,native_graph=rg,
               compiled_finally_handlers=[hc],instruction_sizes=[ins.size for ins in ld])
    require(v.replay_link(left,ca,compiled,va,v.proof(row))==right, 'Remote activation fixed-image replay differs')
    return row


def multi_qi(image,cell,iid):
    refs = relocation_types(image)
    require(refs.get(cell)==3, 'Missing MultiQI type reference')
    at = v.s.ptr(image,cell)
    require(image_bytes(image,at,13)==b'\x0e\x0btagMULTI_QI', 'Expected Delphi MultiQI record type')
    size,count = unpack('<II',image_bytes(image,at+13,8))
    managed = at+21
    require((size,count)==(12,1) and refs.get(managed)==3 and
            image_bytes(image,managed+4,4)==b'\x04\x00\x00\x00', 'Expected one interface at MultiQI offset four')
    intf_slot = v.s.ptr(image,managed)
    require(refs.get(intf_slot)==3, 'Missing MultiQI interface metadata')
    intf = v.s.ptr(image,intf_slot)
    require(image_bytes(image,intf,12)==b'\x0f\x0aIInterface' and image_bytes(image,intf+17,len(iid))==iid,
            'MultiQI reference type is not IUnknown')
    return dict(type_info=at,interface_info=intf,record_bytes=size,managed_field=4)


def bindings(compiled,native,mapped,idr,map_text,pairs,index):
    yield from api.bindings(compiled,native,mapped,idr,map_text,pairs,index)
    source = api.SOURCE.read_text(encoding='latin1')
    source_ax = ACTIVEX.read_text(encoding='latin1')
    require(re.search(r'tagMULTI_QI = record\s*IID: PIID;\s*Itf: IUnknown;\s*hr: HRESULT;\s*end;',source_ax) and
            'MQI: TMultiQI;' in source and 'Result := MQI.itf;' in source,
            'Changed MultiQI source ownership')
    ca, = mapped[1,'comobj.createremotecomobject']
    va = 0x606788
    prior, = (row for row in read(api.SEEN)['functions'] if row['symbol']=='OleServer.TOleServer.GetServer')
    require(any(p['native_target']==va and p['offset']==283 and p['kind']=='relative_branch' for p in prior['patches']),
            'Missing prior typed remote COM caller')
    iid = ole.source_iid('IInterface')
    images = compiled,native
    pointers = []
    guid_slots = []
    records = []
    slots = []
    for pe,at in zip(images,(ca,va)):
        refs = relocation_types(pe)
        operands = (at+0x1C,at+0x6F,at+0x35,at+0x100)
        require(all(refs.get(field)==3 for field in operands),'Remote COM operand missing relocation')
        type_slot,guid,guard,call = (v.s.ptr(pe,field) for field in operands)
        require(guard==call and readonly_literal(pe,guid,16)==iid,'Different IUnknown or CoCreateInstanceEx cell')
        pointers.append(type_slot)
        guid_slots.append(guid)
        records.append(multi_qi(pe,type_slot,iid))
        slots.append(ole.dynamic_api(pe,guard))
    yield *pointers,dict(kind='Delphi MultiQI RTTI with IUnknown at offset 4',observations=records)
    yield *guid_slots,dict(kind='Exact IUnknown query GUID', value=iid.hex())
    yield *(row['slot'] for row in slots),dict(kind='Named dynamic CoCreateInstanceEx resolution and indirect call',
                                             observations=slots)
    cinit, = mapped[1,'system.@initializerecord']
    ninit = read(HISTORY)['System.@InitializeRecord']
    require(ninit==0x406154 and all(api.reg.direct_call(pe,at+0x20)==target
            for pe,at,target in zip(images,(ca,va),(cinit,ninit))), 'Different managed record initialization')
    yield cinit,ninit,dict(kind='Pinned InitializeRecord ABI for MultiQI', file=HISTORY.relative_to(v.D).as_posix())

    text, = re.findall(r"\bSDCOMNotInstalled\s*=\s*'([^']+)';",COM_CONST.read_text(encoding='latin1'))
    cmodule, = mapped[2,'sysinit.hinstance']
    cells = tuple(v.s.ptr(pe,at+0x3E) for pe,at in zip(images,(ca,va)))
    require('Exception.CreateRes(@SDCOMNotInstalled)' in source and all(
        relocation_types(pe).get(cell)==3 and resource_string_identity(pe,v.s.ptr(pe,cell))==(module,{0:text})
        for pe,cell,module in zip(images,cells,(cmodule,0x8FD668))), 'Changed DCOM resource descriptor')
    yield *cells,dict(kind='Full Delphi SDCOMNotInstalled descriptor', value=text)
    vmts = v.s.class_identity(compiled,native,'Exception')
    for pe,at,vm in zip(images,(ca,va),vmts):
        require(v.s.ptr(pe,at+0x45)==vm-76 and relocation_types(pe).get(vm-76)==3 and
                v.s.ptr(pe,vm-76)==vm,'DCOM failure class is not Exception')
    yield *(vm-76 for vm in vmts),dict(kind='Named Delphi exception allocation VMT', vmts=vmts)
