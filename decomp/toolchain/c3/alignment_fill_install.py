"""Emit Delphi 7 linker alignment fill between source-owned neighbours.

Delphi 7 starts every procedure and every string literal object on a four-byte
boundary. The gap after the previous item is filled by a fixed rule that depends
only on the gap length and on what follows it:

* before a procedure: ``90``, ``8B C0`` (mov eax,eax) or ``8D 40 00`` (lea eax,[eax+0]);
* before a string literal object: zero bytes.

Chunk rows list such gaps in ``source_alignment_fill`` as ``{offset, size, fill}``.
The builder never reads these bytes from the template: it writes them from the rule
above, after checking that the gap lies between two items that the project itself
builds from source (installed Pascal/C bodies and source string fields), that it
ends on a four-byte boundary and that the fill kind matches the following item.
Every other layer is delegated unchanged to the existing chain underneath.
"""
from bisect import bisect_left
from functools import partial

import zlib104_source_install as prior
from operand_storage_install import specialize

KEY = 'source_alignment_fill'
CODE_PADDING = (b'', b'\x90', b'\x8b\xc0', b'\x8d\x40\x00')
STRING_KEYS = ('source_strings', 'source_typed_fields', 'source_operand_fields')
STRING_TYPES = ('AnsiString', 'PAnsiChar', 'ShortString')


def fill_bytes(row):
    size = row['size']
    if type(size) is not int or not 1 <= size <= 3:
        raise ValueError('Alignment fill must be one to three bytes')
    if row['fill'] == 'code':
        return CODE_PADDING[size]
    if row['fill'] == 'zero':
        return bytes(size)
    raise ValueError('Unknown alignment fill kind')


def owners(manifest):
    """Source-built items by absolute file offset: (start, end, kind)."""
    items = []
    for layer in (manifest.get('pascal'), *manifest.get('pascal_layers', ())):
        if layer:
            items.extend((row['file_offset'], row['file_offset'] + row['size'], 'code')
                         for row in layer['functions'])
    for chunk in manifest['chunks']:
        for key in STRING_KEYS:
            for field in chunk.get(key, ()):
                if field.get('type') in STRING_TYPES:
                    start = chunk['file_offset'] + field['offset']
                    items.append((start, start + field['size'], 'string'))
    return sorted(items)


def check(manifest):
    chunks = [chunk for chunk in manifest['chunks'] if chunk.get(KEY)]
    if not chunks:
        return 0
    items = owners(manifest)
    ends = {end for _, end, _ in items}
    begins = {start: kind for start, _, kind in items}
    starts = [start for start, _, _ in items]
    total = 0
    for chunk in chunks:
        if not chunk.get('source_strings'):
            raise ValueError('Alignment fill requires a chunk with a checked opaque emission route')
        previous = 0
        for row in chunk[KEY]:
            data = fill_bytes(row)
            offset = row['offset']
            if type(offset) is not int or offset < previous or offset + row['size'] > chunk['size']:
                raise ValueError('Unordered or out-of-chunk alignment fill')
            start, end = chunk['file_offset'] + offset, chunk['file_offset'] + offset + row['size']
            if (chunk['va'] + offset + row['size']) % 4:
                raise ValueError('Alignment fill does not end on a four-byte boundary')
            if start not in ends or end not in begins:
                raise ValueError('Alignment fill is not between two source-built items')
            if (begins[end] == 'code') != (row['fill'] == 'code'):
                raise ValueError('Alignment fill kind differs from the following item')
            index = bisect_left(starts, end)
            if index and items[index - 1][1] > start:
                raise ValueError('Alignment fill overlaps a source-built item')
            previous = offset + len(data)
            total += len(data)
    return total


def validate(manifest, previous):
    previous(manifest)
    check(manifest)


def emit(chunk, assembled, closed_ranges, previous):
    result = previous(chunk, assembled, closed_ranges)
    rows = chunk.get(KEY, ())
    if not rows:
        return result
    result = bytearray(result)
    for row in rows:
        lo = row['offset']
        data = fill_bytes(row)
        hi = lo + len(data)
        if not any(left <= lo and hi <= right for left, right in closed_ranges):
            raise ValueError('Alignment fill is outside the chunk opaque reads')
        result[lo:hi] = data
    return bytes(result)


def wrap_builder(builder):
    context = builder.func.__globals__
    patched = specialize(builder.func,
                         validate_string_ownership=partial(validate, previous=context['validate_string_ownership']),
                         emit_source_strings=partial(emit, previous=context['emit_source_strings']))
    return partial(patched, *builder.args, **builder.keywords)


def extend_builder(builder, compile_fn):
    return wrap_builder(prior.extend_builder(builder, compile_fn))


mixed_main = specialize(prior.mixed_main, extend_builder=extend_builder)
source_data_backend = specialize(prior.source_data_backend, extend_builder=extend_builder)
