"""Prove ScktComp's typed retained socket and application callbacks."""
from pathlib import Path
import re

from address_link import ansi_literal, has_relocation, resource_string_identity
from call_bindings import import_thunks
from trial import require, v
from runtime_slots import call, slot, storage
from string_filer import INPUTS as FILER_INPUTS, exact, named

HERE=Path(__file__).resolve().parent
SOURCE=v.D/'recovered/pascal-fast-vcl-120/ScktComp.pas'
FORMS=v.D/'recovered/pascal-vcl-142/Forms.pas'
CLASSES=v.D/'recovered/pascal-fast-rtl-123/Classes.pas'
INPUTS=HERE/'socket_bindings.py', SOURCE, FORMS, CLASSES, *FILER_INPUTS


def socket_bindings(compiled,native,mapped,idr):
    images=compiled,native
    source=SOURCE.read_text(encoding='latin1')
    module=mapped[2,'sysinit.hinstance'],{0x8FD668}
    for label,ca,va,text in (
        ('sWindowsSocketError',0x469204,0x8FC958,"Windows socket error: %s (%d), on API '%s'"),
        ('sCantChangeWhileActive',0x469140,0x8FC590,"Can't change value while socket is active"),
    ):
        require('@'+label in source,'Different native socket resource use')
        for pe,at,known in zip(images,(ca,va),module):
            item=resource_string_identity(pe,slot(pe,at))
            require(item and known=={item[0]} and item[1]=={0:text},'Different ScktComp resource text or module')
        yield ca,va,dict(kind='Paired Delphi socket resource text and module',symbol=label,text=text)

    for label,ca,va in (
        ('ESocketError',0x464090,0x5A9E74),
        ('TServerClientWinSocket',0x4644D8,0x5AA2BC),
        ('EAbort',0x40725C,0x40AFA0),
    ):
        require(tuple(slot(pe,at) for pe,at in zip(images,(ca,va)))==tuple(v.s.class_identity(compiled,native,label)),
                'Different ScktComp class identity or extent')
        yield ca,va,dict(kind='Relocated paired Delphi VMT and class RTTI',class_name=label)

    for label in ('DoRead','DoWrite','DoHandleException'):
        yield *named(mapped,idr,'ScktComp.TServerClientThread.'+label),dict(
            kind='Paired typed TThreadMethod entry for Delphi socket callbacks',symbol=label)
    method,record=(0x41D6C0,0x42E240),(0x41D580,0x42E100)
    require('procedure TThread.Synchronize(Method: TThreadMethod);' in CLASSES.read_text(encoding='latin1')
            and all({a,b}==known for a,b,known in zip(method,record,
                (mapped[1,'classes.tthread.synchronize'],idr['classes.tthread.synchronize']))),
            'Different Delphi Synchronize method overload')
    yield *method,dict(kind='Complete typed method-pointer Synchronize overload',proof=exact(images,method,37,(record,)))

    callback=0x4691A0,0x8FC74C
    forms=FORMS.read_text(encoding='latin1')
    classes=CLASSES.read_text(encoding='latin1')
    require('ApplicationShowException: procedure (E: Exception) of object = nil;' in classes and
            'Classes.ApplicationShowException := ShowException;' in forms and
            'Classes.ApplicationShowException := nil;' in forms and 'ApplicationShowException(FException);' in source,
            'Different TApplication exception callback lifetime or signature')
    create=named(mapped,idr,'Forms.TApplication.Create')
    destroy=named(mapped,idr,'Forms.TApplication.Destroy')
    handler=named(mapped,idr,'Forms.TApplication.ShowException')
    for pe,ctors,dtors,method,cell in zip(images,create,destroy,handler,callback):
        require(v.image_bytes(pe,ctors+0x4B,1)==b'\xa1' and slot(pe,ctors+0x4C)==cell and
                v.image_bytes(pe,ctors+0x50,5)==b'\x89\x58\x04\xc7\x00' and slot(pe,ctors+0x55)==method,
                'Different ApplicationShowException method and instance writer')
        require(v.image_bytes(pe,dtors+0x44,1)==b'\xa1' and slot(pe,dtors+0x45)==cell and
                slot(pe,dtors+0x52)==cell and v.image_bytes(pe,dtors+0x56,7)==b'\x33\xd2\x89\x10\x89\x50\x04',
                'Different destructor ownership guard or callback clear')
        addr=slot(pe,cell)
        storage(pe,addr)
        storage(pe,addr+4)
    require(mapped[2,'classes.applicationshowexception']=={slot(compiled,callback[0])},'Different Classes callback MAP slot')
    yield *callback,dict(kind='Paired TApplication constructor and destructor own the two-pointer exception callback')

    discard=0x406724,0x40888C
    require(mapped[1,'windows.defwindowproc']=={discard[0]}
            and all(import_thunks(pe)(at)==(b'user32.dll',b'DefWindowProcA') for pe,at in zip(images,discard)),
            'Different Windows default socket message procedure')
    yield *discard,dict(kind='Exact User32.DefWindowProcA import thunk')
    proto=0x465948,0x5AB7C8
    require("getservbyname(PChar(Service), 'tcp')" in source and all(
        v.image_bytes(pe,at,4)==b'tcp\0' and not has_relocation(pe,at,4) for pe,at in zip(images,proto)),
        'Different service lookup protocol literal')
    yield *proto,dict(kind='Exact NUL-terminated protocol string for lookup',text='tcp')

    ordered=re.search(r'TAsyncStyle = \(([^)]+)\);',source)
    require(ordered and 'TAsyncStyles = set of TAsyncStyle;' in source,'Different socket async set declaration')
    styles=[x.strip() for x in ordered.group(1).split(',')]
    for pair,selected in (
        ((0x466318,0x5AC2DC),()),((0x46631C,0x5AC2E0),('asRead','asWrite','asConnect','asClose')),
        ((0x466970,0x5AC950),()),((0x466974,0x5AC954),('asAccept',)),
    ):
        require('ASyncStyles := ['+', '.join(selected)+'];' in source,'Different declared socket async style set')
        mask=sum(1<<styles.index(name) for name in selected)
        require(all(v.image_bytes(pe,at,4)==mask.to_bytes(4,'little') and not has_relocation(pe,at,4)
                    for pe,at in zip(images,pair)),'Different compiled Delphi socket mode set')
        yield *pair,dict(kind='Identical typed socket async style bitset',members=selected,mask=mask)

    description=0x4662AC,0x5AC270
    require("'ASync Lookup'" in source and all(
        ansi_literal(pe,at)==bytes.fromhex('ffffffff0c000000')+b'ASync Lookup\0'
        for pe,at in zip(images,description)), 'Different async error string record')
    yield *description,dict(kind='Identical AnsiString error description',text='ASync Lookup')

    async_init=0x465314,0x5AB07C
    require('procedure TCustomWinSocket.AsyncInitSocket(const Name, Address, Service: string; Port: Word; QueueSize: Integer; Client: Boolean);'
            in ' '.join(source.split()) and mapped[1,'scktcomp.tcustomwinsocket.asyncinitsocket']=={async_init[0]},
            'Different borrowed AsyncInitSocket declaration')
    for method,offset,prefix in (
        ('Open',0xCB,'50668b450c506a006a018b4df88bd78b45fc'),
        ('Listen',0xD0,'8b4510508b450c506a008b4df88bd78b45fc'),
    ):
        owners=named(mapped,idr,'ScktComp.TCustomWinSocket.'+method)
        setup=bytes.fromhex(prefix)
        for pe,owner,target in zip(images,owners,async_init):
            require(call(pe,owner+offset)==target and v.image_bytes(pe,owner+offset-len(setup),len(setup))==setup,
                    'Different paired socket open/listen async argument marshaling')
    init_code=bytes.fromhex('558bec83c4f85356578bf98bf28945fc8b5d0833c055')
    for pe,at in zip(images,async_init):
        prefix=v.image_bytes(pe,at,len(init_code))
        require(prefix==init_code,'Different retained Delphi socket async routine frame')
    yield *async_init,dict(kind='Typed retained AsyncInitSocket with separate Open and Listen callers',
                           source_credit=0)
