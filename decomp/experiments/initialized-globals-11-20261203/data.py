"""Initial values of DATA objects from a fresh compile of the installed Pascal layer that reads them.

An installed body's pinned link_proof patch binds a compiled DATA address (its compiled target) to a native
one (its native target). When the compiled target is the start of a public DATA symbol of the layer's
detailed MAP, the object is that symbol; its extent runs to the next public DATA symbol or module boundary of
the MAP. Its value is the compiled initial value of the Pascal declaration:
  * a relocated dword of the compiled object is a pointer. It becomes the native address bound to the same
    compiled address by a pinned patch of that layer, or, when it points into the object itself, the native
    object plus the same distance. Any other pointer is refused;
  * every other byte is the compiled byte.
Fields are the maximal runs of plain bytes between pointer cells, and the pointer cells.
"""
import re
import struct

DATA_SECTIONS = ('DATA', '.data')
PUBLIC = re.compile(r'^ 0002:([0-9A-F]{8})\s+(\S+)\s*$', re.M)
SEGMENT = re.compile(r'^ 0002:([0-9A-F]{8}) ([0-9A-F]{8}) C=DATA\s+S=\.data\s+G=\S+\s+M=(\S+)', re.M)


def require(test, message):
    if not test:
        raise ValueError(message)


def data_section(img):
    sections = [s for s in img.sections if s[3] in DATA_SECTIONS]
    require(len(sections) == 1, 'One initialized DATA section')
    return sections[0]


def symbols(map_text):
    """({segment offset: (name, extent)}) of the public symbols of the initialized .data segment."""
    head = re.search(r'^ 0002:00000000 ([0-9A-F]{8})H \.data\s+DATA', map_text, re.M)
    require(head, 'MAP without .data segment')
    size = int(head.group(1), 16)
    starts = {}
    by_value = map_text.split('Publics by Value', 1)
    require(len(by_value) == 2, 'MAP without publics by value')
    for m in PUBLIC.finditer(by_value[1].split('Line numbers', 1)[0]):
        off = int(m.group(1), 16)
        if off < size:
            starts.setdefault(off, set()).add(m.group(2))
    cuts = set(starts) | {size}
    for m in SEGMENT.finditer(map_text):
        a, n = int(m.group(1), 16), int(m.group(2), 16)
        cuts |= {a, a + n}
    cuts = sorted(cuts)
    out = {}
    for off, names in starts.items():
        if len(names) != 1:
            continue
        end = next(c for c in cuts if c > off)
        out[off] = (next(iter(names)), end - off)
    return out


def relocations(img):
    """Set of VAs of the compiled image carrying a HIGHLOW base relocation."""
    data = img.data
    pe = struct.unpack_from('<I', data, 0x3c)[0]
    rva, size = struct.unpack_from('<II', data, pe + 24 + 96 + 5 * 8)
    out = set()
    if not rva:
        return out
    at = img.off(img.base + rva)
    end = at + size
    while at < end:
        page, block = struct.unpack_from('<II', data, at)
        if block < 8:
            break
        for i in range(8, block, 2):
            entry = struct.unpack_from('<H', data, at + i)[0]
            if entry >> 12 == 3:
                out.add(img.base + page + (entry & 0xfff))
        at += block
    return out


def model(compiled, ct, extent, name, relocs, resolve_address, self_key):
    """[(relative offset, width, model)] of the compiled object at `ct`; refused [(offset, reason)]."""
    raw = compiled.bytes(ct, extent)
    rows, refused = [], []
    run = None
    k = 0
    while k < extent:
        if ct + k in relocs and k + 4 <= extent:
            if run:
                rows.append(run)
                run = None
            value = struct.unpack_from('<I', raw, k)[0]
            if ct <= value < ct + extent:
                rows.append((k, 4, ['rel', self_key, value - ct]))
            else:
                key = resolve_address(value)
                if key is None:
                    refused.append((k, 'unbound pointer'))
                else:
                    rows.append((k, 4, ['addr', key]))
            k += 4
            continue
        require(not any(ct + k - j in relocs for j in (1, 2, 3)), 'Relocation straddles a field of ' + name)
        if run is None:
            run = (k, 0, ['bytes', ''])
        run = (run[0], run[1] + 1, ['bytes', run[2][1] + '%02x' % raw[k]])
        k += 1
    if run:
        rows.append(run)
    return rows, refused


def encode(m, place, width):
    tag = m[0]
    if tag == 'bytes':
        data = bytes.fromhex(m[1])
        require(len(data) == width, 'Byte run width')
        return data, 'db ' + ', '.join('0x%02x' % b for b in data)
    if tag == 'addr':
        value = place[m[1]]
        return struct.pack('<I', value), 'dd 0x%08x' % value
    if tag == 'rel':
        value = place[m[1]] + m[2]
        return struct.pack('<I', value), 'dd 0x%08x%+d' % (place[m[1]], m[2])
    raise ValueError(tag)
