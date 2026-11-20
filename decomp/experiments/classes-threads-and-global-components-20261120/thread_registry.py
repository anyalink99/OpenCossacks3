"""Verify the Delphi Classes thread-event storage and callback list owners."""
from pathlib import Path

from address_link import has_relocation
from call_bindings import import_thunks
from trial import digest, read, require, v
from runtime_slots import SYSTEM, call, slot, storage
from string_filer import INPUTS as FILER_INPUTS, SOURCE, UPSTREAM, exact, named

HERE = Path(__file__).resolve().parent
WIN = v.D/'reference/delphi7/Source/Rtl/Win/Windows.pas'
INPUTS = (HERE/'thread_registry.py', WIN, *FILER_INPUTS)


def win_call(pe,at,entry):
    dest=call(pe,at)
    require(import_thunks(pe)(dest)==(b'kernel32.dll',entry),'Different Delphi thread API thunk')
    return dest


def registry_bindings(compiled,native,mapped,idr,rows):
    images=compiled,native
    source=SOURCE.read_text(encoding='latin1')
    require(digest(SOURCE)==read(UPSTREAM)['sources'][SOURCE.name]['sha256'],'Different Classes source')
    entries={a for addresses in idr.values() for a in addresses}
    for row in rows:
        a,b=row['va'],row['va']+row['size']
        require(idr[row['original_symbol']]=={a} and not any(a<x<b for x in entries),'Ambiguous Classes thread or registry owner')

    require('FindGlobalComponentProcs: TList;' in source and
            'FindGlobalComponentProcs := TList.Create;' in source and
            'FindGlobalComponentProcs.Remove(@AFindGlobalComponent);' in source,
            'Different global component registry type or operations')
    register=named(mapped,idr,'Classes.RegisterFindGlobalComponentProc')
    unregister=named(mapped,idr,'Classes.UnregisterFindGlobalComponentProc')
    find=named(mapped,idr,'Classes.FindGlobalComponent')
    registry=[]
    for pe,a,b,c in zip(images,register,unregister,find):
        target=slot(pe,a+6)
        require(slot(pe,a+0x1A)==slot(pe,a+0x23)==slot(pe,a+0x33)==target
                and slot(pe,b+2)==slot(pe,b+0xC)==target
                and slot(pe,c+9)==slot(pe,c+0x12)==slot(pe,c+0x22)==target,
                'Different reader, list creator, and remover storage')
        storage(pe,target)
        registry.append(target)
    require(mapped[2,'classes.findglobalcomponentprocs']=={registry[0]},'Wrong global component registry MAP slot')
    yield *registry,dict(kind='Paired TList callback registry and all three use sites')
    list_class=0x4163F8,0x422354
    require(tuple(slot(pe,a) for pe,a in zip(images,list_class))==tuple(v.s.class_identity(compiled,native,'TList')),
            'Different component callback registry class owner')
    yield *list_class,dict(kind='Relocated Delphi TList class and matching ABI')

    bootstrap=mapped[1,'system.system'],idr['system.initialization']
    root=0x423708,0x8FCDDC
    require('MainThreadID := GetCurrentThreadID;' in SYSTEM.read_text(encoding='latin1'),
            'Different System thread ownership initialization')
    slots=[]
    for pe,roots,cell in zip(images,bootstrap,root):
        owner,=roots
        win_call(pe,owner+0xC8,b'GetCurrentThreadId')
        require(v.image_bytes(pe,owner+0xCD,1)==b'\xa3' and slot(pe,owner+0xCE)==slot(pe,cell),
                'WaitFor and System initialization use different MainThreadID slots')
        slots.append(slot(pe,cell))
    require(mapped[2,'system.mainthreadid']=={slots[0]},'Wrong MainThreadID MAP storage')
    yield *root,dict(kind='Paired System.MainThreadID initialization from GetCurrentThreadId',slots=slots)

    init=named(mapped,idr,'Classes.InitThreadSynchronization')
    require("SyncEvent := CreateEvent(nil, True, False, '');" in source and
            'InitializeCriticalSection(ThreadLock);' in source and 'ThreadCount: Integer;' in source
            and 'ThreadLock: TRTLCriticalSection;' in source,
            'Different Delphi thread synchronization declarations')
    marker='_RTL_CRITICAL_SECTION = record'
    declaration=WIN.read_text(encoding='latin1').split(marker,1)[1].split('end;',1)[0]
    require([line.strip() for line in declaration.splitlines() if line.strip()]==[
        'DebugInfo: PRTLCriticalSectionDebug;', 'LockCount: Longint;', 'RecursionCount: Longint;',
        'OwningThread: THandle;', 'LockSemaphore: THandle;', 'Reserved: DWORD;',
    ], 'Different 32-bit Win32 critical section layout')
    line=(0x420FB0,0x42DBE8)
    locks=[]
    events=[]
    for pe,owner,name in zip(images,init,line):
        lock,event=slot(pe,owner+1),slot(pe,owner+0x1B)
        win_call(pe,owner+5,b'InitializeCriticalSection')
        win_call(pe,owner+0x15,b'CreateEventA')
        rva=lock-pe.OPTIONAL_HEADER.ImageBase
        sec=pe.get_section_by_rva(rva)
        require(sec and not sec.Characteristics&0x20000000 and sec.Characteristics&0x80000000
                and 0<=rva-sec.VirtualAddress<=sec.Misc_VirtualSize-24 and lock%4==0,
                'Delphi thread lock has a different critical section extent')
        require(slot(pe,owner+0x0B)==name and v.image_bytes(pe,name,1)==b'\0'
                and not has_relocation(pe,name,1) and
                v.image_bytes(pe,owner+0x0F,6)==b'\x6a\x00\x6a\xff\x6a\x00' and
                slot(pe,owner+0x21)==event,'Different Win32 event initialization mode, name or storage')
        storage(pe,event)
        locks.append(lock)
        events.append(event)
    require(mapped[2,'classes.threadlock']=={locks[0]} and mapped[2,'classes.syncevent']=={events[0]},
            'Thread lock or event MAP slot differs')
    yield *locks,dict(kind='Paired initialized Win32 critical section with 24-byte 32-bit extent')
    yield *events,dict(kind='Paired initialized manual-reset unsignaled synchronization event')
    yield *line,dict(kind='Zero-terminated empty event name')

    remove=named(mapped,idr,'Classes.RemoveThread')
    counts=tuple(slot(pe,at+1) for pe,at in zip(images,remove))
    require(counts==tuple(a+24 for a in locks) and mapped[2,'classes.threadcount']=={counts[0]}
            and 'InterlockedDecrement(ThreadCount);' in source, 'Different typed Delphi thread count global')
    for pe,addr in zip(images,counts):
        storage(pe,addr)
    yield *counts,dict(kind='Paired Integer ThreadCount after the critical section',width=4)

    boolean=0x42129C,0x42E058
    integer=0x421220,0x42DFDC
    require('procedure TThread.CheckThreadError(Success: Boolean);' in source and
            all(set(pair)==known for pair,known in zip(zip(boolean,integer),
                (mapped[1,'classes.tthread.checkthreaderror'],idr['classes.tthread.checkthreaderror']))),
            'Different Boolean thread-status overload')
    get_error=tuple(win_call(pe,at+7,b'GetLastError') for pe,at in zip(images,boolean))
    proof=exact(images,boolean,23,(get_error,integer))
    yield *boolean,dict(kind='Complete Boolean overload and Win32 error adoption ABI',proof=proof)

    method=0x42141C,0x42E240
    record=0x4212DC,0x42E100
    require('procedure TThread.Synchronize(Method: TThreadMethod);' in source and
            'FSynchronize.FMethod := Method;' in source and
            all(set(p)==known for p,known in zip(zip(method,record),
                (mapped[1,'classes.tthread.synchronize'],idr['classes.tthread.synchronize']))),
            'Different Synchronize method overload or record ownership')
    proof=exact(images,method,37,(record,))
    yield *method,dict(kind='Complete method-pointer overload with retained synchronization record',proof=proof)
    yield *named(mapped,idr,'Classes.TThread.CallOnTerminate'),dict(
        kind='Paired method callback for TThread.CallOnTerminate')
