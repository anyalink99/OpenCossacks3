"""Emit string operands whose storage was proved by fresh Delphi relocation replay."""
from bisect import bisect_left
import struct


KEY = 'source_operand_fields'


def payload(field):
    raw = field['text'].encode('ascii')
    if field['type'] == 'PAnsiChar':
        if not raw or b'\0' in raw:
            raise ValueError('Invalid PAnsiChar literal')
        return raw + b'\0'
    if field['type'] == 'AnsiString':
        return struct.pack('<iI', -1, len(raw)) + raw + b'\0'
    raise ValueError('Unsupported Pascal string operand type')


def span(field):
    start, size = field['offset'], field['size']
    if type(start) is not int or type(size) is not int or start < 0 or size <= 0:
        raise ValueError('Invalid Pascal string operand interval')
    return start, start + size


def check(chunk):
    if not chunk.get('source_strings'):
        raise ValueError('Operand fields require an existing checked opaque assembly route')
    combined = sorted([*chunk['source_strings'], *chunk.get('source_typed_fields', ()), *chunk[KEY]],
                      key=lambda field: field['offset'])
    spans = [span(field) for field in combined]
    if spans[-1][1] > chunk['size'] or any(a[1] > b[0] for a, b in zip(spans, spans[1:])):
        raise ValueError('Overlapping or unowned Pascal string operands')
    for field in chunk[KEY]:
        if len(payload(field)) != field['size']:
            raise ValueError('Resized Pascal string operand')


def validate(manifest, previous):
    previous(manifest)
    chunks = [chunk for chunk in manifest['chunks'] if chunk.get(KEY)]
    if not chunks:
        return
    layers = (manifest.get('pascal'), *manifest.get('pascal_layers', []))
    bodies = sorted((row['file_offset'], row['file_offset'] + row['size'])
                    for layer in layers if layer for row in layer['functions'])
    starts = [lo for lo, _ in bodies]
    for chunk in chunks:
        check(chunk)
        base = chunk['file_offset']
        for field in chunk[KEY]:
            lo, hi = span(field)
            index = bisect_left(starts, base + hi)
            if index and bodies[index - 1][1] > base + lo:
                raise ValueError('Pascal operand storage overlaps an installed code body')


def emit(chunk, assembled, closed_ranges, previous):
    assembled = previous(chunk, assembled, closed_ranges)
    if not chunk.get(KEY):
        return assembled
    check(chunk)
    result = bytearray(assembled)
    for field in chunk[KEY]:
        lo, hi = span(field)
        if hi > len(result) or not any(a <= lo and hi <= b for a, b in closed_ranges):
            raise ValueError('Pascal operand storage is outside the opaque copy')
        result[lo:hi] = payload(field)
    return bytes(result)
