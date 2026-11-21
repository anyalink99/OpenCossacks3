"""Recheck Delphi call sites and typed class cells used by this package."""
from pathlib import Path
import json
import sys

from address_link import address_fields, relocation_types
from runtime_slots import slot


def paired_fields(v, compiled, native, ca, va, size):
    images = []
    for image, at in ((compiled, ca), (native, va)):
        code = v.image_bytes(image, at, size)
        fields = address_fields(v.decode(code, at), at, image)
        masked = bytearray(code)
        for field in fields:
            if not field.relative or not at <= field.target < at + size:
                masked[field.offset:field.offset + field.width] = bytes(field.width)
        images.append((bytes(masked), fields))
    if images[0][0] != images[1][0]:
        raise ValueError('Different installed parent instructions')
    left, right = (fields for _, fields in images)
    def shape(fields):
        return [(f.offset, f.width, f.kind, f.relative, f.read_width, f.literal_read) for f in fields]
    if shape(left) != shape(right):
        raise ValueError('Different installed parent operand roles')
    return {a.offset: (a, b) for a, b in zip(left, right)}


def class_chain(v, image, at):
    rows = []
    while at:
        if len(rows) == 20 or slot(image, at - 76) != at:
            raise ValueError('Invalid Delphi class header or parent chain')
        ptr = slot(image, at - 44)
        size = v.image_bytes(image, ptr, 1)[0]
        rows.append((v.image_bytes(image, ptr + 1, size).decode('ascii'), v.s.ptr(image, at-40)))
        cell = v.s.ptr(image, at - 36)
        at = slot(image, cell) if cell else 0
    return rows


def retained_resource_loader(v, exp, compiled, native, mapped, idr, index):
    before = sys.path[:]
    try:
        sys.path.insert(0, str(exp/'controls-paired-20261119'))
        origin = v.load('_paired_listbox_resource_loader', exp/'vcl-listbox-text-20261119/listbox.py')
        return origin.loader(compiled, native, mapped, idr, index)
    finally:
        sys.path[:] = before


def recover(v, helper, exp, manifest, index, ledger, compiled, native, entries, idr, selection, known):
    require = helper.require
    mapped, _ = helper.symbols(entries)
    accepted = {q['va']: q for q in ledger['functions']}
    installed = {q['va']: q for layer in [manifest['pascal'], *manifest['pascal_layers']] for q in layer['functions']}
    owners = {}
    relocations = relocation_types(compiled), relocation_types(native)

    def bind(a, b, evidence):
        known[a][b].append(evidence)

    def address(label):
        at, = mapped[1, label.casefold()]
        return at

    def from_installed(va, label, parent, offset):
        owner = installed[parent]
        size = owner['size']
        parent_symbol = owner.get('map_symbol') or owner['unit'] + '.' + owner['name']
        pca = address(parent_symbol)
        require(accepted[parent]['ranges'] == [[parent, parent + size]]
                and owner['baseline_sha256'] == v.sha(v.image_bytes(native, parent, size)),
                'The parent lost its exact installed owner')
        a, b = paired_fields(v, compiled, native, pca, parent, size)[offset]
        ca = address(label)
        require(a.kind == b.kind == 'relative_branch' and (a.target, b.target) == (ca, va)
                and v.image_bytes(compiled, pca + offset - 1, 1) == b'\xe8'
                and v.image_bytes(native, parent + offset - 1, 1) == b'\xe8',
                'Different direct source call')
        evidence = dict(kind='direct_call_from_exact_installed_pascal', symbol=label,
                        width=4, parent=parent, parent_symbol=parent_symbol, operand=offset)
        bind(ca, va, evidence)
        return ca, evidence

    if selection['units'] == ['synedit']:
        refs = (
            (0x8B557C, 'SynEdit.TCustomSynEdit.EnsureCursorPosVisibleEx', 0x8B5574, 3),
            (0x8BC1C0, 'SynEdit.TCustomSynEdit.DoLinesDeleted', 0x8B0F7C, 816),
        )
        for va, label, parent, offset in refs:
            owners[va] = from_installed(va, label, parent, offset)
        from_installed(0x8BD0F4, 'SynEdit.TSynEditMarkList.Get', 0x8BD108, 50)
        from_installed(0x8ABEB0, 'SynEdit.TCustomSynEdit.DecPaintLock', 0x8b1d14, 203)
        return owners
    require(selection['units'] == ['idstackwindows'], 'Unexpected source carrier')
    metadata = json.loads((v.D/'reference/delphi_metadata.json').read_bytes())
    require(metadata['input_sha256'] == v.sha(native.__data__), 'Different native class metadata image')
    cls = 'TIdSocketListWindows'
    cv, nv = v.s.class_identity(compiled, native, cls)
    info, = (q for q in metadata['classes'] if q['name'] == cls and q['vmt'] == nv)
    for case in selection['candidates']:
        va = case['va']
        name, = case['names']
        offset, = (q['offset'] for q in info['virtual_methods'] if q['address'] == va)
        ca = slot(compiled, cv + offset)
        require(slot(native, nv + offset) == va and mapped[1, name] == {ca}
                and all(rel.get(at + offset) == 3 for rel, at in zip(relocations, (cv, nv))),
                'Different typed socket list virtual slot')
        symbol, = {q['symbol'] for q in entries if q['address'] == ca and q['symbol'].casefold() == name}
        owners[va] = ca, dict(kind='paired_socket_list_virtual_slot', symbol=symbol,
                              compiled_vmt=cv, native_vmt=nv, offset=offset, size=info['size'])
    ccell, ncell = 0x4191D8, 0x5AEF5C
    exception_vmt = slot(compiled, ccell), slot(native, ncell)
    left, right = (class_chain(v, image, at) for image, at in zip((compiled, native), exception_vmt))
    require(left == right and right[0] == ('EIdStackSetSizeExceeded', 12)
            and any(q['vmt'] == exception_vmt[1] and q['name'] == right[0][0] and q['size'] == right[0][1]
                    for q in metadata['classes'])
            and all(rel.get(at) == 3 for rel, at in zip(relocations, (ccell, ncell))),
            'Different typed stack exception VMT cell')
    bind(ccell, ncell, dict(kind='paired_stack_exception_vmt_cell', receiver_chain=right, width=4))
    a, b, report = retained_resource_loader(v, exp, compiled, native, mapped, idr, index)
    bind(a, b, dict(kind='proven_ansi_resource_loader_abi', abi=report['normalized_sha256'], width=4))
    return owners
