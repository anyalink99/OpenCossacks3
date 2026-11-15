"""Owned Classes registry and thread state, from complete native initializers."""
import re
from address_link import decode, image_bytes, relocation_types, sha

INIT=0x42F6AC
SYNC_INIT=0x42DBB8
NATIVE_FINALLY=0x404D1C
NATIVE_SYMBOLS={
    'Classes.Initialization':INIT,
    'Classes.InitThreadSynchronization':SYNC_INIT,
    'Classes.DoneThreadSynchronization':0x42DBEC,
    'Consts.Finalization':0x42FA80,
    'Classes.TRegGroups.Create':0x423BE4,
    'Classes.TThreadList.Create':0x4252F0,
    'SysUtils.TMultiReadExclusiveWriteSynchronizer.Create':0x412844,
    'System.@IntfCopy':0x407634,
}

def pin(c,n,names,index,prior,source,idr):
    for name,va in NATIVE_SYMBOLS.items():
        assert re.search(re.escape(f'{name}_{va:08X}')+r'\b',idr,re.I)
    assertions=('RegGroups := TRegGroups.Create;', 'IntConstList := TThreadList.Create;',
                'GlobalFixupList := TThreadList.Create;', 'GlobalNameSpace: IReadWriteSync;',
                'GlobalNameSpace := TMultiReadExclusiveWriteSynchronizer.Create;',
                'ThreadLock: TRTLCriticalSection;', 'InitializeCriticalSection(ThreadLock);',
                "SyncEvent := CreateEvent(nil, True, False, '');")
    assert all(item in source for item in assertions)
    owner=source.split('\ninitialization\n')[1].split('\nfinalization\n')[0]
    assert [owner.index(q) for q in assertions[:3]]==sorted(owner.index(q) for q in assertions[:3])
    reloc_c,reloc_n=relocation_types(c),relocation_types(n)
    def native_region(start,upper):
        owners=[int(k) for k in index['ranges'] if start<int(k)<upper]
        assert not owners or min(owners)>start
        body,graph=prior.managed.bounded(n,start,min(owners,default=upper),NATIVE_FINALLY)
        return body,graph
    def compiled_region(label):
        start=names[label]
        upper=min(x for x in names.values() if x>start)
        body,graph=prior.managed.bounded(c,start,upper,names['System.@HandleFinally'])
        return start,body,graph
    cp,cb,cg=compiled_region('Classes.Classes')
    nb,ng=native_region(INIT,NATIVE_SYMBOLS['Consts.Finalization'])
    ci,ni=decode(cb,cp),decode(nb,INIT)
    def check_storage(pe,va,size):
        section=pe.get_section_by_rva(va-pe.OPTIONAL_HEADER.ImageBase)
        off=va-pe.OPTIONAL_HEADER.ImageBase-section.VirtualAddress
        assert section.Characteristics & 0x80000000 and not section.Characteristics & 0x20000000
        assert 0<=off and off+size<=section.Misc_VirtualSize
        if off<section.SizeOfRawData:
            assert image_bytes(pe,va,size)==bytes(size)
    def allocations(seq,rel,cell,ctor):
        result=[]
        for i in range(1,len(seq)-2):
            flag,load,call,store=seq[i-1:i+3]
            if bytes(load.bytes)!=b'\xa1'+cell.to_bytes(4,'little'):continue
            if bytes(flag.bytes)!=b'\xb2\x01' or call.mnemonic!='call' or store.bytes[:1]!=b'\xa3':continue
            assert call.operands[0].imm==ctor and rel.get(load.address+1)==rel.get(store.address+1)==3
            result.append((int.from_bytes(store.bytes[1:],'little'),store.address))
        return result
    def interface(seq,rel,cell,ctor,copy):
        found=[]
        for i in range(1,len(seq)-7):
            flag,load,call,move,test,branch,adjust,store,assign=seq[i-1:i+8]
            if bytes(load.bytes)!=b'\xa1'+cell.to_bytes(4,'little'):continue
            assert bytes(flag.bytes)==b'\xb2\x01'
            assert call.mnemonic=='call' and call.operands[0].imm==ctor
            assert [bytes(q.bytes) for q in (move,test,branch,adjust)]==[b'\x8b\xd0',b'\x85\xd2',b'\x74\x03',b'\x83\xea\xd4']
            assert store.bytes[:1]==b'\xb8' and assign.mnemonic=='call' and assign.operands[0].imm==copy
            assert rel.get(load.address+1)==rel.get(store.address+1)==3
            found.append((int.from_bytes(store.bytes[1:],'little'),store.address))
        result,=found
        return result
    bindings={}
    evidence=[]
    def record(name,compiled,native,size,anchor,typ):
        assert compiled[0]==names['Classes.'+name]
        check_storage(c,compiled[0],size)
        check_storage(n,native[0],size)
        bindings[compiled[0]]=native[0]
        evidence.append(dict(symbol='Classes.'+name,type=typ,size=size,native_va=native[0],
            compiled_va=compiled[0],native_write=native[1],compiled_write=compiled[1],native_initializer=anchor,
            data_ownership='original runtime',source_data_installed=False))
    for typ,variables in (('TRegGroups',['RegGroups']),('TThreadList',['IntConstList','GlobalFixupList'])):
        cv,nv=prior.class_identity(c,n,typ)
        ctor='Classes.'+typ+'.Create'
        cc=allocations(ci,reloc_c,cv-76,names[ctor])
        nc=allocations(ni,reloc_n,nv-76,NATIVE_SYMBOLS[ctor])
        assert len(cc)==len(nc)==len(variables)
        for name,actual,original in zip(variables,cc,nc):
            record(name,actual,original,4,INIT,typ)
    typ='TMultiReadExclusiveWriteSynchronizer'
    cv,nv=prior.class_identity(c,n,typ)
    ctor='SysUtils.'+typ+'.Create'
    cp_store=interface(ci,reloc_c,cv-76,names[ctor],names['System.@IntfCopy'])
    np_store=interface(ni,reloc_n,nv-76,NATIVE_SYMBOLS[ctor],NATIVE_SYMBOLS['System.@IntfCopy'])
    record('GlobalNameSpace',cp_store,np_store,4,INIT,'IReadWriteSync')
    sp,sb,sg=compiled_region('Classes.InitThreadSynchronization')
    rb,rg=native_region(SYNC_INIT,NATIVE_SYMBOLS['Classes.DoneThreadSynchronization'])
    def import_id(pe,addr):
        raw=image_bytes(pe,addr,6)
        if raw[:2]!=b'\xff\x25' or relocation_types(pe).get(addr+2)!=3:
            return None
        return prior.imports(pe).get(int.from_bytes(raw[2:],'little'))
    def thread(pe,body,start,rel):
        seq=decode(body,start)
        stores={}
        for i,q in enumerate(seq):
            if q.mnemonic!='call':continue
            identity=import_id(pe,q.operands[0].imm)
            if identity==('kernel32.dll','InitializeCriticalSection'):
                prev=seq[i-1]
                assert prev.bytes[:1]==b'\x68' and rel.get(prev.address+1)==3
                stores['ThreadLock']=(int.from_bytes(prev.bytes[1:],'little'),prev.address)
            elif identity==('kernel32.dll','CreateEventA'):
                assert bytes(seq[i-1].bytes)==b'\x6a\x00'
                following=seq[i+1]
                assert following.bytes[:1]==b'\xa3' and rel.get(following.address+1)==3
                stores['SyncEvent']=(int.from_bytes(following.bytes[1:],'little'),following.address)
        return stores
    active,original=thread(c,sb,sp,reloc_c),thread(n,rb,SYNC_INIT,reloc_n)
    for name,size,typ in (('ThreadLock',24,'TRTLCriticalSection'),('SyncEvent',4,'THandle')):
        record(name,active[name],original[name],size,SYNC_INIT,typ)
    owners=[dict(native_va=INIT,compiled_va=cp,native_sha256=sha(nb),compiled_sha256=sha(cb),
                 native_graph=ng,compiled_graph=cg),
            dict(native_va=SYNC_INIT,compiled_va=sp,native_sha256=sha(rb),compiled_sha256=sha(sb),
                 native_graph=rg,compiled_graph=sg)]
    return bindings,evidence,owners
