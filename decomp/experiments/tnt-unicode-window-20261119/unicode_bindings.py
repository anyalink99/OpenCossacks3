"""Bind the Win32 Unicode window path, its retained helpers and wide class names."""
from pathlib import Path
import re

from address_link import address_fields, relocation_types
from call_bindings import import_thunks
from trial import read, require, v
import window_frames


BASE = v.D / 'recovered/pascal-fast-tnt-112'
CONTROLS = BASE / 'TntControls.pas'
COMMON = BASE / 'TntComCtrls.pas'
GLOBALS = v.D / 'experiments/fast-tnt-125/globals.py'
SYSUTILS = v.D / 'recovered/pascal-fast-sysutils-106/SysUtils.pas'
COMMCTRL = v.D / 'reference/delphi7/Source/Rtl/Win/CommCtrl.pas'
WINDOWS = COMMCTRL.with_name('Windows.pas')
FORECAST = Path(__file__).resolve().with_name('forecast.json')
INPUTS = (Path(__file__).resolve(), Path(window_frames.__file__).resolve(), GLOBALS,
          GLOBALS.with_name('native-idr-evidence.map'), SYSUTILS, COMMCTRL, WINDOWS)
CREATOR = 'tntcontrols.createunicodehandle'
COMMON_CREATOR = 'tntcomctrls.createunicodehandle_comctl'


def fields_for(image, entry, size):
    raw = v.image_bytes(image, entry, size)
    return raw, {field.offset: field for field in address_fields(v.decode(raw, entry), entry, image)}


def win32_wide_creator(compiled, native, mapped, idr, index):
    source = WINDOWS.read_text(encoding='latin1')
    require('function CreateWindowExW(dwExStyle: DWORD; lpClassName: PWideChar;' in source and
            '_CreateWindowExW' in source, 'Win32 wide window declaration changed')
    ca, = mapped[1, 'windows.createwindowexw']
    va = 0x409074
    size = 87
    require(index['ranges'][str(va)]['chunks'] == [dict(start=va, end=va + size)], 'Wide Win32 wrapper owner differs')
    left, cf = fields_for(compiled, ca, size)
    right, nf = fields_for(native, va, size)
    bindings = {}
    for off, label in ((0x0F, 'system.get8087cw'), (0x49, 'system.set8087cw')):
        require(mapped[1, label] == {cf[off].target} and idr[label] == {nf[off].target},
                'Wide Win32 wrapper floating point environment differs')
        bindings[cf[off].target] = nf[off].target
    for image, fields in ((compiled, cf), (native, nf)):
        require(import_thunks(image)(fields[0x40].target) == (b'user32.dll', b'CreateWindowExW'),
                'Wide Win32 wrapper calls a different system import')
    bindings[cf[0x40].target] = nf[0x40].target
    patches = v.prove_body(left, ca, compiled, right, va, native, bindings)
    return ca, va, dict(kind='Complete CreateWindowExW wrapper with x87 control-word save and restore',
                        native_sha256=v.sha(right), compiled_sha256=v.sha(left), patches=patches)


def retained_helper(compiled, native, mapped, map_text, short_name, va, limit, size, apis):
    symbol = 'TntControls.' + short_name
    ca, = mapped[1, symbol.casefold()]
    c_bounds = v.code_symbols(map_text, compiled, 'TntControls', allow_methods=True)
    handler, = mapped[1, 'system.@handlefinally']
    reports, normalized, layout = [], [], []
    for image, at, upper, runtime in ((compiled, ca, c_bounds[ca]['upper_bound'], handler),
                                       (native, va, limit, 0x404D1C)):
        raw, graph = v.s.managed.bounded(image, at, upper, runtime)
        require(len(raw) == size, 'Retained helper extent differs: ' + short_name)
        fields = {field.offset: field for field in address_fields(v.decode(raw, at), at, image)}
        consumed = []
        for offset, library, entry in apis:
            field = fields[offset]
            require(field.kind == 'relative_branch' and import_thunks(image)(field.target) == (library, entry),
                    'Retained helper API differs: ' + short_name)
            consumed.append(dict(offset=offset, target=field.target, api=entry.decode('ascii')))
        masked = bytearray(raw)
        for field in fields.values():
            masked[field.offset:field.offset + field.width] = bytes(field.width)
        layout.append([(field.offset, field.kind, field.width) for field in fields.values()])
        normalized.append(bytes(masked))
        reports.append(dict(graph=graph, va=at, bytes_sha256=v.sha(raw), apis=consumed))
    require(normalized[0] == normalized[1] and layout[0] == layout[1],
            'Retained helper does not preserve the Unicode operation and control flow: ' + short_name)
    return ca, va, dict(kind='Named Unicode helper with complete CFG and Win32 roles', symbol=symbol, evidence=reports)


def bindings(compiled, native, mapped, idr, map_text, pairs, index):
    source = CONTROLS.read_text(encoding='latin1')
    require(all(s in source for s in (
        'RegisterUnicodeClass(Params, WideWinClassName, IDEWindow);',
        'WindowHandle := CreateWindowEx(ExStyle, WinClassName,',
        'Handle := CreateWindowExW(ExStyle, PWideChar(WideWinClassName), nil,',
        'UnicodeCreationControl := Control;', 'UnicodeCreationControl := nil;',
        'SubClassUnicodeControl(Control, Params.Caption, IDEWindow);',
        'ClassRegistered := GetClassInfoW(hInstance, PWideChar(WideWinClassName), TempClass);',
        'if not IsWindowUnicode(Control.Handle) then',
    )), 'Unicode creator declaration or Win32 roles differ')
    yield retained_helper(compiled, native, mapped, map_text, 'RegisterUnicodeClass', 0x8E38F0, 0x8E3A88, 384, (
        (0xA3, b'user32.dll', b'GetClassInfoW'), (0xD3, b'user32.dll', b'UnregisterClassW'),
        (0x140, b'user32.dll', b'RegisterClassW')))
    yield retained_helper(compiled, native, mapped, map_text, 'SubClassUnicodeControl', 0x8E37A0, 0x8E3838, 77, (
        (0x13, b'user32.dll', b'IsWindowUnicode'),))
    yield win32_wide_creator(compiled, native, mapped, idr, index)

    globals_check = v.load('_tnt_window_version_data', GLOBALS)
    entries = v.s.base.b.b.b.map_entries(map_text, compiled)
    names = {entry['symbol']: entry['address'] for entry in entries}
    version, revised = globals_check.pin(compiled, native, names, index, v.s, v.D)
    flag, = [row for row in revised if row['symbol'] == 'TntSysUtils.Win32PlatformIsUnicode']
    c_cell, = flag['compiled_cells']
    n_cell, = flag['native_cells']
    require(n_cell == 0x8FBCB4 and version[c_cell] == n_cell, 'Unicode platform import cell differs')
    yield c_cell, n_cell, flag

    ca, = mapped[1, CREATOR]
    va = 0x8E3A88
    module, = mapped[2, 'sysinit.hinstance']
    variable, = mapped[2, 'tntcontrols.unicodecreationcontrol']
    c_raw, cf = fields_for(compiled, ca, 451)
    n_raw, nf = fields_for(native, va, 451)
    require(cf[0x125].target == module and nf[0x125].target == 0x8FD668, 'Wrong Unicode class module')
    yield module, 0x8FD668, dict(kind='SysInit.HInstance for the newly created window', width=4)
    for raw, fields, slot in ((c_raw, cf, variable), (n_raw, nf, 0x8FB960)):
        require(fields[0xE6].target == fields[0x183].target == slot and
                raw[0xE2:0xE6] == bytes.fromhex('8b45fca3') and raw[0x180:0x183] == bytes.fromhex('33c0a3'),
                'UnicodeCreationControl setup or finally clear differs')
    yield variable, 0x8FB960, dict(kind='Same UnicodeCreationControl store and finally clear', width=4,
                                 normal_store=0xE6, cleanup_store=0x183)
    default = cf[0xC0].target, nf[0xC0].target
    for image, target in zip((compiled, native), default):
        require(import_thunks(image)(target) == (b'user32.dll', b'DefWindowProcW'), 'Wrong Unicode default procedure')
    yield *default, dict(kind='Address of Win32 DefWindowProcW')

    common = COMMON.read_text(encoding='latin1')
    require('CreateUnicodeHandle(Control, Params, SubClass);' in common and
            'SendMessageW(Control.Handle, CCM_SETUNICODEFORMAT, Integer(True), 0);' in common,
            'TNT common-control Unicode option changed')
    cb, = mapped[1, COMMON_CREATOR]
    nb = 0x8E7604
    _, c_fields = fields_for(compiled, cb, 46)
    _, n_fields = fields_for(native, nb, 46)
    require(c_fields[8].target == ca and n_fields[8].target == va and
            c_fields[13].target == c_cell and n_fields[13].target == n_cell and
            import_thunks(compiled)(c_fields[0x28].target) ==
            import_thunks(native)(n_fields[0x28].target) == (b'user32.dll', b'SendMessageW'),
            'Common-control wrapper does not call the creator and enable Unicode format')
    for key, original in ((CREATOR, va), (COMMON_CREATOR, nb)):
        require(idr[key] in (set(), {original}), 'Conflicting native Unicode method name')
        idr[key] = {original}
    yield ca, va, dict(kind='TntControls creator called by typed Unicode overrides', native_extent=[va, va + 451])
    yield cb, nb, dict(kind='TNT common-control wrapper and SendMessageW Unicode format branch')

    tab, = re.findall(r"^\s*WC_TABCONTROL\s*=\s*'([^']+)';", COMMCTRL.read_text(encoding='latin1'), re.M)
    literals = {
        0x8DE3F8: ('COMBOBOX', 0x8DE40C),
        0x8DF4EC: ('LISTBOX', 0x8DF500),
        0x8DFAC8: ('BUTTON', 0x8DFADC),
        0x8E77E0: (tab, 0x8E77F0),
    }
    for row in read(FORECAST)['bodies']:
        if row['va'] not in literals:
            continue
        value, literal = literals[row['va']]
        implementation = (v.D / 'recovered' / row['source_path']).read_text(encoding='latin1')
        _, _, body = implementation.partition(row['declaration'])
        argument = 'WC_TABCONTROL' if row['va'] == 0x8E77E0 else repr(value)
        require(f'Self, Params, {argument})' in body.split('\nend;', 1)[0], 'TNT Pascal class name differs')
        origin, = mapped[1, row['symbol'].casefold()]
        encoded = value.encode('utf-16le')
        expected = len(encoded).to_bytes(4, 'little') + encoded + b'\0\0'
        targets = []
        for image, at in ((compiled, origin), (native, row['va'])):
            _, offsets = fields_for(image, at, row['size'])
            field, = [entry for entry in offsets.values() if entry.kind == 'image_immediate']
            require(relocation_types(image).get(at + field.offset) == 3 and
                    v.image_bytes(image, field.target - 4, len(expected)) == expected,
                    'Delphi wide window class constant differs')
            targets.append(field.target)
        require(targets[1] == literal, 'Native Unicode class literal moved')
        yield *targets, dict(kind='Complete Delphi WideString window class', value=value)
