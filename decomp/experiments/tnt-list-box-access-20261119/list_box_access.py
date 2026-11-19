"""Prove list box Unicode text access and automatic hint dimensions."""
from pathlib import Path
import re

from address_link import relocation_types, resource_string_identity
from trial import read, require, v


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
HINT_PATH = BASE / 'tnt-stored-hint-20261119/stored_hint.py'
LIST_PATH = BASE / 'tnt-string-list-20261119/string_list.py'
TEXT_PATH = BASE / 'tnt-unicode-text-controls-20261119/unicode_text_controls.py'
HINT = v.load('_list_box_hint_owner', HINT_PATH)
LIST = v.load('_list_box_wide_errors', LIST_PATH)
TEXT = v.load('_list_box_resources', TEXT_PATH)
SOURCE = v.D / 'recovered/pascal-fast-tnt-112/TntStdCtrls.pas'
VCL = v.D / 'recovered/pascal-vcl-142/Controls.pas'
DEPENDENCIES = (
    ('tnt-stored-hint-20261119', 0x8E3E54, 'TntControls.TTntCustomHintWindow.GetCaption'),
    ('fast-tnt-122', 0x8D409C, 'TntGraphics.WideCanvasTextWidth'),
    ('unicode-ui-20261116', 0x8D40B8, 'TntGraphics.WideCanvasTextHeight'),
)
INPUTS = (Path(__file__).resolve(), HINT_PATH, LIST_PATH, TEXT_PATH, SOURCE, VCL,
          *(BASE / name / 'proof.json' for name, _, _ in DEPENDENCIES),
          *LIST.INPUTS, *TEXT.INPUTS, HINT.DMT_PATH)
prove_owner = HINT.REG.prove_owner


def method_bindings(compiled, native, mapped, index):
    cls = 'TTntListBoxStrings'
    vmts = v.s.class_identity(compiled, native, cls)
    for method, va, slot in (('Get', 0x8DE844, 12), ('Insert', 0x8DEB08, 100)):
        ca = HINT.name_address(mapped, f'TntStdCtrls.{cls}.{method}')
        for pe, vm, target in zip((compiled, native), vmts, (ca, va)):
            HINT.virtual_slot(pe, vm, slot, target)
        yield ca, va, dict(kind='Named TTntListBoxStrings virtual override', slot=slot, vmts=vmts)
    symbol = 'TntStdCtrls.TTntListBoxStrings.GetListBox'
    ca, va = HINT.name_address(mapped, symbol), 0x8DE824
    expected = b'\x8b\x40\x1c\xc3'
    require(index['ranges'][str(va)]['chunks'] == [dict(start=va, end=va+4)] and
            all(v.image_bytes(pe, at, 4) == expected for pe, at in ((compiled, ca), (native, va))) and
            'Result := TCustomListBox{TNT-ALLOW TCustomListBox}(FListBox);' in SOURCE.read_text(encoding='latin1'),
            'ListBox facade must read the same inherited object field')
    yield ca, va, dict(kind='Exact accepted list-box facade field accessor',
                        offset=0x1C, width=4, native_sha256=v.sha(expected))
    symbol = 'TntControls.TTntCustomHintWindow.CMTextChanged'
    ca, va = HINT.name_address(mapped, symbol), 0x8E3F34
    require('CM_TEXTCHANGED            = CM_BASE + 18;' in VCL.read_text(encoding='latin1'),
            'Delphi CM_TEXTCHANGED declaration changed')
    vmts = v.s.class_identity(compiled, native, 'TTntCustomHintWindow')
    selector = 0xB012 - 0x10000
    for pe, vm, target in zip((compiled, native), vmts, (ca, va)):
        require(HINT.DMT.dmt(pe, vm, relocation_types(pe))[selector]['va'] == target,
                'CM_TEXTCHANGED message owner changed')
    yield ca, va, dict(kind='TTntCustomHintWindow CM_TEXTCHANGED dispatch', selector=selector, vmts=vmts)


def resources(compiled, native, mapped, idr, pairs, index):
    owner, = mapped[2, 'sysinit.hinstance']
    source = SOURCE.read_text(encoding='latin1')
    for name, source_use, declarations, ca, va in (
        ('SListIndexError', 'Error(SListIndexError, Index)', LIST.STRINGS, 0x4884C0, 0x8FC920),
        ('SInsertLineError', 'raise EOutOfResources.Create(SInsertLineError)', TEXT.CONSTS, 0x488250, 0x8FBEE0),
    ):
        require(source_use in source, 'TNT ListBox source resource use changed')
        text, = re.findall(r'\b'+name+r"\s*=\s*'([^']+)';", declarations.read_text(encoding='latin1'))
        for pe, at, module in ((compiled, ca, owner), (native, va, 0x8FD668)):
            require(relocation_types(pe).get(at) == 3 and
                    resource_string_identity(pe, v.s.ptr(pe, at)) == (module, {0: text}),
                    'Native list box error resource differs: ' + name)
        yield ca, va, dict(kind='Named Delphi string resource with exact message', symbol=name, text=text)
    cv, nv = v.s.class_identity(compiled, native, 'EOutOfResources')
    for pe, vm in ((compiled, cv), (native, nv)):
        HINT.virtual_slot(pe, vm, -76, vm)
    require(nv-76 == 0x422298, 'List box insertion exception class changed')
    yield cv-76, nv-76, dict(kind='EOutOfResources exception VMT', vmts=[cv, nv])
    yield TEXT.FILE.LISTBOX.loader(compiled, native, mapped, idr, index)
    yield next(LIST.errors(compiled, native, mapped, idr, pairs, index))


def bindings(compiled, native, mapped, idr, map_text, pairs, index):
    yield from method_bindings(compiled, native, mapped, index)
    yield from resources(compiled, native, mapped, idr, pairs, index)
    for folder, va, symbol in DEPENDENCIES:
        row, = (r for r in read(BASE / folder / 'proof.json')['functions'] if r['va'] == va)
        raw = v.image_bytes(native, va, row['size'])
        require(row.get('map_symbol', row.get('symbol')) == symbol and
                row['status'] == 'full_pascal_exact' and row['native_sha256'] == v.sha(raw),
                'Accepted hint dimension dependency changed: ' + symbol)
        yield HINT.name_address(mapped, symbol), va, dict(kind='Accepted named hint dimension dependency',
                  symbol=symbol, size=len(raw), native_sha256=v.sha(raw))
