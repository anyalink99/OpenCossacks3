"""Resolve the canonical TNT trap setup and callback ownership."""
from pathlib import Path

from address_link import address_fields, relocation_types
from call_bindings import import_thunks
from trial import read, require, v


BASE = Path(__file__).resolve().parents[1]
REGISTER = BASE / 'tnt-unicode-registration-20261119'
prior = v.load('_tnt_trap_registration_witnesses', REGISTER / 'registration.py')
STORED_TEXT = BASE / 'unicode-ui-20261116/proof.json'
SET_TEXT = BASE / 'ui-unicode-20261116c/proof.json'
INPUTS = (Path(__file__).resolve(), REGISTER / 'registration.py', REGISTER / 'proof.json',
          STORED_TEXT, SET_TEXT, *prior.INPUTS)
prove_owner = prior.prove_owner


def bindings(compiled, native, mapped, idr, map_text, pairs, index):
    yield from prior.bindings(compiled, native, mapped, idr, map_text, pairs, index)
    source = prior.SOURCE.read_text(encoding='latin1')
    require(all(text in source for text in (
        'if not IsInSubclassChain(FControl) then begin',
        'FControl.WindowProc := Self.WindowProc;',
        'else if SameWndMethod(Control.WindowProc, Self.WindowProc) then',
        'SendMessageA(Handle, Msg, wParam, lParam)',
        'TntControl_SetText(FControl, TntControl_GetStoredText(FControl, Params_Caption));',
    )), 'TNT trap dispatch roles differ')

    cv, nv = v.s.class_identity(compiled, native, 'TWinControlTrap')
    trap_class = v.scene.class_cell(compiled, cv - 76, native, nv - 76)
    require(trap_class and nv - 76 == 0x8E2FBC and
            trap_class['native_class']['instance_size'] == trap_class['compiled_class']['instance_size'],
            'TWinControlTrap allocation type changed')
    yield cv - 76, nv - 76, trap_class

    wrapper, = mapped[1, 'tntcontrols.twincontroltrap.subclasswindowproc']
    c_callback, c_code, n_code, cg, ng = prior.body_with_bounds(compiled, native, mapped, map_text,
        'TntControls.TWinControlTrap.WindowProc', 0x8E369C, 0x8E373C, 157)
    normalized = []
    for image, at, raw, caller in ((compiled, c_callback, c_code, wrapper),
                                   (native, 0x8E369C, n_code, 0x8E3178)):
        require(v.image_bytes(image, caller+0x26, 3) == b'\xC7\x40\x38' and
                relocation_types(image).get(caller+0x29) == 3 and v.s.ptr(image, caller+0x29) == at,
                'Instantiation does not store the callback code half of WindowProc')
        fields = {field.offset: field for field in address_fields(v.decode(raw, at), at, image)}
        require(import_thunks(image)(fields[0x68].target) == (b'user32.dll', b'SendMessageA'),
                'The window callback no longer forwards text through SendMessageA')
        masked = bytearray(raw)
        for field in fields.values():
            masked[field.offset:field.offset+field.width] = bytes(field.width)
        normalized.append(bytes(masked))
    require(normalized[0] == normalized[1], 'Window callback instruction shape differs')
    yield c_callback, 0x8E369C, dict(kind='Stored TWinControl.WindowProc pair and complete message callback CFG',
                                     compiled_graph=cg, native_graph=ng, normalized_sha256=v.sha(normalized[0]))

    same, left, right, _, _ = prior.body_with_bounds(compiled, native, mapped, map_text,
        'TntControls.SameWndMethod', 0x8E3264, 0x8E3274, 16)
    require('Result := @A = @B;' in source and left == right, 'WndMethod equality body differs')
    v.prove_body(left, same, compiled, right, 0x8E3264, native, {})
    zero, = mapped[1, 'windows.zeromemory']
    require(idr['windows.zeromemory'] == {0x408F40}, 'Unbound ZeroMemory helper')
    chain, left, right, cg, ng = prior.body_with_bounds(compiled, native, mapped, map_text,
        'TntControls.TWinControlTrap.IsInSubclassChain', 0x8E3634, 0x8E369C, 102)
    patches = v.prove_body(left, chain, compiled, right, 0x8E3634, native,
                          {same: 0x8E3264, c_callback: 0x8E369C, zero: 0x408F40})
    yield chain, 0x8E3634, dict(kind='Complete callback chain test with relocating method pair witness',
                              compiled_graph=cg, native_graph=ng, patches=patches)
    yield wrapper, 0x8E3178, dict(kind='WindowProc assignment with complete chain test and typed event fields')

    for report, name, va in (
        (STORED_TEXT, 'TntControls.TntControl_GetStoredText', 0x8E29D4),
        (SET_TEXT, 'TntControls.TntControl_SetText', 0x8E2BD8),
    ):
        row, = [entry for entry in read(report)['functions'] if entry['va'] == va]
        ca, = mapped[1, name.casefold()]
        expected_name = row.get('symbol') or row.get('map_symbol')
        require(expected_name.casefold() == name.casefold() and
                v.sha(v.image_bytes(native, va, row['size'])) == row['native_sha256'],
                'Accepted TNT text API no longer matches its complete native proof')
        yield ca, va, dict(kind='Current named Delphi MAP matches accepted TNT text API',
                          symbol=name, sha256=row['native_sha256'], proof=report.relative_to(v.D).as_posix())
