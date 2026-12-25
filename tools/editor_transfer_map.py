"""Map accepted game functions (recovery/accepted.json) to their addresses in editor.exe.

Both executables are built from the same engine sources with Delphi 7, so most game bodies
appear unchanged in the editor at another address. Bytes are compared with relocated dwords
and rel32 call/jump operands masked, because those encode addresses that differ between the
two images. Ambiguous matches (small bodies found several times) are resolved by the address
delta of the nearest unique neighbours: Delphi links a unit's routines contiguously, so the
delta editor_va - game_va is constant over long runs.

Output (local, never committed: derived from retail binaries):
  .local/ed2/transfer.json   {game_va: {"editor_va", "size", "how"}} plus statistics

    python tools/editor_transfer_map.py [--game decomp/game-g/cossacks.exe] [--editor PATH]
"""
import argparse
import bisect
import collections
import hashlib
import json
import os
import struct
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
EDITOR_SHA = '6501a96b41536dcdb3489ba977bac18c0113093dd3f38404f4a12622a82f2228'
GAME_SHA = '60cec73b8cb61cbf4f4d75a5f4467f9c3c31f2622c56a0a1e7b504ecf888d178'
KEY = 12


class Image:
    def __init__(self, path, sha):
        b = Path(path).read_bytes()
        if hashlib.sha256(b).hexdigest() != sha:
            raise SystemExit(f'{path}: unexpected SHA-256 (need {sha[:12]}...)')
        pe = struct.unpack_from('<I', b, 0x3c)[0]
        nsec = struct.unpack_from('<H', b, pe + 6)[0]
        optsz = struct.unpack_from('<H', b, pe + 20)[0]
        o = pe + 24
        self.base = struct.unpack_from('<I', b, o + 28)[0]
        secs = []
        for i in range(nsec):
            n, vs, va, rs, ro = struct.unpack_from('<8sIIII', b, o + optsz + i * 40)
            secs.append((n.rstrip(b'\0').decode(), va, vs, ro, rs))
        code = next(s for s in secs if s[0] == 'CODE')
        self.code_va = self.base + code[1]
        n = min(code[2], code[4])
        img = bytearray(code[2])
        img[:n] = b[code[3]:code[3] + n]
        mask = bytearray(len(img))
        relrva, relsz = struct.unpack_from('<II', b, o + 96 + 8 * 5)

        def off(r):
            for _, va, vs, ro, rs in secs:
                if va <= r < va + max(vs, rs):
                    return r - va + ro
        p = off(relrva)
        end = p + relsz
        while p < end:
            page, sz = struct.unpack_from('<II', b, p)
            if sz < 8:
                break
            for k in range((sz - 8) // 2):
                e = struct.unpack_from('<H', b, p + 8 + 2 * k)[0]
                if e >> 12 == 3:
                    r = page + (e & 0xfff) - code[1]
                    if 0 <= r < len(img) - 3:
                        mask[r:r + 4] = b'\1\1\1\1'
            p += sz
        for i in range(len(img) - 5):
            if img[i] in (0xE8, 0xE9) and not mask[i]:
                mask[i + 1:i + 5] = b'\1\1\1\1'
        self.m = bytes(0 if mask[i] else img[i] for i in range(len(img)))
        self.mask = bytes(mask)

    def key(self, rel):
        return self.m[rel:rel + KEY] + self.mask[rel:rel + KEY]

    def equal(self, a, other, b, n):
        return self.m[a:a + n] == other.m[b:b + n] and self.mask[a:a + n] == other.mask[b:b + n]


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('--game', default=str(ROOT / 'decomp/game-g/cossacks.exe'))
    ap.add_argument('--editor', default=os.environ.get('COSSACKS_EDITOR_EXE', str(Path(__file__).resolve().parents[1] / '.local/ed2/editor.exe')))
    ap.add_argument('--output', default=str(ROOT / '.local/ed2/transfer.json'))
    a = ap.parse_args()
    game, editor = Image(a.game, GAME_SHA), Image(a.editor, EDITOR_SHA)
    funcs = json.loads((ROOT / 'recovery/accepted.json').read_text(encoding='utf-8'))['functions']

    index = collections.defaultdict(list)
    for i in range(0, len(editor.m) - KEY, 4):
        index[editor.key(i)].append(i)

    rows = []  # (game_va, size, [editor_rel candidates])
    skipped = collections.Counter()
    for f in sorted(funcs, key=lambda f: f['va']):
        if len(f['ranges']) != 1:
            skipped['multi_chunk'] += 1
            continue
        lo, hi = f['ranges'][0]
        n = hi - lo
        s = lo - game.code_va
        if not 0 <= s < len(game.m) or n < 1:
            skipped['outside_code'] += 1
            continue
        if n < KEY:
            skipped['tiny'] += 1
            rows.append((lo, n, None))
            continue
        cands = [j for j in index.get(game.key(s), ()) if editor.equal(j, game, s, n)]
        rows.append((lo, n, cands))

    unique = [(lo, editor.code_va + c[0] - lo) for lo, n, c in rows if c and len(c) == 1]
    uva = [u[0] for u in unique]

    def neighbour_deltas(va):
        i = bisect.bisect_left(uva, va)
        out = []
        if i > 0:
            out.append(unique[i - 1][1])
        if i < len(unique):
            out.append(unique[i][1])
        return out

    result, how = {}, collections.Counter()
    for lo, n, c in rows:
        deltas = neighbour_deltas(lo)
        if c is None:  # tiny: place by neighbour delta, verify exact masked equality there
            for d in deltas:
                j = lo + d - editor.code_va
                s = lo - game.code_va
                if 0 <= j < len(editor.m) and editor.equal(j, game, s, n):
                    result[lo] = dict(editor_va=lo + d, size=n, how='tiny_by_neighbour')
                    how['tiny_by_neighbour'] += 1
                    break
            else:
                how['tiny_unplaced'] += 1
            continue
        if not c:
            how['changed_or_absent'] += 1
            if deltas:
                result[lo] = dict(editor_va=None, near=lo + deltas[0], size=n, how='changed_or_absent')
            continue
        if len(c) == 1:
            result[lo] = dict(editor_va=editor.code_va + c[0], size=n, how='unique')
            how['unique'] += 1
            continue
        best = None
        for j in c:
            d = editor.code_va + j - lo
            score = min((abs(d - nd) for nd in deltas), default=None)
            if score is not None and (best is None or score < best[0]):
                best = (score, j)
        if best and best[0] == 0:
            result[lo] = dict(editor_va=editor.code_va + best[1], size=n, how='neighbour_delta')
            how['neighbour_delta'] += 1
        else:
            result[lo] = dict(editor_va=None, candidates=[editor.code_va + j for j in c][:8], size=n,
                              how='ambiguous')
            how['ambiguous'] += 1

    placed = {k: v for k, v in result.items() if v.get('editor_va')}
    placed_bytes = sum(v['size'] for v in placed.values())
    # placements must not overlap
    spans = sorted((v['editor_va'], v['editor_va'] + v['size'], k) for v in placed.values() for k in [0])
    overlaps = sum(1 for x, y in zip(spans, spans[1:]) if y[0] < x[1])
    stats = dict(game_functions=len(funcs), skipped=dict(skipped), outcome=dict(how),
                 placed=len(placed), placed_bytes=placed_bytes,
                 editor_code_bytes=len(editor.m), placed_share_of_editor_code=round(placed_bytes / len(editor.m), 4),
                 overlapping_placements=overlaps)
    out = Path(a.output)
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_text(json.dumps(dict(schema=1, editor_sha256=EDITOR_SHA, game_sha256=GAME_SHA, stats=stats,
                                   map={f'{k:08X}': v for k, v in sorted(result.items())}), indent=1),
                   encoding='utf-8')
    print(json.dumps(stats, indent=2))


if __name__ == '__main__':
    main()
