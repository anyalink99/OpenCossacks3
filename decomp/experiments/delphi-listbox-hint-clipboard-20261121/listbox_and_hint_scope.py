"""Prove the list box style data and frame-free THintAction constructor."""
from address_link import address_fields, closed_cfg, decode, image_bytes, relocation_types
from runtime_slots import call, slot


STYLE_TABLES = (
    (101, 'Styles', '0000000010000000200000001000000010000000'),
    (116, 'Sorteds', '0000000002000000'),
    (32, 'MultiSelects', '0000000008000000'),
    (49, 'ExtendSelects', '0000000000080000'),
    (145, 'IntegralHeights', '0001000000000000'),
    (165, 'MultiColumns', '0000000000020000'),
    (200, 'TabStops', '0000000080000000'),
    (266, 'CSHREDRAW', '0200000000000000'),
    (79, 'Data', '4000000000200000'),
)


def listbox(h, c, n, mapped, row, source):
    require = h.require
    require("CreateSubClass(Params, 'LISTBOX');" in source and
            "Selects.Value^[FMultiSelect]" in source, 'Different list box source')
    ca, va = row['compiled_va'], row['va']
    images = c, n
    roots = ca, va
    relocs = tuple(relocation_types(pe) for pe in images)
    rows = ((18, 'LISTBOX', '4c495354424f5800'),) + STYLE_TABLES
    prev = None
    results = {}
    for offset, label, raw in rows:
        payload = bytes.fromhex(raw)
        targets = tuple(slot(pe, entry + offset) for pe, entry in zip(images, roots))
        for pe, entry, at, rel in zip(images, roots, targets, relocs):
            require(rel.get(entry + offset) == 3 and
                    not any(at <= operand < at + len(payload) for operand in rel) and
                    image_bytes(pe, at, len(payload)) == payload,
                    'Different complete list box style operand payload')
        if label == 'LISTBOX':
            require(all(not pe.get_section_by_rva(at - pe.OPTIONAL_HEADER.ImageBase).Characteristics & 0x80000000
                        for pe, at in zip(images, targets)), 'Mutable class-name literal')
            results[targets] = dict(kind='paired_subclass_PChar', declaration='ControlClassName: PChar',
                                    payload=raw, operand=offset)
        else:
            require(label + ': array[' in source and
                    mapped[2, 'stdctrls.' + label.lower()] == {targets[0]}, 'Different MAP local array')
            if prev:
                require(targets == prev, 'Different ordered list box constants')
            prev = tuple(at + len(payload) for at in targets)
            results[targets] = dict(kind='paired_listbox_typed_DWORD_array', unsigned=True, element_width=4,
                                    name=label, size=len(payload), operand=offset, payload=raw)
    return results


def hint_constructor(require, pe, entry, upper, allocate, after):
    size = 57
    require(upper == entry + 60 and image_bytes(pe, entry + size, 3) == b'\x8d\x40\x00',
            'Different THintAction MAP alignment')
    code = image_bytes(pe, entry, size)
    expected = bytes.fromhex('535684d2740883c4f0e8000000008bda8bf033d28bc6e800000000c64660008bc684db740fe800000000648f050000000083c40c8bc65e5bc3')
    actual = bytearray(code)
    for at in (10, 23, 38):
        actual[at:at + 4] = bytes(4)
    require(actual == expected, 'Different frame-free register constructor and Self result')
    require(call(pe, entry + 9) == allocate and call(pe, entry + 37) == after,
            'Different guarded constructor runtime calls')
    ins = decode(code, entry)
    fields = address_fields(ins, entry, pe)
    closed_cfg(ins, entry, fields)
    return code, dict(size=size, saved_registers=['ebx','esi'], allocation_flag='bl', self_register='esi',
                      classcreate=9, inherited=22, afterconstruction=37, fs_unlink=42,
                      instruction_sizes=[q.size for q in ins]), fields
