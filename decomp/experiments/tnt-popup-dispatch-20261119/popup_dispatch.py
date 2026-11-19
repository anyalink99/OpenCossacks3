"""Bind popup menu loop ownership and Unicode selection-hint callbacks."""
from pathlib import Path

from trial import read, require, v


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
APP_PATH = BASE / 'tnt-application-message-20261119/application_message.py'
APP = v.load('_popup_dispatch_application', APP_PATH)
SOURCE = APP.TITLE.CARRIER / 'TntMenus.pas'
ACCEPTED = (
    ('unicode-ui-20261116b', 0x8E1434, 'TntMenus.FixMenuBiDiProblem'),
    ('fast-tnt-112', 0x8E1158, 'TntMenus.WideGetMenuItemHint'),
    ('unicode-ui-20261116b', 0x8E2E74, 'TntControls.WideGetLongHint'),
    ('unicode-ui-20261116b', 0x8E034C, 'TntForms.TTntApplication.SetHint'),
    ('vcl-menu-lookup-context-20261119', 0x484880, 'Menus.TMenu.FindItem'),
)
INPUTS = (Path(__file__).resolve(), APP_PATH, SOURCE, *APP.INPUTS,
          *(BASE / folder / 'proof.json' for folder, _, _ in ACCEPTED))
name_address = APP.name_address
prove_owner = APP.prove_owner


def bindings(compiled, native, mapped, idr, map_text, pairs, index):
    reg = APP.REG
    title = APP.TITLE
    dispatcher = name_address(mapped, 'TntMenus.TTntPopupList.WndProc')
    inherited = name_address(mapped, 'Menus.TPopupList.WndProc')
    init = name_address(mapped, 'TntMenus.Finalization')
    stock, = mapped[2, 'menus.popuplist']
    tnt_list, = mapped[2, 'tntmenus.tntpopuplist']
    ca_app, va_app, app = next(APP.unit_lifecycle(compiled, native, mapped))
    child_vmts = v.s.class_identity(compiled, native, 'TTntPopupList')
    parent_vmts = v.s.class_identity(compiled, native, 'TPopupList')
    source = SOURCE.read_text(encoding='latin1')
    require(all(role in source for role in ('TntPopupList := TTntPopupList.Create;',
                 'TntPopupList.SavedPopupList := Menus.PopupList;', 'Menus.PopupList := SavedPopupList;')),
            'Popup list initialization or restored pointer changed')
    evidence = []
    for pe, child, parent, at, base, init_at, stock_cell, stock_var, tnt_var, app_cell, app_var in (
        (compiled, child_vmts[0], parent_vmts[0], dispatcher, inherited, init, 0x488414, stock,
         tnt_list, 0x488300, ca_app),
        (native, child_vmts[1], parent_vmts[1], 0x8E24F4, 0x4855C0, 0x8E2648, 0x8FC604, 0x900060,
         0x905CB4, 0x8FC130, va_app),
    ):
        title.HINT.virtual_slot(pe, child, 16, at)
        title.HINT.virtual_slot(pe, parent, 16, base)
        require(reg.direct_call(pe, at+0x125) == base, 'Popup list fallback calls another inherited handler')
        for site, target in ((init_at+0x48, child-76), (init_at+0x52, tnt_var), (init_at+0x57, stock_cell),
                             (init_at+0x5F, tnt_var), (stock_cell, stock_var), (at+0x3C, stock_cell),
                             (at+0xFD, app_cell), (at+0x113, app_cell), (app_cell, app_var)):
            title.reference(pe, site, target)
        raw = v.image_bytes(pe, init_at+0x56, 17)
        require(raw[0] == 0xA1 and raw[5:7] == b'\x8b\x00' and raw[7:9] == b'\x8b\x15' and
                raw[-4:] == bytes.fromhex('894214c3'),
                'TNT popup list no longer saves the stock VCL object at offset 0x14')
        evidence.append(dict(initializer=init_at, stock_cell=stock_cell, stock_variable=stock_var,
                             popup_variable=tnt_var))
    yield dispatcher, 0x8E24F4, dict(kind='TTntPopupList virtual message procedure', vmts=child_vmts, slot=16)
    yield inherited, 0x4855C0, dict(kind='Stock TPopupList virtual message procedure', vmts=parent_vmts, slot=16)
    yield 0x488414, 0x8FC604, dict(kind='Menus.PopupList reference owned by paired TntMenus unit initialization',
                                   evidence=evidence)
    yield 0x488300, 0x8FC130, dict(kind='Cross-unit reference to confirmed TNT application singleton', application=app)
    for folder, va, symbol in ACCEPTED:
        row, = (r for r in read(BASE / folder / 'proof.json')['functions'] if r['va'] == va)
        raw = v.image_bytes(native, va, row['size'])
        require(row.get('map_symbol', row.get('symbol')) == symbol and
                row['status'] == 'full_pascal_exact' and row['native_sha256'] == v.sha(raw),
                'Accepted popup message dependency changed: ' + symbol)
        yield name_address(mapped, symbol), va, dict(kind='Accepted popup message dependency',
                  symbol=symbol, native_sha256=v.sha(raw), size=len(raw))
