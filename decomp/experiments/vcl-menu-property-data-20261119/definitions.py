"""Verify menu flag lookup tables, Windows platform data and reference ownership."""
import re
import struct

from address_link import relocation_types
from call_bindings import import_thunks
from trial import require, v


EXPERIMENTS = v.D / 'experiments'
WINDOWS = v.D / 'reference/delphi7/Source/Rtl/Win/Windows.pas'
SYSUTILS = v.D / 'recovered/pascal-fast-sysutils-106/SysUtils.pas'
NOTIFICATION = EXPERIMENTS / 'vcl-notification-callers-20261119/definitions.py'
notifier = v.load('_menu_retained_notification', NOTIFICATION)
EXTRA_INPUTS = WINDOWS, SYSUTILS, NOTIFICATION, notifier.NOTIFICATION_PROOF


def menu_bindings(compiled, native, map_text, mapped, idr, pairs):
    images = compiled, native
    relocs = [relocation_types(pe) for pe in images]
    menus = (v.D / 'recovered/pascal-fast-vcl-129/Menus.pas').read_text(encoding='latin1')
    windows = WINDOWS.read_text(encoding='latin1')
    flags, = re.findall(r'^\s*TMenuItemAutoFlag\s*=\s*\(([^)]+)\);', menus, re.M)
    values = {name.strip(): order for order, name in enumerate(flags.split(','))}
    tables = []
    for name, va, count in (('cItemAutoFlagToMenu', 0x8F3D6C, 3), ('cMenuAutoFlagToItem', 0x8F3D68, 2)):
        words, = re.findall(r'\b' + name + r':\s*array\s*\[[^]]+\]\s*of\s+\w+\s*=\s*\(([^)]+)\);', menus)
        raw = bytes(values[flag.strip()] for flag in words.split(','))
        require(len(raw) == count, 'Menu auto-flag composition changed')
        tables.append((name, va, raw))
    for name, va in (('Checks', 0x8F3DC0), ('Enables', 0x8F3DC8)):
        items, = re.findall(r'\b' + name + r':\s*array\[Boolean\] of DWORD\s*=\s*\(([^)]+)\);', menus)
        masks = []
        for expr in items.split(','):
            mask = 0
            for word in expr.split(' or '):
                digits, = re.findall(r'^\s*' + word.strip() + r'\s*=\s*(\d+);', windows, re.M)
                mask |= int(digits)
            masks.append(mask)
        tables.append((name, va, struct.pack('<2I', *masks)))
    for name, va, raw in tables:
        ca, = mapped[2, 'menus.' + name.casefold()]
        for pe, at, highlow in zip(images, (ca, va), relocs):
            require(v.image_bytes(pe, at, len(raw)) == raw and not any(at + offset in highlow for offset in range(len(raw))),
                    'Complete menu flags table differs: ' + name)
        yield ca, va, dict(kind='Complete declared menu flag table', name=name, size=len(raw), value=raw.hex())

    cv, nv = v.s.class_identity(compiled, native, 'TBitmap')
    bitmap = v.scene.class_cell(compiled, cv - 76, native, nv - 76)
    require(bitmap and bitmap['compiled_class']['name'] == bitmap['native_class']['name'] == 'TBitmap'
            and bitmap['compiled_class']['instance_size'] == bitmap['native_class']['instance_size'], 'Menu bitmap ABI differs')
    yield cv - 76, nv - 76, bitmap

    source = SYSUTILS.read_text(encoding='latin1')
    require('Win32Platform := dwPlatformId;' in source and 'if GetVersionEx(OSVersionInfo) then' in source,
            'Win32Platform source semantics changed')
    c_init, = mapped[1, 'sysutils.initplatformid']
    n_init, = idr['sysutils.initplatformid']
    targets = []
    indirects = (0x45923C, 0x8FCDB8)
    for pe, at, indirect, highlow in zip(images, (c_init, n_init), indirects, relocs):
        body = v.image_bytes(pe, at, 32)
        require(body[:15] == bytes.fromhex('81c46cffffffc704249400000054e8')
                and body[19:28] == bytes.fromhex('85c074508b442410a3') and highlow.get(at + 28) == 3,
                'OSVERSIONINFOA platform field store differs')
        thunk = at + 19 + int.from_bytes(body[15:19], 'little', signed=True)
        require(import_thunks(pe)(thunk) == (b'kernel32.dll', b'GetVersionExA'), 'Different platform API')
        target = v.s.ptr(pe, at + 28)
        require(highlow.get(indirect) == 3 and v.s.ptr(pe, indirect) == target, 'Menu platform import cell differs')
        section = pe.get_section_by_rva(target - pe.OPTIONAL_HEADER.ImageBase)
        require(section and section.Characteristics & 0x80000000 and not section.Characteristics & 0x20000000,
                'Platform value must be writable')
        targets.append(dict(initializer=at, value=target, reference=indirect, thunk=thunk))
    require(mapped[2, 'sysutils.win32platform'] == {targets[0]['value']}, 'Win32Platform MAP differs')
    yield *indirects, dict(kind='OSVERSIONINFOA dwPlatformId and relocated menu references', evidence=targets,
                           width=4, field_offset=16)
    yield notifier.notification(compiled, native, mapped, idr, map_text, pairs)
