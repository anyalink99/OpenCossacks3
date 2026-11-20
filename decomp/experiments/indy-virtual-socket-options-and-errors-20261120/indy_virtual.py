"""Independently check Indy socket-option selectors and native error resources."""
from pathlib import Path

from address_link import address_fields, closed_cfg, resource_string_identity
from call_bindings import import_thunks
from dispatch_tables import TABLE_INPUTS, verify_dispatch
from indy_owners import INPUTS as INDY_INPUTS, call, indy_bindings, legacy, slot
from trial import require, v

HERE = Path(__file__).resolve().parent
RTL = v.D/'reference/delphi7/Source/Rtl/Sys/System.pas'
INPUTS = (HERE/'indy_virtual.py', RTL, *TABLE_INPUTS, *INDY_INPUTS)


def resource_loader(compiled,native,mapped,idr):
    pair = 0x40573C,0x407AE0
    require(mapped[1,'system.loadresstring']=={pair[0]} and idr['system.loadstr']=={pair[1]}
            and 'function LoadResString(ResStringRec: PResStringRec): string;' in RTL.read_text(encoding='latin1'),
            'Wrong Delphi PResStringRec loader')
    graphs = []
    for pe,at,header,capacity,trailer,is_compiled in (
        (compiled,pair[0],'535681c400fcffff',1024,'81c4000400005e5bc3',True),
        (native,pair[1],'535681c404f0ffff50',4096,'81c4001000005e5bc3',False),
    ):
        begin=len(bytes.fromhex(header))
        raw=v.image_bytes(pe,at,begin+78)
        require(raw[:begin]==bytes.fromhex(header) and raw[-9:]==bytes.fromhex(trailer)
                and raw[begin+17:begin+22]==b'\x68'+capacity.to_bytes(4,'little'),
                'Different LoadString stack frame or capacity')
        decoded=v.decode(raw,at)
        closed_cfg(decoded,at,address_fields(decoded,at,pe))
        for offset,name in ((0x23,'findresourcehinstance'),(0x34,'@lstrfrompcharlen'),(0x40,'@lstrfrompchar')):
            address=call(pe,at+begin+offset)
            choices=mapped[1,'system.'+name] if is_compiled else idr['system.'+name]
            require(choices=={address}, 'Different descriptor/AnsiString loader helper')
        require(import_thunks(pe)(call(pe,at+begin+0x29))==(b'user32.dll',b'LoadStringA'),
                'Wrong LoadStringA target')
        core=bytearray(raw[begin:-9])
        for offset in (17,0x23,0x29,0x34,0x40):
            core[offset+1:offset+5]=bytes(4)
        graphs.append(bytes(core))
    require(graphs[0]==graphs[1], 'Different native resource loader instruction sequence')
    return pair


def virtual_bindings(compiled,native,entries,mapped,idr,rows,consumers):
    yield from indy_bindings(compiled,native,entries,mapped,idr,consumers)
    yield from verify_dispatch(compiled,native,mapped,rows)
    yield *resource_loader(compiled,native,mapped,idr),dict(
        kind='Paired whole Delphi PResStringRec loader and AnsiString ABI',capacities=[1024,4096])
    images=compiled,native
    module,=mapped[2,'sysinit.hinstance']
    for ca,va,text in ((0x41EBEC,0x8FC4D0,'Host not found.'),
                       (0x41EA24,0x8FBA7C,'Socket Error # %d\r\n%s'),
                       (0x41EC38,0x8FC648,'Cannot call TerminateAndWaitFor on FreeAndTerminate threads')):
        for pe,cell,owner in zip(images,(ca,va),(module,0x8FD668)):
            require(resource_string_identity(pe,slot(pe,cell))==(owner,{0:text}),
                    'Different native thread or Winsock error text')
        yield ca,va,dict(kind='Paired relocated error resource and module',text=text)

    pair=0x41BEFC,0x5B1ED4
    cls='EIdThreadTerminateAndWaitFor'
    require(tuple(slot(pe,at) for pe,at in zip(images,pair))==
            tuple(legacy.prior.class_identity(compiled,native,cls)),'Different typed thread exception class')
    yield *pair,dict(kind='Paired thread exception class and relocated VMT',class_name=cls)

    parent=0x419378,0x5AF184
    vmts=legacy.prior.class_identity(compiled,native,'TIdStack')
    require(mapped[1,'idstack.tidstack.wstranslatesocketerrormsg']=={parent[0]} and
            tuple(slot(pe,at+104) for pe,at in zip(images,vmts))==parent,
            'Different inherited TIdStack error translation slot')
    yield *parent,dict(kind='Paired TIdStack virtual error translation',slot=104,vmts=vmts)
