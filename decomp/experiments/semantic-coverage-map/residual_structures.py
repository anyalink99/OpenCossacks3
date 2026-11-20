"""Delphi 7 data records bounded by runtime layouts and relocated pointers."""
import re
import struct

from rtti_unknown import property_accessor


IDENTIFIER = re.compile(rb'[A-Za-z_][A-Za-z0-9_]*\Z')
TYPE_NAME = re.compile(rb'(?:[A-Za-z_][A-Za-z0-9_.$]*|\.[0-9]+)\Z')


def published_methods(image, cls):
    methods = cls['methods']
    table = image.relocations.get(cls['vmt'] - 52)
    if not methods or table is None or image.word(table) != len(methods):
        return
    cursor = table + 2
    for method in methods:
        size = image.word(cursor)
        name, end = image.short_string(cursor + 6)
        if (end != cursor + size or name != method['name'].encode('ascii')
                or image.relocations.get(cursor + 2) != method['address']):
            return
        cursor = end
    return table, cursor


def published_entries(image, metadata):
    for cls in metadata['classes']:
        if image.relocations.get(cls['vmt'] - 76) != cls['vmt']:
            continue
        try:
            span = published_methods(image, cls)
        except ValueError:
            continue
        if span:
            for method in cls['methods']:
                yield method['address'], cls['name'], method['name'], span[0]


def published_fields(image, cls, known_classes):
    fields = cls['fields']
    table = image.relocations.get(cls['vmt'] - 56)
    if not fields or table is None or image.word(table) != len(fields):
        return
    classes = image.relocations.get(table + 2)
    if classes is None:
        return
    count = image.word(classes)
    if not 0 < count <= len(fields):
        return
    if any(image.relocations.get(classes + 2 + 4 * i) not in known_classes for i in range(count)):
        return
    cursor = table + 6
    for field in fields:
        offset = image.dword(cursor)
        index = image.word(cursor + 4)
        name, end = image.short_string(cursor + 6)
        if (offset != field['offset'] or index >= count
                or field['type_ref_debug'] != f'TypeIndex({index})'
                or name != field['name'].encode('ascii')):
            return
        cursor = end
    return [(table, cursor), (classes, classes + 2 + 4 * count)]


def class_init_table(image, cls):
    fields = cls['managed_fields']
    table = cls['init_table']
    if not fields or not table or image.relocations.get(cls['vmt'] - 64) != table:
        return
    tag, size, count = struct.unpack('<HII', image.read(table, 10))
    if tag != 14 or size not in (0, cls['size']) or count != len(fields):
        return
    for i, field in enumerate(fields):
        cursor = table + 10 + 8 * i
        if (image.relocations.get(cursor) != field['type_ref']
                or image.dword(cursor + 4) != field['offset'] or field['offset'] >= cls['size']):
            return
    return table, table + 10 + 8 * count


def interface_table(image, cls):
    table = image.relocations.get(cls['vmt'] - 72)
    if not table:
        return
    count = image.dword(table)
    if not 0 < count <= 64:
        return
    seen = set()
    for i in range(count):
        address = table + 4 + 28 * i
        guid = image.read(address, 16)
        vtable = image.relocations.get(address + 16)
        offset = image.dword(address + 20)
        getter = image.dword(address + 24)
        if not any(guid) or guid in seen or not vtable or getter or not 0 < offset < cls['size']:
            return
        seen.add(guid)
        for slot in range(3):
            target = image.relocations.get(vtable + 4 * slot)
            row = image.row(target) if target else None
            if not row or row[4] != 'CODE' or row[3] != target:
                return
    return table, table + 4 + 28 * count


def class_tables(image, metadata):
    known_classes = {c['vmt_header'] for c in metadata['classes']}
    known_classes.update(c['vmt'] for c in metadata['classes'])
    for cls in metadata['classes']:
        if image.relocations.get(cls['vmt'] - 76) != cls['vmt']:
            continue
        for extractor, label in ((published_methods, 'published method table'),
                                 (class_init_table, 'managed field table'),
                                 (interface_table, 'interface table')):
            try:
                span = extractor(image, cls)
            except ValueError:
                continue
            if span:
                yield (*span, cls['name'] + ' ' + label, 'delphi_rtti_record')
        try:
            spans = published_fields(image, cls, known_classes)
        except ValueError:
            continue
        if spans:
            yield (*spans[0], cls['name'] + ' published field table', 'delphi_rtti_record')
            yield (*spans[1], cls['name'] + ' field class table', 'delphi_rtti_record')


def type_pointer(image, field, candidates):
    """A PPTypeInfo relocation must resolve through a verified candidate pointer."""
    return image.relocations.get(field) in candidates


def class_type_info(image, address, name, pos, classes, candidates):
    vmt = image.relocations.get(pos)
    cls = classes.get(vmt)
    if cls is None or cls['name'].encode('ascii') != name:
        return
    parent = image.dword(pos + 4)
    if parent and not type_pointer(image, pos + 4, candidates):
        return
    total = image.word(pos + 8)
    unit, pos = image.short_string(pos + 10)
    if not IDENTIFIER.fullmatch(unit) or (cls['unit'] and cls['unit'].encode('ascii') != unit):
        return
    count = image.word(pos)
    if count > total or total > 4096:
        return
    index = set()
    names = set()
    pos += 2
    for _ in range(count):
        if not type_pointer(image, pos, candidates):
            return
        for j in range(3):
            field = pos + 4 + 4 * j
            accessor = property_accessor(image.dword(field))
            value = accessor['value']
            if accessor['kind'] == 'Field' and not 0 <= value < cls['size']:
                return
            if accessor['kind'] == 'Virtual' and not (
                    value % 4 == 0 and image.relocations.get(vmt + value) is not None):
                return
            if accessor['kind'] == 'Static' and value not in (0, 1):
                target = image.row(value)
                if image.relocations.get(field) != value or not target or target[4] != 'CODE':
                    return
        slot = image.word(pos + 24)
        prop, pos = image.short_string(pos + 26)
        if slot >= total or slot in index or not IDENTIFIER.fullmatch(prop) or prop.lower() in names:
            return
        index.add(slot)
        names.add(prop.lower())
    return pos, f'{unit.decode()}.{name.decode()} TypeInfo ({count} properties)'


def type_extent(image, pointer, kind, name, pos, classes, candidates, methods):
    if kind in (10, 11, 12):  # tkLString, tkWString, tkVariant
        return pos, name.decode()
    if kind in (1, 2, 9):  # tkInteger, tkChar, tkWChar
        if image.read(pos, 1)[0] <= 5:
            return pos + 9, name.decode()
    elif kind == 3:  # tkEnumeration
        ord_type, low, high = struct.unpack('<Bii', image.read(pos, 9))
        if ord_type > 5 or not 0 <= low <= high < 4096 or image.relocations.get(pos + 9) != pointer:
            return
        cursor = pos + 13
        for _ in range(high - low + 1):
            value, cursor = image.short_string(cursor)
            if not IDENTIFIER.fullmatch(value):
                return
        unit, cursor = image.short_string(cursor)
        if not unit or IDENTIFIER.fullmatch(unit):
            return cursor, name.decode()
    elif kind == 4:  # tkFloat
        if image.read(pos, 1)[0] <= 5:
            return pos + 1, name.decode()
    elif kind == 5:  # tkString
        return pos + 1, name.decode()
    elif kind == 6:  # tkSet
        if image.read(pos, 1)[0] <= 5 and type_pointer(image, pos + 1, candidates):
            return pos + 5, name.decode()
    elif kind == 7:  # tkClass
        return class_type_info(image, pointer + 4, name, pos, classes, candidates)
    elif kind == 8 and methods:  # tkMethod
        method, count = image.read(pos, 2)
        if method > 7 or count > 48:
            return
        cursor = pos + 2
        for _ in range(count):
            if image.read(cursor, 1)[0] & ~0x3F:
                return
            param, cursor = image.short_string(cursor + 1)
            data_type, cursor = image.short_string(cursor)
            if not IDENTIFIER.fullmatch(param) or (data_type and not TYPE_NAME.fullmatch(data_type)):
                return
        if method in (1, 5, 7):
            result, cursor = image.short_string(cursor)
            if not TYPE_NAME.fullmatch(result):
                return
        return cursor, name.decode()
    elif kind in (13, 14):  # tkArray, tkRecord
        size, count = struct.unpack('<II', image.read(pos, 8))
        if not 0 < size <= 0x1000000 or not 0 < count <= 0x10000:
            return
        cursor = pos + 8
        if kind == 13 and type_pointer(image, cursor, candidates):
            return cursor + 4, name.decode()
        if kind == 14 and count <= 2048 and all(
                type_pointer(image, cursor + 8 * i, candidates)
                and image.dword(cursor + 8 * i + 4) < size for i in range(count)):
            return cursor + 8 * count, name.decode()
    elif kind == 15:  # tkInterface prefix through the declaring unit
        parent = image.dword(pos)
        if ((not parent or type_pointer(image, pos, candidates))
                and image.read(pos + 4, 1)[0] <= 7):
            unit, end = image.short_string(pos + 21)
            if IDENTIFIER.fullmatch(unit):
                return end, name.decode()
    elif kind == 16:  # tkInt64
        low, high = struct.unpack('<qq', image.read(pos, 16))
        if low <= high:
            return pos + 16, name.decode()
    elif kind == 17:  # tkDynArray
        size, element, variant, element2 = struct.unpack('<IIiI', image.read(pos, 16))
        if (0 < size <= 0x1000000 and -1 <= variant <= 0xFFFF
                and (not element or type_pointer(image, pos + 4, candidates))
                and (not element2 or type_pointer(image, pos + 12, candidates))):
            unit, end = image.short_string(pos + 16)
            if IDENTIFIER.fullmatch(unit):
                return end, unit.decode() + '.' + name.decode()


def type_info(image, metadata, *, methods=False):
    candidates = {}
    for pointer, target in image.relocations.items():
        if target != pointer + 4:
            continue
        row = image.row(pointer)
        if row is None or row[4] != 'CODE' or row[3]:
            continue
        try:
            kind = image.read(target, 1)[0]
            name, pos = image.short_string(target + 1)
        except ValueError:
            continue
        if 1 <= kind <= 17 and TYPE_NAME.fullmatch(name):
            candidates[pointer] = (kind, name, pos)
    classes = {cls['vmt']: cls for cls in metadata['classes']
               if image.relocations.get(cls['vmt'] - 76) == cls['vmt']}
    for pointer, (kind, name, pos) in sorted(candidates.items()):
        sources = image.references.get(pointer, []) + image.references.get(pointer + 4, [])
        if not any(source != pointer for source in sources):
            continue
        try:
            span = type_extent(image, pointer, kind, name, pos, classes, candidates, methods)
        except ValueError:
            continue
        if span:
            end, symbol = span
            if all(image.row(at) is not None and image.row(at)[4] == 'CODE'
                   for at in (pointer, end - 1)):
                yield (pointer, end, symbol + f' [tk={kind}]', 'delphi_rtti_record')
