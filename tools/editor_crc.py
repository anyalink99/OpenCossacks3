"""Recovers the signatures that the Linux compiler replaced by a hash.

FPC writes `crcXXXXXXXX` for a long parameter list: the CRC32 of the type names without separators, followed by
`$$RESULT` for a function. Candidates are combinations of types that the same unit uses elsewhere, ranked by how common
the types are. Result: .local/ed2/names/crc.json, {linux address: [[log probability, [types], result], ...]}, best first,
together with the expected number of accidental hits that are at least as likely.
"""
import collections
import json
import math
import re
import sys
import zlib
from pathlib import Path

L = Path(__file__).resolve().parents[1] / '.local/ed2'
BASIC = ['LONGINT', 'ANSISTRING', 'SINGLE', 'BOOLEAN', 'TOBJECT', 'LONGWORD', 'POINTER', 'BYTE', 'WORD', 'DOUBLE',
         'TSTREAM', 'TVECTOR3F', 'TVECTOR4F', 'formal']

MOUSE = ['TOBJECT', 'TMOUSEBUTTON', 'TSHIFTSTATE', 'LONGINT', 'LONGINT']
EVENTS = [MOUSE, MOUSE[:1] + MOUSE[2:], MOUSE[:1] + ['LONGINT'] + MOUSE[1:],
          ['TOBJECT', 'TSHIFTSTATE', 'LONGINT', 'TPOINT', 'BOOLEAN'], ['TOBJECT', 'TSHIFTSTATE', 'TPOINT', 'BOOLEAN'],
          ['TOBJECT', 'TOBJECT', 'LONGINT', 'LONGINT', 'TDRAGSTATE', 'BOOLEAN'],
          ['TOBJECT', 'TOBJECT', 'LONGINT', 'LONGINT'], ['TWINCONTROL', 'LONGINT', 'TRECT', 'TOWNERDRAWSTATE'],
          ['TOBJECT', 'LONGINT', 'LONGINT', 'TRECT', 'TGRIDDRAWSTATE'], ['TOBJECT', 'LONGINT', 'LONGINT', 'ANSISTRING'],
          ['TOBJECT', 'LONGINT', 'LONGINT', 'BOOLEAN'], ['TOBJECT', 'LONGINT', 'BOOLEAN', 'TCOLOR', 'TCOLOR'],
          ['TOBJECT', 'LONGINT', 'BOOLEAN', 'TGRAPHICSCOLOR', 'TGRAPHICSCOLOR'],
          ['TOBJECT', 'TTREENODE', 'TTREENODE', 'BOOLEAN'], ['TOBJECT', 'TTREENODE', 'BOOLEAN'],
          ['TOBJECT', 'BOOLEAN', 'SMALLINT', 'TUPDOWNDIRECTION']]


def matrix_tables(n):
    """Tables of the inverse of `append n zero bytes` on a CRC register."""
    poly = 0xEDB88320
    fwd = [0] * 256
    for i in range(256):
        c = i
        for _ in range(8):
            c = c >> 1 ^ (poly if c & 1 else 0)
        fwd[i] = c
    top = {c >> 24: i for i, c in enumerate(fwd)}

    def back(c):
        for _ in range(n):
            i = top[c >> 24]
            c = (c ^ fwd[i]) << 8 & 0xffffffff | i
        return c
    # the inverse is linear
    return [[back(b << 8 * k) for b in range(256)] for k in range(4)]


class Solver:
    def __init__(self, symbols):
        self.tables, self.freq, self.unit, self.res = {}, collections.Counter(), {}, collections.Counter()
        for s in symbols:
            if not s['unit'].startswith(('X', 'OSW', 'DS', 'FRM', 'WINMAIN')):
                continue
            c = self.unit.setdefault(s['unit'], collections.Counter())
            for t in s.get('params') or []:
                if not t.startswith('crc'):
                    self.freq[t] += 1
                    c[t] += 1
            if s.get('result'):
                self.res[s['result']] += 1
                c['=' + s['result']] += 1

    def back(self, c, n):
        if n not in self.tables:
            self.tables[n] = matrix_tables(n)
        a, b, d, e = self.tables[n]
        return a[c & 255] ^ b[c >> 8 & 255] ^ d[c >> 16 & 255] ^ e[c >> 24]

    def setup(self, unit, cls):
        c = self.unit.get(unit, collections.Counter())
        total, own = sum(self.freq.values()), sum(n for t, n in c.items() if t[0] != '=') + 1
        types = {t for t in c if t[0] != '='} | set(BASIC) | {t for t, _ in self.freq.most_common(25)}
        types |= {t[1:] for t in c if t[0] == '='} | ({cls} if cls else set())
        p = {t: math.log(0.6 * c[t] / own + 0.4 * self.freq[t] / total + 2e-4) for t in types}
        big = sorted(p, key=p.get, reverse=True)[:44]
        rs = {t[1:]: n for t, n in c.items() if t[0] == '='}
        rt, ro = sum(self.res.values()), sum(rs.values()) + 1
        r = {t: math.log(0.5 * (0.6 * rs.get(t, 0) / ro + 0.4 * self.res[t] / rt + 2e-4))
             for t in set(rs) | {t for t, _ in self.res.most_common(12)} | ({cls} if cls else set())}
        results = [(math.log(0.5), None)] + sorted(((v, t) for t, v in r.items()), reverse=True)[:24]
        self.layers = []
        for alphabet, a, b in ((big, 3, 2), (big[:8], 4, 4)):
            def words(n):
                out = level = [(0.0, ())]
                for _ in range(n):
                    level = [(s + p[t] + (0.7 if w and w[-1] == t else 0), w + (t,)) for s, w in level for t in alphabet]
                    out = out + level
                return out
            fwd = collections.defaultdict(list)
            for s, w in words(a):
                fwd[zlib.crc32(''.join(w).encode())].append((s, w))
            tail = []
            for s, w in words(b):
                for rs_, res in results:
                    x = ''.join(w) + ('$$' + res if res else '')
                    tail.append((s + rs_, w, res, len(x), zlib.crc32(x.encode())))
            self.layers.append((a, fwd, tail))

    def solve(self, target):
        hits = {(tuple(e), None): -1.0 for e in EVENTS if crc(e, None) == target}
        for a, fwd, tail in self.layers:
            for s, w, res, n, c in tail:
                # crc(prefix + suffix) = shift(crc(prefix)) xor crc(suffix)
                for s1, w1 in fwd.get(self.back(target ^ c, n) if n else target, ()):
                    if w and len(w1) < a:
                        continue  # the same word split elsewhere
                    if w1 + w:
                        hits[w1 + w, res] = max(hits.get((w1 + w, res), -99), s + s1)
        return sorted(((round(s, 2), list(w), r) for (w, r), s in hits.items()), key=lambda x: -x[0])[:8]


def crc(types, res):
    return zlib.crc32((''.join(types) + ('$$' + res if res else '')).encode())


def main():
    symbols = [s for s in json.loads((L / 'linux_symbols.json').read_text(encoding='utf-8'))['symbols'] if s.get('unit') and s.get('name')]
    solver, todo = Solver(symbols), collections.defaultdict(list)
    for s in symbols:
        if s.get('params') and len(s['params']) == 1 and re.match(r'crc[0-9A-F]{8}$', s['params'][0]) and \
                s['unit'].startswith(('X', 'OSW', 'DS', 'FRM', 'WINMAIN')):
            todo[s['unit'], s.get('cls')].append(s)
    out, unit = {}, None
    for (u, cls), rows in sorted(todo.items(), key=lambda x: (x[0][0], x[0][1] or '')):
        solver.setup(u, cls)
        for s in rows:
            out[s['addr']] = dict(name='.'.join(x for x in (u, cls, s['name']) if x), crc=s['params'][0][3:],
                                  hits=solver.solve(int(s['params'][0][3:], 16)))
        print(u, cls, len(rows), sum(bool(out[s['addr']]['hits']) for s in rows), file=sys.stderr, flush=True)
    (L / 'names/crc.json').write_text(json.dumps(out, indent=0), encoding='utf-8')
    print(len(out), 'hashed signatures,', sum(bool(x['hits']) for x in out.values()), 'with candidates')


if __name__ == '__main__':
    main()
