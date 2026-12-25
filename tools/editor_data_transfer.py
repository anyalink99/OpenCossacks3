"""Prove CODE-section data between transferred bodies (RTTI, VMTs, typeinfo, literals) in editor.exe.

A gap is the span between two consecutive game functions proved in transfer_proofs.json whose
editor placements have the same delta. In Act 1 these game bytes are source-owned (NASM data
proofs). A gap transfers to the editor when:
  * the raw bytes are equal except HIGHLOW-relocated dwords, and both images relocate exactly
    the same offsets of the gap;
  * every relocated pointer maps: game target -> editor target equals the transfer map
    (inside a proved function or another accepted gap, offset preserved) or a data binding that
    is one-to-one over all function proofs and gaps.
Gaps whose pointers do not map are dropped and the check repeats until nothing changes.

Output (local): .local/ed2/data_transfer.json {spans: [[editor_va, size, game_va]], stats}
"""
import bisect
import collections
import json
import struct
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'tools'))
sys.path.insert(0, str(ROOT / 'decomp/toolchain/c3'))
import address_link as al  # noqa: E402
import editor_transfer_prove as tp  # noqa: E402


class Map:
    def __init__(self, segs):
        self.segs = sorted(segs)
        self.starts = [s[0] for s in self.segs]

    def __call__(self, t):
        i = bisect.bisect_right(self.starts, t) - 1
        if i >= 0:
            g, n, e = self.segs[i]
            if g <= t < g + n:
                return e + t - g
        return None


def main():
    tp.init()
    G, E = tp.W['g'], tp.W['e']
    rg, re_ = al.relocation_types(G), al.relocation_types(E)
    doc = json.loads((ROOT / '.local/ed2/transfer_proofs.json').read_text(encoding='utf-8'))
    binds = {int(k, 16): int(v, 16) for k, v in doc['data_bindings'].items()}
    proofs = dict(doc['proofs'])
    for extra in (ROOT / '.local/ed2/transfer_proofs_profiles.json', ROOT / '.local/ed2/transfer_proofs_residual.json'):
      if extra.exists():
          more = json.loads(extra.read_text(encoding='utf-8'))
          proofs.update(more['proofs'])
          binds.update({int(k, 16): int(v, 16) for k, v in more.get('new_data_bindings', {}).items()})
    funcs = sorted((p['game_va'], p['size'], p['editor_va']) for p in proofs.values())
    cand, stat = [], collections.Counter()
    for (ga, sa, ea), (gb, sb, eb) in zip(funcs, funcs[1:]):
        gs, n = ga + sa, gb - (ga + sa)
        if n <= 0:
            continue
        if ea - ga != eb - gb:
            stat['delta_break'] += 1
            continue
        es = ea + sa
        try:
            gbytes, ebytes = al.image_bytes(G, gs, n), al.image_bytes(E, es, n)
        except al.LinkFailure:
            stat['unbacked'] += 1
            continue
        groff = sorted(a - gs for a in range(gs - 3, gs + n) if a in rg)
        eroff = sorted(a - es for a in range(es - 3, es + n) if a in re_)
        if groff != eroff or any(o < 0 or o + 4 > n for o in groff):
            stat['reloc_layout_differs'] += 1
            continue
        a, b = bytearray(gbytes), bytearray(ebytes)
        ptrs = []
        for o in groff:
            ptrs.append((struct.unpack_from('<I', a, o)[0], struct.unpack_from('<I', b, o)[0]))
            a[o:o + 4] = b[o:o + 4] = b'\0\0\0\0'
        if a != b:
            stat['bytes_differ'] += 1
            continue
        cand.append([gs, n, es, ptrs])
    # gaps must not overlap each other or any proved body in the editor (placements outside one delta run)
    occupied = sorted([(e, e + n) for _, n, e in funcs] + [(c[2], c[2] + c[1]) for c in cand])
    bad_e = set()
    for (a0, a1), (b0, b1) in zip(occupied, occupied[1:]):
        if b0 < a1:
            bad_e.update((a0, b0))
    before = len(cand)
    cand = [c for c in cand if c[2] not in bad_e]
    stat['editor_overlap'] += before - len(cand)
    fn = Map(funcs)
    rounds = 0
    while True:
        rounds += 1
        gaps = Map([(g, n, e) for g, n, e, _ in cand])
        g2e, e2g = collections.defaultdict(set), collections.defaultdict(set)
        for g, e in binds.items():
            g2e[g].add(e)
            e2g[e].add(g)
        unresolved = []
        for c in cand:
            for pg, pe in c[3]:
                m = fn(pg)
                if m is None:
                    m = gaps(pg)
                if m is None:
                    g2e[pg].add(pe)
                    e2g[pe].add(pg)
                    unresolved.append((pg, pe))
                elif m != pe:
                    c.append('bad')
                    break
        bad = {g for g, es in g2e.items() if len(es) > 1 or any(len(e2g[e]) > 1 for e in es)}
        keep = []
        for c in cand:
            if c[-1] == 'bad':
                stat['pointer_disagrees_with_map'] += 1
            elif any(pg in bad for pg, _ in c[3] if fn(pg) is None and gaps(pg) is None):
                stat['pointer_binding_not_one_to_one'] += 1
            else:
                keep.append(c[:4])
        if len(keep) == len(cand):
            break
        cand = keep
    new_binds = {pg: pe for pg, pe in unresolved if pg not in binds}
    spans = sorted([e, n, g] for g, n, e, _ in cand)
    stats = dict(spans=len(spans), bytes=sum(s[1] for s in spans), rounds=rounds,
                 pointers=sum(len(c[3]) for c in cand), new_data_bindings=len(new_binds), rejected=dict(stat))
    out = ROOT / '.local/ed2/data_transfer.json'
    out.write_text(json.dumps(dict(schema=1, stats=stats, spans=spans,
                                   data_bindings={f'{g:08X}': f'{e:08X}' for g, e in sorted(new_binds.items())})),
                   encoding='utf-8')
    print(json.dumps(stats, indent=1))


if __name__ == '__main__':
    main()
