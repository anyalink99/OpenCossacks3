"""Emit source-owned Delphi character sets and strings over opaque chunk reads."""
from bisect import bisect_left


KEY = 'source_typed_fields'
SET_WIDTH = 32


def field_ranges(rows):
    spans = []
    for row in rows:
        start, size = row['offset'], row['size']
        if type(start) is not int or type(size) is not int or start < 0 or size <= 0:
            raise ValueError('Invalid source-owned field extent')
        spans.append((start, start + size))
    return spans


def all_fields(chunk):
    return sorted([*chunk.get('source_strings', ()), *chunk.get(KEY, ())], key=lambda row: row['offset'])


def char_set_bytes(ranges):
    """Delphi represents ordinal 0 at the least significant bit of byte 0."""
    result = bytearray(SET_WIDTH)
    previous = 0
    for low, high in ranges:
        if type(low) is not int or type(high) is not int or not previous <= low < high <= SET_WIDTH * 8:
            raise ValueError('Invalid ordered Delphi character ranges')
        for value in range(low, high):
            result[value // 8] |= 1 << (value % 8)
        previous = high
    return bytes(result)


def validate(manifest, validate_strings):
    """Retain historical string ownership and check new typed fields against code."""
    validate_strings(manifest)
    chunk_rows = [chunk for chunk in manifest['chunks'] if chunk.get(KEY)]
    if not chunk_rows:
        return
    layers = [manifest.get('pascal'), *manifest.get('pascal_layers', ())]
    bodies = sorted((row['file_offset'], row['file_offset'] + row['size'])
                    for layer in layers if layer for row in layer['functions'])
    starts = [lo for lo, _ in bodies]
    for chunk in chunk_rows:
        if not chunk.get('source_strings'):
            raise ValueError('Typed fields require a chunk with a checked opaque emission route')
        spans = field_ranges(all_fields(chunk))
        if spans[-1][1] > chunk['size'] or any(a[1] > b[0] for a, b in zip(spans, spans[1:])):
            raise ValueError('Overlapping or unowned typed data in the assembly chunk')
        for lo, hi in field_ranges(chunk[KEY]):
            start, end = chunk['file_offset'] + lo, chunk['file_offset'] + hi
            index = bisect_left(starts, end)
            if index and bodies[index - 1][1] > start:
                raise ValueError('Typed data overlaps an installed Pascal body')


def emit(chunk, assembled, closed_ranges, emit_strings):
    """Use the historical string writer and synthesize byte sets from ranges."""
    typed = chunk.get(KEY, ())
    if not typed:
        return emit_strings(chunk, assembled, closed_ranges)
    spans = field_ranges(all_fields(chunk))
    if any(a[1] > b[0] for a, b in zip(spans, spans[1:])):
        raise ValueError('Overlapping typed source data')
    strings = chunk.get('source_strings', []) + [row for row in typed if row['type'] == 'AnsiString']
    config = dict(chunk, source_strings=sorted(strings, key=lambda row: row['offset']))
    result = bytearray(emit_strings(config, assembled, closed_ranges))
    for row in typed:
        if row['type'] == 'AnsiString':
            continue
        lo, size = row['offset'], row['size']
        hi = lo + size
        if (row['type'] != 'ByteCharSet' or size != SET_WIDTH or hi > len(result)
                or not any(left <= lo and hi <= right for left, right in closed_ranges)):
            raise ValueError('Typed byte set has incorrect extent or opaque ownership')
        result[lo:hi] = char_set_bytes(row['ranges'])
    return bytes(result)
