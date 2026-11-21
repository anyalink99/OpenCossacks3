"""Identify typed System memory-manager and variant callbacks from the fresh MAP."""
from address_link import image_bytes, relocation_types
from runtime_slots import call


def bind(helper, c, n, mapped, idr, source):
    require = helper.require
    source = source['system.pas']
    images = (c, n)
    relocs = tuple(relocation_types(image) for image in images)
    pairs = {}

    def compiled(name, segment=1):
        at, = mapped[segment, 'system.' + name]
        return at

    def entries(name, address):
        require(idr['system.' + name] == {address}, 'Different native System dispatcher identity')
        return compiled(name), address

    def operand(image, reloc, address):
        require(reloc.get(address) == 3, 'Missing System data relocation')
        return int.from_bytes(image_bytes(image, address, 4), 'little')

    def assert_writable():
        for left, right in pairs:
            for image, at in zip(images, (left, right)):
                rva = at - image.OPTIONAL_HEADER.ImageBase
                section = image.get_section_by_rva(rva)
                require(section is not None and at % 4 == 0
                        and section.Characteristics & 0x80000000 and not section.Characteristics & 0x20000000
                        and rva + 4 <= section.VirtualAddress + section.Misc_VirtualSize,
                        'Different aligned four-byte callback storage')

    free = entries('@freemem', 0x402EAC)
    manager = compiled('memorymanager', 2)
    require('MemoryManager: TMemoryManager = (' in source and 'FreeMem: SysFreeMem;' in source
            and 'Result := MemoryManager.FreeMem(P);' in source, 'Different source memory manager signature')
    read_manager, write_manager = 0x402F1C, 0x402F38
    require(idr['system.getmemorymanager'] == {read_manager}
            and idr['system.setmemorymanager'] == {write_manager},
            'Different native MemoryManager getters and setters')
    for at, offsets, prefix in (
        (read_manager, (2,10,19), bytes.fromhex('8b15')),
        (write_manager, (4,13,22), bytes.fromhex('8915')),
    ):
        addresses = [operand(n, relocs[1], at + offset) for offset in offsets]
        require(addresses == [addresses[0], addresses[0] + 4, addresses[0] + 8]
                and all(image_bytes(n, at + offset - 2, 2) == prefix for offset in offsets),
                'Different three-member native manager getter or setter')
        if at == read_manager:
            native_free = addresses[1]
        else:
            require(native_free == addresses[1], 'Different getter and setter manager storage')
    callback = (manager + 4, native_free)
    require(callback == tuple(operand(image, reloc, at + 7)
                              for image, reloc, at in zip(images, relocs, free)),
            'Different memory manager callback use')
    for image, reloc, at, slot, target in zip(images, relocs, free, callback, (compiled('sysfreemem'),0x4026D4)):
        require(image_bytes(image, at, 7) == bytes.fromhex('5385c07415ff15')
                and operand(image, reloc, slot) == target and idr['system.sysfreemem'] == {0x4026D4},
                'Different typed delegate or initial memory manager value')
    pairs[callback] = dict(kind='TMemoryManager_FreeMem_Pointer_Integer_register_ABI',
                           manager=(manager, native_free-4), offset=4,
                           native_getter=read_manager, native_setter=write_manager,
                           default_owner=0x4026D4)

    for label, address, var, signature, invocation, register_arguments in (
        ('@varclr',0x406258,'varclearproc','procedure (var v: TVarData)', 'VarClearProc(v)', ['EAX']),
        ('@varcopy',0x406470,'varcopyproc','procedure (var Dest: TVarData; const Source: TVarData)',
         'VarCopyProc(Dest, Src)', ['EAX','EDX']),
    ):
        owners = entries(label, address)
        slot = tuple(operand(image, reloc, at + 11) for image, reloc, at in zip(images, relocs, owners))
        require(slot[0] == compiled(var, 2) and signature in source and invocation in source,
                'Different declared Variant delegate')
        for image, reloc, at, target in zip(images, relocs, owners, slot):
            require(operand(image, reloc, at + 2) == target
                    and image_bytes(image, at, 2) == b'\x83\x3d'
                    and image_bytes(image, at + 6, 5) == b'\x00\x74\x07\xff\x15'
                    and image_bytes(image, at + 15, 3) == b'\xc3\xb0\x10',
                    'Different nil-tested register call or runtime fallback')
        pairs[slot] = dict(kind='nil_guarded_System_Variant_delegate', owners=owners,
                           declaration=signature, registers=register_arguments)
    assert_writable()
    return pairs
