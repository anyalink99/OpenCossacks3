"""Reuse the installed Delphi address and native owner checks."""
from hashlib import sha256

NATIVE_RUNTIMES={'finally':0x404d1c,'any':0x404a68,'typed':0x404b94,'done':0x404dd0,'raise':0x404d7c,'exit_finally':0x404e00}
RUNTIME_NAMES={'finally':'system.@handlefinally','any':'system.@handleanyexception',
               'typed':'system.@handleonexception','done':'system.@doneexcept','raise':'system.@raiseagain','exit_finally':'system.@tryfinallyexit'}


def recover(v,helper,c,native,text,index,stock,idr,accepted_by,installed,rows,allowed_parents):
    source=v.D/'experiments/delphi-exception-data-bindings-20261121/witnesses.py'
    helper.require(sha256(source.read_bytes()).hexdigest()=='03bbf0eac499fdd8cc89596218e16d15c9b046a584128bb87460a418b856e4b6', 'Different pinned exception address checks')
    binding=v.load('_frame_stack_address_witnesses',source)
    entries,mapped,old_runtime,abi,existing,owner=binding.recover(
        v,helper,c,native,text,index,stock,idr,accepted_by,installed,rows,allowed_parents)
    compiled_exit,=mapped[1,'system.@tryfinallyexit']
    native_exit,=idr['system.@tryfinallyexit']
    helper.require(native_exit==NATIVE_RUNTIMES['exit_finally'],'Different finally unwind helper position')
    code=bytes.fromhex('31d28b4c24088b44240483c105648902ffd1c20c00')
    helper.require(v.image_bytes(c,compiled_exit,len(code))==v.image_bytes(native,native_exit,len(code))==code,
                   'Different verified SEH pop, handler+5 call or RET 12 convention')
    pascal=(v.D/'reference/delphi7/Source/Rtl/Sys/System.pas').read_text(encoding='latin1')
    source=pascal.split('procedure   _TryFinallyExit;',1)[1].split('end;',1)[0]
    helper.require(all(line in source for line in ('MOV     ECX,[ESP+4].TExcFrame.desc','ADD     ECX,TExcDesc.instructions',
                     'MOV     FS:[EDX],EAX','CALL    ECX','RET     12')),
                   'Different Delphi early finally ABI declaration')
    statement=dict(role='stock_try_finally_exit',symbol='System.@TryFinallyExit',size=len(code),
                   compiled_va=compiled_exit,native_va=native_exit,sha256=v.sha(code),
                   handler_delta=5,abi_cleanup_bytes=12,source_credit=False)

    def peer(a,b):
        if a.relative and b.relative and (a.target,b.target)==(compiled_exit,native_exit):
            return statement
        return existing(a,b)

    return entries,mapped,{**old_runtime,'exit_finally':compiled_exit},[*abi,statement],peer,owner
