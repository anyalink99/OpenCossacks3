"""Verify typed graphics roles and the retained form exception from pinned evidence."""
import re

from address_link import address_fields, relocation_types
from trial import read, require, v


EXPERIMENTS = v.D / 'experiments'
NOTIFICATION = EXPERIMENTS / 'vcl-notification-callers-20261119/definitions.py'
prior = v.load('_graphics_form_accepted_notification', NOTIFICATION)
NOTIFICATION_PROOF, notification = prior.NOTIFICATION_PROOF, prior.notification
COLOR_PROOF = EXPERIMENTS / 'script-services-91/proof.json'
MANAGERS = (
    ('TPen', 'PenManager', 0x8FFDA0, EXPERIMENTS / 'official-vcl-116/proof.json', 0x75),
    ('TBrush', 'BrushManager', 0x8FFDA4, EXPERIMENTS / 'official-vcl-110/proof.json', 0x8A),
)
OWNERSHIP_INPUTS = (NOTIFICATION, COLOR_PROOF, *(row[3] for row in MANAGERS))


def archived_body(native, path, symbol):
    body, = [row for row in read(path)['functions'] if row['symbol'] == symbol]
    raw = v.image_bytes(native, body['va'], body['size'])
    ledger, = [row for row in read(v.ROOT / 'recovery/accepted.json')['functions'] if row['va'] == body['va']]
    require(path.relative_to(v.ROOT).as_posix() in ledger['proof_sources']
            and ledger['ranges'] == [[body['va'], body['va'] + body['size']]]
            and raw.hex() == body['native'] and v.sha(raw) == body['native_sha256'],
            'Archived typed graphics body differs')
    return body


def corrected_names(native, idr):
    evidence = {}
    for view, symbol, target in (('TPenView91', 'graphics.tpen.setdata', 0x431CE0),
                                 ('TBrushView91', 'graphics.tbrush.setdata', 0x431FBC)):
        row = archived_body(native, COLOR_PROOF, f'GuiProperties91.{view}.SetColor')
        field, = [field for field in row['native_graph']['fields'] if field['target'] == target]
        require(field['relative'] and field['kind'] == 'relative_branch' and
                [field['offset'] - 1, 5] in row['native_graph']['instructions'], 'Expected typed SetColor call')
        evidence[target] = dict(proof=COLOR_PROOF.relative_to(v.ROOT).as_posix(), caller=row['symbol'],
                                caller_va=row['va'], field=field, symbol=symbol)
    require(idr['graphics.tbrush.setdata'] == {0x431CE0} and idr['graphics.tpen.setdata'] == {0x431FBC}
            and idr['graphics.tbrush.sethandle'] == {0x431DF8}, 'Historical ambiguous labels differ')
    idr['graphics.tpen.setdata'], idr['graphics.tbrush.setdata'] = {0x431CE0}, {0x431FBC}
    return evidence


def additional_bindings(compiled, native, mapped, idr, map_text, pairs):
    source = v.D / 'recovered' / v.UNIT
    graphics = (source / 'Graphics.pas').read_text(encoding='latin1')
    bounds = v.code_symbols(map_text, compiled, 'Graphics', allow_methods=True)
    reloc = [relocation_types(image) for image in (compiled, native)]
    ctor = (mapped[1, 'graphics.tresourcemanager.create'], idr['graphics.tresourcemanager.create'])
    resource_vmts = v.s.class_identity(compiled, native, 'TResourceManager')
    n_init, = idr['graphics.initialization']
    c_init, = {address for address, line in v.scene.line_table(map_text, compiled, 'Graphics') if line == 6895}
    for prefix, name, n_cell, path, offset in MANAGERS:
        require(f'{name} := TResourceManager.Create(SizeOf({prefix}Data));' in graphics,
                'Graphics cache allocation source changed')
        c_cell, = mapped[2, 'graphics.' + name.casefold()]
        symbol = f'Graphics.{prefix}.GetHandle'
        row = archived_body(native, path, symbol)
        current, = mapped[1, symbol.casefold()]
        code = v.image_bytes(compiled, current, row['size'])
        offsets = {f['offset'] for f in row['native_graph']['fields'] if f['target'] == n_cell and f['kind'] == 'image_memory'}
        require(len(offsets) == 2 and offsets == {f.offset for f in address_fields(v.decode(code, current), current, compiled)
                                               if f.target == c_cell and f.kind == 'image_memory'},
                'Typed GetHandle no longer uses the expected cache')
        for image, init, cell, highlow, vmt, (callee,) in zip((compiled, native), (c_init, n_init),
                (c_cell, n_cell), reloc, resource_vmts, ctor):
            at = init + offset
            data = v.image_bytes(image, at, 21)
            require(data[:7] == bytes.fromhex('66b91000b201a1') and data[11] == 0xE8 and data[16] == 0xA3
                    and highlow.get(at + 7) == highlow.get(at + 17) == 3
                    and v.s.ptr(image, v.s.ptr(image, at + 7)) == vmt and
                    at + 16 + int.from_bytes(data[12:16], 'little', signed=True) == callee and v.s.ptr(image, at + 17) == cell,
                    'Graphics cache constructor or store differs')
            section = image.get_section_by_rva(cell - image.OPTIONAL_HEADER.ImageBase)
            require(section and section.Characteristics & 0x80000000 and not section.Characteristics & 0x20000000,
                    'Graphics cache must be writable data')
        yield c_cell, n_cell, dict(kind='Graphics initializer and typed GetHandle cache', symbol=name,
            caller=symbol, proof=path.relative_to(v.ROOT).as_posix(), initializes=[c_init + offset, n_init + offset],
            compiled=c_cell, native=n_cell, get_handle_offsets=sorted(offsets))

    for kind, n_data, expected in (('Pen', 0x8F3470, '00000000000000000100000000000000'),
                                   ('Brush', 0x8F3490, '00000000ffffff000000000000000000')):
        label = f'Def{kind}Data'
        require(re.search(r'\b' + label + r':\s*T' + kind + r'Data\s*=\s*\(', graphics), 'Graphics defaults source changed')
        c_data, = mapped[2, 'graphics.' + label.casefold()]
        for image, at, highlow in zip((compiled, native), (c_data, n_data), reloc):
            require(v.image_bytes(image, at, 16).hex() == expected and not any(at + i in highlow for i in range(16)),
                    'Graphics default record differs')
        yield c_data, n_data, dict(kind='Complete 16-byte typed Graphics default record', symbol=label,
                                   compiled=c_data, native=n_data, data=expected)

    c_body, = mapped[1, 'graphics.tpen.sethandle']
    c_set, = mapped[1, 'graphics.tpen.setdata']
    n_body, n_set = 0x431DF8, 0x431CE0
    n_end, = idr['graphics.tpen.setmode']
    c_handler, = mapped[1, 'system.@handlefinally']
    require(re.search(r'procedure TPen\.SetHandle\(Value: HPen\);.*?PenData := DefPenData;.*?SetData\(PenData\);', graphics, re.S),
            'Expected pen-specific handle assignment source')
    left, c_graph = v.s.managed.bounded(compiled, c_body, bounds[c_body]['upper_bound'], c_handler)
    right, n_graph = v.s.managed.bounded(native, n_body, n_end, 0x404D1C)
    dependencies = dict(pairs)
    dependencies[c_set] = n_set
    link = v.prove_body(left, c_body, compiled, right, n_body, native, dependencies, finally_handlers=(0x404D1C,))
    yield c_body, n_body, dict(kind='Full replay of retained TPen.SetHandle with typed pen defaults and SetData',
                              compiled_graph=c_graph, native_graph=n_graph, patches=link, size=len(right), credit=0)

    forms = (source / 'Forms.pas').read_text(encoding='latin1')
    require(re.search(r'procedure TCustomForm\.SetMenu\b.*?raise EInvalidOperation\.', forms, re.S),
            'Form menu exception source changed')
    c_vmt, n_vmt = v.s.class_identity(compiled, native, 'EInvalidOperation')
    metadata = read(v.D / 'reference/delphi_metadata.json')
    require(metadata['input_sha256'] == v.sha(native.__data__), 'Native class metadata differs')
    info, = [row for row in metadata['classes'] if row['name'] == 'EInvalidOperation' and row['vmt'] == n_vmt]
    require(info['size'] == 12 and v.s.ptr(compiled, c_vmt - 40) == info['size'], 'Form menu exception size differs')
    cells = c_vmt - 76, n_vmt - 76
    require(all(highlow.get(cell) == 3 and v.s.ptr(image, cell) == vmt
                for image, highlow, cell, vmt in zip((compiled, native), reloc, cells, (c_vmt, n_vmt))),
            'Exception class reference is not self-relocated')
    yield cells[0], cells[1], dict(kind='EInvalidOperation named relocated class', compiled_vmt=c_vmt, native_vmt=n_vmt, size=12)
