"""Recheck the ScktComp TLS callback and retained Winsock error resources."""
from pathlib import Path

from address_link import image_bytes, resource_string_identity
from runtime_slots import call,slot

HERE=Path(__file__).resolve().parent
EXP=HERE.parent
RETAINED=(EXP/'scktcomp-lookup-and-error-routing-20261120/socket_bindings.py',
          EXP/'terra-classes-tls-20261116/verify.py')


def facts(v,c,n,mapped,native_by_name,source,classes,abi,class_chain,paired_fields,accepted,require,imports):
    label='scktcomp.checksocketresult'
    ca,=mapped[1,label]
    va=0x5AAD90
    images=c,n
    entries=ca,va
    require(native_by_name[label]=={va},'Different named socket error routine')
    code=source['scktcomp']
    require('TSocketErrorProc = procedure (ErrorCode: Integer);' in code
            and 'ErrorProc: TSocketErrorProc;' in code
            and 'if Assigned(SocketThreadState.ErrorProc) then' in code
            and 'SocketThreadState.ErrorProc(Result)' in code,'Different TLS callback declaration')
    tls_call,=mapped[1,'sysinit.@gettls']
    tls=(tls_call,0x407D4C)
    require(native_by_name['_unit1.@gettls']=={tls[1]},'Different named original TLS runtime')
    for pe,start,addr in zip(images,entries,tls):
        require(call(pe,start+48)==call(pe,start+62)==addr
                and image_bytes(pe,start+53,7)==bytes.fromhex('83b81400000000')
                and image_bytes(pe,start+67,6)==bytes.fromhex('8bb014000000')
                and image_bytes(pe,start+73,4)==bytes.fromhex('8bc3ffd6'),
                'Different callback TLS read, calling convention or displacement')
    # The callback cell is borrowed at GetTls+20. Both uses are reads, and
    # the installation owns only the CheckSocketResult machine code interval.
    owner=dict(kind='paired_named_socket_error_routine_and_native_TLS_reads',
               symbol='ScktComp.CheckSocketResult',tls_offset=20,tls_width=4,
               tls_runtime=tls,callback_argument='EAX: Integer')
    res=tuple(slot(pe,a+121) for pe,a in zip(images,entries))
    mod_c,=mapped[2,'sysinit.hinstance']
    expected="Windows socket error: %s (%d), on API '%s'"
    for pe,at,module in zip(images,res,(mod_c,0x8FD668)):
        require(resource_string_identity(pe,slot(pe,at))==(module,{0:expected}),
                'Different pinned ScktComp error resource')
    cells=tuple(slot(pe,a+128) for pe,a in zip(images,entries))
    cv,nv=v.s.class_identity(c,n,'ESocketError')
    require(tuple(slot(pe,at) for pe,at in zip(images,cells))==(cv,nv)
            and cells[1]==0x5A9E74,'Different ESocketError class cell')
    layout=abi(cv,nv)
    peers={tls:dict(kind='paired_named_TLS_runtime',compiled=tls_call,native=tls[1]),
           res:dict(kind='paired_native_ScktComp_error_resource',text=expected),
           cells:dict(kind='paired_ESocketError_class_cell',layout=layout)}
    return peers,{va:owner}
