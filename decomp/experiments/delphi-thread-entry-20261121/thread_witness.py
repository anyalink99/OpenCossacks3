"""Confirm the registered ThreadProc callback and its Delphi thread object ABI."""
from pathlib import Path

from address_link import image_bytes, relocation_types
from runtime_slots import call

HERE=Path(__file__).resolve().parent
EXP=HERE.parent
CORE=EXP/'delphi-exception-data-bindings-20261121/witnesses.py'
FIELD=EXP/'delphi-editor-marks-and-socket-lists-20261121/witnesses.py'
SOURCE=HERE.parents[1]/'recovered/pascal-fast-rtl-123/Classes.pas'
NATIVE_RUNTIMES={'finally':0x404D1C,'any':0x404A68,'typed':0x404B94,
                 'done':0x404DD0,'raise':0x404D7C,'exit_finally':0x404E00}
RUNTIME_NAMES={'finally':'system.@handlefinally','any':'system.@handleanyexception',
               'typed':'system.@handleonexception','done':'system.@doneexcept',
               'raise':'system.@raiseagain','exit_finally':'system.@tryfinallyexit'}


def recover(v,helper,c,n,text,index,stock,idr,accepted,installed,rows,allowed_parents):
    core=v.load('_thread_exception_fields',CORE)
    entries,mapped,runtimes,abi,peer,owner=core.recover(
        v,helper,c,n,text,index,stock,idr,accepted,installed,rows,allowed_parents)
    if len(mapped[1,'system.@tryfinallyexit'])==1:
        runtimes['exit_finally']=next(iter(mapped[1,'system.@tryfinallyexit']))
    require=helper.require
    row,=rows
    ca,va=row['compiled_va'],row['va']
    require(row['source']['declaration']=='function ThreadProc(Thread: TThread): Integer;',
            'Different ThreadProc Pascal declaration')
    src=SOURCE.read_text(encoding='latin1')
    require('FHandle := BeginThread(nil, 0, @ThreadProc, Pointer(Self), CREATE_SUSPENDED, FThreadID);' in src
            and 'Thread.FFatalException := AcquireExceptionObject;' in src
            and 'Thread.FFinished := True;' in src and 'EndThread(Result);' in src,
            'Different registered callback or Delphi thread cleanup')
    parents=tuple(mapped[1,'classes.tthread.create'])
    ctor=0x42DE98
    require(idr['classes.tthread.create']=={ctor} and len(parents)==1, 'Different thread constructor owner')
    pc,=parents
    from address_link import address_fields
    paired=v.load('_thread_constructor_fields',FIELD)
    c_bound=v.code_symbols(text,c,'Classes',allow_methods=True)[pc]['upper_bound']
    native_bound=min(at for values in idr.values() for at in values if at>ctor)
    found=[]
    for pe,start,end,dest in ((c,pc,c_bound,ca),(n,ctor,native_bound,va)):
        fields=address_fields(v.decode(image_bytes(pe,start,end-start),start),start,pe)
        field,=(q for q in fields if q.target==dest and q.kind=='image_immediate')
        require(relocation_types(pe).get(start+field.offset)==3 and
                image_bytes(pe,start+field.offset-1,1)==b'\xb9','Different BeginThread ECX callback operand')
        found.append(field.offset)
    require(found[0]==found[1] and image_bytes(c,pc+found[0]-13,12)==image_bytes(n,ctor+found[1]-13,12),
            'Different typed BeginThread callback setup')
    offset=found[0]
    cv,nv=v.s.class_identity(c,n,'TThread')
    chains=[paired.class_chain(v,pe,x) for pe,x in ((c,cv),(n,nv))]
    require(chains[0]==chains[1] and chains[0][0][0]=='TThread','Different callback receiver ABI')
    entry=dict(kind='paired_BeginThread_Pascal_callback',symbol='Classes.ThreadProc',
               parent=ctor,operand=offset,layout=chains[0],vmts=[cv,nv])

    def owning(target,compiled,label):
        if (target,compiled,label)==(va,ca,'classes.threadproc'):
            return entry
        return owner(target,compiled,label)

    return entries,mapped,runtimes,abi,peer,owning
