"""Refine .local/ed2/transfer.json before proving (see tools/editor_transfer_prove.py).

1. Import thunks (jmp [IAT]) look alike, so neighbour placement is weak: place each game thunk
   on the editor thunk of the same (DLL, name), the nearest one to the neighbour prediction.
2. Caller votes: when transferred callers call a callee at an editor address other than its
   placement, move the callee to the majority address if its masked bytes are equal there.
Repeats until nothing changes (at most --rounds).
"""
import argparse
import collections
import json
import multiprocessing as mp
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'tools'))
sys.path.insert(0, str(ROOT / 'decomp/toolchain/c3'))
import editor_transfer_map as tm  # noqa: E402
import editor_transfer_prove as tp  # noqa: E402

MAP = ROOT / '.local/ed2/transfer.json'


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--rounds', type=int, default=4)
    ap.add_argument('--workers', type=int, default=6)
    a = ap.parse_args()
    game, editor = tm.Image(str(tp.GAME), tm.GAME_SHA), tm.Image(str(tp.EDITOR), tm.EDITOR_SHA)
    tp.init()
    gi, ei = tp.W['gi'], tp.W['ei']
    doc = json.loads(MAP.read_text(encoding='utf-8'))
    m = doc['map']
    # 1. thunks by import name
    by_import = collections.defaultdict(list)
    for i in range(len(editor.m) - 6):
        va = editor.code_va + i
        if editor.mask[i] == 0 and tp.al.image_bytes(tp.W['e'], va, 2) == b'\xff\x25':
            cell = int.from_bytes(tp.al.image_bytes(tp.W['e'], va + 2, 4), 'little')
            if cell in ei:
                by_import[ei[cell]].append(va)
    fixed_thunks = 0
    for k, v in m.items():
        gva = int(k, 16)
        if v['size'] != 6:
            continue
        g = tp.al.image_bytes(tp.W['g'], gva, 6)
        if g[:2] != b'\xff\x25':
            continue
        imp = gi.get(int.from_bytes(g[2:], 'little'))
        cands = by_import.get(imp, [])
        if not cands:
            continue
        guess = v.get('editor_va') or v.get('near') or cands[0]
        best = min(cands, key=lambda c: abs(c - guess))
        if v.get('editor_va') != best:
            v.update(editor_va=best, how='import_name')
            fixed_thunks += 1
    MAP.write_text(json.dumps(doc, indent=1), encoding='utf-8')
    print('thunks placed by import name:', fixed_thunks)
    # 2. caller votes
    for rnd in range(a.rounds):
        tp.init()
        with mp.Pool(a.workers, initializer=tp.init) as pool:
            res = pool.map(tp.pairs, tp.W['rows'], chunksize=64)
        votes = collections.defaultdict(collections.Counter)
        for gva, r, data in res:
            if r == 'code_target_disagrees_with_transfer_map':
                for callee, implied in data:
                    votes[callee][implied] += 1
        moved = 0
        taken = {v['editor_va'] for v in m.values() if v.get('editor_va')}
        for callee, c in votes.items():
            implied, n = c.most_common(1)[0]
            row = m[f'{callee:08X}']
            size = row['size']
            gs, es = callee - game.code_va, implied - editor.code_va
            if 0 <= es < len(editor.m) and editor.equal(es, game, gs, size) and implied not in taken:
                taken.discard(row.get('editor_va'))
                row.update(editor_va=implied, how='caller_vote', votes=n)
                taken.add(implied)
                moved += 1
        MAP.write_text(json.dumps(doc, indent=1), encoding='utf-8')
        print(f'round {rnd + 1}: callees with votes {len(votes)}, moved {moved}')
        if not moved:
            break


if __name__ == "__main__" and "--dedupe" not in sys.argv:
    main()


def drop_duplicates(doc):
    """Several game bodies placed on one editor body: keep the one whose game neighbours share its delta."""
    m = doc['map']
    rows = sorted((int(k, 16), v) for k, v in m.items() if v.get('editor_va'))
    gvas = [g for g, _ in rows]
    by = collections.defaultdict(list)
    for i, (g, v) in enumerate(rows):
        by[v['editor_va']].append(i)
    dropped = 0
    for eva, idx in by.items():
        if len(idx) < 2:
            continue
        def support(i):
            d = (rows[i][1]['editor_va'] or eva) - rows[i][0]
            return sum(1 for j in (i - 2, i - 1, i + 1, i + 2) if 0 <= j < len(rows) and
                       rows[j][1]['editor_va'] and rows[j][1]['editor_va'] - rows[j][0] == d and
                       rows[j][1]['editor_va'] != eva)
        ranked = sorted(idx, key=support, reverse=True)
        if support(ranked[0]) == support(ranked[1]):
            keep = []
        else:
            keep = ranked[:1]
        for i in idx:
            if i not in keep:
                v = rows[i][1]
                v.update(editor_va=None, how='duplicate_dropped', was=eva)
                dropped += 1
    return dropped


if __name__ == '__main__' and '--dedupe' in sys.argv:
    d = json.loads(MAP.read_text(encoding='utf-8'))
    print('duplicate placements dropped:', drop_duplicates(d))
    MAP.write_text(json.dumps(d, indent=1), encoding='utf-8')
