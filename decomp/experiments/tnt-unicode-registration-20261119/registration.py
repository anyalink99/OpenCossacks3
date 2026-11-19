"""Verify TNT's Unicode class registration, window procedure and subclass setup."""
from pathlib import Path

from address_link import address_fields, relocation_types
from call_bindings import import_thunks
from trial import read, require, v


HERE = Path(__file__).resolve().parent
SOURCE = v.D / 'recovered/pascal-fast-tnt-112/TntControls.pas'
VCL = v.D / 'recovered/pascal-vcl-142/Controls.pas'
METADATA = v.D / 'reference/delphi_metadata.json'
WINDOW_PROOF = HERE.parent / 'tnt-unicode-window-20261119/proof.json'
RTL_PROOF = HERE.parent / 'fast-tnt-112/proof.json'
INPUTS = Path(__file__).resolve(), VCL, METADATA, WINDOW_PROOF, RTL_PROOF


def code_fields(image, at, count):
    code = v.image_bytes(image, at, count)
    return code, {field.offset: field for field in address_fields(v.decode(code, at), at, image)}


def direct_call(image, at):
    code = v.image_bytes(image, at, 5)
    require(code[0] == 0xE8, 'Expected direct initialization call')
    return at + 5 + int.from_bytes(code[1:], 'little', signed=True)


def body_with_bounds(compiled, native, mapped, map_text, symbol, va, limit, size):
    ca, = mapped[1, symbol.casefold()]
    bounds = v.code_symbols(map_text, compiled, 'TntControls', allow_methods=True)
    handler, = mapped[1, 'system.@handlefinally']
    left, cg = v.s.managed.bounded(compiled, ca, bounds[ca]['upper_bound'], handler)
    right, ng = v.s.managed.bounded(native, va, limit, 0x404D1C)
    require(len(left) == len(right) == size, 'Bounds differ for ' + symbol)
    return ca, left, right, cg, ng


def prove_owner(item, compiled, native, ca, bounds, mapped, index, pairs):
    va, size = item['va'], item['size']
    chunks = index['ranges'].get(str(va), {}).get('chunks', [])
    require(chunks == item['native_chunks'] and not any(c['start'] < va+size and c['end'] > va
            for key, other in index['ranges'].items() if int(key) != va for c in other['chunks']),
            'Native registered body overlaps another owner')
    handler, = mapped[1, 'system.@handlefinally']
    code, graph = v.s.managed.bounded(compiled, ca, bounds[ca]['upper_bound'], handler)
    baseline, native_graph = v.s.managed.bounded(native, va, item['native_bound'], 0x404D1C)
    require(len(code) == len(baseline) == size, 'Current CFG extent disagrees with claimed owner')
    patches = v.prove_body(code, ca, compiled, baseline, va, native, pairs, finally_handlers=(0x404D1C,))
    name = item['symbol']
    indexed = sum(chunk['end'] - chunk['start'] for chunk in chunks)
    row = dict(symbol=name, map_symbol=name, name=name.partition('.')[2], va=va, compiled_va=ca, size=size,
               native_chunks=chunks, indexed_bytes=indexed, outside_index_bytes=size-indexed,
               profile='ordinary', status='full_pascal_exact', code=code.hex(), native=baseline.hex(),
               compiled_sha256=v.sha(code), native_sha256=v.sha(baseline), patches=patches,
               graph=graph, native_graph=native_graph, compiled_finally_handlers=[handler] if graph['frames'] else [],
               instruction_sizes=[instruction.size for instruction in v.decode(code, ca)])
    require(v.replay_link(code, ca, compiled, va, v.proof(row)) == baseline, 'TNT registration replay differs')
    return row


def bindings(compiled, native, mapped, idr, map_text, pairs, index):
    source = SOURCE.read_text(encoding='latin1')
    require(all(label in source for label in (
        'WindowAtom := WinCheckH(GlobalAddAtom(PAnsiChar(WindowAtomString)));',
        'ControlAtom := WinCheckH(GlobalAddAtom(PAnsiChar(ControlAtomString)));',
        'CreationControl := nil;', 'PendingRecreateWndTrapList := TComponentList.Create(False);',
        'WinControlTrap := FindOrCreateWinControlTrap(Control);',
        'PendingRecreateWndTrapList.Add(WinControlTrap);',
        'WinControlTrap.SubClassControl(Params_Caption);',
        'InitialProc := @InitWndProcW;',
    )), 'TNT initialization and dispatch source changed')
    creator, = mapped[1, 'tntcontrols.createunicodehandle']
    accepted, = [row for row in read(WINDOW_PROOF)['functions'] if row['va'] == 0x8E3A88]
    _, c_fields = code_fields(compiled, creator, 451)
    native_raw, n_fields = code_fields(native, 0x8E3A88, 451)
    require(v.sha(native_raw) == accepted['native_sha256'], 'Accepted Unicode parent bytes differ')
    module, = mapped[2, 'sysinit.hinstance']
    require(c_fields[0x125].target == module and n_fields[0x125].target == 0x8FD668,
            'Accepted Unicode creator uses a different module')
    yield module, 0x8FD668, dict(kind='SysInit.HInstance bound by the accepted window creator', width=4)
    for name, offset, na in (('registerunicodeclass', 0xDE, 0x8E38F0),
                             ('subclassunicodecontrol', 0x19B, 0x8E37A0)):
        ca, = mapped[1, 'tntcontrols.' + name]
        require(c_fields[offset].target == ca and n_fields[offset].target == na,
                'Native registered helper is not called by the accepted creator')

    ansi, = mapped[1, 'controls.initwndproc']
    ansi_n, = idr['controls.initwndproc']
    require(ansi_n == 0x4888AC, 'Wrong native ANSI window initialization')
    yield ansi, ansi_n, dict(kind='Named Controls.InitWndProc in Delphi MAP and IDR')

    register, = mapped[1, 'tntcontrols.registerunicodeclass']
    procedure, = mapped[1, 'tntcontrols.initwndprocw']
    for image, at, target in ((compiled, register, procedure), (native, 0x8E38F0, 0x8E3854)):
        _, fields = code_fields(image, at, 384)
        require(fields[0x55].kind == 'image_immediate' and fields[0x55].target == target and
                relocation_types(image).get(at+0x55) == 3, 'Unicode class no longer registers InitWndProcW')
    yield procedure, 0x8E3854, dict(kind='Relocated Unicode callback selected in RegisterUnicodeClass')

    init, = mapped[1, 'tntcontrols.initcontrols']
    atom_slots = (('WindowAtom', 0x1F, 0x905CC6), ('ControlAtom', 0x3D, 0x905CC8))
    for name, offset, native_slot in atom_slots:
        ca, = mapped[2, 'tntcontrols.' + name.casefold()]
        evidence = []
        for image, at, slot in ((compiled, init, ca), (native, 0x8E43CC, native_slot)):
            field = at + offset
            thunk = direct_call(image, field - 15)
            require(relocation_types(image).get(field) == 3 and v.s.ptr(image, field) == slot and
                    v.image_bytes(image, field-2, 2) == b'\x66\xA3' and
                    import_thunks(image)(thunk) == (b'kernel32.dll', b'GlobalAddAtomA'),
                    'Named atom is not populated by the Win32 atom API')
            evidence.append(dict(initializer=field, api=thunk, address=slot))
        yield ca, native_slot, dict(kind='Named TNT ATOM producer and consumer', name=name, evidence=evidence)

    require('CreationControl := nil;' in VCL.read_text(encoding='latin1'), 'VCL shared CreationControl source differs')
    creation, = mapped[2, 'controls.creationcontrol']
    creation_cells = []
    for image, at, wnd, value in ((compiled, ansi, procedure, creation), (native, ansi_n, 0x8E3854, 0x8F3E54)):
        refs = relocation_types(image)
        require(refs.get(at+9) == refs.get(at+0x9E) == 3 and
                v.s.ptr(image, at+9) == v.s.ptr(image, at+0x9E) == value and
                v.image_bytes(image, at+0x9C, 2) == b'\xC7\x05' and
                v.image_bytes(image, at+0xA2, 4) == bytes(4), 'Named ANSI initializer reads and clears another cell')
        _, fields = code_fields(image, wnd, 154)
        cell = fields[9].target
        require(refs.get(cell) == 3 and v.s.ptr(image, cell) == value and
                all(fields[off].target == cell for off in (0x16, 0x51, 0x67, 0x7D)),
                'Unicode callback accesses a different incoming window object')
        creation_cells.append(cell)
    yield *creation_cells, dict(kind='Shared Controls.CreationControl confirmed by its named ANSI counterpart', width=4)

    pending, = mapped[2, 'tntcontrols.pendingrecreatewndtraplist']
    slots = []
    for image, field, variable in ((compiled, 0x48278F, pending), (native, 0x8E44D3, 0x8FB964)):
        clazz = v.s.ptr(image, field - 10)
        target = direct_call(image, field - 6)
        require(v.image_bytes(image, field-15, 5) == bytes.fromhex('33c9b201a1') and
                relocation_types(image).get(field-10) == 3 and v.s.ptr(image, field) == variable and
                v.image_bytes(image, field-1, 1) == b'\xA3', 'Pending component list allocation differs')
        slots.append((clazz, target))
    cc, nc = [row[0] for row in slots]
    obj = v.scene.class_cell(compiled, cc, native, nc)
    require(obj and obj['native_class']['name'] == obj['compiled_class']['name'] == 'TComponentList',
            'Pending list initializer uses a different class')
    yield pending, 0x8FB964, dict(kind='TComponentList.Create(False) initializes pending window traps',
                                 class_identity=obj, constructor_calls=[row[1] for row in slots])

    trap, left, right, cg, ng = body_with_bounds(compiled, native, mapped, map_text,
        'TntControls.FindOrCreateWinControlTrap', 0x8E373C, 0x8E37A0, 97)
    refs = {pending: 0x8FB964}
    for key, va in (('contnrs.tcomponentlist.getitems', 0x43A820), ('classes.tlist.delete', 0x424BF0),
                    ('tntcontrols.twincontroltrap.create', 0x8E3078)):
        ca, = mapped[1, key]
        require(idr[key] == {va}, 'Conflicting window trap dependency')
        refs[ca] = va
    cv, nv = v.s.class_identity(compiled, native, 'TWinControlTrap')
    refs[cv-76] = nv-76
    patches = v.prove_body(left, trap, compiled, right, 0x8E373C, native, refs)
    yield trap, 0x8E373C, dict(kind='Complete FindOrCreateWinControlTrap CFG and named list/constructor calls',
                             compiled_graph=cg, native_graph=ng, patches=patches)

    obj_at, left, right, cg, ng = body_with_bounds(compiled, native, mapped, map_text,
        'TntControls.GetObjectInstance', 0x8E3838, 0x8E3854, 25)
    add, = mapped[1, 'contnrs.tcomponentlist.add']
    require(idr['contnrs.tcomponentlist.add'] == {0x43A7D4}, 'Pending component list method differs')
    patches = v.prove_body(left, obj_at, compiled, right, 0x8E3838, native,
                           {add: 0x43A7D4, trap: 0x8E373C, pending: 0x8FB964})
    yield obj_at, 0x8E3838, dict(kind='Complete nested window-trap instance helper', compiled_graph=cg,
                               native_graph=ng, patches=patches)

    subclass, left, right, cg, ng = body_with_bounds(compiled, native, mapped, map_text,
        'TntControls.TWinControlTrap.SubClassControl', 0x8E31A8, 0x8E3264, 186)
    mask = []
    for image, at, raw in ((compiled, subclass, left), (native, 0x8E31A8, right)):
        fields = {field.offset: field for field in address_fields(v.decode(raw, at), at, image)}
        for offset, api in ((0x33, b'GetWindowLongW'), (0x56, b'SetWindowLongW')):
            require(import_thunks(image)(fields[offset].target) == (b'user32.dll', api), 'Subclass WNDPROC operation differs')
        normalized = bytearray(raw)
        for field in fields.values():
            normalized[field.offset:field.offset+field.width] = bytes(field.width)
        mask.append(bytes(normalized))
    require(mask[0] == mask[1], 'Retained WNDPROC subclass CFG differs')
    yield subclass, 0x8E31A8, dict(kind='Complete retained window-procedure subclass helper and Win32 APIs',
                                 compiled_graph=cg, native_graph=ng, normalized_sha256=v.sha(mask[0]))

    cv, nv = v.s.class_identity(compiled, native, 'ETntInternalError')
    meta = read(METADATA)
    require(meta['input_sha256'] == v.sha(native.__data__), 'Native TNT metadata changed')
    err, = [row for row in meta['classes'] if row['vmt'] == nv and row['name'] == 'ETntInternalError']
    require(nv-76 == 0x8E535C and all(relocation_types(pe).get(vm-76) == 3 and
            v.s.ptr(pe, vm-76) == vm and v.s.ptr(pe, vm-40) == err['size']
            for pe, vm in ((compiled, cv), (native, nv))), 'Native ETntInternalError VMT and extent differ')
    yield cv-76, nv-76, dict(kind='Named ETntInternalError VMT', size=err['size'])

    resource, = mapped[1, 'tntwindows.tnt_is_intresource']
    target = 0x8D3E04
    known, = [entry for entry in read(RTL_PROOF)['functions'] if entry['va'] == target]
    left, right = (v.image_bytes(pe, va, known['size']) for pe, va in ((compiled, resource), (native, target)))
    high, = mapped[1, 'windows.hiword']
    high_native, = idr['windows.hiword']
    require(high_native == 0x408F24 and v.sha(right) == known['native_sha256'],
            'Tnt integer-resource definition differs')
    patches = v.prove_body(left, resource, compiled, right, target, native, {high: high_native})
    yield resource, target, dict(kind='Accepted Tnt_Is_IntResource implementation', sha256=v.sha(right), patches=patches)
