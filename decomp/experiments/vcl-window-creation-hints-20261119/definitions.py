"""Independent VCL hint class and window creation callback/storage bindings."""
import re

from address_link import relocation_types
from call_bindings import import_thunks
from trial import read, require, v


WINDOW_API = {0x28: b'SetWindowLongA', 0x33: b'GetWindowLongA', 0x45: b'GetWindowLongA',
              0x58: b'SetWindowLongA', 0x6F: b'SetPropA', 0x86: b'SetPropA'}
CREATION_LOADS = (0x8, 0x16, 0x5D, 0x74, 0x97)


def window_bindings(compiled, native, mapped, idr, map_text):
    images = compiled, native
    sources = v.D / 'recovered' / v.UNIT
    for filename in ('Forms.pas', 'AppEvnts.pas'):
        text = (sources / filename).read_text(encoding='latin1')
        require('with THintAction.Create(Self) do' in text, 'VCL hint action call changed')
    cv, nv = v.s.class_identity(compiled, native, 'THintAction')
    shape = v.scene.class_cell(compiled, cv - 76, native, nv - 76)
    require(shape and shape['native_unit'] == 'StdActns' and
            shape['compiled_class']['instance_size'] == shape['native_class']['instance_size'] == 160,
            'THintAction binding changed')
    yield cv - 76, nv - 76, shape

    cv, nv = v.s.class_identity(compiled, native, 'TWinControl')
    shape = v.scene.class_cell(compiled, cv - 76, native, nv - 76)
    require(shape and shape['native_unit'] == 'Controls' and
            shape['compiled_class']['instance_size'] == shape['native_class']['instance_size'], 'TWinControl type changed')
    yield cv - 76, nv - 76, shape

    cv, nv = v.s.class_identity(compiled, native, 'EInvalidOperation')
    data = read(v.D / 'reference/delphi_metadata.json')
    require(data['input_sha256'] == v.sha(native.__data__), 'Native class metadata differs')
    exception, = [row for row in data['classes'] if row['name'] == 'EInvalidOperation' and row['vmt'] == nv]
    for pe, vmt in zip(images, (cv, nv)):
        require(relocation_types(pe).get(vmt - 76) == 3 and v.s.ptr(pe, vmt - 76) == vmt
                and v.s.ptr(pe, vmt - 40) == exception['size'] == 12, 'Window exception class changed')
    yield cv - 76, nv - 76, dict(kind='EInvalidOperation relocated class', compiled_vmt=cv, native_vmt=nv, size=12)

    controls = (sources / 'Controls.pas').read_text(encoding='latin1')
    require(re.search(r'\bCreationControl:\s*TWinControl\s*=\s*nil;', controls)
            and 'CreationControl.FHandle := HWindow;' in controls and 'CreationControl := Self;' in controls
            and 'WindowClass.lpfnWndProc := @InitWndProc;' in controls, 'Window creation source interface differs')
    c_at, = mapped[1, 'controls.initwndproc']
    n_at, = idr['controls.initwndproc']
    c_next = v.code_symbols(map_text, compiled, 'Controls', allow_methods=True)[c_at]['upper_bound']
    n_next, = idr['controls.objectfromhwnd']
    storage = []
    callbacks = []
    for image, at, upper in zip(images, (c_at, n_at), (c_next, n_next)):
        code, graph = v.s.managed.bounded(image, at, upper, 0)
        require(len(code) == 183 and code[0xD:0x16] == bytes.fromhex('8b5508899080010000')
                and code[0xA6:0xAC] == bytes.fromhex('ff908c010000') and code[0xB4:] == bytes.fromhex('c21000'),
                'Window callback handle, object-instance or stack ABI differs')
        reloc = relocation_types(image)
        cell = v.s.ptr(image, at + CREATION_LOADS[0] + 1)
        for offset in CREATION_LOADS:
            require(code[offset] == 0xA1 and reloc.get(at + offset + 1) == 3 and
                    v.s.ptr(image, at + offset + 1) == cell, 'Window callback creation reads differ')
        require(code[0x9C:0x9E] == bytes.fromhex('c705') and reloc.get(at + 0x9E) == 3
                and v.s.ptr(image, at + 0x9E) == cell and v.s.ptr(image, at + 0xA2) == 0,
                'Window callback does not clear the creation cell')
        section = image.get_section_by_rva(cell - image.OPTIONAL_HEADER.ImageBase)
        require(section and section.Characteristics & 0x80000000 and not section.Characteristics & 0x20000000,
                'Window callback creation cell must be writable')
        thunk = import_thunks(image)
        for offset, name in WINDOW_API.items():
            target = at + offset + 5 + int.from_bytes(code[offset + 1:offset + 5], 'little', signed=True)
            require(code[offset] == 0xE8 and thunk(target) == (b'user32.dll', name), 'Window callback API differs')
        storage.append(cell)
        callbacks.append(dict(start=at, upper=upper, graph=graph, digest=v.sha(code)))
    require(mapped[2, 'controls.creationcontrol'] == {storage[0]}, 'CreationControl variable MAP differs')
    yield storage[0], storage[1], dict(kind='InitWndProc typed FHandle store and clear of CreationControl',
                                      storage=storage, load_offsets=CREATION_LOADS, clear_offset=0x9C, callbacks=callbacks)
    yield c_at, n_at, dict(kind='InitWndProc stdcall callback and Win32 import sequence', callbacks=callbacks,
                          apis={offset: name.decode('ascii') for offset, name in WINDOW_API.items()}, stack_bytes=16)
