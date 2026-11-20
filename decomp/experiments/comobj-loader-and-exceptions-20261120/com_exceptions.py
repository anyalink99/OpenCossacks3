"""Prove exact stock Delphi exception constructors and the six Ole32 API slots."""
from pathlib import Path
import re

from address_link import address_fields, closed_cfg, has_relocation, image_bytes, relocation_types, resource_string_identity
from call_bindings import import_thunks
from trial import require, v


HERE = Path(__file__).resolve().parent
BASE = v.D/'experiments'
COM = BASE/'comobj-activation-and-id-20261120/com_activation.py'
OLE = BASE/'vcl-ole-interface-and-server-20261120/ole_server.py'
COM_CONST = v.D/'reference/delphi7/Source/Rtl/Common/ComConst.pas'
api = v.load('_com_exception_extent',COM)
ole = v.load('_com_load_api',OLE)
INPUTS = (HERE/'com_exceptions.py',COM,OLE,COM_CONST,*api.INPUTS,*ole.INPUTS)


def prove_owner(item,compiled,native,ca,bounds,mapped,index,pairs):
    if '.Create' not in item['symbol']:
        return api.reg.prove_owner(item,compiled,native,ca,bounds,mapped,index,pairs)
    va,size = item['va'],item['size']
    require(bounds[ca]['upper_bound'] >= ca+size, 'MAP ends inside COM constructor')
    chunks = index['ranges'][str(va)]['chunks']
    require(chunks==item['native_chunks'] and not any(
        x['start']<va+size and va<x['end'] for key,other in index['ranges'].items()
        if int(key)!=va for x in other['chunks']), 'COM constructor overlaps another owner')
    hc, = mapped[1,'system.@handlefinally']
    hn = 0x404D1C
    graphs = []
    for pe,at,fin in ((compiled,ca,hc),(native,va,hn)):
        blob = image_bytes(pe,at,size)
        code = v.decode(blob,at)
        fields = address_fields(code,at,pe)
        closed_cfg(code,at,fields,(fin,))
        refs = relocation_types(pe)
        expected = ((0x2B,0xA7),(0x95,0xAE)) if item['symbol']=='ComObj.EOleSysError.Create' else (
                    (0x1E,0x72),(0x65,0x79))
        entries = [field for field in fields if not field.relative and at<=field.target<at+size]
        boundaries = {instruction.address for instruction in code}
        for field in entries:
            require(at<=field.target<at+size and field.target in boundaries and
                    field.width==4 and refs.get(at+field.offset)==3 and blob[field.offset-1]==0x68,
                    'Constructor continuation must be a relocated push of an instruction in this body')
        require(tuple((field.offset,field.target-at) for field in entries)==expected,
                'Different Delphi constructor handler or normal continuation')
        handler, continuation = entries
        end = handler.target-at
        require(blob[end]==0xE9 and at+end+5+int.from_bytes(blob[end+1:end+5],'little',signed=True)==fin and
                blob[end+5]==0xEB and end+7+int.from_bytes(blob[end+6:end+7],'little',signed=True)==continuation.offset+4,
                'Constructor finally runtime or cleanup entry differs')
        entries = [field.target for field in entries]
        graphs.append((blob,code,dict(end=at+size,entries=entries,finally_runtime=fin,
                    instructions=[[ins.address-at,ins.size] for ins in code],
                    branches=[dict(offset=f.offset,target=f.target) for f in fields if f.relative])))
    (left,ld,lg),(right,_rd,rg) = graphs
    indexed = sum(chunk['end']-chunk['start'] for chunk in chunks)
    patches = v.prove_body(left,ca,compiled,right,va,native,pairs,finally_handlers=(hn,))
    row = dict(symbol=item['symbol'],map_symbol=item['symbol'],name=item['symbol'].partition('.')[2],
               va=va,compiled_va=ca,size=size,native_chunks=chunks,indexed_bytes=indexed,
               outside_index_bytes=size-indexed,profile='ordinary',status='full_pascal_exact',
               code=left.hex(),native=right.hex(),compiled_sha256=v.sha(left),
               native_sha256=v.sha(right),patches=patches,graph=lg,native_graph=rg,
               compiled_finally_handlers=[hc],instruction_sizes=[ins.size for ins in ld])
    require(v.replay_link(left,ca,compiled,va,v.proof(row))==right, 'COM constructor replay differs')
    return row


def lookup_slot(image,owner,offset,name):
    refs = relocation_types(image)
    thunks = import_thunks(image)
    location = owner+offset
    require(refs.get(location)==3 and image_bytes(image,location-1,1)==b'\x68',
            'Missing Ole32 name argument')
    literal = v.s.ptr(image,location)
    text = name.encode('ascii')+b'\0'
    segment = image.get_section_by_rva(literal-image.OPTIONAL_HEADER.ImageBase)
    require(segment and not segment.Characteristics&0x80000000 and
            not has_relocation(image,literal,len(text)) and image_bytes(image,literal,len(text))==text,
            'Different Ole32 literal')
    if offset==2:
        call = location+4
        require(thunks(api.reg.direct_call(image,call))==(b'kernel32.dll',b'GetModuleHandleA') and
                image_bytes(image,call+5,6)==bytes.fromhex('8bd885db7460'),
                'Different Ole32 module handle data flow')
        return literal,None
    require(image_bytes(image,location+4,1)==b'\x53' and
            thunks(api.reg.direct_call(image,location+5))==(b'kernel32.dll',b'GetProcAddress') and
            image_bytes(image,location+10,1)==b'\xa3' and refs.get(location+11)==3,
            'Different Ole32 API resolution and store')
    slot = v.s.ptr(image,location+11)
    segment = image.get_section_by_rva(slot-image.OPTIONAL_HEADER.ImageBase)
    require(segment and segment.Characteristics&0x80000000 and not segment.Characteristics&0x20000000,
            'Ole32 API pointer is not a writable data slot')
    return literal,slot


def bindings(compiled,native,mapped,idr,map_text,pairs,index):
    source = api.SOURCE.read_text(encoding='latin1')
    images = compiled,native
    cctor, = mapped[1,'comobj.eolesyserror.create']
    nctor, = idr['_unit212.eolesyserror.create']
    cdetail, = mapped[1,'comobj.eoleexception.create']
    ndetail, = idr['_unit212.eoleexception.create']
    ctrim, = mapped[1,'comobj.trimpunctuation']
    ntrim = 0x6064B0
    require('inherited Create(TrimPunctuation(Message), ErrorCode, HelpContext);' in source and
            all(api.reg.direct_call(pe,at+0x35)==trim and api.reg.direct_call(pe,at+0x41)==ctor
                for pe,at,trim,ctor in zip(images,(cdetail,ndetail),(ctrim,ntrim),(cctor,nctor))),
            'Different EOleException message preparation or base constructor')
    for cls,left,right in (('EOleSysError',cctor,nctor),('EOleException',cdetail,ndetail)):
        vmts = v.s.class_identity(compiled,native,cls)
        yield left,right,dict(kind='Paired Delphi class and named native constructor', cls=cls, vmts=vmts)
    yield ctrim,ntrim,dict(kind='Static TrimPunctuation call by independently named constructor',
                          caller=(cdetail,ndetail), offset=0x35)

    yield ole.load_resource(compiled,native,mapped,idr,index)
    text, = re.findall(r"\bSOleError\s*=\s*'([^']+)';",COM_CONST.read_text(encoding='latin1'))
    cmodule, = mapped[2,'sysinit.hinstance']
    slots = tuple(v.s.ptr(pe,at+0x5B) for pe,at in zip(images,(cctor,nctor)))
    require('FmtStr(S, SOleError, [ErrorCode])' in source and all(
        relocation_types(pe).get(cell)==3 and resource_string_identity(pe,v.s.ptr(pe,cell))==(module,{0:text})
        for pe,cell,module in zip(images,slots,(cmodule,0x8FD668))), 'Different SOleError Delphi resource')
    yield *slots,dict(kind='Complete Delphi SOleError descriptor', value=text)

    cloader, = mapped[1,'comobj.loadcomexprocs']
    nloader = 0x606934
    require("Ole32 := Windows.GetModuleHandle('ole32.dll');" in source, 'Missing Ole32 module lookup')
    for name,offset in (('ole32.dll',2),('CoCreateInstanceEx',0x12),('CoInitializeEx',0x22),
                        ('CoAddRefServerProcess',0x32),('CoReleaseServerProcess',0x42),
                        ('CoResumeClassObjects',0x52),('CoSuspendClassObjects',0x62)):
        a,b = (lookup_slot(pe,at,offset,name) for pe,at in zip(images,(cloader,nloader)))
        yield a[0],b[0],dict(kind='Exact Ole32 module or API name', name=name)
        if a[1] is not None:
            require(f"@{name} := Windows.GetProcAddress(Ole32, '{name}');" in source and
                    mapped[2,'comobj.'+name.casefold()]=={a[1]}, 'Different named Ole32 procedure slot')
            if name=='CoCreateInstanceEx':
                require(ole.dynamic_api(native,b[1])['lookup_store']==nloader+offset+10,
                        'Native loader is not the witnessed Remote COM API producer')
            yield a[1],b[1],dict(kind='Typed Win32 GetProcAddress producer and retained slot', api=name)
