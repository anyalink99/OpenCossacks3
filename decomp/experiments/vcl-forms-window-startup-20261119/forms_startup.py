"""Verify native Forms startup data through its Pascal producers and consumers."""
from pathlib import Path
import re
import struct

from address_link import relocation_types
from call_bindings import import_thunks
from trial import require, v


WINDOWS = v.D / 'reference/delphi7/Source/Rtl/Win/Windows.pas'
FORMS = v.D / 'recovered/pascal-vcl-142/Forms.pas'
CONTROLS = v.D / 'recovered/pascal-vcl-142/Controls.pas'
INPUTS = Path(__file__).resolve(), WINDOWS


def call(image, at):
    instruction, = v.decode(v.image_bytes(image, at, 5), at)
    require(instruction.mnemonic == 'call', 'Expected direct Win32 or Delphi call')
    return instruction.operands[0].imm


def bindings(compiled, native, mapped, idr, map_text, pairs, index):
    forms = FORMS.read_text(encoding='latin1')
    controls = CONTROLS.read_text(encoding='latin1')
    windows = WINDOWS.read_text(encoding='latin1')
    declaration, = re.findall(r'CursorMap: array\[crSizeAll\.\.crArrow\] of PChar = \(([^)]+)\);', forms)
    ids = []
    for constant in declaration.split(','):
        symbol = constant.strip()
        value, = re.findall(r'^\s*' + symbol + r'\s*=\s*(?:MakeIntResource|PChar)\((\d+)\);', forms + '\n' + windows, re.M)
        ids.append(int(value))
    require(len(ids) == 21 and re.search(r'crSizeAll\s*= TCursor\(-22\)', controls) and
            re.search(r'crArrow\s*= TCursor\(-2\)', controls), 'Cursor ordinal table changed')
    table = struct.pack('<21I', *ids)
    cursor, = mapped[1, 'forms.tscreen.createcursors']
    hinstance, = mapped[2, 'sysinit.hinstance']
    tables = []
    for image, at, module in ((compiled, cursor, hinstance), (native, 0x47A360, 0x8FD668)):
        relocs = relocation_types(image)
        start = v.s.ptr(image, at + 0x1B)
        require(relocs.get(at + 0x1B) == relocs.get(at + 0x30) == 3 and v.s.ptr(image, at + 0x30) == module,
                'Cursor initializer has a different module or table')
        require(v.image_bytes(image, start, len(table)) == table and
                not any(start + offset in relocs for offset in range(len(table))), 'Complete cursor resource table differs')
        tables.append(start)
    require(tables[1] == 0x8F3CB4 and 'Instance := HInstance else' in forms, 'Native cursor identity differs')
    yield *tables, dict(kind='All 21 Win32 integer cursor resource identifiers', first=-22, values=ids)
    yield hinstance, 0x8FD668, dict(kind='SysInit.HInstance cursor resource module', width=4)

    require('Screen := TScreen.Create(nil);' in controls and
            "RM_TaskBarCreated := RegisterWindowMessage('TaskbarCreated');" in forms, 'Forms producer source differs')
    screen, = mapped[2, 'forms.screen']
    screen_init, = mapped[1, 'controls.initcontrols']
    screen_ctor, = mapped[1, 'forms.tscreen.create']
    cv, nv = v.s.class_identity(compiled, native, 'TScreen')
    screen_evidence = []
    for image, at, target, cls, variable in (
        (compiled, screen_init, screen_ctor, cv, screen), (native, 0x497140, 0x479FA4, nv, 0x900038)
    ):
        ref = at + 0xF0
        relocs = relocation_types(image)
        require(v.image_bytes(image, ref - 4, 5) == bytes.fromhex('33c9b201a1') and
                relocs.get(ref + 1) == 3 and v.s.ptr(image, ref + 1) == cls - 76 and
                call(image, ref + 5) == target, 'Screen constructor identity changed')
        require(v.image_bytes(image, ref + 10, 2) == b'\x8b\x15' and
                v.image_bytes(image, ref + 16, 2) == b'\x89\x02', 'Screen allocation store differs')
        cell = v.s.ptr(image, ref + 12)
        require(relocs.get(ref + 12) == relocs.get(cell) == 3 and v.s.ptr(image, cell) == variable,
                'Screen initializer and consumer use different storage')
        screen_evidence.append(dict(site=ref, vmt=cls, storage=variable, constructor=target))
    yield screen, 0x900038, dict(kind='Screen instance allocated by Controls.InitControls', evidence=screen_evidence)

    taskbar, = mapped[2, 'forms.rm_taskbarcreated']
    message_evidence = []
    for image, variable, expected in ((compiled, taskbar, 0x4975DF), (native, 0x900040, 0x47DE9F)):
        relocs = relocation_types(image)
        require(relocs.get(expected) == 3 and v.s.ptr(image, expected) == variable and
                v.image_bytes(image, expected - 11, 1) == b'\x68' and
                v.image_bytes(image, expected - 1, 1) == b'\xA3',
                'Taskbar registration result does not reach the message cell')
        literal = v.s.ptr(image, expected - 10)
        thunk = call(image, expected - 6)
        require(relocs.get(expected - 10) == 3 and v.image_bytes(image, literal, 15) == b'TaskbarCreated\0' and
                import_thunks(image)(thunk) == (b'user32.dll', b'RegisterWindowMessageA'),
                'Different taskbar registration message')
        message_evidence.append(dict(site=expected - 11, literal=literal, storage=variable, thunk=thunk))
    yield taskbar, 0x900040, dict(kind='RegisterWindowMessageA result for TaskbarCreated', evidence=message_evidence)

    init, = mapped[1, 'forms.initprocs']
    variable, = mapped[2, 'forms.setlayeredwindowattributes']
    require('SetLayeredWindowAttributes: TSetLayeredWindowAttributes = nil;' in forms and
            "@SetLayeredWindowAttributes := GetProcAddress(ModH, 'SetLayeredWindowAttributes');" in forms,
            'Optional layered-window API declaration changed')
    histories = []
    for image, at, slot in ((compiled, init, variable), (native, 0x47DD94, 0x8F3C18)):
        relocs = relocation_types(image)
        entries = []
        for operand, call_offset, name, api in (
            (2, 6, b'User32.dll\0', b'GetModuleHandleA'),
            (0x12, 0x17, b'SetLayeredWindowAttributes\0', b'GetProcAddress'),
        ):
            literal = v.s.ptr(image, at + operand)
            require(relocs.get(at + operand) == 3 and v.image_bytes(image, literal, len(name)) == name and
                    import_thunks(image)(call(image, at + call_offset)) == (b'kernel32.dll', api),
                    'Optional Win32 API literal or import differs')
            entries.append(literal)
        require(v.image_bytes(image, at + 0x1C, 1) == b'\xA3' and relocs.get(at + 0x1D) == 3 and
                v.s.ptr(image, at + 0x1D) == slot and v.image_bytes(image, slot, 4) == bytes(4),
                'Layered window API result storage differs')
        histories.append(entries)
    for i, name in enumerate(('User32.dll', 'SetLayeredWindowAttributes')):
        yield histories[0][i], histories[1][i], dict(kind='NUL-terminated Win32 loader argument', value=name)
    yield variable, 0x8F3C18, dict(kind='Typed optional layered-window API slot', width=4)
