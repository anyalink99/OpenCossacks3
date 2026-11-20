"""Check Delphi 7 RTTI records against the pinned metadata and PE image."""
from bisect import bisect_right
import struct


def property_accessor(value):
    tag = value >> 24
    if tag == 0xFF:
        return {'kind': 'Field', 'value': value & 0xFFFFFF}
    if tag == 0xFE:
        return {'kind': 'Virtual', 'value': value & 0xFFFF}
    return {'kind': 'Static', 'value': value}


def rtti_records(blob, pe, metadata, highlow, gaps):
    """Return only file intervals within gaps, preserving the full-record evidence."""
    base = pe.OPTIONAL_HEADER.ImageBase
    code = next(s for s in pe.sections if s.Name.rstrip(b'\0') == b'CODE')
    code_va = base + code.VirtualAddress
    code_start = code.PointerToRawData
    code_end = code_start + code.SizeOfRawData
    gap_starts = [g['file_start'] for g in gaps]
    records = {}

    def offset(va):
        return va - code_va + code_start

    def short_string(at):
        length = blob[at]
        end = at + length + 1
        return blob[at + 1:end], end

    def record(lo, hi, label, origin):
        if hi <= lo:
            return
        index = max(0, bisect_right(gap_starts, lo) - 1)
        for i in range(index, len(gaps)):
            gap = gaps[i]
            if gap['file_start'] >= hi:
                break
            a, b = max(lo, gap['file_start']), min(hi, gap['file_end'])
            if a < b:
                records.setdefault((a, b), dict(file_range=[a, b], kind='delphi_rtti_record',
                                                symbol=label, structure_range=[lo, hi], vmt=origin))

    for cls in metadata['classes']:
        vmt = cls['vmt']
        rtti = cls.get('rtti') or 0
        label = cls['name']
        if highlow.get(vmt - 76) != vmt:
            continue

        # Delphi 7 TTypeInfo.Kind/Name followed by the tkClass case of TTypeData.
        # The class backpointer and the VMT TypeInfo pointer independently agree.
        if rtti and highlow.get(vmt - 60) == rtti:
            lo = offset(rtti)
            if code_start <= lo < code_end - 12 and blob[lo] == 7:
                class_name, pos = short_string(lo + 1)
                if (class_name == label.encode('ascii') and pos + 11 < code_end
                        and highlow.get(rtti + pos - lo) == vmt):
                    unit, count_at = short_string(pos + 10)
                    expected_unit = cls.get('unit')
                    if count_at + 2 <= code_end and (not expected_unit or
                            unit == expected_unit.encode('ascii')):
                        count = struct.unpack_from('<H', blob, count_at)[0]
                        cursor = count_at + 2
                        props = cls['properties']
                        if count == len(props):
                            pieces = []
                            for prop in props:
                                if (cursor != offset(prop['address']) or cursor + 27 > code_end):
                                    break
                                name, end = short_string(cursor + 26)
                                values = struct.unpack_from('<IIIIii', blob, cursor)
                                if (end > code_end or name != prop['name'].encode('ascii')
                                        or values[0] != prop['type_ref']
                                        or [property_accessor(v) for v in values[1:4]] !=
                                        [prop[key] for key in ('get', 'set', 'stored')]
                                        or values[4:] != (prop['index'], prop['default'])):
                                    break
                                pieces.append((cursor, end, label + '.' + prop['name']))
                                cursor = end
                            else:
                                record(lo, count_at + 2, label + ' TypeInfo', vmt)
                                for start, end, symbol in pieces:
                                    record(start, end, symbol, vmt)

        # Delphi 7 VMT dynamic method table (System.GetDynaMethod):
        # Word count, packed SmallInt indexes, then the relocated code pointers.
        methods = cls['dynamic_methods']
        table = highlow.get(vmt - 48)
        if not methods or table is None:
            continue
        lo = offset(table)
        count = len(methods)
        end = lo + 2 + 6 * count
        if (code_start <= lo < end <= code_end and struct.unpack_from('<H', blob, lo)[0] == count
                and all(struct.unpack_from('<h', blob, lo + 2 + 2 * i)[0] == m['index']
                        and highlow.get(table + 2 + 2 * count + 4 * i) == m['address']
                        for i, m in enumerate(methods))):
            record(lo, end, label + ' dynamic method table', vmt)

    result = [records[key] for key in sorted(records)]
    if any(a['file_range'][1] > b['file_range'][0] for a, b in zip(result, result[1:])):
        raise ValueError('Overlapping RTTI data records')
    return result
