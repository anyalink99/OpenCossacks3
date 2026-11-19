"""Prove retained constants, resource strings and typed class edges for VCL setters."""
import re
import struct

from address_link import relocation_types, resource_string_identity
from trial import read, require, v


EXPERIMENTS = v.D / 'experiments'
CONSTS = v.D / 'reference/delphi7/Source/Vcl/Consts.pas'
WINDOWS = v.D / 'reference/delphi7/Source/Rtl/Win/Windows.pas'
RETAINED = EXPERIMENTS / 'vcl-retained-window-storage-20261119/retained.py'
retained = v.load('_published_retained_window_data', RETAINED).retained
NOTIFICATION = EXPERIMENTS / 'vcl-notification-callers-20261119/definitions.py'
notifier = v.load('_published_free_notification', NOTIFICATION)
EXTRA_INPUTS = CONSTS, WINDOWS, RETAINED, NOTIFICATION, notifier.NOTIFICATION_PROOF


def property_bindings(compiled, native, index, entries, map_text, mapped, idr, consumers, pairs):
    images = compiled, native
    relocs = [relocation_types(image) for image in images]
    consts = CONSTS.read_text(encoding='latin1')
    module, = mapped[2, 'sysinit.hinstance']
    for name, ca, va in (('SInvalidTabStyle', 0x4C5788, 0x8FC3D4),
                         ('SPropertyOutOfRange', 0x4C5690, 0x8FC02C),
                         ('SInvalidTabPosition', 0x4C5560, 0x8FBBB8)):
        literal, = re.findall(r'^\s*' + name + r"\s*=\s*'([^']+)';", consts, re.M)
        records = []
        for pe, cell, highlow, owner in zip(images, (ca, va), relocs, (module, 0x8FD668)):
            require(highlow.get(cell) == 3, 'Missing resource descriptor pointer relocation')
            at = v.s.ptr(pe, cell)
            require(resource_string_identity(pe, at) == (owner, {0: literal}), 'Tab property resource differs')
            records.append(dict(cell=cell, descriptor=at, module=owner))
        yield ca, va, dict(kind='Original tab property resource string', name=name, evidence=records, text=literal)

    sources = v.D / 'recovered' / v.UNIT
    source = (sources / 'Controls.pas').read_text(encoding='latin1')
    enums, = re.findall(r'TAnchorKind = \(([^)]+)\);', source)
    bits = {name.strip(): 1 << offset for offset, name in enumerate(enums.split(','))}
    align, = re.findall(r'AnchorAlign:\s*array\[TAlign\] of TAnchors\s*=\s*\((.*?)\);', source, re.S)
    masks = [sum(bits[name.strip()] for name in members.split(',')) for members in re.findall(r'\[([^]]+)\]', align)]
    require(len(masks) == 7 and 'Result := Anchors <> AnchorAlign[Align];' in source, 'AnchorAlign source differs')
    declarations = [('AnchorAlign', (0x4C5240, 0x8F3E5C), bytes(masks))]

    forms = (sources / 'Forms.pas').read_text(encoding='latin1')
    windows = WINDOWS.read_text(encoding='latin1')
    for method, cells in (('SetButtonSize', (0x4C5124, 0x8F3C34)), ('SetSize', (0x4C512C, 0x8F3C3C))):
        names, = re.findall(r'procedure TControlScrollBar\.' + method + r'\([^)]*\);\s*const\s*'
                            r'SysConsts: array\[TScrollBarKind\] of Integer\s*=\s*\(([^)]+)\);', forms)
        values = []
        for name in names.split(','):
            value, = re.findall(r'^\s*' + name.strip() + r'\s*=\s*(\d+);', windows, re.M)
            values.append(int(value))
        declarations.append((method + '.SysConsts', cells, struct.pack('<2I', *values)))
    for name, cells, data in declarations:
        for pe, at, highlow in zip(images, cells, relocs):
            require(v.image_bytes(pe, at, len(data)) == data and not any(at + i in highlow for i in range(len(data))),
                    'Complete property constant array differs: ' + name)
        yield cells[0], cells[1], dict(kind='Complete typed property constant array', name=name,
                                       data=data.hex(), size=len(data))

    metadata = read(v.D / 'reference/delphi_metadata.json')
    require(metadata['input_sha256'] == v.sha(native.__data__), 'Native class catalogue differs')
    for name in ('TGraphic', 'EInvalidOperation'):
        cv, nv = v.s.class_identity(compiled, native, name)
        row, = [item for item in metadata['classes'] if item['name'] == name and item['vmt'] == nv]
        for pe, vm, highlow in zip(images, (cv, nv), relocs):
            require(highlow.get(vm - 76) == 3 and v.s.ptr(pe, vm - 76) == vm
                    and v.s.ptr(pe, vm - 40) == row['size'], 'Property class layout differs: ' + name)
        yield cv - 76, nv - 76, dict(kind='Named relocated Delphi class', class_name=name,
                                     vmts=[cv, nv], instance_size=row['size'])

    safe, evidence, diagnostics = retained(compiled, native, index, entries, map_text, consumers)
    require(not diagnostics, 'Unverified existing VCL property import or global')
    for ca, va in safe.items():
        yield ca, va, evidence[ca]
    yield notifier.notification(compiled, native, mapped, idr, map_text, pairs)
