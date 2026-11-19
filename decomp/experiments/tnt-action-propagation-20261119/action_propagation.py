"""Prove TNT action assignment and menu action property propagation."""
from pathlib import Path
import re
from uuid import UUID

from address_link import relocation_types
from trial import read, require, v


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
ACTION_PATH = BASE / 'tnt-action-text-20261119/action_text.py'
TITLE_PATH = BASE / 'tnt-application-title-20261119/application_title.py'
WEAK_PATH = BASE / 'tnt-action-link-selection-20261118/verify.py'
ACTION = v.load('_propagated_action_text', ACTION_PATH)
TITLE = v.load('_propagated_application_action', TITLE_PATH)
WEAK = v.load('_propagated_weak_class_storage', WEAK_PATH)
CARRIER = v.D / 'recovered/pascal-fast-tnt-112'
DEPENDENCIES = (
    ('unicode-ui-20261116b', 0x8D8D64, 'TntActnList.TntAction_AfterInherited_Assign'),
    ('unicode-ui-20261116', 0x8D8BAC, 'TntActnList.TntAction_GetCaption'),
    ('unicode-ui-20261116', 0x8D8CC8, 'TntActnList.TntAction_GetHint'),
    ('menu-action-links-20261118', 0x4839F8, 'Menus.TMenuItem.ActionChange'),
    ('unicode-menu-captions-20261118', 0x8E1528, 'TntMenus.TTntMenuItem.GetCaption'),
    ('unicode-menu-captions-20261118', 0x8E1600, 'TntMenus.TTntMenuItem.SetCaption'),
    ('fast-tnt-112', 0x8E165C, 'TntMenus.TTntMenuItem.GetHint'),
    ('unicode-ui-20261116b', 0x8E168C, 'TntMenus.TTntMenuItem.SetHint'),
)
INPUTS = (Path(__file__).resolve(), ACTION_PATH, TITLE_PATH, WEAK_PATH, WEAK.SYSINIT,
          CARRIER / 'TntStdActns.pas', CARRIER / 'TntMenus.pas',
          *(BASE / folder / 'proof.json' for folder, _, _ in DEPENDENCIES),
          *TITLE.INPUTS, *ACTION.INPUTS)
name_address = TITLE.name_address
prove_owner = TITLE.REG.prove_owner


def weak_assign(compiled, native, mapped):
    def address(symbol, segment=1):
        at, = mapped[segment, symbol.casefold()]
        return at

    cells = WEAK.weak_class_storage(native, compiled, address, relocation_types(compiled), relocation_types(native))
    require('PtrToNil: Pointer = nil;' in WEAK.SYSINIT.read_text(encoding='latin1'),
            'Delphi weak class storage declaration changed')
    vmts = v.s.class_identity(compiled, native, 'TTntHintAction')
    ca, va = address('TntStdActns.TntStdActn_AfterInherited_Assign'), 0x8DFF08
    caller = address('TntStdActns.TTntHintAction.Assign')
    for pe, vm, root, owner, cell in (
        (compiled, vmts[0], caller, ca, cells['compiled']),
        (native, vmts[1], 0x8E0030, va, cells['native']),
    ):
        TITLE.HINT.virtual_slot(pe, vm, 8, root)
        require(TITLE.REG.direct_call(pe, root+0x13) == owner,
                'TTntHintAction.Assign virtual override calls another routine')
        body, fields = TITLE.REG.code_fields(pe, owner, 295)
        for offset in (0x15, 0x81, 0xAD, 0xFA):
            require(fields[offset].target == cell and fields[offset].kind == 'image_memory' and
                    relocation_types(pe).get(owner+offset) == 3,
                    'Weak action class test reads another cell')
    yield ca, va, dict(kind='AfterInherited assignment helper called by TTntHintAction.Assign VMT slot 8')
    yield cells['compiled'], cells['native'], dict(kind='Delphi weak-linked action class storage', **cells)


def menu_action(compiled, native, mapped):
    ca, va = name_address(mapped, 'TntMenus.TTntMenuItem.ActionChange'), 0x8E2410
    vmts = v.s.class_identity(compiled, native, 'TTntMenuItem')
    action_vmts = v.s.class_identity(compiled, native, 'TCustomAction')
    literal, = re.findall(r"ITntAction = interface\s*\['(\{[0-9A-Fa-f-]+\})'\]",
                          ACTION.SOURCE.read_text(encoding='latin1'))
    guid = UUID(literal).bytes_le
    addresses = []
    for pe, vm, action, at in zip((compiled, native), vmts, action_vmts, (ca, va)):
        TITLE.HINT.virtual_slot(pe, vm, 108, at)
        TITLE.reference(pe, action-76, action)
        TITLE.reference(pe, at+0x26, action-76)
        target = v.s.ptr(pe, at+0x34)
        TITLE.reference(pe, at+0x34, target)
        require(v.image_bytes(pe, target, 16) == guid, 'TNT menu action uses a different interface identifier')
        addresses.append(target)
    require(addresses[1] == 0x8E24E4, 'Native menu action interface literal moved')
    yield ca, va, dict(kind='Named TTntMenuItem virtual ActionChange method', slot=108, vmts=vmts)
    yield action_vmts[0]-76, action_vmts[1]-76, dict(kind='Named TCustomAction class self pointer', vmts=action_vmts)
    yield *addresses, dict(kind='Exact declared ITntAction IID in menu propagation', guid=literal)


def bindings(compiled, native, mapped, idr, map_text, pairs, index):
    yield from weak_assign(compiled, native, mapped)
    yield from menu_action(compiled, native, mapped)
    yield from ACTION.supports(compiled, native, mapped, idr, index)
    for folder, va, symbol in DEPENDENCIES:
        row, = (r for r in read(BASE / folder / 'proof.json')['functions'] if r['va'] == va)
        raw = v.image_bytes(native, va, row['size'])
        require(row.get('map_symbol', row.get('symbol')) == symbol and
                row['status'] == 'full_pascal_exact' and row['native_sha256'] == v.sha(raw),
                'Accepted action propagation dependency changed: ' + symbol)
        yield name_address(mapped, symbol), va, dict(kind='Accepted named action dependency',
                  symbol=symbol, native_sha256=v.sha(raw), size=len(raw))
