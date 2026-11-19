"""Prove the TNT Unicode trap's message routing and release dependencies."""
from pathlib import Path

from address_link import relocation_types
from call_bindings import import_thunks
from trial import read, require, v


BASE = Path(__file__).resolve().parents[1]
TRAPS = BASE / 'tnt-window-traps-20261119'
traps = v.load('_tnt_dispatch_trap_witnesses', TRAPS / 'traps.py')
prior = traps.prior
prove_owner = prior.prove_owner
TEXT = (
    ('unicode-ui-20261116b', 'TntControls.ProcessCMHintShowMsg', 0x8E3588),
    ('fast-tnt-112', 'TntControls.IsTextMessage', 0x8E2F14),
    ('unicode-ui-20261116', 'TntControls.TntControl_GetText', 0x8E2A68),
    ('ui-unicode-20261116c', 'TntControls.TntControl_SetStoredText', 0x8E2A04),
)
INPUTS = (Path(__file__).resolve(), TRAPS/'traps.py', TRAPS/'proof.json',
          *(BASE/name/'proof.json' for name, _, _ in TEXT), *traps.INPUTS)


def bindings(compiled, native, mapped, idr, map_text, pairs, index):
    yield from traps.bindings(compiled, native, mapped, idr, map_text, pairs, index)
    source = prior.SOURCE.read_text(encoding='latin1')
    require(all(text in source for text in (
        "TNT_WM_DESTROY := RegisterWindowMessage('TntUnicodeVcl.DestroyWindow');",
        '_IsShellProgramming: Boolean = False;',
        'if (Msg = WM_IME_CHAR) and (not _IsShellProgramming)',
        'else if (Msg = WM_IME_CHAR) and (_IsShellProgramming)',
        'MakeWMCharMsgSafeForAnsi(Message);',
        'if (Msg = TNT_WM_DESTROY) then',
    )), 'TNT message flow source differs')

    destroy, = mapped[2, 'tntcontrols.tnt_wm_destroy']
    records = []
    for image, field, slot in ((compiled, 0x482769, destroy), (native, 0x8E44AD, 0x905CBC)):
        relocs = relocation_types(image)
        text = v.s.ptr(image, field-10)
        thunk = prior.direct_call(image, field-6)
        require(relocs.get(field) == relocs.get(field-10) == 3 and
                v.image_bytes(image, field-11, 1) == b'\x68' and v.image_bytes(image, field-1, 1) == b'\xA3' and
                v.s.ptr(image, field) == slot and v.image_bytes(image, text, 28) == b'TntUnicodeVcl.DestroyWindow\0' and
                import_thunks(image)(thunk) == (b'user32.dll', b'RegisterWindowMessageA'),
                'TNT destruction message registration differs')
        records.append(dict(site=field-11, literal=text, message_id=slot, api=thunk))
    yield destroy, 0x905CBC, dict(kind='Named registered TNT destruction message', evidence=records)

    flag, = mapped[2, 'tntcontrols._isshellprogramming']
    w32, = mapped[1, 'tntcontrols.twincontroltrap.defwin32proc']
    safe, = mapped[1, 'tntcontrols.makewmcharmsgsafeforansi']
    records = []
    for image, at, entry, slot in ((compiled, w32, safe, flag), (native, 0x8E348C, 0x8E2F2C, 0x8FB958)):
        relocs = relocation_types(image)
        for field, prefix in ((at+0x39, '813b860200007534803d'), (at+0x76, '3d860200007556803d')):
            needle = bytes.fromhex(prefix)
            require(relocs.get(field) == 3 and v.s.ptr(image, field) == slot and
                    v.image_bytes(image, field-len(needle), len(needle)) == needle,
                    'Win32 procedure does not test the Boolean for both WM_IME_CHAR branches')
        require(relocs.get(entry+2) == 3 and v.s.ptr(image, entry+2) == slot and
                v.image_bytes(image, entry, 2) == b'\x80\x3D' and v.image_bytes(image, slot, 1) == b'\0',
                'ANSI WM_CHAR emits a different shell flag read')
        records.append(dict(ansi=entry+2, wide_branches=[at+0x39, at+0x76], slot=slot))
    yield flag, 0x8FB958, dict(kind='Declared Boolean _IsShellProgramming and independent Win32 branch witnesses',
                               evidence=records)

    callback, = mapped[1, 'tntcontrols.twincontroltrap.windowproc']
    teardown, = mapped[1, 'tntcontrols.twincontroltrap.unsubclassunicodecontrol']
    for image, entry, holder, release, message in ((compiled, callback, safe, teardown, destroy),
                                                  (native, 0x8E369C, 0x8E2F2C, 0x8E3274, 0x905CBC)):
        _, fields = prior.code_fields(image, entry, 157)
        require(fields[0x7C].target == holder and fields[0x95].target == release and fields[0x8C].target == message,
                'Unicode callback calls a different ANSI conversion or teardown procedure')
    yield safe, 0x8E2F2C, dict(kind='Typed WM_CHAR conversion call from the TNT window callback')
    yield teardown, 0x8E3274, dict(kind='Typed teardown called upon registered TNT destruction message')

    same, left, right, _, _ = prior.body_with_bounds(compiled, native, mapped, map_text,
        'TntControls.SameWndMethod', 0x8E3264, 0x8E3274, 16)
    require(left == right, 'Complete method-pair equality differs')
    v.prove_body(left, same, compiled, right, 0x8E3264, native, {})
    yield same, 0x8E3264, dict(kind='Exact Delphi procedure and instance equality', sha256=v.sha(right))

    for directory, name, va in TEXT:
        path = BASE/directory/'proof.json'
        row, = [entry for entry in read(path)['functions'] if entry['va'] == va]
        ca, = mapped[1, name.casefold()]
        title = row.get('symbol') or row.get('map_symbol')
        require(title and title.casefold() == name.casefold() and
                v.sha(v.image_bytes(native, va, row['size'])) == row['native_sha256'],
                'Accepted TNT text or hint helper identity differs')
        yield ca, va, dict(kind='Named Delphi MAP and accepted helper proof', symbol=name,
                           sha256=row['native_sha256'], proof=path.relative_to(v.D).as_posix())
