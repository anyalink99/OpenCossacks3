"""Independently identify Delphi's MainInstance and the complete FindOptions table."""
import re
import struct

from address_link import relocation_types
from call_bindings import import_thunks
from trial import require, v

SYSTEM = v.D / 'reference/delphi7/Source/Rtl/Sys/System.pas'
COMMON_DIALOG = v.D / 'reference/delphi7/Source/Rtl/Win/CommDlg.pas'


def bindings(images, mapped, idr, index):
    compiled, native = images
    c_reloc, n_reloc = (relocation_types(image) for image in images)
    runtime = SYSTEM.read_text(encoding='latin1')
    require('MainInstance := Module.Instance;' in runtime and re.search(r'CMP\s+MainInstance,0', runtime),
            'Expected Delphi host startup semantics')
    module, = re.findall(r'TLibModule\s*=\s*(?:packed\s+)?record(.*?)\bend;', runtime, re.S)
    require(re.search(r'^\s*Next:\s*PLibModule;\s*Instance:\s*(?:LongWord|Longint);', module, re.I),
            'Different TLibModule.Instance offset')
    c_start, = mapped[1, 'system.@startlib']
    n_start, = idr['system.@startexe']
    require(n_start == 0x405080 and index['ranges'][str(n_start)]['chunks'] == [dict(start=n_start, end=n_start + 64)],
            'Unexpected main EXE startup extent')
    require(v.image_bytes(compiled, c_start + 0x9F, 2) == b'\x83\x3d' and c_reloc.get(c_start + 0xA1) == 3 and
            v.image_bytes(compiled, c_start + 0xA5, 3) == b'\x00\x75\x0d', 'Missing library startup MainInstance test')
    require(v.image_bytes(native, n_start + 0x26, 4) == b'\x8b\x42\x04\xa3' and n_reloc.get(n_start + 0x2A) == 3,
            'Expected Module.Instance write in native startup')
    cells = (int.from_bytes(v.image_bytes(compiled, c_start + 0xA1, 4), 'little'),
             int.from_bytes(v.image_bytes(native, n_start + 0x2A, 4), 'little'))
    require(mapped[2, 'system.maininstance'] == {cells[0]}, 'MainInstance does not match variable MAP')
    anchors = (mapped[1, 'controls.twincontrol.createsubclass'], idr['controls.twincontrol.createsubclass'])
    instance_refs = []
    for image, reloc, (start,), data in zip(images, (c_reloc, n_reloc), anchors, cells):
        need = v.image_bytes(image, start + 0x35, 15)
        require(need[:3] == b'\x50\x56\xa1' and need[7:11] == b'\x8b\x00\x50\xe8' and
                reloc.get(start + 0x38) == 3, 'Unexpected third GetClassInfoA argument')
        indirect = int.from_bytes(need[3:7], 'little')
        require(reloc.get(indirect) == 3 and v.s.ptr(image, indirect) == data,
                'Fallback argument does not reference MainInstance')
        section = image.get_section_by_rva(data - image.OPTIONAL_HEADER.ImageBase)
        require(section and section.Characteristics & 0x80000000 and not section.Characteristics & 0x20000000,
                'Expected writable LongWord MainInstance')
        dest = start + 0x44 + int.from_bytes(need[11:15], 'little', signed=True)
        require(import_thunks(image)(dest) == (b'user32.dll', b'GetClassInfoA'), 'Different fallback API')
        instance_refs.append(indirect)
    yield instance_refs[0], instance_refs[1], dict(kind='MainInstance host startup and GetClassInfoA callback',
        compiled_cell=instance_refs[0], native_cell=instance_refs[1], compiled_data=cells[0], native_data=cells[1],
        compiled_start_lib=c_start, native_start_exe=n_start, native_store=n_start + 0x29, width=4)

    source = (v.D / 'recovered/pascal-vcl-142/Dialogs.pas').read_text(encoding='latin1')
    enum, = re.findall(r'TFindOption = \(([^)]+)\);', source, re.S)
    flags, = re.findall(r'FindOptions: array\[TFindOption\] of DWORD = \(([^)]+)\);', source, re.S)
    names, constants = [tuple(x.strip() for x in text.split(',')) for text in (enum, flags)]
    require(len(names) == len(constants) == 13 and 'FFindReplace.Flags and FindOptions[Option]' in source,
            'Different find flag enum or lookup')
    text = COMMON_DIALOG.read_text(encoding='latin1')
    values = []
    for name in constants:
        value, = re.findall(r'^\s*' + re.escape(name) + r'\s*=\s*\$([0-9A-Fa-f]+);', text, re.M)
        values.append(int(value, 16))
    expected = struct.pack('<13I', *values)
    table_refs = []
    anchors = mapped[1, 'dialogs.tfinddialog.messagehook'], idr['dialogs.tfinddialog.messagehook']
    for image, reloc, (start,) in zip(images, (c_reloc, n_reloc), anchors):
        instructions = v.image_bytes(image, start + 0x44, 0x25)
        require(instructions[:3] == b'\x33\xdb\xbe' and reloc.get(start + 0x47) == 3 and
                instructions[7:15] == bytes.fromhex('8b87900000002306') and
                instructions[0x1E:0x24] == bytes.fromhex('4383c60480fb') and instructions[-1] == 13,
                'Different FindOptions DWORD stride, count or flag test')
        table = int.from_bytes(instructions[3:7], 'little')
        require(v.image_bytes(image, table, len(expected)) == expected, 'Different complete FindOptions table')
        table_refs.append(table)
    require(mapped[2, 'dialogs.findoptions'] == {table_refs[0]}, 'FindOptions table MAP changed')
    yield table_refs[0], table_refs[1], dict(kind='FindOptions complete TFindOption DWORD array',
        compiled_cell=table_refs[0], native_cell=table_refs[1], width=4, flags=list(zip(names, constants, values)))
