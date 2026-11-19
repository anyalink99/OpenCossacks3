"""Prove Delphi ownership, managed cleanup and Unicode application title handling."""
from pathlib import Path

from address_link import relocation_types
from call_bindings import import_thunks
from trial import read, require, v


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
HINT_PATH = BASE / 'tnt-stored-hint-20261119/stored_hint.py'
STREAM_PATH = BASE / 'tnt-stream-resource-20261119/stream_resource.py'
HINT = v.load('_application_title_owner', HINT_PATH)
STREAM = v.load('_application_title_cleanup', STREAM_PATH)
REG = HINT.REG
CARRIER = v.D / 'recovered/pascal-fast-tnt-112'
WND = 0x8E094C
ACCEPTED = (
    ('unicode-ui-20261116b', 0x8E029C, 'TntForms.TTntApplication.GetHint'),
    ('fast-tnt-118', 0x8D67F0, 'TntClasses.GetSyncedWideString'),
    ('unicode-ui-20261116', 0x8D6858, 'TntClasses.SetSyncedWideString'),
    ('fast-vcl-109', 0x47C704, 'Forms.TApplication.HookMainWindow'),
    ('tnt-action-text-20261119', 0x8D8C48, 'TntActnList.TntAction_SetHint'),
)
INPUTS = (Path(__file__).resolve(), HINT_PATH, STREAM_PATH, HINT.GLOBALS_PATH,
          CARRIER / 'TntForms.pas', CARRIER / 'TntStdActns.pas', CARRIER / 'TntSysUtils.pas',
          v.D / 'recovered/pascal-vcl-107/Controls.pas',
          *(BASE / folder / 'proof.json' for folder, _, _ in ACCEPTED), *HINT.FILE.INPUTS, *STREAM.INPUTS)
name_address = HINT.name_address


def reference(pe, cell, variable):
    require(relocation_types(pe).get(cell) == 3 and v.s.ptr(pe, cell) == variable,
            f'Expected a relocated data reference at {cell:#x}')


def lifecycle(compiled, native, mapped, app_cell):
    prefix = 'TntForms.TTntApplication.'
    cv, nv = v.s.class_identity(compiled, native, 'TTntApplication')
    ctor = name_address(mapped, prefix + 'Create')
    dtor = name_address(mapped, prefix + 'Destroy')
    wnd = name_address(mapped, prefix + 'WndProc')
    title = name_address(mapped, prefix + 'SetTitle')
    get = name_address(mapped, prefix + 'GetTitle')
    ansi = name_address(mapped, prefix + 'SetAnsiApplicationTitle')
    hook = name_address(mapped, 'Forms.TApplication.HookMainWindow')
    scalar, = mapped[2, 'tntsysutils._settingchangetime']
    source = (CARRIER / 'TntForms.pas').read_text(encoding='latin1')
    require(all(s in source for s in ('Application.HookMainWindow(WndProc);',
                'Application.UnhookMainWindow(WndProc);', 'SetTitle(FTitle);',
                'SetSyncedWideString(Value, FTitle, Application.Title, SetAnsiApplicationTitle);',
                'TntSysUtils._SettingChangeTime := GetTickCount;')),
            'Application lifecycle and title source changed')
    for pe, vm, c, d, w, t, g, a, h, app, timestamp in (
        (compiled, cv, ctor, dtor, wnd, title, get, ansi, hook, app_cell, scalar),
        (native, nv, 0x8E0200, 0x8E025C, WND, 0x8E043C, 0x8E0368, 0x8E042C, 0x47C704, 0x8FC6AC, 0x905F78),
    ):
        HINT.virtual_slot(pe, vm, 44, c)
        HINT.virtual_slot(pe, vm, -4, d)
        reference(pe, c + 0x1D, w)
        reference(pe, d + 0x15, w)
        require(v.image_bytes(pe, c+0x1C, 1) == v.image_bytes(pe, d+0x14, 1) == b'\x68' and
                v.s.ptr(pe, c+0x22) == v.s.ptr(pe, d+0x1A) == app and REG.direct_call(pe, c+0x28) == h,
                'Application window hook lifecycle uses a different callback')
        require(REG.direct_call(pe, w+0x4F) == t and REG.direct_call(pe, t+0x37) == g,
                'Stored title replay invokes another Pascal implementation')
        reference(pe, t+0x7C, a)
        require(v.image_bytes(pe, t+0x7B, 1) == b'\x68', 'ANSI title callback is not passed as a method')
        slot = v.s.ptr(pe, c+0x3C)
        reference(pe, slot, timestamp)
        require(relocation_types(pe).get(c+0x3C) == 3 and
                v.image_bytes(pe, c+0x3A, 2) == b'\x8b\x15' and v.image_bytes(pe, c+0x40, 2) == b'\x89\x02' and
                import_thunks(pe)(REG.direct_call(pe, c+0x35)) == (b'kernel32.dll', b'GetTickCount'),
                'Setting-change time must be initialized from GetTickCount')
        require(relocation_types(pe).get(w+0x33) == 3 and v.s.ptr(pe, w+0x33) == slot,
                'Setting message must update the constructor-initialized timestamp')
    yield wnd, WND, dict(kind='Paired window hook callback in virtual TTntApplication constructor/destructor')
    yield title, 0x8E043C, dict(kind='Stored title setter called by the anchored WndProc')
    yield get, 0x8E0368, dict(kind='Exact getter called from SetTitle')
    yield ansi, 0x8E042C, dict(kind='ANSI title synchronization callback from SetTitle')
    yield 0x488260, 0x8FBF18, dict(kind='TntSysUtils._SettingChangeTime cross-unit cell', width=4,
                                   compiled_variable=scalar, native_variable=0x905F78)


def hint_action(compiled, native, mapped, index):
    for cls, va in (('THintAction', 0x46E220), ('TTntHintAction', 0x8DFE0C)):
        cv, nv = v.s.class_identity(compiled, native, cls)
        require(nv-76 == va, 'Window procedure action class moved: ' + cls)
        reference(compiled, cv-76, cv)
        reference(native, nv-76, nv)
        yield cv-76, va, dict(kind='Named Delphi hint action VMT', cls=cls, vmts=[cv, nv])
        if cls == 'THintAction':
            ca, native_ctor = name_address(mapped, 'StdActns.THintAction.Create'), 0x46E314
            HINT.virtual_slot(compiled, cv, 44, ca)
            HINT.virtual_slot(native, nv, 44, native_ctor)
            yield ca, native_ctor, dict(kind='Same virtual THintAction constructor', slot=44)
    ca, va = name_address(mapped, 'TntStdActns.TTntHintAction.SetHint'), 0x8E007C
    dependency = name_address(mapped, 'TntActnList.TntAction_SetHint')
    code, raw = (v.image_bytes(pe, at, 6) for pe, at in ((compiled, ca), (native, va)))
    require(index['ranges'][str(va)]['chunks'] == [dict(start=va, end=va+6)] and
            'TntAction_SetHint(Self, Value);' in (CARRIER / 'TntStdActns.pas').read_text(encoding='latin1'),
            'TNT hint setter body ownership changed')
    patches = v.prove_body(code, ca, compiled, raw, va, native, {dependency: 0x8D8C48})
    yield ca, va, dict(kind='Exact retained TTntHintAction.SetHint forwarding body', patches=patches)


def bindings(compiled, native, mapped, idr, map_text, pairs, index):
    names = {entry['symbol']: entry['address'] for entry in v.s.base.b.b.b.map_entries(map_text, compiled)}
    cells, report = HINT.GLOBALS.pin(compiled, native, names, index, v.s)
    row, = (record for record in report if record['symbol'] == 'Forms.Application')
    app, = [ca for ca, va in cells.items() if va == 0x8FC6AC]
    yield app, 0x8FC6AC, dict(kind='TApplication reference populated by Controls.InitControls', report=[row])
    yield next(HINT.FILE.scalar_bindings(compiled, native, mapped))
    yield from lifecycle(compiled, native, mapped, app)
    yield from hint_action(compiled, native, mapped, index)
    for folder, va, symbol in ACCEPTED:
        row, = (r for r in read(BASE / folder / 'proof.json')['functions'] if r['va'] == va)
        raw = v.image_bytes(native, va, row['size'])
        require(row.get('map_symbol', row.get('symbol')) == symbol and
                row['status'] == 'full_pascal_exact' and row['native_sha256'] == v.sha(raw),
                'Accepted title dependency changed: ' + symbol)
        yield name_address(mapped, symbol), va, dict(kind='Accepted named application dependency',
                  symbol=symbol, size=len(raw), native_sha256=v.sha(raw))


def prove_owner(item, compiled, native, ca, bounds, mapped, index, pairs):
    va, size = item['va'], item['size']
    if va != WND:
        return REG.prove_owner(item, compiled, native, ca, bounds, mapped, index, pairs)
    chunks = index['ranges'].get(str(va), {}).get('chunks', [])
    require(chunks == item['native_chunks'] and ca+size <= bounds[ca]['upper_bound'] and
            va+size == item['native_bound'] and not any(
                c['start'] < va+size and va < c['end'] for key, row in index['ranges'].items()
                if int(key) != va for c in row['chunks']), 'WndProc crosses a distinct body owner')
    handler = name_address(mapped, 'System.@HandleFinally')
    shapes = ((0x15,0x10D,0x111,0x12B,0x132),(0xD5,0xF0,0xF4,0x101,0x108))
    code, graph = STREAM.cleanup_graph(compiled, ca, size, shapes, handler)
    raw, native_graph = STREAM.cleanup_graph(native, va, size, shapes, STREAM.KERNEL)
    patches = v.prove_body(code, ca, compiled, raw, va, native, pairs, finally_handlers=(STREAM.KERNEL,))
    indexed = sum(c['end']-c['start'] for c in chunks)
    symbol = item['symbol']
    row = dict(symbol=symbol, map_symbol=symbol, name=symbol.partition('.')[2], va=va, compiled_va=ca, size=size,
               indexed_bytes=indexed, outside_index_bytes=size-indexed, native_chunks=chunks, profile='ordinary',
               status='full_pascal_exact', code=code.hex(), native=raw.hex(), compiled_sha256=v.sha(code),
               native_sha256=v.sha(raw), patches=patches, graph=graph, native_graph=native_graph,
               compiled_finally_handlers=[handler], instruction_sizes=graph['instruction_sizes'])
    require(v.replay_link(code, ca, compiled, va, v.proof(row)) == raw, 'WndProc relocation replay differs')
    return row
