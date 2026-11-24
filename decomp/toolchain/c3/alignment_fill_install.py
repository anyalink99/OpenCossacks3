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
from hashlib import sha256
import re
import struct

import zlib104_source_install as prior
from operand_storage_install import specialize

KEY = 'source_alignment_fill'
CODE_PADDING = (b'', b'\x90', b'\x8b\xc0', b'\x8d\x40\x00')
STRING_KEYS = ('source_strings', 'source_typed_fields', 'source_operand_fields')
STRING_TYPES = ('AnsiString', 'PAnsiChar', 'ShortString')
DECLARED = ('code', 'string', 'struct')


def fill_bytes(row):
    size = row['size']
    if type(size) is not int or not 1 <= size <= 3:
        raise ValueError('Alignment fill must be one to three bytes')
    if row['fill'] == 'code':
        return CODE_PADDING[size]
    if row['fill'] == 'zero':
        return bytes(size)
    raise ValueError('Unknown alignment fill kind')


ENUM_KEY = 'source_enum_typeinfo'
IDENT = re.compile(r'^[A-Za-z_][A-Za-z0-9_]*$')


def short_string(text):
    raw = text.encode('ascii')
    if not 0 < len(raw) < 256:
        raise ValueError('Invalid ShortString')
    return bytes([len(raw)]) + raw


def parse_enum(decl):
    """`TName = (a, b, c)` -> (name, [a, b, c])."""
    name, sep, body = decl.partition('=')
    body = body.strip()
    if not sep or not body.startswith('(') or not body.endswith(')'):
        raise ValueError('Invalid enumeration declaration')
    values = [v.strip() for v in body[1:-1].split(',')]
    name = name.strip()
    if not IDENT.match(name) or not values or not all(IDENT.match(v) for v in values):
        raise ValueError('Invalid enumeration identifier')
    return name, values


def enum_typeinfo(row):
    """Delphi 7 PPTypeInfo cell followed by the tkEnumeration record of a declared enumeration.

    cell: address of the record; record: kind 3, name, ordinal type, MinValue 0,
    MaxValue count-1, BaseType = address of the cell, value names, unit name."""
    name, values = parse_enum(row['decl'])
    if not IDENT.match(row['unit']) and not all(IDENT.match(p) for p in row['unit'].split('.')):
        raise ValueError('Invalid unit name')
    if len(values) > 256:
        raise ValueError('Only byte-sized enumerations are supported')
    va = row['va']
    data = (struct.pack('<I', va + 4) + b'\x03' + short_string(name) + b'\x01'
            + struct.pack('<iiI', 0, len(values) - 1, va)
            + b''.join(short_string(v) for v in values) + short_string(row['unit']))
    if len(data) != row['size']:
        raise ValueError('Enumeration type information has a different size')
    return data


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
            if 'next' in row:
                # Neighbours built by other source data producers (declaration strings, constants,
                # class structures) are not visible in the manifest; the row declares them and the
                # ownership verifier checks the declaration against the physical inventory.
                if row.get('prev') not in DECLARED or row['next'] not in DECLARED:
                    raise ValueError('Invalid declared alignment neighbours')
                if end in begins and (begins[end] == 'string') != (row['next'] == 'string'):
                    raise ValueError('Declared following item differs from the manifest')
                if (row['next'] == 'string') == (row['fill'] == 'code'):
                    raise ValueError('Alignment fill kind differs from the declared following item')
            else:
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


def check_enums(manifest):
    chunks = [chunk for chunk in manifest['chunks'] if chunk.get(ENUM_KEY)]
    if not chunks:
        return 0
    items = owners(manifest)
    starts = [start for start, _, _ in items]
    total = 0
    for chunk in chunks:
        if not chunk.get('source_strings'):
            raise ValueError('Type information requires a chunk with a checked opaque emission route')
        spans = [(f['offset'], f['offset'] + f['size']) for key in (*STRING_KEYS, KEY, LITERAL_KEY) for f in chunk.get(key, ())]
        for row in chunk[ENUM_KEY]:
            data = enum_typeinfo(row)
            lo, hi = row['offset'], row['offset'] + len(data)
            if row['va'] != chunk['va'] + lo or lo < 0 or hi > chunk['size']:
                raise ValueError('Type information outside its chunk')
            spans.append((lo, hi))
            start, end = chunk['file_offset'] + lo, chunk['file_offset'] + hi
            index = bisect_left(starts, end)
            if index and items[index - 1][1] > start:
                raise ValueError('Type information overlaps a source-built item')
            total += len(data)
        spans.sort()
        if any(a[1] > b[0] for a, b in zip(spans, spans[1:])):
            raise ValueError('Type information overlaps other source fields')
    return total


LITERAL_KEY = 'source_literal_constants'


def literal_bytes(row):
    """Read-only literal emitted by the compiler next to a Pascal body (Single/Double value or raw bytes)."""
    kind, value = row['type'], row['value']
    if kind == 'Single':
        data = struct.pack('<f', float(value))
    elif kind == 'Double':
        data = struct.pack('<d', float(value))
    elif kind == 'Bytes':
        data = bytes.fromhex(value)
    elif kind == 'AnsiString':
        raw = value.encode('latin-1')
        data = struct.pack('<iI', -1, len(raw)) + raw + b'\0'
    else:
        raise ValueError('Unsupported literal type')
    if len(data) != row['size']:
        raise ValueError('Literal has a different size')
    return data


def check_literals(manifest):
    """Each literal must be the compiled read-only literal of an installed Pascal body's link proof."""
    chunks = [chunk for chunk in manifest['chunks'] if chunk.get(LITERAL_KEY)]
    if not chunks:
        return 0
    functions = {}
    for layer in (manifest.get('pascal'), *manifest.get('pascal_layers', ())):
        if layer:
            for row in layer['functions']:
                functions[row['va']] = row
    items = owners(manifest)
    starts = [start for start, _, _ in items]
    total = 0
    for chunk in chunks:
        if not chunk.get('source_strings'):
            raise ValueError('Literals require a chunk with a checked opaque emission route')
        spans = [(f['offset'], f['offset'] + f['size']) for key in (*STRING_KEYS, KEY, ENUM_KEY) for f in chunk.get(key, ())]
        for row in chunk[LITERAL_KEY]:
            data = literal_bytes(row)
            body = functions.get(row['binding'][0])
            if body is None:
                raise ValueError('Literal bound to a body that is not installed')
            patches = [p for p in body.get('link_proof', {}).get('patches', ()) if p['offset'] == row['binding'][1]]
            if len(patches) != 1:
                raise ValueError('Literal binding without a link-proof patch')
            patch = patches[0]
            dependency = patch.get('dependency', {})
            literal = patch.get('literal_read') or str(patch.get('evidence', '')).startswith('immortal_ansi_string_')
            if not (literal and 'va' in dependency
                    and patch.get('native_target') - (patch.get('compiled_target') - dependency['va']) == row['va']
                    and dependency.get('size') == len(data) and dependency.get('sha256') == sha256(data).hexdigest()):
                raise ValueError('Literal differs from the compiled read-only literal')
            lo, hi = row['offset'], row['offset'] + len(data)
            if row['va'] != chunk['va'] + lo or hi > chunk['size']:
                raise ValueError('Literal outside its chunk')
            spans.append((lo, hi))
            start, end = chunk['file_offset'] + lo, chunk['file_offset'] + hi
            index = bisect_left(starts, end)
            if index and items[index - 1][1] > start:
                raise ValueError('Literal overlaps a source-built item')
            total += len(data)
        spans.sort()
        if any(a[1] > b[0] for a, b in zip(spans, spans[1:])):
            raise ValueError('Literal overlaps other source fields')
    return total


def validate(manifest, previous):
    previous(manifest)
    check(manifest)
    check_enums(manifest)
    check_literals(manifest)


def emit(chunk, assembled, closed_ranges, previous):
    result = previous(chunk, assembled, closed_ranges)
    rows = chunk.get(KEY, ())
    enums = chunk.get(ENUM_KEY, ())
    literals = chunk.get(LITERAL_KEY, ())
    if not rows and not enums and not literals:
        return result
    result = bytearray(result)
    for row in literals:
        data = literal_bytes(row)
        lo, hi = row['offset'], row['offset'] + len(data)
        if not any(left <= lo and hi <= right for left, right in closed_ranges):
            raise ValueError('Literal is outside the chunk opaque reads')
        result[lo:hi] = data
    for row in enums:
        data = enum_typeinfo(row)
        lo, hi = row['offset'], row['offset'] + len(data)
        if not any(left <= lo and hi <= right for left, right in closed_ranges):
            raise ValueError('Type information is outside the chunk opaque reads')
        result[lo:hi] = data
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
