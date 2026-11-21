"""Bind Delphi System storage and the module callback overloads."""
from address_link import image_bytes, relocation_types


def bindings(c, n, mapped, idr, source, require):
    images = (c, n)
    relocs = tuple(relocation_types(image) for image in images)
    peers, owners = {}, {}

    def entry(name, native_name=None):
        left, = mapped[1, 'system.' + name]
        right, = idr['system.' + (native_name or name)]
        return left, right

    def operands(roots, offset, prefix):
        targets = []
        for pe, reloc, at in zip(images, relocs, roots):
            pos = at + offset
            require(reloc.get(pos) == 3 and
                    image_bytes(pe, pos-len(prefix), len(prefix)) == prefix,
                    'Different System operand encoding')
            targets.append(int.from_bytes(image_bytes(pe, pos, 4), 'little'))
        return tuple(targets)

    def relative(roots, opcode):
        result = []
        for pe, at in zip(images, roots):
            raw = image_bytes(pe, at, 5)
            require(raw[0] == opcode, 'Different System direct branch')
            result.append(at + 5 + int.from_bytes(raw[1:], 'little', signed=True))
        return tuple(result)

    def data(name, addresses, size, evidence):
        require(mapped[2, 'system.' + name] | mapped[3, 'system.' + name] == {addresses[0]},
                'Different declared System data variable: ' + name)
        for pe, at in zip(images, addresses):
            rva = at - pe.OPTIONAL_HEADER.ImageBase
            section = pe.get_section_by_rva(rva)
            require(section is not None and section.Characteristics & 0x80000000 and
                    not section.Characteristics & 0x20000000 and
                    rva + size <= section.VirtualAddress + section.Misc_VirtualSize,
                    'Different writable System variable extent: ' + name)
        peers[addresses] = dict(kind='paired_typed_System_storage', symbol=name,
                               extent=size, evidence=evidence)

    get = entry('getmemorymanager')
    set_manager = entry('setmemorymanager')
    manager_test = entry('ismemorymanagerset')
    roles = ('sysgetmem', 'sysfreemem', 'sysreallocmem')
    initializers = tuple(entry(role) for role in roles)
    require(all(f'{field}: ' + role in source for field, role in
                zip(('GetMem', 'FreeMem', 'ReallocMem'), ('SysGetMem', 'SysFreeMem', 'SysReallocMem')))
            and 'MemMgr := MemoryManager;' in source and 'MemoryManager := MemMgr;' in source,
            'Different System memory manager source record')
    fields = []
    for index, (get_at, set_at, test_at, producer) in enumerate(zip(
            (2, 10, 19), (4, 13, 22), (7, 20, 33), initializers)):
        pair = operands(get, get_at, bytes.fromhex('8b15'))
        require(pair == operands(set_manager, set_at, bytes.fromhex('8915')),
                'Different paired memory manager copy field')
        require(pair == operands(manager_test, test_at, b'\x3b\x05'),
                'Different tested and copied memory manager field')
        require(producer == operands(manager_test, test_at-6, b'\xb8'),
                'Different typed allocator default code reference')
        require(all(reloc.get(at) == 3 and int.from_bytes(image_bytes(pe, at, 4), 'little') == callee
                    for pe, reloc, at, callee in zip(images, relocs, pair, producer)),
                'Different initialized System memory manager slot')
        fields.append(pair)
        peers[producer] = dict(kind='typed_default_allocator_procedure', symbol=roles[index],
                               tested_by=manager_test, slot_offset=4*index)
    base = fields[0]
    data('memorymanager', base, 12, dict(get=get, set=set_manager, compare=manager_test,
                                        initializers=initializers))
    for offset, pair in enumerate(fields[1:], start=1):
        require(pair == tuple(at+4*offset for at in base), 'Different memory manager layout')
        peers[pair] = dict(peers[base], field_offset=4*offset)
    for root in (get, set_manager, manager_test):
        owners[root[1]] = dict(kind='paired_System_memory_manager_routine', record=base,
                               fields=list(roles), field_offsets=[0, 4, 8])

    final = entry('finalization')
    close = entry('@close')
    streams = ('input', 'output', 'erroutput')
    stream_vars = []
    for index, (stream, offset) in enumerate(zip(streams, (26, 36, 46))):
        require(relative(tuple(at+offset+4 for at in final), 0xE8) == close
                and 'Close(' + {'erroutput':'ErrOutput'}.get(stream,stream.capitalize()) + ');' in source,
                'Different Delphi standard stream finalization')
        pair = operands(final, offset, b'\xb8')
        data(stream, pair, 460, dict(finalization=final, operand=offset, type='TTextRec'))
        if index:
            require(pair == tuple(at+460*index for at in stream_vars[0]), 'Different standard stream layout')
        stream_vars.append(pair)
    assign = entry('@assign')
    input_open, output_open = entry('tryopenforinput'), entry('tryopenforoutput')
    style = operands(assign, 38, b'\xa0')
    require('DefaultTextLineBreakStyle: TTextLineBreakStyle' in source and
            all(image_bytes(pe, at, 1) == b'\x01' for pe, at in zip(images, style)) and
            style == operands(input_open, 14, b'\xa0') ==
                     operands(output_open, 22, b'\xa0'),
            'Different common text line break policy')
    data('defaulttextlinebreakstyle', style, 1, dict(assign=assign, input=input_open,
                                                   output=output_open, win32='tlbsCRLF'))

    require('AddModuleUnloadProc(TModuleUnloadProcLW(Proc));' in source and
            'RemoveModuleUnloadProc(TModuleUnloadProcLW(Proc));' in source and
            'ModuleUnloadList: PModuleUnloadRec = nil;' in source and
            '@P.Proc := @Proc;' in source and 'ModuleUnloadList := P;' in source,
            'Different System module-unload declarations')
    for short_n, wide_n, name in ((0x407474, 0x407484, 'addmoduleunloadproc'),
                                   (0x40747C, 0x4074A4, 'removemoduleunloadproc')):
        addresses = mapped[1, 'system.' + name]
        require(len(addresses) == 2 and short_n in idr['system.' + name] and
                (wide_n in idr['system.' + name] or
                 idr[f'system.sub_{wide_n:08x}'] == {wide_n}),
                'Different module-unload overload family')
        candidates = []
        for left in sorted(addresses):
            if image_bytes(c, left, 1) == b'\xe8':
                wide = relative((left, short_n), 0xE8)
                if wide[0] in addresses - {left} and wide[1] == wide_n:
                    candidates.append((left, wide))
        (short_c, wide), = candidates
        peers[wide] = dict(kind='independent_typed_module_unload_overload',
                           wrapper=(short_c, short_n), source_type='TModuleUnloadProcLW')
        for a, b, width in ((short_c, short_n, 'TModuleUnloadProc'), (*wide, 'TModuleUnloadProcLW')):
            owners[b] = dict(peers[wide], compiled=a, native=b, source_type=width)
        if name == 'addmoduleunloadproc':
            head = operands(wide, 15, b'\x8b\x15')
            require(head == operands(wide, 25, b'\xa3'), 'Different module-unload list head')
            data('moduleunloadlist', head, 4, dict(add=wide, linked_next=0, callback=4))
    return peers, owners
