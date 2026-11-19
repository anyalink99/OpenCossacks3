"""Prove the TNT application idle callback and unit-owned thread message hook."""
from pathlib import Path

from address_link import relocation_types
from call_bindings import import_thunks
from trial import read, require, v


HERE = Path(__file__).resolve().parent
TITLE_PATH = HERE.parent / 'tnt-application-title-20261119/application_title.py'
TITLE = v.load('_message_application_title', TITLE_PATH)
SOURCE = TITLE.CARRIER / 'TntForms.pas'
DEPENDENCIES = HERE.parent / 'unicode-ui-20261116b/proof.json'
INPUTS = Path(__file__).resolve(), TITLE_PATH, SOURCE, DEPENDENCIES, *TITLE.INPUTS
REG = TITLE.REG
name_address = TITLE.name_address
prove_owner = REG.prove_owner

APP = 'TntForms.TTntApplication.'
IDLE = 'TntForms.TTntAppIdleEventControl.'
HOOK_INIT = 'TntForms.CreateGetMessageHookForNT'
HOOK_PROC = 'TntForms.GetMessageForNT'


def dependencies(native, mapped):
    for va, symbol in ((0x8E055C, APP + 'DoIdle'), (0x8E05E4, APP + 'IsDlgMsg')):
        row, = (r for r in read(DEPENDENCIES)['functions'] if r['va'] == va)
        raw = v.image_bytes(native, va, row['size'])
        require(row.get('map_symbol', row.get('symbol')) == symbol and
                row['status'] == 'full_pascal_exact' and row['native_sha256'] == v.sha(raw),
                'Retained application dependency has different code or ownership')
        yield name_address(mapped, symbol), va, dict(kind='Admitted named application method',
                                                     symbol=symbol, native_sha256=v.sha(raw))


def unit_lifecycle(compiled, native, mapped):
    app_slot, = mapped[2, 'tntforms.tntapplication']
    hook, = mapped[2, 'tntforms.ntgetmessagehook']
    finalizer = name_address(mapped, 'TntForms.Finalization')
    ctor = name_address(mapped, APP + 'Create')
    init = name_address(mapped, HOOK_INIT)
    proc = name_address(mapped, HOOK_PROC)
    app_vmts = v.s.class_identity(compiled, native, 'TTntApplication')
    source = SOURCE.read_text(encoding='latin1')
    require(all(term in source for term in ('TntApplication := TTntApplication.Create(nil);',
                'NTGetMessageHook := SetWindowsHookExW(WH_GETMESSAGE, GetMessageForNT, 0, GetCurrentThreadID);',
                'UnhookWindowsHookEx(NTGetMessageHook)', 'FreeAndNil(TntApplication);')),
            'TNT unit initialization or finalization source differs')
    for pe, start, vm, new, install, callback, app, handle in (
        (compiled, finalizer, app_vmts[0], ctor, init, proc, app_slot, hook),
        (native, 0x8E0B10, app_vmts[1], 0x8E0200, 0x8E0AE8, 0x8E0A88, 0x905CA8, 0x905CB0),
    ):
        TITLE.HINT.virtual_slot(pe, vm, 44, new)
        for site, target in ((start+0x5E, vm-76), (start+0x68, app), (start+0x23, handle),
                             (start+0x2E, app), (install+9, callback),
                             (install+0x15, handle), (install+0x1B, handle), (callback+0x4B, handle)):
            TITLE.reference(pe, site, target)
        require(v.image_bytes(pe, start+0x5D, 1) == b'\xa1' and
                v.image_bytes(pe, start+0x67, 1) == b'\xa3' and
                REG.direct_call(pe, start+0x62) == new and REG.direct_call(pe, start+0x76) == install,
                'TNT unit does not construct its application and install the expected hook')
        thunks = import_thunks(pe)
        for at, library, api in (
            (start+0x28, b'user32.dll', b'UnhookWindowsHookEx'),
            (install, b'kernel32.dll', b'GetCurrentThreadId'),
            (install+0xF, b'user32.dll', b'SetWindowsHookExW'),
            (callback+0x50, b'user32.dll', b'CallNextHookEx'),
        ):
            imported = thunks(REG.direct_call(pe, at))
            require(imported and (imported[0], imported[1].lower()) == (library, api.lower()),
                    'Thread message hook API changed: ' + api.decode('ascii'))
        require(v.image_bytes(pe, install+5, 4) == bytes.fromhex('506a0068') and
                v.image_bytes(pe, install+0xD, 2) == b'\x6a\x03' and
                v.image_bytes(pe, callback+0x5A, 3) == b'\xc2\x0c\x00',
                'Hook type, thread-local module arguments or Delphi stdcall ABI differs')
    yield app_slot, 0x905CA8, dict(kind='TntForms unit-owned TTntApplication singleton', width=4)
    yield hook, 0x905CB0, dict(kind='TntForms installed and released HHOOK storage', width=4)
    yield init, 0x8E0AE8, dict(kind='TntForms unit initialization calls this hook setup')
    yield proc, 0x8E0A88, dict(kind='WH_GETMESSAGE callback supplied by confirmed TNT initializer')


def idle_and_message_dispatch(compiled, native, mapped, index):
    ctor = name_address(mapped, IDLE + 'Create')
    dtor = name_address(mapped, IDLE + 'Destroy')
    idle = name_address(mapped, IDLE + 'OnIdle')
    message = name_address(mapped, APP + 'ProcessMessage')
    hook = name_address(mapped, HOOK_PROC)
    is_dialog = name_address(mapped, APP + 'IsDlgMsg')
    gate, = mapped[2, 'tntforms.manualpeekmessagewithremove']
    app, = mapped[2, 'tntforms.tntapplication']
    vmts = v.s.class_identity(compiled, native, 'TTntAppIdleEventControl')
    for pe, vm, c, d, event, caller, message_body, dialog, slot, application in (
        (compiled, vmts[0], ctor, dtor, idle, hook, message, is_dialog, gate, app),
        (native, vmts[1], 0x8E0770, 0x8E080C, 0x8E0844, 0x8E0A88, 0x8E0850, 0x8E05E4, 0x8FB94C, 0x905CA8),
    ):
        TITLE.HINT.virtual_slot(pe, vm, 44, c)
        TITLE.HINT.virtual_slot(pe, vm, -4, d)
        for at, target in ((c+0x57, event), (c+0x74, event), (c+0x79, application),
                           (d+0xD, application), (d+0x15, application), (event+1, application),
                           (caller+0x1B, slot), (caller+0x27, application), (caller+0x32, application),
                           (message_body+0x43, vm-76)):
            TITLE.reference(pe, at, target)
        require(v.image_bytes(pe, caller+0x19, 2) == b'\x83\x3d' and
                v.image_bytes(pe, caller+0x1F, 1) == b'\x00' and
                v.image_bytes(pe, slot, 4) == bytes(4) and slot not in relocation_types(pe),
                'Manual removal guard is not the declared zero-initialized counter')
        require(REG.direct_call(pe, caller+0x36) == message_body and
                REG.direct_call(pe, message_body+0x47) == c and
                REG.direct_call(pe, message_body+0xE2) == dialog and
                v.image_bytes(pe, message_body+0x50, 7) == bytes.fromhex('817f0402010000') and
                import_thunks(pe)(REG.direct_call(pe, message_body+0xEC)) == (b'user32.dll', b'DispatchMessageW'),
                'Hook no longer reaches the framed WM_CHAR path with Unicode dispatch')
    require(index['ranges'][str(0x8E0850)]['chunks'] == [dict(start=0x8E0850, end=0x8E0949)],
            'Retained message method disagrees with the frozen index extent')
    code, graph = v.s.managed.bounded(native, 0x8E0850, 0x8E0949, 0x404D1C)
    require(len(code) == 249, 'Retained ProcessMessage CFG extent differs')
    yield dtor, 0x8E080C, dict(kind='TTntAppIdleEventControl virtual destructor', vmts=vmts, slot=-4)
    yield idle, 0x8E0844, dict(kind='Idle event bound to execute/update by confirmed virtual constructor')
    yield gate, 0x8FB94C, dict(kind='Named manual removal counter read by thread message hook', width=4)
    yield message, 0x8E0850, dict(kind='Retained indexed WM_CHAR handler reached from the registered thread hook',
                                  source_installed=False, size=len(code), native_sha256=v.sha(code), graph=graph)


def bindings(compiled, native, mapped, idr, map_text, pairs, index):
    yield from dependencies(native, mapped)
    yield from unit_lifecycle(compiled, native, mapped)
    yield from idle_and_message_dispatch(compiled, native, mapped, index)
