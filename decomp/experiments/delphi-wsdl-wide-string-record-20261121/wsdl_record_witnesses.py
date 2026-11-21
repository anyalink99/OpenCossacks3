"""Prove the eight-byte TWString layout and the native TWideStrings receiver."""
import struct

from address_link import decode, image_bytes, relocation_types
from runtime_slots import call, slot


def witnesses(v, helper, c, n, mapped, idr, source, candidates, installed):
    require = helper.require
    images = c, n
    relocations = tuple(relocation_types(pe) for pe in images)
    new = candidates[0x53E5C8]
    add = new['compiled_va'], new['va']
    type_cells = tuple(slot(pe, at + 12) for pe, at in zip(images, add))
    require(type_cells[1] == 0x53DF08 and
            'WString: WideString;' in source and 'Reference: Pointer;' in source and
            'PWStr^.Reference := AObject;' in source and 'New(PWStr);' in source,
            'Different managed record source derivation')
    record_header = b'\x0e\x08TWString' + struct.pack('<II', 8, 1)
    for pe, rel, at, cell in zip(images, relocations, add, type_cells):
        descriptor = slot(pe, cell)
        wide_cell = slot(pe, descriptor + 18)
        wide = slot(pe, wide_cell)
        require(rel.get(at + 12) == rel.get(cell) == rel.get(descriptor + 18) == rel.get(wide_cell) == 3
                and image_bytes(pe, descriptor, len(record_header)) == record_header
                and image_bytes(pe, descriptor + 22, 4) == bytes(4)
                and image_bytes(pe, wide, 12) == b'\x0b\x0aWideString'
                and image_bytes(pe, at + 16, 5) == b'\xb8\x08\x00\x00\x00'
                and image_bytes(pe, at + 37, 3) == b'\x89\x6b\x04',
                'Different exact allocation size, WideString RTTI and opaque pointer tail')
    vmt_compiled, = v.s.base.meta.vmts(c, 'TWideStrings')
    native_call = 0x5F5F04
    require(idr['xguicombobox.sub_005f5f04'] == {native_call} and
            0x53E414 in installed and installed[0x53E414]['map_symbol'].casefold() == 'wsdlintf.twidestrings.create',
            'Different retained TWideStrings constructor identity')
    vmt_cell = slot(n, native_call + 77)
    vmt_native = slot(n, vmt_cell)
    require(vmt_native in v.s.base.meta.vmts(n, 'TWideStrings') and
            relocations[1].get(native_call + 77) == relocations[1].get(vmt_cell) == 3 and
            call(n, native_call + 81) == 0x53E414, 'Different paired WSDL constructor receiver')
    vmts = vmt_compiled, vmt_native
    destroy = candidates[0x53E450]
    require(all(slot(pe, table - 4) == at and rel.get(table - 4) == 3 and
                image_bytes(pe, table - 40, 4) == bytes([8,0,0,0]) for pe, table, rel, at in
                zip(images, vmts, relocations, (destroy['compiled_va'], destroy['va']))),
            'Different TWideStrings destructor slot and instance width')
    owner = {destroy['va']: dict(kind='paired_WSDL_TWideStrings_destructor_VMT', slot=-4, vmts=vmts)}
    extra = {type_cells: dict(kind='paired_complete_TWString_managed_layout', size=8,
                             fields=[dict(type='WideString', offset=0, width=4, managed=True),
                                     dict(type='Pointer', offset=4, width=4, managed=False)])}
    paths = (
        (0x53E5C8, native_call, 151, 147, '8b45f45a', 'AObject in ecx'),
        (0x53E600, native_call, 260, 255, '8bd38b45f4', 'Index in edx'),
        (0x53E668, 0x5F5B08, 101, 90, '8b4df88bd78b8670020000', 'Index in edx, AObject in ecx'),
        (0x53E694, 0x5F5898, 56, 48, '8bd68b8370020000', 'Index in edx'),
    )
    # The representation switch initializes +270 from the native WSDL constructor.
    # Its reverse branch loads that same receiver into the local at [ebp-0xc].
    anchors = ((86, '8945f4'), (145, '8bc8'), (168, '8b45fc8b55f4899070020000'),
               (197, '8b45fc8b80700200008945f4'), (209, '8b45f4'),
               (232, '8b45f4'), (265, '8bc8'))
    require(all(image_bytes(n, native_call + off, len(bytes.fromhex(code))) == bytes.fromhex(code)
                for off, code in anchors) and
            call(n, native_call + 212) == 0x53E550 and call(n, native_call + 235) == 0x53E4AC,
            'Different native typed record owner or data flow')
    guards = ((0x5F5B08, 54, '80beb402000000'), (0x5F5898, 39, '80bbb402000000'))
    require(all(image_bytes(n, parent + off, 7).hex() == token for parent, off, token in guards),
            'Different representation guard at native method caller')
    for va, parent, offset, lower, pattern, arguments in paths:
        require(idr[f'xguicombobox.sub_{parent:08x}'] == {parent} and idr[f'wsdlintf.sub_{va:08x}'] == {va}
                and image_bytes(n, parent + lower, offset - lower).hex() == pattern
                and call(n, parent + offset) == va, 'Different independently owned native receiver call')
        owner[va] = dict(kind='typed_native_WSDL_receiver_call', class_name='TWideStrings', class_table=vmt_native,
                         parent=parent, operand=offset + 1, consumer_bytes=pattern, arguments=arguments,
                         constructor_call=native_call + 81, representation_field=0x270)
    extra[add] = owner[new['va']]
    return extra, owner
