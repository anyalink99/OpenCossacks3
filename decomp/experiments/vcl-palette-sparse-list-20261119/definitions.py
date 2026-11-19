"""Verify the native system palette cell and the sparse-list error boundary."""
import re

from address_link import address_fields, relocation_types
from call_bindings import import_thunks
from trial import read, require, v


CLASSES = v.D / 'recovered/pascal-fast-rtl-123/Classes.pas'
PALETTE = bytes.fromhex(
    '0000000080000000008000008080000000008000800080000080800080808000'
    'c0c0c000ff00000000ff0000ffff00000000ff00ff00ff0000ffff00ffffff00'
)


def palette_and_list(compiled, native, mapped, idr):
    src = v.D / 'recovered' / v.UNIT
    graphics = (src / 'Graphics.pas').read_text(encoding='latin1')
    require(re.search(r'Pal16: array \[0\.\.15\] of TColor\s*=\s*\(', graphics) and
            'SystemPalette16 := CreateSystemPalette(Pal16);' in graphics, 'Palette source binding changed')
    lookups = (lambda name: mapped[1, name], lambda name: idr[name])
    images = compiled, native
    states = []
    for image, lookup in zip(images, lookups):
        start, = lookup('graphics.initscreenlogpixels')
        create, = lookup('graphics.createsystempalette')
        code, graph = v.s.managed.bounded(image, start, start + 53, 0)
        require(len(code) == 53 and code[0x1F] == 0xB8 and code[0x24:0x2A] == bytes.fromhex('ba0f000000e8')
                and code[0x2E] == 0xA3 and code[0x33:] == bytes.fromhex('5bc3'), 'Palette initialization ABI changed')
        require(start + 0x2E + int.from_bytes(code[0x2A:0x2E], 'little', signed=True) == create,
                'Palette factory identity differs')
        thunks = import_thunks(image)
        api = {offset: thunks(start + offset + 5 + int.from_bytes(code[offset + 1:offset + 5], 'little', signed=True))
               for offset in (0x03, 0x0D, 0x1A)}
        require(api == {0x03: (b'user32.dll', b'GetDC'), 0x0D: (b'gdi32.dll', b'GetDeviceCaps'),
                        0x1A: (b'user32.dll', b'ReleaseDC')}, 'Graphics screen information API differs')
        relocs = relocation_types(image)
        require(relocs.get(start + 0x20) == relocs.get(start + 0x2F) == 3, 'Palette relocations missing')
        data, cell = v.s.ptr(image, start + 0x20), v.s.ptr(image, start + 0x2F)
        require(v.image_bytes(image, data, 64) == PALETTE and not any(data + off in relocs for off in range(64)),
                'Complete system color table differs')
        section = image.get_section_by_rva(cell - image.OPTIONAL_HEADER.ImageBase)
        require(section and section.Characteristics & 0x80000000 and not section.Characteristics & 0x20000000,
                'Palette handle cell must be writable')
        states.append(dict(init=start, factory=create, table=data, cell=cell, graph=graph, digest=v.sha(code)))
    require(mapped[2, 'graphics.systempalette16'] == {states[0]['cell']}, 'SystemPalette16 variable MAP differs')
    yield states[0]['cell'], states[1]['cell'], dict(kind='SystemPalette16 factory result storage',
                                                   evidence=states, complete_palette=PALETTE.hex())

    c_vmt, n_vmt = v.s.class_identity(compiled, native, 'TList')
    identity = v.scene.class_cell(compiled, c_vmt - 76, native, n_vmt - 76)
    require(identity and identity['compiled_class']['instance_size'] == identity['native_class']['instance_size'] == 16,
            'Sparse list TList class role changed')
    yield c_vmt - 76, n_vmt - 76, identity

    classes = CLASSES.read_text(encoding='latin1')
    require('class procedure TList.Error(const Msg: string; Data: Integer);' in classes
            and 'raise EListError.CreateFmt(Msg, [Data]) at ReturnAddr;' in classes, 'TList string error ABI changed')
    c_at, = [at for at in mapped[1, 'classes.tlist.error'] if at - 4 in mapped[1, 'classes.returnaddr']]
    n_at = 0x424C54
    require(n_at in idr['classes.tlist.error'], 'TList string overload native label missing')
    cv, nv = v.s.class_identity(compiled, native, 'EListError')
    metadata = read(v.D / 'reference/delphi_metadata.json')
    require(metadata['input_sha256'] == v.sha(native.__data__), 'Native class metadata differs')
    native_class, = [row for row in metadata['classes'] if row['name'] == 'EListError' and row['vmt'] == nv]
    left, right = (v.image_bytes(image, at, 55) for image, at in zip(images, (c_at, n_at)))
    operands = []
    for image, code, at, lookup, vm in zip(images, (left, right), (c_at, n_at), lookups, (cv, nv)):
        require(v.image_bytes(image, at - 4, 4) == bytes.fromhex('8b4504c3')
                and code[9:14] == bytes.fromhex('e8eeffffff') and code[0x2D] == 0xE9
                and code[-5:] == bytes.fromhex('595a5e5bc3'), 'TList.Error return address or terminal ABI differs')
        fields = {f.offset: f.target for f in address_fields(v.decode(code, at), at, image)}
        require(set(fields) == {0x09 + 1, 0x24, 0x29, 0x2E} and fields[0x0A] == at - 4
                and fields[0x29] in lookup('sysutils.exception.createfmt')
                and fields[0x2E] in lookup('system.@raiseexcept'), 'Error exception targets differ')
        cell = fields[0x24]
        require(cell == vm - 76 and relocation_types(image).get(cell) == 3 and v.s.ptr(image, cell) == vm
                and v.s.ptr(image, vm - 40) == native_class['size'], 'Error exception type differs')
        operands.append(fields)
    relocated = {offset for start in (0x24, 0x29, 0x2E) for offset in range(start, start + 4)}
    require(all(a == b or offset in relocated for offset, (a, b) in enumerate(zip(left, right))),
            'TList string-overload non-address instruction bytes differ')
    yield c_at, n_at, dict(kind='Retained complete TList.Error string overload with named raise ABI',
        code=left.hex(), native=right.hex(), operands=operands, size=55, credit=0)
