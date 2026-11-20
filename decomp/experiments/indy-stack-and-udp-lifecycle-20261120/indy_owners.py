"""Reuse the proven Indy Winsock resolver, class and shared stack bindings."""
from pathlib import Path

from address_link import address_fields, relocation_types
from call_bindings import import_thunks
from trial import read, require, v

HERE = Path(__file__).resolve().parent
EXPERIMENT = v.D/'experiments/fast-script-98ab'
LEGACY = EXPERIMENT/'verify.py'
PAIRED = EXPERIMENT/'proof.json'
RTL = v.D/'reference/delphi7/Source/Rtl'
INPUTS = (HERE/'indy_owners.py', LEGACY, EXPERIMENT/'native_abi.py', PAIRED,
          EXPERIMENT/'inputs-sha256.json', v.D/'reference/delphi_metadata.json',
          RTL/'Sys/SysUtils.pas', RTL/'Common/Classes.pas')
legacy = v.load('_indy_stack_prior',LEGACY)


def indy_bindings(compiled,native,entries,mapped,idr,consumers):
    names = {row['symbol']:row['address'] for row in entries}
    pairs, evidence = legacy.carrier_bindings(compiled,native,names)
    slots, storage = legacy.storage_bindings(compiled,native,names,pairs)
    witnessed = {row['compiled_va']:row for row in evidence if 'compiled_va' in row}
    for ca,(va,label) in slots.items():
        witnessed[ca] = dict(kind='Verified Indy Winsock resolver table or shared stack producer',
                             symbol=label,retained_storage_evidence=storage)
    for ca,va,row in typed_bindings(compiled,native,names,mapped,idr):
        require(pairs.setdefault(ca,va)==va, 'Conflicting Delphi overload or shared variable')
        witnessed[ca] = row
    relocations = relocation_types(compiled),relocation_types(native)
    operands = set()
    for ca,left,na,right in consumers.values():
        fields = address_fields(v.decode(left,ca),ca,compiled),address_fields(v.decode(right,na),na,native)
        for a,b in zip(*fields):
            if ca<=a.target<ca+len(left):
                continue
            operands.add((a.target,b.target))
            if pairs.get(a.target)==b.target:
                continue
            cell = legacy.bind_indirection(compiled,native,a,b,*relocations,slots,names,pairs)
            if cell:
                require(pairs.setdefault(a.target,b.target)==b.target,'Different paired Indy indirection')
                witnessed[a.target] = cell
    for ca,va in sorted(operands):
        if pairs.get(ca)!=va:
            continue
        evidence = witnessed.get(ca)
        if evidence is None:
            cell = legacy.stock.scene.class_cell(compiled,ca,native,va)
            require(cell and cell['compiled_class']['name']==cell['native_class']['name']
                    and cell['compiled_class']['instance_size']==cell['native_class']['instance_size'],
                    'Previously matched static VMT cell lacks a paired Delphi class owner')
            evidence = dict(kind='Paired Delphi class and relocated VMT cell',class_cell=cell)
        yield ca,va,dict(evidence,compiled=ca,native=va)


def exact(images,roots,size,bindings=()):
    c,n = images
    a,b = roots
    left,right = [v.image_bytes(pe,at,size) for pe,at in zip(images,roots)]
    v.prove_body(left,a,c,right,b,n,dict(bindings))
    return dict(bytes=size,compiled_sha256=v.sha(left),native_sha256=v.sha(right))


def call(pe,at):
    raw = v.image_bytes(pe,at,5)
    require(raw[:1]==b'\xe8','Expected a direct typed Delphi call')
    return at+5+int.from_bytes(raw[1:],'little',signed=True)


def slot(pe,at):
    require(relocation_types(pe).get(at)==3,'Expected a retained HIGHLOW pointer')
    return v.s.ptr(pe,at)


def typed_bindings(c,n,names,mapped,idr):
    images = c,n
    frozen = [r for r in read(PAIRED)['functions'] if r['symbol']=='IdStack.TIdStack.CheckForSocketError']
    require({r['compiled_va'] for r in frozen}==mapped[1,'idstack.tidstack.checkforsocketerror']
            and {r['va'] for r in frozen}==idr['idstack.tidstack.checkforsocketerror'],
            'Different overloaded Indy error method MAP or native identities')
    for row in frozen:
        ca,va,size = row['compiled_va'],row['va'],row['size']
        require(v.sha(v.image_bytes(c,ca,size))==row['compiled_sha256']
                and v.sha(v.image_bytes(n,va,size))==row['native_sha256'],
                'Different previously linked Indy overload')
        yield ca,va,dict(kind='Frozen exact Indy CheckForSocketError overload',extent=size)

    def owner(name):
        a, = mapped[1,name.casefold()]
        b, = idr[name.casefold()]
        return a,b

    integers = 0x406F30,0x40C758
    source = (RTL/'Sys/SysUtils.pas').read_text(encoding='latin1')
    require('function IntToStr(Value: Integer): string;' in source
            and integers[0] in mapped[1,'sysutils.inttostr']
            and integers[1] in idr['sysutils.inttostr'],'Different Integer IntToStr overload')
    yield *integers,dict(kind='Complete Integer-to-AnsiString wrapper',
                         proof=exact(images,integers,29,(owner('SysUtils.CvtInt'),owner('System.@LStrFromPCharLen'))))

    source = (RTL/'Common/Classes.pas').read_text(encoding='latin1')
    sync = 0x416E08,0x42E240
    dispatch = 0x416CC8,0x42E100
    require('procedure TThread.Synchronize(Method: TThreadMethod);' in source
            and 'FSynchronize.FMethod := Method;' in source
            and {sync[0],dispatch[0]}==mapped[1,'classes.tthread.synchronize']
            and {sync[1],dispatch[1]}<=idr['classes.tthread.synchronize'],
            'Different named Delphi TThreadMethod overload')
    for pe,at in zip(images,dispatch):
        prefix = bytes.fromhex('8b5dfc8b430cff5308')
        require(v.image_bytes(pe,at+0x19,len(prefix))==prefix,'Different TThreadMethod Code/Data dispatch')
    yield *sync,dict(kind='Complete typed TThread.Synchronize wrapper with Code/Data callback',
                     proof=exact(images,sync,37,(dispatch,)))

    udp = 0x41C894,0x5B28F8
    require(tuple(slot(pe,at) for pe,at in zip(images,udp))==
            tuple(legacy.prior.class_identity(c,n,'TIdUDPListenerThread')),
            'Different typed UDP listener thread VMT cell')
    yield *udp,dict(kind='Paired RTTI and VMT cell for TIdUDPListenerThread')

    lock = 0x41FA90,0x90433C
    count = 0x41E9F8,0x8F791C
    cls = 0x418E68,0x43C4E4
    init = names['IdComponent.IdComponent'],0x5B1404
    create = owner('IdComponent.TIdComponent.Create')
    initializer = owner('SyncObjs.TCriticalSection.Create')
    source = (legacy.SOURCE/'IdComponent.pas').read_text(encoding='latin1')
    require('GStackCriticalSection := TCriticalSection.Create;' in source
            and 'Inc(GInstanceCount);' in source and 'Dec(GInstanceCount);' in source
            and mapped[2,'idcomponent.gstackcriticalsection']=={lock[0]}
            and mapped[2,'idcomponent.ginstancecount']=={count[0]}
            and idr['idcomponent.initialization']=={init[1]},
            'Different Indy stack lifetime source or MAP')
    require(tuple(slot(pe,at) for pe,at in zip(images,cls))==
            tuple(legacy.prior.class_identity(c,n,'TCriticalSection')),
            'Different native critical-section class')
    for pe,l,counter,class_cell,owner_at,ctor,make_lock in zip(images,lock,count,cls,init,create,initializer):
        require(slot(pe,owner_at+0x16)==class_cell and call(pe,owner_at+0x1A)==make_lock
                and v.image_bytes(pe,owner_at+0x1F,1)==b'\xa3' and slot(pe,owner_at+0x20)==l
                and v.image_bytes(pe,ctor+0x22,1)==b'\xa1' and slot(pe,ctor+0x23)==l
                and v.image_bytes(pe,ctor+0x39,2)==b'\xff\x05' and slot(pe,ctor+0x3B)==counter
                and v.image_bytes(pe,ctor+0x3F,2)==b'\x83\x3d' and slot(pe,ctor+0x41)==counter
                and legacy.native_abi.writable(pe,l) and legacy.native_abi.writable(pe,counter),
                'Different shared Indy critical-section or stack count producer')
    yield *lock,dict(kind='IdComponent initialization, receiver constructor, and typed critical section slot')
    yield *count,dict(kind='Named writable Indy instance count and paired increment and test')
