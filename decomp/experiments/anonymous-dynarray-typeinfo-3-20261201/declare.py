"""Field model: the bytes of each anonymous dynamic-array TypeInfo record from its description (records.json).

records.json is the witness output (witness.describe): every value in it comes from a fresh compile of the
accepted layer that reads the record; verify.py re-derives it and requires equality. The model lays the
values out in the tkDynArray layout of TypInfo.pas (TTypeData: elSize, elType, varType, elType2,
DynUnitName) behind the self cell, kind and name, plus the identical code fill around the record.
"""
import json
import struct

ROLES = ('head', 'self', 'kind', 'name', 'elsize', 'eltype', 'vartype', 'eltype2', 'unit', 'tail')


def require(test, message):
    if not test:
        raise ValueError(message)


def key(r):
    return r['unit'] + ':' + r['name']


def short(value):
    raw = value.encode('ascii')
    require(0 < len(raw) < 64 and b'"' not in raw, 'bad short string')
    return bytes([len(raw)]) + raw, 'db %d, "%s"' % (len(raw), value)


def layout(r):
    """[(VA, role, data, asm)] of one record and its fill."""
    n, u = len(r['name']), len(r['unit'])
    cell = r['cell']
    out = []
    if r['head']:
        data = bytes.fromhex(r['head_bytes'])
        require(len(data) == r['head'], 'head fill length')
        out.append((cell - r['head'], 'head', data, 'db ' + ', '.join('%#04x' % b for b in data) + ' ; code fill'))
    out.append((cell, 'self', struct.pack('<I', cell + 4), 'dd %#x+4' % cell))
    out.append((cell + 4, 'kind', bytes([17]), 'db 17 ; tkDynArray'))
    data, asm = short(r['name'])
    out.append((cell + 5, 'name', data, asm))
    p = cell + 6 + n
    out.append((p, 'elsize', struct.pack('<I', r['elsize']), 'dd %d ; elSize' % r['elsize']))
    for k in ('eltype', 'eltype2'):  # nil, or the bound native self cell of the named element TypeInfo
        require((r[k] == 0) == (r[k + '_name'] is None), 'element TypeInfo binding')
    ref = lambda k: 'dd %#x ; %s: TypeInfo %s' % (r[k], k, r[k + '_name']) if r[k] else 'dd 0 ; %s: nil' % k
    out.append((p + 4, 'eltype', struct.pack('<I', r['eltype']), ref('eltype')))
    out.append((p + 8, 'vartype', struct.pack('<i', r['vartype']), 'dd %d ; varType' % r['vartype']))
    out.append((p + 12, 'eltype2', struct.pack('<I', r['eltype2']), ref('eltype2')))
    data, asm = short(r['unit'])
    out.append((p + 16, 'unit', data, asm + ' ; DynUnitName'))
    require(p + 17 + u - cell == r['size'], 'record size')
    if r['tail']:
        data = bytes.fromhex(r['tail_bytes'])
        require(len(data) == r['tail'], 'tail fill length')
        out.append((cell + r['size'], 'tail', data, 'db ' + ', '.join('%#04x' % b for b in data) + ' ; code fill'))
    return out


def fields(reader, exp, selection, delta):
    """Producer tuples (file offset, symbol, role, data, asm) for the selection [[offset, key, role], ...];
    delta = CODE VA - CODE raw offset. A field that crosses a chunk boundary is selected in parts: role
    `R` holds its first bytes and `R+k` its bytes from k on (each part ends where the next one starts)."""
    listed = json.loads(reader(exp + 'records.json'))
    records = {key(r): r for r in listed}
    require(len(records) == len(listed), 'duplicate record key')
    plan = {}
    for k, r in records.items():
        for va, role, data, asm in layout(r):
            plan[(k, role)] = (va - delta, data, asm)
    parts = {}
    for off, k, role in selection:
        base, _, start = role.partition('+')
        require(base in ROLES, 'unknown role ' + role)
        parts.setdefault((k, base), []).append((int(start or 0), off))
    out = []
    for (k, base), pieces in parts.items():
        at, data, asm = plan[(k, base)]
        pieces.sort()
        require(pieces[0][0] == 0 and len({s for s, _ in pieces}) == len(pieces), 'bad parts of ' + k + '.' + base)
        for i, (start, off) in enumerate(pieces):
            end = pieces[i + 1][0] if i + 1 < len(pieces) else len(data)
            require(start < end <= len(data) and off == at + start, 'misplaced part of ' + k + '.' + base)
            chunk = data[start:end]
            if (start, end) == (0, len(data)):
                text = asm
            else:
                text = 'db ' + ', '.join('%#04x' % b for b in chunk) + ' ; %s bytes %d..%d' % (base, start, end - 1)
            out.append((off, k + '.' + base + ('+%d' % start if start else ''), base, chunk, text))
    out.sort()
    return out
