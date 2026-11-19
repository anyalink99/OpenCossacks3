"""Confirm the constructor callback roles and live flags in TNT's WNDPROCs."""
from pathlib import Path

from address_link import relocation_types
from trial import read, require, v


BASE = Path(__file__).resolve().parents[1]
DISPATCH = BASE/'tnt-window-dispatch-20261119'
dispatch = v.load('_tnt_win32_dispatch_witnesses', DISPATCH/'dispatch.py')
prior = dispatch.prior
prove_owner = prior.prove_owner
WINDOW = BASE/'tnt-unicode-window-20261119'
FLAGS = BASE/'fast-tnt-125/globals.py'
TEXT = (
    ('fast-tnt-112', 'TntControls.RestoreWMCharMsg', 0x8E2F5C),
    ('unicode-ui-20261116b', 'TntControls.IsChildEdit', 0x8E33DC),
)
INPUTS = (Path(__file__).resolve(), DISPATCH/'dispatch.py', DISPATCH/'proof.json',
          WINDOW/'proof.json', FLAGS, FLAGS.with_name('native-idr-evidence.map'),
          *(BASE/name/'proof.json' for name, _, _ in TEXT), *dispatch.INPUTS)


def bindings(compiled, native, mapped, idr, map_text, pairs, index):
    yield from dispatch.bindings(compiled, native, mapped, idr, map_text, pairs, index)
    source = prior.SOURCE.read_text(encoding='latin1')
    require(all(text in source for text in (
        'ObjectInstance := Classes.MakeObjectInstance(Win32Proc);',
        'DefObjectInstance := Classes.MakeObjectInstance(DefWin32Proc);',
        'if (not Finalized) then begin', 'Finalized := True;',
        '(UnicodeCreationControl.HandleAllocated)', '(UnicodeCreationControl.Handle = Handle)',
        'Result := WMNotifyFormatResult(HWND(Message.wParam))',
    )), 'TNT constructor and message-role source changed')

    ctor, = mapped[1, 'tntcontrols.twincontroltrap.create']
    make, = mapped[1, 'classes.makeobjectinstance']
    require(idr['tntcontrols.twincontroltrap.create'] == {0x8E3078} and
            idr['classes.makeobjectinstance'] == {0x42F464}, 'TNT constructor or MakeObjectInstance differs')
    callbacks = (('win32proc', 0x8E3334, 0x4D, 0x34), ('defwin32proc', 0x8E348C, 0x5B, 0x38))
    for label, va, offset, member in callbacks:
        ca, = mapped[1, 'tntcontrols.twincontroltrap.' + label]
        records = []
        for image, at, target, dependency in ((compiled, ctor, ca, make), (native, 0x8E3078, va, 0x42F464)):
            field = at + offset
            require(relocation_types(image).get(field) == 3 and v.s.ptr(image, field) == target and
                    v.image_bytes(image, field-2, 2) == b'\x57\x68' and
                    prior.direct_call(image, field+4) == dependency and
                    v.image_bytes(image, field+9, 3) == bytes((0x89, 0x47, member)),
                    'Constructor callback does not populate the typed method instance')
            records.append(dict(constructor=at, operand=field, make_object_instance=dependency))
        yield ca, va, dict(kind='Unique Win32 callback from exact constructor method pair',
                           member_offset=member, evidence=records)

    finalized, = mapped[2, 'tntcontrols.finalized']
    normal, = mapped[1, 'tntcontrols.twincontroltrap.win32proc']
    records = []
    for image, at, field, slot in ((compiled, normal, 0x482713, finalized),
                                   (native, 0x8E3334, 0x8E4457, 0x905CC4)):
        relocs = relocation_types(image)
        require(relocs.get(at+0xC) == relocs.get(field) == 3 and
                v.s.ptr(image, at+0xC) == v.s.ptr(image, field) == slot and
                v.image_bytes(image, at+0xA, 2) == b'\x80\x3D' and
                v.image_bytes(image, field-2, 2) == b'\xC6\x05' and
                v.image_bytes(image, field+4, 1) == b'\x01',
                'Finalizer byte store and Win32 lifetime check are not paired')
        records.append(dict(constructor_callback=at, finalizer_operand=field, boolean=slot))
    yield finalized, 0x905CC4, dict(kind='Finalized Boolean consumed by the live Win32 callback', evidence=records)

    version = v.load('_tnt_win32_version_init', FLAGS)
    entries = v.s.base.b.b.b.map_entries(map_text, compiled)
    names = {row['symbol']: row['address'] for row in entries}
    ref, reports = version.pin(compiled, native, names, index, v.s, v.D)
    for symbol, expected in (('Win32PlatformIsUnicode', 0x8FBCB4), ('Win32PlatformIsXP', 0x8FC4E8)):
        report, = [row for row in reports if row['symbol'] == 'TntSysUtils.' + symbol]
        compiled_cell, = report['compiled_cells']
        native_cell, = report['native_cells']
        require(native_cell == expected and ref[compiled_cell] == native_cell, 'Imported Windows version flag differs')
        yield compiled_cell, native_cell, report

    helper, left, right, cg, ng = prior.body_with_bounds(compiled, native, mapped, map_text,
        'TntControls.IsUnicodeCreationControl', 0x8E2EB4, 0x8E2EE4, 48)
    creation, = mapped[2, 'tntcontrols.unicodecreationcontrol']
    creator = read(WINDOW/'proof.json')
    raw, = [row for row in creator['functions'] if row['va'] == 0x8E3A88]
    require(any(p['offset'] == 0xE6 and p['native_target'] == 0x8FB960 for p in raw['patches']),
            'Unicode creation object storage differs from accepted definition')
    dependencies = {creation: 0x8FB960}
    for name, va in (('controls.twincontrol.handleallocated', 0x492628), ('controls.twincontrol.gethandle', 0x492324)):
        ca, = mapped[1, name]
        require(idr[name] == {va}, 'Unicode creation object handle access differs')
        dependencies[ca] = va
    patches = v.prove_body(left, helper, compiled, right, 0x8E2EB4, native, dependencies)
    yield helper, 0x8E2EB4, dict(kind='Complete predicate comparing incoming HWND to the current creation object',
                                 compiled_graph=cg, native_graph=ng, patches=patches)

    notify, = mapped[1, 'tntcontrols.wmnotifyformatresult']
    default, = mapped[1, 'tntcontrols.twincontroltrap.defwin32proc']
    for image, at, target in ((compiled, default, notify), (native, 0x8E348C, 0x8E2EE4)):
        _, fields = prior.code_fields(image, at, 252)
        require(fields[0x15].target == target, 'WM_NOTIFYFORMAT calls another Delphi owner')
    yield notify, 0x8E2EE4, dict(kind='Named notification-format operation called by the default WNDPROC')

    for directory, name, va in TEXT:
        path = BASE/directory/'proof.json'
        evidence, = [row for row in read(path)['functions'] if row['va'] == va]
        title = evidence.get('symbol') or evidence.get('map_symbol')
        ca, = mapped[1, name.casefold()]
        require(title and title.casefold() == name.casefold() and
                v.sha(v.image_bytes(native, va, evidence['size'])) == evidence['native_sha256'],
                'Accepted TNT keyboard and child edit proof differs')
        yield ca, va, dict(kind='Named MAP and accepted body proof', symbol=name,
                           sha256=evidence['native_sha256'], proof=path.relative_to(v.D).as_posix())
