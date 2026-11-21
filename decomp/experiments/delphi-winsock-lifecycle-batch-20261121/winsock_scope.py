"""Bind Winsock loader roles to the full ordinal table and unit lifecycle."""
from address_link import ansi_literal, image_bytes, relocation_types, resource_string_identity
from d7_unit_lifecycle import NATIVE_STARTUP_TABLE, select_table
from runtime_slots import call, slot


def facts(v, h, c, n, mapped, idr, sources):
    require = h.require
    old = v.load('_validated_winsock_dispatch', v.D/'experiments/delphi-indy-service-lookups-20261121/winsock_types.py')
    _, sample = next(iter(old.recover(v, require, c, n, mapped, idr).items()))
    imports = h.import_thunks(c), h.import_thunks(n)
    images = c, n
    src = sources['idwinsock2'].read_text(encoding='latin1')
    stack = sources['idstackwindows'].read_text(encoding='latin1')
    res = sources['idresourcestrings'].read_text(encoding='latin1')
    bindings, owners = {}, {}

    def addresses(name, nva):
        ca, = mapped[1, name.casefold()]
        return ca, nva

    def add(pair, kind, **fields):
        evidence = dict(kind=kind, **fields)
        require(bindings.setdefault(pair, evidence) == evidence, 'Different paired Winsock identity')
        return evidence

    def owner(pair, kind, **fields):
        owners[pair[1]] = add(pair,kind,**fields)

    def operand(pe, begin, offset, opcode):
        require(image_bytes(pe, begin+offset-len(opcode), len(opcode)) == opcode,
                'Different relocated Winsock operand opcode')
        return slot(pe, begin+offset)

    def shared_operand(entries, offset, opcode):
        return tuple(operand(pe, entry, offset, bytes.fromhex(opcode)) for pe, entry in zip(images, entries))

    def calls(entries, offset):
        return tuple(call(pe, entry+offset) for pe, entry in zip(images, entries))

    def imported(entries, offset, name):
        require(tuple(lookup(target) for lookup, target in zip(imports, calls(entries, offset)))
                == ((b'kernel32.dll', name.encode()),)*2, 'Different Winsock resolver import '+name)

    dispatch = sample['compiled_dispatcher'], sample['native_dispatcher']
    table = sample['compiled_table'], sample['native_table']
    initstub = addresses('IdWinSock2.WS2StubInit', 0x5AEB8C)
    unload = addresses('IdWinSock2.WS2Unload', 0x5ADD2C)
    startup = addresses('IdWinSock2.WSAStartup', 0x5AEBB0)
    build = addresses('IdWinSock2.EIdWS2StubError.Build', 0x5ADC54)
    stack_ctor = addresses('IdStackWindows.TIdStackWindows.Create', 0x5AF8A8)
    cinit, = mapped[1,'idwinsock2.idwinsock2']
    nini, = idr['_unit191.initialization']
    fini = addresses('IdWinSock2.Finalization', next(iter(idr['_unit191.finalization'])))
    require(len(idr['_unit191.finalization'])==1, 'Ambiguous unit finalizer')
    ini = cinit, nini
    _, c_life = select_table(c, [cinit])
    _, n_life = select_table(n, [], NATIVE_STARTUP_TABLE)
    require(all((a,b) in r for a,b,r in zip(ini,fini,(c_life,n_life))) and
            calls(ini,9)==initstub and calls(fini,25)==unload and calls(unload,22)==initstub,
            'Different Winsock unit startup and teardown')
    require('initialization\n  WS2StubInit;\nfinalization\n  WS2Unload;' in src and
            'h := InterlockedExchange(Integer(hWS2Dll),0);' in src and 'Windows.FreeLibrary(h);' in src,
            'Different Pascal unit startup and teardown')
    counter = shared_operand(ini, 2, '832d')
    require(counter == shared_operand(fini, 19, 'ff05') and all(
        image_bytes(pe, root+6, 3)==bytes.fromhex('017305') and image_bytes(pe,root+14,1)==bytes.fromhex('c3')
        for pe,root in zip(images,ini)), 'Different unit counter graph')
    owner(dispatch,'typed_ordinal_dispatch_owner',entries=sample['entries'],table=table)
    owner(initstub,'paired_unit_initializer_call',entry=ini,call_offset=9,table=table)
    owner(unload,'paired_unit_finalizer_call',entry=fini,call_offset=25,initializer=ini)
    owner(fini,'paired_delphi_unit_lifecycle_entry',initializer=ini,table_indices=[
        c_life.index((cinit,fini[0])),n_life.index((nini,fini[1]))])
    owner(ini,'paired_delphi_unit_lifecycle_entry',finalizer=fini)
    add(counter,'paired_delphi_unit_state_counter',width=4,initializer=ini,finalizer=fini)
    add(table,'complete_typed_ordinal_table',entries=sample['entries'],dispatch=dispatch)
    handle = shared_operand(initstub,4,'a3')
    require(mapped[2,'idwinsock2.hws2dll']=={handle[0]} and
            handle == tuple(t-4 for t in table) and 'hWS2Dll : THandle = 0;' in src and
            shared_operand(initstub,14,'b8') == table,
            'Different declared Winsock handle or init table')
    require(shared_operand(unload,3,'68')==handle and shared_operand(startup,53,'a3')==handle
            and shared_operand(startup,31,'833d')==handle,
            'Different handle clearing and load sites')
    imported(unload,7,'InterlockedExchange')
    imported(unload,17,'FreeLibrary')
    imported(startup,47,'LoadLibraryA')
    imported(startup,147,'GetProcAddress')
    add(handle,'paired_initialized_THandle_storage',width=4,
        initializer=initstub,unloader=unload,loader=startup,entries=sample['entries'])

    require('constructor Create; override;' in stack and
            'if WSAStartup($202, sData) = SOCKET_ERROR then begin' in stack and
            idr['idstackwindows.sub_005af8a8']=={stack_ctor[1]} and
            calls(stack_ctor,79)==startup, 'Different stack constructor and WSAStartup call')
    ct, nt = v.s.class_identity(c,n,'TIdStackWindows')
    witness_offset, = [off for off in range(0,132,4) if all(
        relocation_types(pe).get(at+off)==3 and v.s.ptr(pe,at+off)==target
        for pe,at,target in zip(images,(ct,nt),stack_ctor))]
    require(all(image_bytes(pe,root+74,5)==bytes.fromhex('6802020000')
                for pe,root in zip(images,stack_ctor)), 'Different stdcall Winsock 2.2 argument')
    owner(startup,'paired_class_virtual_constructor_call',parent=stack_ctor,call_offset=79,
          parents_vmt=(ct,nt),constructor_slot=witness_offset,signature='stdcall Word; var TWSAData: Integer')

    cvmt, nvmt = v.s.class_identity(c,n,'EIdWS2StubError')
    vmt = cvmt-76, nvmt-76
    require(idr['_unit191.eidws2stuberror.create']=={build[1]} and
            'constructor EIdWS2StubError.Build( const ATitle : String; AWin32Error : DWORD );' in src and
            calls(dispatch,104)==calls(startup,126)==build and
            all(slot(pe,root+off)==head and slot(pe,head)==address
                for pe,root,off,head,address in zip(images,dispatch,(100,100),vmt,(cvmt,nvmt))) and
            shared_operand(startup,122,'a1')==vmt,
            'Different exact Winsock error constructor call/type')
    add(build,'paired_named_error_constructor',class_vmt=(cvmt,nvmt),dispatcher=dispatch,loader=startup,
        signature='const String; DWORD')
    add(vmt,'paired_class_register_constructor_metaclass',class_name='EIdWS2StubError',vmt=(cvmt,nvmt))

    require('WS2_WSAStartup : lpfn_WSASTARTUP;' in src and
            'WS2_WSAStartup := lpfn_WSASTARTUP( Windows.GetProcAddress( hWS2Dll, ' in src and
            'lpfn_WSASTARTUP = function ( const wVersionRequired: word; var WSData: TWSAData ): Integer; stdcall;' in src,
            'Different Winsock import pointer type')
    proc = shared_operand(startup,153,'a3')
    require(mapped[2,'idwinsock2.ws2_wsastartup']=={proc[0]} and shared_operand(startup,168,'ff15')==proc,
            'Different WSAStartup resolution store and use')
    add(proc,'paired_stdcall_procedure_variable_store_and_dispatch',width=4,entry=startup,
        import_name='WSAStartup',store_operand=153,call_operand=168)

    for off,literal in ((43,b'WS2_32.DLL'),(137,b'WSAStartup')):
        pair=tuple(slot(pe,at+off) for pe,at in zip(images,startup))
        require(all(image_bytes(pe,target,len(literal)+1)==literal+bytes(1) and
                    not pe.get_section_by_rva(target-pe.OPTIONAL_HEADER.ImageBase).Characteristics&0x80000000
                    for pe,target in zip(images,pair)) and literal.decode() in src,
                'Different source-owned Winsock C string')
        add(pair,'paired_winsock_PChar',literal=literal.decode(),entry=startup,operand=off)
    c_hinst,=mapped[2,'sysinit.hinstance']
    for row,off,name in ((dispatch,62,'RSWS2CallError'),(startup,80,'RSWS2LoadError')):
        pair=tuple(slot(pe,at+off) for pe,at in zip(images,row))
        literal=res.split(name+" = '",1)[1].split("';",1)[0]
        require(all(resource_string_identity(pe,slot(pe,target))==(module,{0:literal})
                    for pe,target,module in zip(images,pair,(c_hinst,0x8FD668))),
                'Different Winsock resource descriptor')
        add(pair,'paired_winsock_resourcestring',name=name,text=literal)
    return bindings, owners
