"""Units that behave oddly in a match, from the looks of sampler.lpr (match.py --keep 1), one a second:

  states.py NAME      on every copy: units that walk on the spot for 10 s and more, units that still walk at the end;
                      on every client: units whose state is another one than on the host for a long time

A walk on the spot: the tag says walk, but the unit stays within 0.5 for 10 looks. The state is what the tag says of standing,
walking, attacking, building, gathering, being hidden or dying. Written to m-NAME/states.json too."""
import collections
import json
import math
import multiprocessing as mp
import sys
from pathlib import Path

from matchdata import CID, FLAGS, ID, TAG, X, Z, Look, pct

RAW = Path(__file__).resolve().parents[3] / '.local/port/net/desync'
BITS = {'dying': 1 << 2, 'stands': 1 << 3, 'walks': 1 << 4, 'attacks': 1 << 7, 'builds': 1 << 8, 'gathers': 1 << 9, 'hidden': 1 << 25}
MASK, WALK = sum(BITS.values()), BITS['walks']
SPOT, SPAN = .5, 10


def words(tag):
    return '+'.join(k for k, b in BITS.items() if tag & b) or 'nothing'


def spots(looks):
    """LOOKS: [(second, {uid: (x, z, tag)})]. {uid: [first second, seconds]} of the longest walk on the spot of SPAN s or more"""
    start, out = {}, {}
    for t, us in looks:
        for u, (x, z, tag) in us.items():
            s = start.get(u)
            if not tag & WALK:
                start.pop(u, None)
            elif s is None or math.hypot(x - s[1], z - s[2]) > SPOT:
                start[u] = (t, x, z)
            elif t - s[0] >= SPAN and t - s[0] > out.get(u, (0, 0))[1]:
                out[u] = [s[0], t - s[0]]
        for u in [u for u in start if u not in us]:
            del start[u]
    return out


def differ(pairs):
    """PAIRS: [(second, {uid: (host's tag, client's tag)})]. The times in which the states differ without a break:
    [(seconds, uid, host's state, client's state at the end of it)]"""
    since, out, last = {}, [], {}
    for t, us in pairs:
        for u, (a, b) in us.items():
            if (a ^ b) & MASK:
                since.setdefault(u, t)
                last[u] = (t, a, b)
            elif u in since:
                out.append((t - since.pop(u), u, words(last[u][1]), words(last[u][2])))
        for u in [u for u in since if u not in us]:
            out.append((last[u][0] - since.pop(u), u, words(last[u][1]), words(last[u][2])))
    return out + [(last[u][0] - s, u, words(last[u][1]), words(last[u][2])) for u, s in since.items()]


def units(look, blds):
    return {u: (r[X], r[Z], r[TAG]) for u, r in look.items() if not r[FLAGS] & 1 and r[CID] * 1000 + r[ID] not in blds}


def copy(a):
    raw, i, t0, t1, t2, blds = a
    H, C = Look(raw / 'look0.bin'), Look(raw / ('look%d.bin' % i))
    mine, pairs = [], []
    host = {round(f[0]): k for k, f in enumerate(H.full)}
    for k, f in enumerate(C.full):
        if t0 <= f[0] <= t2 + .5:
            us = units(C.units(k), blds)
            mine.append((round(f[0] - t0), us))
            if i and round(f[0]) in host:
                h = units(H.units(host[round(f[0])]), blds)
                pairs.append((round(f[0] - t0), {u: (h[u][2], v[2]) for u, v in us.items() if u in h}))
    s = spots(mine)
    r = {'units seen': len(set().union(*[us for _, us in mine])) if mine else 0,
         'walked on the spot 10 s': len(s), 'of these to the end': sum(a + b >= mine[-1][0] - 1 for a, b in s.values()),
         'longest, s': max([b for _, b in s.values()], default=0),
         'still walk at the end': sum(bool(v[2] & WALK) for v in mine[-1][1].values()) if mine else None,
         'examples': [[u] + v for u, v in sorted(s.items(), key=lambda x: -x[1][1])[:5]]}
    if i:
        d = differ(pairs)
        long_ = [x for x in d if x[0] >= 10]
        n = sum(len(us) for _, us in pairs)
        r['other state than on the host'] = {
            'share of the time, %': round(100 * sum(bool((a ^ b) & MASK) for _, us in pairs for a, b in us.values()) / max(n, 1), 2),
            'times over 3 s': sum(x[0] > 3 for x in d), 'over 10 s': len(long_), 'units over 10 s': len({x[1] for x in long_}),
            '99 % of the times below, s': pct([x[0] for x in d], .99), 'longest, s': max([x[0] for x in d], default=0),
            'over 10 s: host, client': collections.Counter('%s, %s' % x[2:] for x in long_).most_common(6)}
    return r


def main(a):
    if len(a) != 1:
        raise SystemExit(__doc__)
    raw = RAW / ('m-' + a[0])
    meta = json.loads((raw / 'meta.json').read_text())
    m = meta['marks']
    if 'calm' not in m:
        raise SystemExit('no battle in ' + a[0])
    blds = {int(q[0]) for q in (x.split(':') for x in meta['types'].split(';')) if len(q) == 3 and q[2] == 'True'}
    n = len(list(raw.glob('look*.bin')))
    with mp.Pool(min(n, 4)) as pool:
        got = pool.map(copy, [(raw, i, m['battle'], m['calm'], m.get('end', m['calm']), blds) for i in range(n)])
    (raw / 'states.json').write_text(json.dumps(got, indent=1) + '\n')
    for i, r in enumerate(got):
        print('copy', i, json.dumps(r))


if __name__ == '__main__':
    main(sys.argv[1:])
