"""Identify the two private Boolean helpers through named TMenuItem RTTI fields."""
from pathlib import Path
import re

from address_link import relocation_types
from trial import require, v


ACCESSORS = v.D / 'experiments/vcl-property-and-named-methods-20261118/verify.py'
accessors = v.load('_menu_inherited_flags_property_slots', ACCESSORS)
INPUTS = (Path(__file__).resolve(), ACCESSORS)
ENTRIES = (
    ('AutoHotkeys', 0x484640, 0x3B),
    ('AutoLineReduction', 0x48466C, 0x3C),
)


def bindings(compiled, native, mapped, idr, map_text, pairs):
    source = (v.D / 'recovered/pascal-fast-vcl-129/Menus.pas').read_text(encoding='latin1')
    declared, = re.findall(r'^\s*TMenuItemAutoFlag\s*=\s*\(([^)]+)\);', source, re.M)
    flags = {name.strip(): ordinal for ordinal, name in enumerate(declared.split(','))}
    c_tables, n_tables = [], []
    for name, n_at in (('cBooleanToItemAutoFlag', 0x8F3D70), ('cItemAutoFlagToBoolean', 0x8F3D74)):
        values, = re.findall(r'\b' + name + r':\s*array\s*\[[^]]+\]\s*of\s*\w+\s*=\s*\(([^)]+)\);', source)
        enum = flags if name == 'cBooleanToItemAutoFlag' else {'False': 0, 'True': 1}
        data = bytes(enum[term.strip()] for term in values.split(','))
        c_at, = mapped[2, 'menus.' + name.casefold()]
        for pe, address in ((compiled, c_at), (native, n_at)):
            highlow = relocation_types(pe)
            require(v.image_bytes(pe, address, len(data)) == data and
                    not any(address + k in highlow for k in range(len(data))), 'Menu auto flag table differs')
        c_tables.append(c_at)
        n_tables.append(n_at)
        yield c_at, n_at, dict(kind='Full typed menu Boolean or enum table', symbol=name, bytes=data.hex())

    table_pairs = dict(zip(c_tables, n_tables))
    bounds = v.code_symbols(map_text, compiled, 'Menus', allow_methods=True)
    vmts = v.s.class_identity(compiled, native, 'TMenuItem')
    handler, = mapped[1, 'system.@handlefinally']
    for prop, va, field in ENTRIES:
        symbol = 'Menus.TMenuItem.Get' + prop
        key = symbol.casefold()
        ca, = mapped[1, key]
        require(not idr[key] - {va}, 'Native menu helper name conflicts')
        require(re.search(rf'property {prop}: TMenuItemAutoFlag read F{prop} write Set{prop}\b', source) and
                f'LAuto := F{prop};' in source and f'Parent.Get{prop}' in source,
                'Expected reading the published field or the parent helper')
        records = []
        for image, vmt in zip((compiled, native), vmts):
            relocations = relocation_types(image)
            query = dict(cls='TMenuItem', unit='Menus', property=prop, accessor='set', property_type=[3, 'TMenuItemAutoFlag'])
            setter, slot = accessors.property_slot(image, vmt, query, relocations)
            require(v.s.ptr(image, slot - 4) == 0xFF000000 | field and relocations.get(slot - 4) is None and
                    v.s.ptr(image, vmt - 40) == 172, 'Published TMenuItem field or receiver size differs')
            records.append(dict(vmt=vmt, property_field=field, setter=setter, setter_slot=slot))
        left, cg = v.s.managed.bounded(compiled, ca, bounds[ca]['upper_bound'], handler)
        right, ng = v.s.managed.bounded(native, va, va + 44, 0x404D1C)
        require(len(left) == len(right) == 44 and left[:6] == right[:6] == bytes((0x53, 0x8B, 0xD8, 0x8A, 0x43, field)),
                'Menu helper does not read its independent published field')
        patches = v.prove_body(left, ca, compiled, right, va, native, {**pairs, **table_pairs})
        require({p['native_target'] for p in patches if p['evidence'] == 'pinned_symbol_binding'} == set(n_tables),
                'Helper does not use both typed menu flag tables')
        idr[key] = {va}
        yield ca, va, dict(kind='Complete named-published-field helper', symbol=symbol, property_records=records,
            native_sha256=v.sha(right), compiled_sha256=v.sha(left), patches=patches,
            compiled_graph=cg, native_graph=ng)
