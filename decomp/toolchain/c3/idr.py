"""Read-only IDR knowledge-base reader for compiler fingerprint evidence.

Format follows IDR KnowledgeBase.h/.cpp (local IDR-27_01_2019). Masked signatures
are compiler evidence and library candidates, never proof of rebuilt code.
"""
import re
import struct
from pathlib import Path


class Reader:
    def __init__(self, data, offset=0):
        self.data = data
        self.offset = offset

    def read(self, n):
        if n < 0 or self.offset + n > len(self.data):
            raise ValueError('Truncated IDR record')
        value = self.data[self.offset:self.offset+n]
        self.offset += n
        return value

    def u16(self):
        return struct.unpack('<H', self.read(2))[0]

    def u32(self):
        return struct.unpack('<I', self.read(4))[0]

    def string(self):
        n = self.u16()
        value = self.read(n)
        if self.read(1) != b'\0':
            raise ValueError('IDR string lacks terminator')
        return value.decode('cp1251')


class KnowledgeBase:
    def __init__(self, path):
        self.path = Path(path)
        self.data = self.path.read_bytes()
        r = Reader(self.data, struct.unpack_from('<I', self.data, len(self.data)-4)[0])
        self.sections = {}
        for name in ['modules', 'constants', 'types', 'variables', 'resources', 'procedures']:
            count, maximum = r.u32(), r.u32()
            if count > 1000000:
                raise ValueError('Invalid IDR section count')
            self.sections[name] = [struct.unpack('<IIii', r.read(16)) for _ in range(count)]
        self.modules = {}
        for off, size, _, _ in self.sections['modules']:
            q = Reader(self.data, off)
            module_id = q.u16()
            self.modules[module_id] = q.string()

    def procedures(self):
        for off, size, _, _ in self.sections['procedures']:
            r = Reader(self.data, off)
            module, name = r.u16(), r.string()
            embedded, kind, method, convention = r.read(4)
            r.u32()
            result = r.string()
            total, length, count = r.u32(), r.u32(), r.u32()
            dump = r.read(length)
            mask = r.read(length)
            fixups = []
            for _ in range(count):
                typ, pos = r.read(1).decode('ascii'), r.u32()
                fixups.append({'type': typ, 'offset': pos, 'name': r.string()})
            yield {'unit': self.modules.get(module, str(module)), 'name': name,
                   'qualified': self.modules.get(module, str(module)) + '.' + name,
                   'result': result, 'dump': dump, 'mask': mask, 'fixups': fixups,
                   'kind': chr(kind), 'convention': convention}


def masked_equal(actual, dump, mask):
    return len(actual) >= len(dump) and all(m == 255 or a == b
        for a, b, m in zip(actual, dump, mask))


def signature_hits(code, dump, mask):
    """Prefilter by longest exact span, then validate every unmasked byte."""
    spans = [(m.start(), m.end()) for m in re.finditer(b'[^\xff]+', mask)]
    if not spans:
        return []
    a, b = max(spans, key=lambda s: s[1]-s[0])
    if b-a < 4 or sum(m != 255 for m in mask) < 12:
        return []
    needle, hits, cursor = dump[a:b], [], 0
    while True:
        found = code.find(needle, cursor)
        if found < 0:
            return hits
        cursor = found + 1
        start = found-a
        if start >= 0 and start+len(dump) <= len(code) and masked_equal(code[start:], dump, mask):
            hits.append(start)
