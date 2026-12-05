"""Split a source-generated field into per-chunk pieces when it crosses an assembly chunk boundary (version 1).

The mixed build assembles the image in fixed-address NASM chunk rows (historically 64 KiB). Overlay producers of
the `compose` family (reachable-operand-relocations, editor-published-schema, owned-field-relocations, ...) emit a
field only when it lies inside one `opaque` read of one chunk; a field that straddles two rows was left native.

This helper keeps the field whole everywhere except in storage: the caller computes the field's payload from its
source declaration (never from the image), and `pieces` cuts that payload at the chunk-row boundaries into entries
`(file_offset, label, role, data, asm)` accepted by `compose`. Each piece's assembly is a `db` list of exactly its
slice of the generated payload, labelled with the whole field and the slice. `join` re-checks that the pieces of a
field are contiguous, ordered, inside adjacent rows and concatenate to the payload. Nothing here reads the image;
callers still compare every assembled chunk with the native bytes.
"""
from bisect import bisect_right

VERSION = 1


def require(test, message):
    if not test:
        raise ValueError(message)


def rows_in_file_order(chunks):
    rows = sorted(chunks, key=lambda r: r['file_offset'])
    for a, b in zip(rows, rows[1:]):
        require(a['file_offset'] + a['size'] <= b['file_offset'], 'Overlapping assembly chunk rows')
    return rows


def pieces(file_offset, payload, symbol, role, chunks, whole_asm=None):
    """Cut `payload` placed at `file_offset` into one entry per chunk row it touches (file order)."""
    require(type(file_offset) is int and file_offset >= 0, 'Invalid field offset')
    require(isinstance(payload, (bytes, bytearray)) and len(payload) > 0, 'Empty field payload')
    require(';' not in symbol and '\n' not in symbol, 'Field label must be one assembly comment')
    rows = rows_in_file_order(chunks)
    starts = [r['file_offset'] for r in rows]
    end = file_offset + len(payload)
    out = []
    cursor = file_offset
    previous = None
    while cursor < end:
        i = bisect_right(starts, cursor) - 1
        require(i >= 0 and cursor < rows[i]['file_offset'] + rows[i]['size'], 'Field byte outside every chunk row')
        row = rows[i]
        if previous is not None:
            require(previous['file_offset'] + previous['size'] == row['file_offset'] == cursor,
                    'Field pieces are not in adjacent chunk rows')
        stop = min(end, row['file_offset'] + row['size'])
        lo, hi = cursor - file_offset, stop - file_offset
        part = bytes(payload[lo:hi])
        label = f'{symbol} bytes {lo}..{hi} of {len(payload)}' if (lo, hi) != (0, len(payload)) else symbol
        if whole_asm:
            label += f' (whole field: {whole_asm})'
        require(';' not in label, 'Field label must be one assembly comment')
        asm = 'db ' + ', '.join(f'{b:#04x}' for b in part)
        out.append((cursor, label, role, part, asm))
        previous = row
        cursor = stop
    return out


def join(entries, file_offset, payload):
    """Check that `entries` (from `pieces`) restore `payload` at `file_offset` exactly."""
    cursor = file_offset
    data = b''
    for off, _, _, part, asm in entries:
        require(off == cursor, 'Field pieces are not contiguous')
        require(asm == 'db ' + ', '.join(f'{b:#04x}' for b in part), 'Field piece assembly differs from its bytes')
        data += part
        cursor += len(part)
    require(data == bytes(payload), 'Field pieces do not restore the generated payload')
    return len(entries)
