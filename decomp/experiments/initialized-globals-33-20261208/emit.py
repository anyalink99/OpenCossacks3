"""Fixed-address NASM chunks generated from the compiled objects (never from the native image).

Each run of adjacent objects becomes one chunk `initialized_globals_33_34/globals_<va>.asm`. Every scalar of the
declared type is written with the directive of its width from the compiled value; pointer cells carry the
native VA bound to the named symbol; the 1-3 byte tail is the compiler's alignment fill.
"""
import hashlib
import struct

PREFIX = 'initialized_globals_33_34/globals_'
WIDTH = {'Byte': (1, 'B', 'db'), 'ShortInt': (1, 'b', 'db'), 'Boolean': (1, 'B', 'db'), 'Word': (2, 'H', 'dw'),
         'SmallInt': (2, 'h', 'dw'), 'Integer': (4, 'i', 'dd'), 'LongInt': (4, 'i', 'dd'), 'Cardinal': (4, 'I', 'dd'),
         'LongWord': (4, 'I', 'dd'), 'DWORD': (4, 'I', 'dd'), 'Single': (4, 'f', 'dd'), 'Double': (8, 'd', 'dq'),
         'Int64': (8, 'q', 'dq'), 'Extended': (10, None, None), 'Pointer': (4, 'I', 'dd'),
         'CodePointer': (4, 'I', 'dd'), 'AnsiString': (4, 'I', 'dd')}


def sha(data):
    return hashlib.sha256(data).hexdigest()


def object_lines(row, data, source):
    lines = [f'; {row["name"]}: {row["type"]} = {row["value"][:80]}  ({source})']
    cells = {c['at'] - row['va']: c for c in row['cells']}
    off = 0
    for scalar in row['layout']:
        n, fmt, op = WIDTH[scalar]
        raw = data[off:off + n]
        if scalar == 'Extended':
            lines.append(f'    dq 0x{int.from_bytes(raw[:8], "little"):016x}')
            lines.append(f'    dw 0x{int.from_bytes(raw[8:], "little"):04x}')
        elif off in cells:
            lines.append(f'    dd 0x{int.from_bytes(raw, "little"):08x} ; {cells[off]["ref"]}')
        elif scalar in ('Single', 'Double'):
            v, = struct.unpack('<' + fmt, raw)
            lines.append(f'    {op} 0x{int.from_bytes(raw, "little"):0{2 * n}x} ; {v!r}')
        else:
            v, = struct.unpack('<' + fmt, raw)
            lines.append(f'    {op} {v}')
        off += n
    if off < len(data):
        lines.append('    db ' + ', '.join(f'0x{b:02x}' for b in data[off:]) + ' ; dcc32 alignment fill')
    return lines


def chunks(rows, compiled, section, source='InitializedGlobals33.pas'):
    """rows: selection rows; compiled: name -> candidate bytes; section: dict(va, raw)."""
    groups = []
    for r in sorted(rows, key=lambda r: r['va']):
        if not groups or groups[-1][-1]['va'] + groups[-1][-1]['size'] != r['va']:
            groups.append([])
        groups[-1].append(r)
    out = []
    for g in groups:
        va = g[0]['va']
        body = ['bits 32']
        data = b''
        for r in g:
            d = compiled[r['name']]
            assert len(d) == r['size']
            body += object_lines(r, d, source)
            data += d
        asm = ('\n'.join(body) + '\n').encode('ascii')
        row = dict(source=f'{PREFIX}{va:08x}.asm', va=va, file_offset=section['raw'] + va - section['va'],
                   size=len(data), source_sha256=sha(asm), baseline_sha256=sha(data), instructions=0,
                   reassembled_instructions=0, reassembled_bytes=0, opaque_instruction_bytes=0, fallbacks=[])
        out.append((row, asm, data))
    return out
