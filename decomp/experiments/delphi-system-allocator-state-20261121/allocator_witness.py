"""Pair Delphi allocator state and retained runtime data through source-owned producers."""
from address_link import address_fields, decode, image_bytes, relocation_types
from runtime_slots import call


def bind(v, helper, c, n, mapped, idr, installed, accepted, source):
    require = helper.require
    reloc_c, reloc_n = relocation_types(c), relocation_types(n)
    imports = helper.import_thunks(c), helper.import_thunks(n)
    pairs = {}

    def mapped_code(name):
        at, = mapped[1, name]
        return at

    def operand(image, at, relocs):
        require(relocs.get(at)==3, 'Expected relocated Delphi storage operand')
        return int.from_bytes(image_bytes(image,at,4),'little')

    def storage(name, entries, positions, kind, evidence):
        a,b = [operand(image, entry+offset, relocs) for image,entry,offset,relocs
               in zip((c,n),entries,positions,(reloc_c,reloc_n))]
        require((mapped[2,name] | mapped[3,name]) == {a}, 'Different declared System data symbol')
        for image,at in ((c,a),(n,b)):
            sec=image.get_section_by_rva(at-image.OPTIONAL_HEADER.ImageBase)
            require(sec is not None and sec.Characteristics & 0x80000000
                    and not sec.Characteristics & 0x20000000 and at%4==0,
                    'Different aligned writable System storage')
        pairs[a,b]=dict(kind=kind, symbol=name, compiled_producer=entries[0], native_producer=entries[1],
                        operands=positions, evidence=evidence)
        return a,b

    start_c, start_n = mapped_code('system.initallocator'), 0x401CCC
    require(idr['system.sub_00401ccc']=={start_n}
            and all(f'MakeEmpty(@{field});' in source['getmem.inc']
                    for field in ('spaceRoot','decommittedRoot','committedRoot')),
            'Different allocator initialization source or native entry')
    prefix = (47,48)
    for pe,at,d,lookup,mapped_empty in zip((c,n),(start_c,start_n),prefix,imports,(mapped_code('system.makeempty'),0x401548)):
        require(lookup(call(pe,at+d-25))==(b'kernel32.dll',b'InitializeCriticalSection'),
                'Different independently identified allocator setup import')
        for off in (d,d+10,d+20):
            require(image_bytes(pe,at+off-1,1)==b'\xb8' and call(pe,at+off+4)==mapped_empty,
                    'Different ordered allocator-root initialization')
        require(image_bytes(pe,mapped_empty,6)==bytes.fromhex('8900894004c3'),
                'Different root Next and Prev initialization ABI')
    for i,name in enumerate(('spaceroot','decommittedroot','committedroot')):
        storage('system.'+name,(start_c,start_n),(47+10*i,48+10*i),
                'typed_allocator_list_sentinel',dict(record='TBlockDesc',self_links=[0,4],owner='InitAllocator'))

    get_c,get_n = mapped_code('system.sysgetmem'),0x402528
    require(idr['system.sysgetmem']=={get_n}, 'Different System heap allocation producer')
    for image,at,count,remaining,current in ((c,get_c,232,257,292),(n,get_n,255,280,315)):
        raw=image_bytes(image,at+count-2,15)
        require(raw[:2]==b'\xff\x05' and raw[6:11]==bytes.fromhex('83eb04011d')
                and image_bytes(image,at+remaining-2,2)==b'\x3b\x1d'
                and image_bytes(image,at+current-1,1)==b'\xa1',
                'Different independent heap count, size or split cursor use')
    for name,positions,role in (
        ('system.allocmemcount',(232,255),'increment allocated block count'),
        ('system.allocmemsize',(241,264),'add allocation size excluding header'),
        ('system.rembytes',(257,280),'compare request to remaining current capacity'),
        ('system.curalloc',(292,315),'load current allocation cursor'),
    ):
        storage(name,(get_c,get_n),positions,'paired_typed_SysGetMem_storage',role)

    free_c,free_n=mapped_code('system.sysfreemem'),0x4026D4
    require(idr['system.sysfreemem']=={free_n}, 'Different System heap release producer')
    for pe,at in ((c,free_c),(n,free_n)):
        raw=image_bytes(pe,at+34,10)
        require(raw[:2]==b'\xc7\x05' and raw[6:]==b'\x08\x00\x00\x00',
                'Different invalid-release error-code store')
    storage('system.heaperrorcode',(free_c,free_n),(36,36),'paired_SysFreeMem_error_code',8)

    locale_c,locale_n=mapped_code('system.lcidtocodepage'),0x407B38
    keeper=installed[locale_n]
    require(keeper['size']==116 and accepted[locale_n]['ranges']==[[locale_n,locale_n+116]]
            and keeper['baseline_sha256']==v.sha(image_bytes(n,locale_n,116)),
            'Different retained LCIDToCodePage body')
    init_c,init_n=mapped_code('system.system'),0x407C00
    require(idr['system.initialization']=={init_n},'Different Delphi initialization owner')
    for image,at,target in ((c,init_c,locale_c),(n,init_n,locale_n)):
        require(all(call(image,at+off)==target and image_bytes(image,at+off+5,1)==b'\xa3'
                    for off in (173,190)), 'Different resolved codepage writes')
    left,right=storage('system.defaultusercodepage',(init_c,init_n),(179,179),
                       'source_owned_default_code_page',dict(loader=locale_n))
    require((operand(c,init_c+196,reloc_c),operand(n,init_n+196,reloc_n))==(left,right),
            'Different second initialization case for the default codepage')

    unregister_c,unregister_n=mapped_code('system.unregistermodule'),0x407598
    require(idr['system.sub_00407598']=={unregister_n}
            and 'LibModuleList: PLibModule = nil;' in source['system.pas'], 'Different module-list declaration')
    list_pair=storage('system.libmodulelist',(unregister_c,unregister_n),(50,52),
                      'paired_module_list_head',dict(record='PLibModule',offset_of_next=0))
    for image,at,off,target,relocs in zip((c,n),(unregister_c,unregister_n),(50,52),list_pair,(reloc_c,reloc_n)):
        require(image_bytes(image,at+off+4,7)==bytes.fromhex('750c8b45fc8b00')
                and image_bytes(image,at+off+11,1)==b'\xa3'
                and operand(image,at+off+12,relocs)==target, 'Different list head replacement through Next')

    tls_c,tls_n=mapped_code('sysinit.@gettls'),0x407D4C
    require(idr['_unit1.@gettls']=={tls_n},'Different native SysInit TLS lookup')
    shapes=[]
    for pe,at in ((c,tls_c),(n,tls_n)):
        raw=image_bytes(pe,at,64)
        require(raw[15:25]==bytes.fromhex('648b152c0000008b0482'),
                'Different Delphi TLS table address and slot load')
        fields=address_fields(decode(raw,at),at,pe)
        normal=bytearray(raw)
        for field in fields:
            if not field.relative or not at<=field.target<at+64:
                normal[field.offset:field.offset+field.width]=bytes(field.width)
        shapes.append(bytes(normal))
    require(shapes[0]==shapes[1],'Different complete Delphi TLS lookup instructions')
    pairs[tls_c,tls_n]=dict(kind='same_Delphi_TLS_slot_lookup',size=64,sha256=v.sha(shapes[0]))

    return pairs
