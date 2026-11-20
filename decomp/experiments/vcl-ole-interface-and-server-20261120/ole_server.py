"""Identify Delphi COM vtable slots, resources, and retained helper ABI."""
from pathlib import Path
import re
from struct import unpack
from uuid import UUID

from address_link import address_fields, closed_cfg, image_bytes, readonly_literal, relocation_types, resource_string_identity
from call_bindings import import_thunks
from trial import require, v


HERE = Path(__file__).resolve().parent
BASE = v.D / 'experiments'
REG = BASE / 'tnt-unicode-registration-20261119/registration.py'
RESOURCE = BASE / 'vcl-listbox-text-20261119/listbox.py'
RTL = v.D / 'reference/delphi7/Source/Rtl'
SYSTEM = RTL / 'Sys/System.pas'
COM = RTL / 'Common/ComObj.pas'
ACTIVEX = RTL / 'Win/ActiveX.pas'
CONSTS = v.D / 'reference/delphi7/Source/Vcl/OleConst.pas'
SOURCE = v.D / 'recovered/pascal-vcl-142/OleServer.pas'
INPUTS = (HERE / 'ole_server.py', REG, RESOURCE, SYSTEM, COM, ACTIVEX, CONSTS, SOURCE)
reg = v.load('_ole_server_extent', REG)
load_resource = v.load('_ole_server_resources', RESOURCE).loader
QUERY = 'OleServer.TServerEventDispatch.QueryInterface'
SERVER = 'OleServer.TOleServer.GetServer'


def source_iid(name):
    source = SYSTEM.read_text(encoding='latin1')
    text, = re.findall(r'\b'+name+r' = interface(?:\(IUnknown\))?\s*\[\'\{([^}]+)\}\'\]', source)
    return UUID(text).bytes_le


def interface_entry(image, vmt, iid):
    relocs = relocation_types(image)
    require(relocs.get(vmt-72)==3, 'Missing Delphi interface table relocation')
    table = v.s.ptr(image,vmt-72)
    count, = unpack('<I',image_bytes(image,table,4))
    require(0 < count <= 16, 'Unexpected Delphi interface table size')
    found = []
    for i in range(count):
        entry = table+4+i*28
        record = image_bytes(image,entry,28)
        if record[:16] != iid:
            continue
        methods, offset, getter = unpack('<III',record[16:])
        require(relocs.get(entry+16)==relocs.get(methods)==3 and getter==0 and 0<offset<128,
                'Unexpected Delphi static IDispatch property')
        thunk = v.s.ptr(image,methods)
        code = image_bytes(image,thunk,10)
        require(code[:5] == bytes((0x83,0x44,0x24,0x04,256-offset)) and code[5]==0xE9,
                'IUnknown thunk does not adjust Self by the interface offset')
        target = thunk+10+int.from_bytes(code[6:],'little',signed=True)
        found.append(dict(table=table, methods=methods, thunk=thunk, self_offset=offset, target=target))
    record, = found
    return record


def prove_owner(item, compiled, native, ca, bounds, mapped, index, pairs):
    source = SOURCE.read_text(encoding='latin1')
    if item['symbol'] == QUERY:
        require('TServerEventDispatch = class(TObject, IUnknown, IDispatch)' in source and
                'vmtIntfTable         = -72;' in SYSTEM.read_text(encoding='latin1'),
                'Different Delphi interface owner declaration')
        vmt = v.s.class_identity(compiled,native,'TServerEventDispatch')
        iid = source_iid('IDispatch')
        ownership = [interface_entry(pe,owner,iid) for pe,owner in zip((compiled,native),vmt)]
    else:
        require(re.search(r'\bGetServer: IUnknown; virtual;',source), 'Different virtual connection ABI')
        vmts = v.s.class_identity(compiled,native,'TOleServer')
        ownership = []
        for pe,owner in zip((compiled,native),vmts):
            at = owner+0x34
            require(relocation_types(pe).get(at)==3, 'Missing TOleServer.GetServer VMT relocation')
            ownership.append(dict(vmt=owner,slot=at,target=v.s.ptr(pe,at)))
    require([row['target'] for row in ownership]==[ca,item['va']], 'Different COM implementation owner')
    row = reg.prove_owner(item,compiled,native,ca,bounds,mapped,index,pairs)
    row['ownership'] = ownership
    return row


def imported_call(image, start, offset, expected):
    target = reg.direct_call(image,start+offset)
    require(import_thunks(image)(target)==expected, ('Different retained COM import', start, offset, expected))
    return target


def indexed_api(image, start, size, imports):
    body = image_bytes(image,start,size)
    decoded = v.decode(body,start)
    fields = address_fields(decoded,start,image)
    closed_cfg(decoded,start,fields)
    for offset,module,name in imports:
        imported_call(image,start,offset,(module,name))
    shape = bytearray(body)
    for field in fields:
        if not start <= field.target < start+size:
            shape[field.offset:field.offset+field.width] = bytes(field.width)
    return body,bytes(shape)


def dynamic_api(image, slot):
    relocs = relocation_types(image)
    found = []
    for at,kind in relocs.items():
        section = image.get_section_by_rva(at-image.OPTIONAL_HEADER.ImageBase)
        if kind != 3 or not section or not section.Characteristics & 0x20000000:
            continue
        if v.s.ptr(image,at)!=slot or image_bytes(image,at-1,1)!=b'\xa3':
            continue
        field = at-11
        if relocs.get(field)!=3 or image_bytes(image,field-1,1)!=b'\x68':
            continue
        text = v.s.ptr(image,field)
        if image_bytes(image,text,19)!=b'CoCreateInstanceEx\0':
            continue
        require(image_bytes(image,field+4,1)==b'\x53' and
                imported_call(image,field+5,0,(b'kernel32.dll',b'GetProcAddress')),
                'Wrong CoCreateInstanceEx API lookup')
        found.append(at-1)
    at, = found
    return dict(slot=slot,lookup_store=at)


def bindings(compiled, native, mapped, idr, map_text, pairs, index):
    source = SOURCE.read_text(encoding='latin1')
    com = COM.read_text(encoding='latin1')
    sys = SYSTEM.read_text(encoding='latin1')
    images = compiled,native
    relocs = tuple(relocation_types(pe) for pe in images)

    iid = source_iid('IDispatch')
    require('GetInterface(IDispatch, Obj);' in source, 'Missing QueryInterface IDispatch fallback')
    constants = 0x4C240C,0x8E6D60
    require(all(readonly_literal(pe,at,16)==iid for pe,at in zip(images,constants)), 'Different IDispatch GUID')
    yield *constants, dict(kind='Exact Delphi IDispatch GUID', guid=str(UUID(bytes_le=iid)))

    require(re.search(r'Succeeded\(Res: HResult\): Boolean;',ACTIVEX.read_text(encoding='latin1')) and
            'Succeeded(HR)' in source,'Different HRESULT predicate')
    cpass, = mapped[1,'activex.succeeded']
    npass = 0x421BD0
    result_test = bytes.fromhex('a9000000800f94c0c3')
    require(all(image_bytes(pe,at,9)==result_test for pe,at in zip(images,(cpass,npass))),
            'HRESULT predicate sign-bit or return convention differs')
    yield cpass,npass,dict(kind='Complete HRESULT sign test', code=result_test.hex())

    require('LoadString(FindResourceHInstance(ResStringRec.Module^)' in sys, 'Different Delphi resource signature')
    yield load_resource(compiled,native,mapped,idr,index)
    text, = re.findall(r"\bsNoRunningObject\s*=\s*'([^']+)';", CONSTS.read_text(encoding='latin1'))
    module, = mapped[2,'sysinit.hinstance']
    addresses = 0x4C5928,0x8FCAA8
    require('Format(sNoRunningObject,' in source and all(
        refs.get(at)==3 and resource_string_identity(pe,v.s.ptr(pe,at))==(instance,{0:text})
        for pe,refs,at,instance in zip(images,relocs,addresses,(module,0x8FD668))),
        'Different COM running-instance diagnostic resource')
    yield *addresses, dict(kind='Full OLE resource descriptor and string', text=text)

    require('EOleSysError.Create(ErrorStr, HR, 0);' in source and
            'constructor EOleSysError.Create(const Message: string;' in com,
            'Missing OLE exception constructor call')
    vmt = v.s.class_identity(compiled,native,'EOleSysError')
    cells = tuple(owner-76 for owner in vmt)
    require(all(ref.get(cell)==3 and v.s.ptr(pe,cell)==owner
                for pe,ref,cell,owner in zip(images,relocs,cells,vmt)), 'OLE exception VMT changed')
    yield *cells,dict(kind='EOleSysError relocated class identity', vmts=vmt)
    cerror, = mapped[1,'comobj.eolesyserror.create']
    nerror, = idr['_unit212.eolesyserror.create']
    prefix = bytes.fromhex('558bec83c4ec53565733db895df4895df884d27408')
    require(all(image_bytes(pe,at,len(prefix))==prefix for pe,at in zip(images,(cerror,nerror))),
            'EOleSysError constructor ABI prefix differs')
    yield cerror,nerror,dict(kind='Named EOleSysError constructor and allocation ABI')

    ole32 = b'ole32.dll'
    for name,va,size,called,import_specs in (
        ('CreateComObject',0x606750,37,'CoCreateInstance',((0x18,ole32,b'CoCreateInstance'),)),
        ('ClassIDToProgID',0x606724,42,'ProgIDFromCLSID',((9,ole32,b'ProgIDFromCLSID'),(0x21,ole32,b'CoTaskMemFree'))),
        ('GUIDToString',0x60669C,42,'StringFromCLSID',((9,ole32,b'StringFromCLSID'),(0x21,ole32,b'CoTaskMemFree'))),
    ):
        require(f'OleCheck({called}(ClassID,' in com and name.casefold()+'(' in source.casefold(),
                'Different retained COM API role')
        ca, = mapped[1,'comobj.'+name.casefold()]
        require(index['ranges'][str(va)]['chunks']==[dict(start=va,end=va+size)],
                'Retained COM API extent differs')
        left,right = [indexed_api(pe,at,size,import_specs) for pe,at in zip(images,(ca,va))]
        require(left[1]==right[1], 'Retained COM helper instruction shape differs')
        yield ca,va,dict(kind='Bounded COM API with identical imports and argument shape',
                         symbol=name, compiled_sha256=v.sha(left[0]), native_sha256=v.sha(right[0]))

    require("@CoCreateInstanceEx := Windows.GetProcAddress(Ole32, 'CoCreateInstanceEx');" in com and
            'OleCheck(CoCreateInstanceEx(ClassID, nil, Flags, @ServerInfo, 1, @MQI));' in com and
            'Result := CreateRemoteComObject(RemoteMachineName, FServerData^.ClassID);' in source,
            'Different remote COM lookup or call source')
    ca, = mapped[1,'comobj.createremotecomobject']
    va = 0x606788
    actions = []
    for pe,refs,atole in zip(images,relocs,(ca,va)):
        require(image_bytes(pe,atole+0xF0,16)==bytes.fromhex('8d45f0506a018d45e050536a0056ff15') and
                refs.get(atole+0x100)==3, 'Different CreateRemoteComObject call argument ABI')
        computer = imported_call(pe,atole,0xA9,(b'kernel32.dll',b'GetComputerNameA'))
        actions.append(dict(dynamic_api(pe,v.s.ptr(pe,atole+0x100)), computer_name=computer))
    yield ca,va,dict(kind='COM remote argument ABI, machine-name and dynamic OLE API identities', witness=actions)
