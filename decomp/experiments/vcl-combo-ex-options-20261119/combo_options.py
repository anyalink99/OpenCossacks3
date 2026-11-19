"""Bind typed style masks, shell interface data and the precise Supports overload."""
from pathlib import Path
import re
import struct
from uuid import UUID

from address_link import address_fields, relocation_types
from trial import read, require, v


WINDOWS = v.D / 'reference/delphi7/Source/Rtl/Win'
SHELL = WINDOWS / 'ShlObj.pas'
COMMCTRL = WINDOWS / 'CommCtrl.pas'
COMBO = v.D / 'recovered/pascal-vcl-142/ComCtrls.pas'
RTL_PROOF = v.D / 'experiments/rtl-core-20261116/proof.json'
SYSUTILS = v.D / 'recovered/pascal-fast-sysutils-106/SysUtils.pas'
INPUTS = Path(__file__).resolve(), SHELL, COMMCTRL, RTL_PROOF, SYSUTILS


def bindings(compiled, native, mapped, idr, map_text, pairs, index):
    images = compiled, native
    relocs = [relocation_types(image) for image in images]
    source = COMBO.read_text(encoding='latin1')
    definitions = COMMCTRL.read_text(encoding='latin1')
    enum, = re.findall(r'\bTComboBoxExStyleEx = \(([^)]+)\);', source)
    table, = re.findall(r'ComboExStyles: array\[TComboBoxExStyleEx\] of DWORD = \(([^)]+)\);', source)
    masks = []
    for name in table.split(','):
        mask, = re.findall(r'^\s*' + name.strip() + r'\s*=\s*\$([0-9A-Fa-f]+);', definitions, re.M)
        masks.append(int(mask, 16))
    require(len(masks) == len(enum.split(',')) == 5 and 'AStyle := AStyle or ComboExStyles[I]' in source,
            'Extended combo style layout changed')
    mask_bytes = struct.pack('<5I', *masks)
    style, = mapped[1, 'comctrls.tcustomcomboboxex.setstyleex']
    cells = []
    for image, at, relocation in zip(images, (style, 0x45FF00), relocs):
        operand = at + 0x22
        require(relocation.get(operand) == 3, 'Style table operand lacks HIGHLOW relocation')
        cell = v.s.ptr(image, operand)
        require(v.image_bytes(image, cell, len(mask_bytes)) == mask_bytes and
                not any(cell + offset in relocation for offset in range(len(mask_bytes))), 'Style DWORD table differs')
        cells.append(cell)
    require(cells[1] == 0x8F3A30, 'Native style table moved')
    yield *cells, dict(kind='Complete declared Win32 combo style table', values=masks)

    interface, = re.findall(r"IAutoComplete2 = interface\(IAutoComplete\)\s*\['(\{[0-9a-fA-F-]+\})'\]",
                             SHELL.read_text(encoding='latin1'))
    guid = UUID(interface)
    require('Supports(FAutoCompleteIntf, IAutoComplete2, Auto2)' in source and
            'FAutoCompleteOptions = []' in source and 'TAutoCompleteOptions = set of TAutoCompleteOption;' in source,
            'Pascal interface argument or empty set differs')
    update, = mapped[1, 'comctrls.tcustomcomboboxex.updateautocomplete']
    data = []
    overloads = []
    for image, at, relocation in zip(images, (update, 0x460094), relocs):
        fields = {field.offset: field for field in address_fields(
            v.decode(v.image_bytes(image, at, 264), at), at, image)}
        iid_field, empty_field, call = (fields[offset] for offset in (0x3D, 0x51, 0x48))
        iid, empty = iid_field.target, empty_field.target
        require(iid_field.kind == 'image_immediate' and empty_field.kind == 'image_memory' and
                empty_field.read_width == 1 and call.kind == 'relative_branch' and
                relocation.get(at + iid_field.offset) == relocation.get(at + empty_field.offset) == 3,
                'ComboBoxEx interface operands changed')
        require(iid == at + 264 and empty == iid + 16 and
                v.image_bytes(image, iid, 20) == guid.bytes_le + bytes(4) and
                not any(iid + i in relocation for i in range(20)), 'IAutoComplete2 GUID or empty option pool differs')
        data.append(dict(guid=iid, empty=empty))
        overloads.append(call.target)
    require(data[1] == dict(guid=0x46019C, empty=0x4601AC), 'Native shell data moved')
    yield data[0]['guid'], data[1]['guid'], dict(kind='Complete IAutoComplete2 GUID', guid=str(guid))
    yield data[0]['empty'], data[1]['empty'], dict(kind='Delphi empty AutoComplete set operand', size=1)

    ca, va = overloads
    declaration = 'function Supports(const Instance: IInterface; const IID: TGUID; out Intf): Boolean;'
    require(declaration + '\nbegin' in SYSUTILS.read_text(encoding='latin1'), 'Typed interface overload changed')
    candidates = mapped[1, 'sysutils.supports']
    require(ca in candidates and va == 0x412B28, 'Different Supports overload selected')
    accepted, = [row for row in read(RTL_PROOF)['functions'] if row['va'] == va]
    size = accepted['size']
    require(size == 34 and index['ranges'][str(va)]['chunks'] == [dict(start=va, end=va + size)],
            'Native Supports extent changed')
    left, cg = v.s.managed.bounded(compiled, ca, min(entry for entry in candidates if entry > ca), None)
    right, ng = v.s.managed.bounded(native, va, va + size, None)
    require(left == right and len(right) == size and v.sha(right) == accepted['native_sha256'],
            'Current Supports overload differs from the accepted complete body')
    patches = v.prove_body(left, ca, compiled, right, va, native, {})
    require(all(patch['evidence'] == 'same_internal_instruction' for patch in patches),
            'Unexpected external Supports address operands')
    yield ca, va, dict(kind='Previously accepted IInterface/IID/out Supports overload', declaration=declaration,
                      compiled_graph=cg, native_graph=ng, patches=patches, sha256=v.sha(right))
