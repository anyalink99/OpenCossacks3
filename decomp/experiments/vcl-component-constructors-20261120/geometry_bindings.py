"""Bind callbacks and stock graphics/grid data referenced by VCL constructors."""
SLOTS = (
    ('Graphics.DefBrushData', 0x4C475C, 0x8F3490, 'Graphics.TBrush.SetBitmap', 0x43200C),
    ('Graphics.BrushManager', 0x4C68E8, 0x8FFDA4, 'Graphics.TBrush.SetData', 0x431FBC),
    ('Graphics.DefPenData', 0x4C473C, 0x8F3470, 'Graphics.TPen.SetHandle', 0x431DF8),
    ('Graphics.PenManager', 0x4C68E4, 0x8FFDA0, 'Graphics.TPen.SetData', 0x431CE0),
)


def additions(helper, root, home, compiled, native, manifest, mapped, idr):
    from address_link import relocation_types
    from runtime_slots import slot
    v = helper.v
    require = helper.require
    ledger = {r['va']: r for r in helper.read(root / 'recovery/accepted.json')['functions']}
    left, right = v.s.class_identity(compiled, native, 'TPicture')
    ca, va = left - 76, right - 76
    require(slot(compiled, ca) == left and slot(native, va) == right, 'Different TPicture VMT pointer')
    yield ca, va, dict(symbol='TPicture.vmtSelfPtr', vmts=[left, right], offset=-76)
    for name in ('ExtCtrls.TImage.PictureChanged', 'ExtCtrls.TTimer.WndProc'):
        ca, = mapped[1, name.casefold()]
        va, = idr[name.casefold()]
        yield ca, va, dict(symbol=name, basis='Unique Delphi MAP and native IDR callback')

    for symbol, ca, va, witness, wva in SLOTS:
        require(mapped[2, symbol.casefold()] == {ca}, 'Different Graphics MAP slot: ' + symbol)
        layer, fn = next((s, f) for s in manifest['pascal_layers'] if s['source_directory'] == helper.CARRIER
                         for f in s['functions'] if f['va'] == wva and f.get('map_symbol') == witness)
        size = fn['size']
        proof = fn['link_proof']
        wca, = mapped[1, witness.casefold()]
        require(ledger[wva]['ranges'] == [[wva, wva + size]] and proof['compiled_va'] == wca
                and any(p['evidence'] == 'pinned_symbol_binding' and p['compiled_target'] == ca
                        and p['native_target'] == va for p in proof['patches']), 'Graphics witness missing')
        code, raw = v.image_bytes(compiled, wca, size), v.image_bytes(native, wva, size)
        require(v.sha(raw) == fn['baseline_sha256'] and v.replay_link(code, wca, compiled, wva, proof) == raw,
                'Graphics witness did not replay')
        yield ca, va, dict(symbol=symbol, witness=witness, witness_va=wva, module=layer['module'],
                           compiled_sha256=v.sha(code), native_sha256=v.sha(raw))

    # The two named Byte arrays, in declaration order and separated by Delphi's
    # preserved two-byte alignment fill, form one unique initialized DATA record.
    src = (home / helper.CARRIER / 'Grids.pas').read_text(encoding='latin1')
    require('SPAIndexMask: array[TSPAQuantum] of Byte = (15, 255);' in src
            and 'SPASecShift: array[TSPAQuantum] of Byte = (4, 8);' in src, 'Grid table declaration changed')
    ca, = mapped[2, 'grids.spaindexmask']
    require(mapped[2, 'grids.spasecshift'] == {ca + 4}, 'Grid table distance changed')
    raw = bytes.fromhex('0fff8bc004088bc0')
    found = []
    for pe in (compiled, native):
        section, = (s for s in pe.sections if s.Name.rstrip(b'\0') == b'DATA')
        contents = section.get_data()
        require(contents.count(raw) == 1, 'Grid table record is missing or ambiguous')
        at = pe.OPTIONAL_HEADER.ImageBase + section.VirtualAddress + contents.index(raw)
        require(not any(at <= r < at + len(raw) for r in relocation_types(pe)), 'Grid table contains relocations')
        found.append(at)
    require(found == [ca, 0x8F795C], 'Different native or compiled sparse array table')
    for name, offset, data in [('SPAIndexMask', 0, [15, 255]), ('SPASecShift', 4, [4, 8])]:
        yield ca + offset, found[1] + offset, dict(symbol='Grids.' + name, width=1, values=data,
                                                  record_bytes=raw.hex(), data_section='DATA')
