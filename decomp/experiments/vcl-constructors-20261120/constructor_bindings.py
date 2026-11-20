"""Independently identify VCL constructor data and callbacks."""
from collections import defaultdict

VMT_CLASSES = ('TListColumn', 'TControlCanvas', 'TListColumns', 'TIconOptions',
               'TWorkAreas', 'TWorkArea', 'TDragImageList', 'TChangeLink', 'TListBoxStrings')
CALLBACKS = (
    'ComCtrls.TCustomListView.EditWndProc', 'ComCtrls.TCustomListView.HeaderWndProc',
    'ComCtrls.TCustomListView.ImageListChange', 'StdCtrls.TCustomCombo.EditWndProc',
    'StdCtrls.TCustomCombo.ListWndProc', 'Dialogs.TCommonDialog.MainWndProc',
    'Dialogs.FindReplaceDialogHook',
)
CELLS = (
    ('Controls.NewStyleControls', 0x4C5724, 0x8FC264, 'StdCtrls.TCustomEdit.WMSetFont', 4624024),
    ('Forms.Application', 0x4C5828, 0x8FC6AC, 'Controls.TControl.WndProc', 4771260),
    ('SysInit.HInstance', 0x4C6668, 0x8FD668, 'Forms.TCustomForm.CreateWindowHandle', 4682820),
)


def extra(helper, compiled, native, index, manifest, ledger, mapped, idr, bodies):
    from address_link import address_fields
    from runtime_slots import slot
    v = helper.v
    pefs = compiled, native
    needed = defaultdict(set)
    for name, (ca, code, va, raw) in bodies.items():
        fields = [address_fields(v.decode(data, at), at, pe) for pe, at, data in
                  ((compiled, ca, code), (native, va, raw))]
        matches = {(p.offset, p.width, p.kind): p.target for p in fields[1]}
        for p in fields[0]:
            site = p.offset, p.width, p.kind
            if site in matches and not ca <= p.target < ca + len(code):
                needed[p.target, matches[site]].add(name)

    for name in VMT_CLASSES:
        vmts = v.s.class_identity(compiled, native, name)
        a, b = [at - 76 for at in vmts]
        if (a, b) in needed:
            helper.require(tuple(slot(pe, at) for pe, at in zip(pefs, (a, b))) == tuple(vmts),
                           'Class self pointer differs: ' + name)
            yield a, b, dict(symbol=name + '.vmtSelfPtr', vmts=list(vmts), offset=-76)
    for name in CALLBACKS:
        a, = mapped[1, name.casefold()]
        b, = idr[name.casefold()]
        if (a, b) in needed:
            yield a, b, dict(symbol=name, basis='Unique native IDR and Delphi MAP callback')

    for symbol, a, b, witness, va in CELLS:
        if (a, b) not in needed:
            continue
        layer, row = next((layer, row) for layer in manifest['pascal_layers']
                          if layer['source_directory'] == helper.CARRIER
                          for row in layer['functions'] if row['va'] == va and row.get('map_symbol') == witness)
        proof = row['link_proof']
        owner, = (entry for entry in ledger if entry['va'] == va)
        helper.require(owner['ranges'] == [[va, va + row['size']]], 'Storage witness is not in the accepted ledger')
        wca, = mapped[1, witness.casefold()]
        helper.require(proof['compiled_va'] == wca and row['map_symbol'] == witness
                       and any(p['evidence'] == 'pinned_symbol_binding' and p['compiled_target'] == a
                               and p['native_target'] == b for p in proof['patches']),
                       'Storage witness operand differs: ' + symbol)
        code, raw = (v.image_bytes(pe, at, row['size']) for pe, at in zip(pefs, (wca, va)))
        helper.require(v.sha(raw) == row['baseline_sha256'] == proof['native_sha256']
                       and v.replay_link(code, wca, compiled, va, proof) == raw, 'Storage witness did not replay')
        yield a, b, dict(symbol=symbol, witness=witness, va=va, module=layer['module'],
                         native_sha256=v.sha(raw), compiled_sha256=v.sha(code))

    obj = 'forms.makeobjectinstance'
    if mapped[1, obj] and idr['forms.sub_00473718']:
        a, = mapped[1, obj]
        b, = idr['forms.sub_00473718']
        if (a, b) in needed:
            name = 'classes.makeobjectinstance'
            ca, = mapped[1, name]
            va, = idr[name]
            helper.require(index['ranges'][str(b)]['chunks'] == [dict(start=b, end=b + 26)],
                           'Forms wrapper native extent changed')
            code, raw = v.image_bytes(compiled, a, 18), v.image_bytes(native, b, 26)
            for body, at, callee, prefix, suffix in (
                (code, a, ca, '558becff750cff7508e8', '5dc20800'),
                (raw, b, va, '558bec51ff750cff7508e8', '8945fc8b45fc595dc20800'),
            ):
                head = bytes.fromhex(prefix)
                displacement = int.from_bytes(body[len(head):len(head) + 4], 'little', signed=True)
                helper.require(body == head + body[len(head):len(head) + 4] + bytes.fromhex(suffix)
                               and at + len(head) + 4 + displacement == callee,
                               'Forms wrapper no longer forwards the TWndMethod ABI')
            yield a, b, dict(symbol='Forms.MakeObjectInstance', callee='Classes.MakeObjectInstance',
                             native_size=len(raw), compiled_size=len(code), argument_bytes=8,
                             native_sha256=v.sha(raw), compiled_sha256=v.sha(code),
                             native_body=raw.hex(), compiled_body=code.hex(), installed=False)
    imports = [helper.import_thunks(pe) for pe in pefs]
    for a, b in sorted(needed):
        identity = imports[0](a)
        if identity and identity == imports[1](b):
            yield a, b, dict(import_library=identity[0].decode('ascii'), import_entry=identity[1].decode('ascii'))
