"""Lay out editor.exe CODE by unit: which unit owns each proved span and each unowned gap.

Inputs (local): game IDR map (.local/ed2/cossacks_idr.map, from `git show 8b23bb9f9^:derived/cossacks_idr.map`),
.local/ed2/transfer_proofs.json, .local/ed2/data_transfer.json, PACKAGEINFO of both images.
A gap whose two neighbours belong to the same unit belongs to that unit; a gap between units A and B
holds the PACKAGEINFO units listed between A and B that are absent from the game (editor-only units).

Output: .local/ed2/unit_layout.json {units: [{unit, editor_only, start, end, owned, gaps}], gaps: [...]}
"""
import bisect
import collections
import json
import re
import struct
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
EDITOR = str(__import__('pathlib').Path(__file__).resolve().parents[1] / '.local/ed2/editor.exe')
GAME = ROOT / 'decomp/game-g/cossacks.exe'


def pkg_units(fn):
    b = open(fn, 'rb').read()
    p = struct.unpack_from('<I', b, 0x3c)[0]
    nsec = struct.unpack_from('<H', b, p + 6)[0]
    o = struct.unpack_from('<H', b, p + 20)[0]
    secs = [struct.unpack_from('<8sIIII', b, p + 24 + o + i * 40) for i in range(nsec)]
    rva = struct.unpack_from('<I', b, p + 24 + 96 + 16)[0]
    off = lambda r: next(r - va + ro for n, vs, va, rs, ro in secs if va <= r < va + max(vs, rs))  # noqa: E731
    base = off(rva)

    def entries(d):
        nn, ni = struct.unpack_from('<HH', b, base + d + 12)
        for k in range(nn + ni):
            e, t = struct.unpack_from('<II', b, base + d + 16 + 8 * k)
            if e & 0x80000000:
                q = base + (e & 0x7fffffff)
                n = struct.unpack_from('<H', b, q)[0]
                name = b[q + 2:q + 2 + 2 * n].decode('utf-16le')
            else:
                name = e
            yield name, t
    d = next(t for n, t in entries(0) if n == 10) & 0x7fffffff
    d = next(t for n, t in entries(d) if n == 'PACKAGEINFO') & 0x7fffffff
    t = next(t for n, t in entries(d))
    r, sz = struct.unpack_from('<II', b, base + t)
    pk = b[off(r):off(r) + sz]
    nreq = struct.unpack_from('<I', pk, 4)[0]
    q = 8
    for _ in range(nreq):
        q = pk.index(b'\0', q + 1) + 1
    nc = struct.unpack_from('<I', pk, q)[0]
    q += 4
    us = []
    for _ in range(nc):
        q += 2
        e = pk.index(b'\0', q)
        us.append(pk[q:e].decode('latin1'))
        q = e + 1
    return us


def main():
    eu, gu = pkg_units(EDITOR), pkg_units(GAME)
    gset = {u.lower() for u in gu}
    idr = []
    for line in (ROOT / '.local/ed2/cossacks_idr.map').read_text(encoding='latin1').splitlines():
        m = re.match(r'\s*0001:([0-9A-F]{8})\s+(\S+)', line)
        if m:
            idr.append((0x401000 + int(m.group(1), 16), m.group(2).split('.')[0]))
    idr.sort()
    istarts = [a for a, _ in idr]

    def game_unit(va):
        i = bisect.bisect_right(istarts, va) - 1
        return idr[i][1] if i >= 0 else None
    proofs = json.loads((ROOT / '.local/ed2/transfer_proofs.json').read_text(encoding='utf-8'))['proofs']
    spans = [(p['editor_va'], p['size'], game_unit(p['game_va']), 'f') for p in proofs.values()]
    dt = ROOT / '.local/ed2/data_transfer.json'
    if dt.exists():
        spans += [(e, n, game_unit(g), 'd') for e, n, g in json.loads(dt.read_text(encoding='utf-8'))['spans']]
    spans.sort()
    code_end = 0x401000 + 6442292
    order = {u.lower(): i for i, u in enumerate(eu)}
    gaps = []
    cur = 0x401000
    prev_unit = None
    by_unit = collections.defaultdict(lambda: dict(start=None, end=None, owned=0, gap=0))
    for va, n, unit, kind in spans + [(code_end, 0, None, 'end')]:
        if va > cur:
            nxt = unit
            if prev_unit and nxt and prev_unit.lower() == nxt.lower():
                owner, between = prev_unit, []
            else:
                a = order.get((prev_unit or '').lower(), -1)
                b = order.get((nxt or '').lower(), len(eu))
                between = [u for u in eu[a + 1:b] if u.lower() not in gset] if a < b else []
                owner = None
            gaps.append(dict(start=cur, size=va - cur, owner=owner, prev=prev_unit, next=nxt,
                             editor_only_between=between))
            if owner:
                by_unit[owner]['gap'] += va - cur
        if kind == 'end':
            break
        u = by_unit[unit]
        u['start'] = va if u['start'] is None else min(u['start'], va)
        u['end'] = max(u['end'] or 0, va + n)
        u['owned'] += n
        cur, prev_unit = max(cur, va + n), unit
    big = sorted((g for g in gaps if not g['owner']), key=lambda g: -g['size'])
    stats = dict(editor_units=len(eu), game_units=len(gu), editor_only=[u for u in eu if u.lower() not in gset],
                 gaps=len(gaps), gap_bytes=sum(g['size'] for g in gaps),
                 inside_unit_gap_bytes=sum(g['size'] for g in gaps if g['owner']),
                 between_unit_gap_bytes=sum(g['size'] for g in gaps if not g['owner']))
    out = dict(stats=stats, editor_packageinfo=eu,
               units={k: v for k, v in sorted(by_unit.items(), key=lambda kv: kv[1]['start'] or 0) if k},
               gaps=gaps)
    (ROOT / '.local/ed2/unit_layout.json').write_text(json.dumps(out, indent=1), encoding='utf-8')
    print(json.dumps({k: v for k, v in stats.items() if k != 'editor_only'}, indent=1))
    print('editor-only units:', len(stats['editor_only']))
    print('largest between-unit gaps:')
    for g in big[:25]:
        print(f"  {g['start']:08X} {g['size']:7}  {g['prev']} .. {g['next']}  -> {g['editor_only_between'][:6]}")


if __name__ == '__main__':
    main()
