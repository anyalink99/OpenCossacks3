"""Why units stand at other places on a client: the ways of all units, written down every 0.1 s by tracer.lpr
(match.py --ways 1), host and client side by side.

  ways.py causes NAME [L ...]      share of the time beyond 0.25 .. 16, and what drove the units beyond L (1.5, 4, 16)
  ways.py stops NAME               stops of the host that name another place than the unit's own
  ways.py steps NAME               how often a walking unit is moved on each copy
  ways.py plans NAME               first ways to the same goal: how often others, by start and by the men planned together
  ways.py chain NAME               what a small difference at the start of a way becomes: with the same way, with another way and
                                   with a wrong heading; how much of it lies along the way (time) and how much across
  ways.py story NAME CLIENT UID [from to]     one unit on both copies, seconds from the start of the file

NAME is that of the match (.local/port/net/desync/m-NAME). Distances are units of length of the game. What the words of
`causes` mean: port/DETERMINISM.md, 5.18."""
import bisect
import collections
import json
import math
import multiprocessing as mp
import struct
import sys
from array import array
from pathlib import Path

RAW = Path(__file__).resolve().parents[3] / '.local/port/net/desync'
POS, STATE = struct.Struct('<iffhBB'), struct.Struct('<iIi6fhhii2fihBBhBBf')      # TPos and TState of tracer.lpr
# what a state holds; the first field is the look
LOOK, UID, TAG, TARGET, GX, GZ, PX, PZ, SPEED, TURN, POINTS, POINT, ORDER = range(13)
WALK, TURNS, IDLE, ATTACK, TOWALK, CHECK = 1 << 4, 1 << 5, 1 << 3, 1 << 7, 1 << 11, 1 << 29
X, Z, DIR, MODE, FLAGS, ST, WAY = range(7)                 # a row: the unit at one look; ST, WAY: which state, which way
LEVELS = (.25, .5, 1, 2, 4, 8, 16)


class Unit:
    __slots__ = ('k', 'x', 'z', 'd', 'mode', 'flags', 'states', 'ways')

    def __init__(self):
        self.k, self.x, self.z, self.d = array('i'), array('f'), array('f'), array('h')
        self.mode, self.flags, self.states, self.ways = bytearray(), bytearray(), [], []


class Copy:
    """what tracer.lpr saw of one copy, up to the time UNTIL"""
    def __init__(self, path, until=1e99):
        b = Path(path).read_bytes()
        o, self.looks, self.units = 0, [], {}
        while o + 36 <= len(b):
            if b[o:o + 4] != b'L\0\0\0':
                raise ValueError('%s: no look at byte %d' % (path, o))
            t, _, gt, n = struct.unpack_from('<dddi', b, o + 4)
            o += 32
            k, end = len(self.looks), o + n * POS.size
            if end + 4 > len(b) or t > until:
                break
            for uid, x, z, d, mode, flags in POS.iter_unpack(memoryview(b)[o:end]):
                u = self.units.get(uid)
                if u is None:
                    u = self.units[uid] = Unit()
                u.k.append(k)
                u.x.append(x)
                u.z.append(z)
                u.d.append(d)
                u.mode.append(mode)
                u.flags.append(flags)
            n, = struct.unpack_from('<i', b, end)
            o, end = end + 4, end + 4 + n * STATE.size
            if end + 4 > len(b):
                break
            for r in STATE.iter_unpack(memoryview(b)[o:end]):
                if r[0] in self.units:
                    self.units[r[0]].states.append((k,) + r)
            n, = struct.unpack_from('<i', b, end)
            o = end + 4
            for _ in range(n):
                uid, c, cur = struct.unpack_from('<iii', b, o)
                if uid in self.units:
                    self.units[uid].ways.append((k, cur, struct.unpack_from('<%df' % (2 * c), b, o + 12)))
                o += 12 + 8 * c
            self.looks.append((t, gt))
        self.t = [round(t * 10) for t, _ in self.looks]    # the copies look at the same tenths of a second

    def rows(self, uid):
        """{tenth of a second: row}"""
        u = self.units.get(uid)
        if not u:
            return {}
        out, s, w = {}, -1, -1
        for n, k in enumerate(u.k):
            while s + 1 < len(u.states) and u.states[s + 1][0] <= k:
                s += 1
            while w + 1 < len(u.ways) and u.ways[w + 1][0] <= k:
                w += 1
            out.setdefault(self.t[k], (u.x[n], u.z[n], u.d[n] / 10, u.mode[n], u.flags[n], s, w))
        return out


def even(R):
    """the rows with the place between two moves of a walking unit filled in: the game moves a unit out of view only every
    few tenths of a second, by the whole way since the last time"""
    T, out, i = sorted(R), dict(R), 0
    while i < len(T) - 1:
        a, j = R[T[i]], i + 1
        while j < len(T) and j - i <= 9 and T[j] == T[i] + j - i and R[T[j]][MODE] == 1 and \
                abs(R[T[j]][X] - a[X]) + abs(R[T[j]][Z] - a[Z]) < .005:
            j += 1
        g = j - i
        if j < len(T) and 1 < g <= 9 and T[j] == T[i] + g and R[T[j]][MODE] == 1:
            b = R[T[j]]
            if math.hypot(b[X] - a[X], b[Z] - a[Z]) < .7 * g:
                for k in range(1, g):
                    out[T[i + k]] = (a[X] + (b[X] - a[X]) * k / g, a[Z] + (b[Z] - a[Z]) * k / g) + R[T[i + k]][2:]
        i = j
    return out


def apart(a, b):
    return math.hypot(a[0] - b[0], a[1] - b[1])


def from_way(p, x, z):
    """the distance of a place from a way (x0, z0, x1, z1 ...)"""
    best = math.hypot(p[0] - x, p[1] - z)
    for i in range(0, len(p) - 3, 2):
        ax, az, bx, bz = p[i:i + 4]
        dx, dz = bx - ax, bz - az
        q = dx * dx + dz * dz
        f = 0 if q == 0 else max(0, min(1, ((x - ax) * dx + (z - az) * dz) / q))
        best = min(best, math.hypot(ax + f * dx - x, az + f * dz - z))
    return best


def other(p, q):
    """how far one way leaves the other: the largest distance of the points of each from the other, without the starts"""
    if len(p) < 4 or len(q) < 4:
        return 0
    return max(from_way(b, a[i], a[i + 1]) for a, b in ((p, q), (q, p)) for i in range(2, len(a), 2))


def leads(copy, u, way, goal, since):
    """is this a planned way to the goal that came with it or later? It ends at the goal. The points on the way are moved
    while the unit walks, and a stop can put a single point there"""
    if way < 0:
        return False
    k, _, p = u.ways[way]
    return copy.t[k] >= since and len(p) >= 4 and math.hypot(p[-2] - goal[0], p[-1] - goal[1]) < .1


def ways_to_goal(copy, uid, R):
    """{tenth: (the first way to the present goal or -1, the present way)}"""
    u, out, goal, first, since = copy.units[uid], {}, None, -1, 0
    for t in sorted(R):
        r = R[t]
        if r[ST] >= 0:
            s = u.states[r[ST]]
            g = round(s[GX], 2), round(s[GZ], 2), bool(s[TAG] & WALK)
            if g != goal:
                goal, first, since = g, -1, t
        if first < 0 and goal and leads(copy, u, r[WAY], goal, since):
            first = r[WAY]
        out[t] = first, r[WAY]
    return out


FOREIGN, OTHER, DETOUR = 'stopped with a foreign place', 'another way planned', 'a detour on one copy'
OLD, WAIT, STEPS = 'one copy still on the old way', 'one copy waits for its way', 'coarse steps, late start'
SAME, REST = 'same way, earlier or later', 'the rest'


def cause(x, y, a, b, moved, wx, wy, u, v, known):
    """what the host's unit (row x, state a, ways wx of the unit u) and the client's (y, b, wy, v) do at this moment"""
    hm, cm = moved[0] > .02, moved[1] > .02
    same = abs(a[GX] - b[GX]) < .05 and abs(a[GZ] - b[GZ]) < .05
    if not hm and not cm:
        return REST
    if not hm:
        if not a[TAG] & WALK:
            return FOREIGN if math.hypot(a[GX] - x[X], a[GZ] - x[Z]) > 1.2 else REST
        return WAIT if x[MODE] == 0 or wx[0] < 0 else STEPS
    if not cm:
        if not b[TAG] & WALK or b[POINTS] == 0 or not same:
            return REST
        return WAIT if y[MODE] == 0 or wy[0] < 0 else STEPS
    if not same or not a[TAG] & WALK:
        return REST
    if wx[0] < 0 or wy[0] < 0:
        return FOREIGN if wy[0] < 0 and wy[1] >= 0 and len(v.ways[wy[1]][2]) == 2 else OLD
    k = wx, wy
    if k not in known:
        known[k] = OTHER if other(u.ways[wx[0]][2], v.ways[wy[0]][2]) > 1.5 else \
            DETOUR if other(u.ways[wx[1]][2], v.ways[wy[1]][2]) > 1.5 else SAME
    return known[k]


def pairs(host, client):
    """for each unit of both copies: (uid, rows, rows), the places evened out, up to its death on either"""
    for uid in host.units:
        if uid in client.units:
            A, B, last = even(host.rows(uid)), even(client.rows(uid)), None
            T = []
            for t in sorted(A):
                y = B.get(t)
                if not y or A[t][ST] < 0 or y[ST] < 0:
                    continue
                if (A[t][FLAGS] | y[FLAGS]) & 1:
                    break
                T.append(t)
            yield uid, A, B, T


def crossings(host, client, limits):
    """({L: each time a unit gets beyond L}, {level: % of the time beyond it}). A time: {why, over (tenths of a second beyond
    L), peak, t, uid}. Why: what added most to the distance since it last was below a third of L"""
    out, n, beyond = {L: [] for L in limits}, 0, [0] * len(LEVELS)
    for uid, A, B, T in pairs(host, client):
        u, v, known, hist = host.units[uid], client.units[uid], {}, []
        wa, wb = ways_to_goal(host, uid, A), ways_to_goal(client, uid, B)
        n += len(T)
        for p, t in zip(T, T[1:]):
            x, y = A[t], B[t]
            d = apart(x, y)
            for i in range(bisect.bisect_left(LEVELS, d)):
                beyond[i] += 1
            hist.append((d, d - apart(A[p], B[p]), cause(x, y, u.states[x[ST]], v.states[y[ST]], (apart(x, A[p]), apart(y, B[p])),
                                                         wa[t], wb[t], u, v, known), t))
        for L in limits:
            e, low = None, 0                               # low: where the distance last was below a third of L
            for i, (d, _, _, t) in enumerate(hist):
                if d > L and not e:
                    sums = collections.Counter()
                    for _, grown, why, _ in hist[low:i + 1]:
                        sums[why] += grown
                    e = {'uid': uid, 't': t, 'why': sums.most_common(1)[0][0], 'peak': d, 'over': 0}
                    if e['why'] == OTHER and min(wa[t][0], wb[t][0]) >= 0:              # how far apart both ways begin
                        a, b = u.ways[wa[t][0]], v.ways[wb[t][0]]
                        e['starts'] = apart(a[2], b[2])
                    out[L].append(e)
                if e:
                    e['peak'] = max(e['peak'], d)
                    e['over'] += d > L
                if d < L / 3:
                    e, low = None, i + 1
    return out, {str(l): round(100 * x / max(1, n), 2) for l, x in zip(LEVELS, beyond)}


def stops(host, client):
    """stops of the host's units; those with a goal more than 1 away from the unit; after how many of these the client's
    unit walked more than 2 while the host's stood"""
    r = collections.Counter()
    for uid, A, B, T in pairs(host, client):
        s = host.units[uid].states
        for i, (p, t) in enumerate(zip(T, T[1:])):
            a = s[A[t][ST]]
            if a[TAG] & WALK or not s[A[p][ST]][TAG] & WALK:
                continue
            r['stops'] += 1
            if math.hypot(a[GX] - A[t][X], a[GZ] - A[t][Z]) <= 1:
                continue
            r['with a foreign place'] += 1
            for q in T[i + 1:i + 81]:
                if s[A[q][ST]][TAG] & WALK:
                    break
                if apart(B[q], B[p]) > 2:
                    r['the client ran there'] += 1
                    break
    return dict(r)


def steps(copy):
    """share of the walking time, in %, by the tenths of a second between two moves of a unit"""
    c = collections.Counter()
    for uid, u in copy.units.items():
        R = copy.rows(uid)
        T, still, on = sorted(R), 0, False
        for p, t in zip(T, T[1:]):
            a, b = R[p], R[t]
            if t != p + 1 or b[FLAGS] & 1 or a[MODE] != 1 or b[MODE] != 1 or a[WAY] != b[WAY]:
                still, on = 0, False
            elif apart(a, b) > .005:
                if on:
                    c[still + 1] += still + 1
                still, on = 0, True
            else:
                still += 1
    n = max(1, sum(c.values()))
    return {k: round(100 * v / n, 1) for k, v in sorted(c.items()) if v / n > .001}


def first_plans(copy, uid):
    """[(goal, when it came, when the way came, the way)] of a unit"""
    u, out, goal, R = copy.units[uid], [], None, copy.rows(uid)
    for t in sorted(R):
        r = R[t]
        if r[FLAGS] & 1:
            break
        if r[ST] < 0:
            continue
        s = u.states[r[ST]]
        g = (round(s[GX], 2), round(s[GZ], 2)) if s[TAG] & WALK else None
        if g != goal:
            goal, came, have = g, t, g is None
        if goal and not have and leads(copy, u, r[WAY], goal, came):
            have = True
            out.append((goal, came, t, u.ways[r[WAY]][2]))
    return out


def rounds(plans):
    """the plans of a copy by the round of the planner: {(uid, when the goal came): round}, {round: [(uid, goal)]}"""
    P = sorted((x[2], uid, x) for uid, l in plans.items() for x in l)
    of, men, k, last = {}, collections.defaultdict(list), 0, -9
    for t, uid, x in P:
        k += t > last + 1
        last = t
        of[uid, x[1]] = k
        men[k].append((uid, x[0]))
    return of, men


def plans(host, client):
    """{group: [ways to the same goal, those that differ by more than 1.5]}, ways with a bend on one copy only"""
    H, C = ({uid: first_plans(c, uid) for uid in c.units} for c in (host, client))
    (ha, hm), (ca, cm) = rounds(H), rounds(C)
    r = collections.defaultdict(lambda: [0, 0])
    for uid, l in H.items():
        for x in l:
            m = [y for y in C.get(uid, ()) if y[0] == x[0] and abs(y[1] - x[1]) <= 30]
            if not m:
                continue
            y = min(m, key=lambda y: abs(y[1] - x[1]))
            d = math.hypot(x[3][0] - y[3][0], x[3][1] - y[3][1])
            if len(x[3]) <= 4 and len(y[3]) <= 4 or d >= 1:
                continue
            keys = ['start %s apart' % ('< 0.05' if d < .05 else '0.05 to 0.2' if d < .2 else '0.2 to 1')]
            if d < .05:
                keys.append('same start, planned %s' % ('in the same tenth of a second' if x[2] == y[2] else '0.1 to 0.3 s apart'
                                                        if abs(x[2] - y[2]) < 4 else '0.4 s or more apart'))
            if d < .05:
                a, b = ({n for n, g in men if n != uid and math.dist(g, x[0]) < 8} for men in (hm[ha[uid, x[1]]], cm[ca[uid, y[1]]]))
                q = len(a & b) / len(a | b) if a | b else 1
                keys.append('same start, %s' % ('the same men in the round' if q == 1 else 'most men the same' if q >= .75 else
                                                'some men the same' if q >= .25 else 'other men'))
            for k in keys:
                r[k][0] += 1
                r[k][1] += other(x[3], y[3]) > 1.5 + d
    return dict(r)


STARTS = (0, .05, .2, .5, 1, 2, 4)


def legs(host, client, uid, A, B, T):
    """the ways of a unit to goals both copies have, when both had their way: {start: how far apart, other: another way,
    bend, turned: difference of the headings, later: distance after 3 s, most: the largest until the next goal}"""
    D, at, H, C = [apart(A[t], B[t]) for t in T], {t: n for n, t in enumerate(T)}, first_plans(host, uid), first_plans(client, uid)
    for i, x in enumerate(H):
        m = [y for y in C if y[0] == x[0] and abs(y[1] - x[1]) <= 30]
        y = min(m, key=lambda y: abs(y[1] - x[1])) if m else x
        n = at.get(max(x[2], y[2]))
        if not m or n is None or x[2] not in A or y[2] not in B:
            continue
        e = n
        while e + 1 < len(T) and (i + 1 == len(H) or T[e + 1] <= H[i + 1][1]):
            e += 1
        d = math.hypot(x[3][0] - y[3][0], x[3][1] - y[3][1])
        yield {'start': d, 'other': other(x[3], y[3]) > 1.5 + d, 'bend': len(x[3]) > 4 or len(y[3]) > 4, 'most': max(D[n:e + 1]),
               'turned': abs((A[x[2]][DIR] - B[y[2]][DIR] + 180) % 360 - 180), 'later': D[min(e, n + 30)], 'long': T[e] - T[n]}


def chain(host, client):
    """{'ways': {(start, another way): [ways, beyond 4 before the next goal]}, 'heading': {(start, right (< 10 degrees apart), between or
    wrong (30 or more)): [ways, sum of the distance after 3 s]}, 'along': [squares along the way, squares across it]}"""
    r = {'ways': collections.defaultdict(lambda: [0, 0]), 'heading': collections.defaultdict(lambda: [0, 0.]), 'along': [0., 0.]}
    for uid, A, B, T in pairs(host, client):
        for l in legs(host, client, uid, A, B, T):
            k = STARTS[bisect.bisect_right(STARTS, l['start']) - 1]
            if l['bend'] and l['long'] > 10:
                c = r['ways'][k, l['other']]
                c[0] += 1
                c[1] += l['most'] > 4
            if l['long'] > 15:
                c = r['heading'][k, 'right' if l['turned'] < 10 else 'wrong' if l['turned'] >= 30 else 'between']
                c[0] += 1
                c[1] += l['later']
        u, v, known = host.units[uid], client.units[uid], {}
        wa, wb = ways_to_goal(host, uid, A), ways_to_goal(client, uid, B)
        for n in range(3, len(T) - 3, 5):
            t, p, q = T[n], T[n - 3], T[n + 3]
            a, b, x, z = A[t], B[t], A[q][X] - A[p][X], A[q][Z] - A[p][Z]
            s, d = math.hypot(x, z), apart(A[t], B[t])
            if s > .5 and apart(B[q], B[p]) > .5 and d < 4 and \
                    cause(a, b, u.states[a[ST]], v.states[b[ST]], (1, 1), wa[t], wb[t], u, v, known) == SAME:
                f = ((b[X] - a[X]) * x + (b[Z] - a[Z]) * z) / s
                r['along'][0] += f * f
                r['along'][1] += d * d - f * f
    return {k: dict(x) if k != 'along' else x for k, x in r.items()}


def print_chain(got):
    ways, turned, along = collections.defaultdict(lambda: [0, 0]), collections.defaultdict(lambda: [0, 0]), [0, 0]
    for r in got:
        for a, b in ((ways, r['ways']), (turned, r['heading'])):
            for k, c in b.items():
                a[k] = [x + y for x, y in zip(a[k], c)]
        along = [x + y for x, y in zip(along, r['along'])]
    print('ways with a bend, by the distance of the starts: another way | beyond 4 with another way | with the same way')
    part = lambda c: 100 * c[1] / max(1, c[0])             # noqa: E731
    for a, b in zip(STARTS, STARTS[1:] + (99,)):
        o, s = ways[a, True], ways[a, False]
        print('  %4g to %-4g %6d ways  %5.1f %% | %5.1f %% | %5.1f %%' % (a, b, o[0] + s[0], 100 * o[0] / max(1, o[0] + s[0]), part(o), part(s)))
    more = sum(turned[a, 'wrong'][1] - turned[a, 'wrong'][0] * part(turned[a, 'right']) / 100 for a in STARTS)
    n = sum(c[0] for c in turned.values())
    print('heading wrong by 30 degrees or more: %.1f %% of the ways, adds %.1f %% to the distance after 3 s' % (
        100 * sum(turned[a, 'wrong'][0] for a in STARTS) / max(1, n), 100 * more / max(1e-9, sum(c[1] for c in turned.values()))))
    print('same way: %.0f %% of the squared distance lies along the way' % (100 * along[0] / max(1e-9, sum(along))))


def story(host, client, uid, a=0., b=1e9):
    names = ((WALK, 'walk'), (TURNS, 'turn'), (IDLE, 'idle'), (ATTACK, 'attack'), (TOWALK, 'to walk'), (CHECK, 'check place'))
    A, B, last = host.rows(uid), client.rows(uid), [None, None]
    for t in sorted(set(A) | set(B)):
        s, news = (t - host.t[0]) / 10, []
        if not a <= s <= b:
            continue
        for i, (r, c) in enumerate(((A.get(t), host), (B.get(t), client))):
            if not r:
                continue
            u, o, last[i] = c.units[uid], last[i], r
            if not o or o[ST] < 0:
                continue
            if r[ST] != o[ST]:
                p, n = u.states[o[ST]], u.states[r[ST]]
                if p[TAG] != n[TAG]:
                    news.append('%s: %s' % ('HC'[i], ', '.join(w for m, w in names if n[TAG] & m)))
                if math.hypot(p[GX] - n[GX], p[GZ] - n[GZ]) > .01:
                    news.append('%s: goal %.2f %.2f' % ('HC'[i], n[GX], n[GZ]))
            if r[WAY] != o[WAY]:
                p = u.ways[r[WAY]][2]
                news.append('%s: way of %d [%s]' % ('HC'[i], len(p) // 2, ', '.join('%.1f %.1f' % p[j:j + 2] for j in range(0, min(12, len(p)), 2))))
        if news or t % 5 == 0:
            f = ['%8.2f %8.2f %5.0f %s' % (r[X], r[Z], r[DIR], 'on ' if r[MODE] else 'off') if r else '-' * 27 for r in (A.get(t), B.get(t))]
            print('%6.1f %s |%s | %s  %s' % (s, *f, '%5.2f' % apart(A[t], B[t]) if t in A and t in B else '    -', ' / '.join(news)))


def work(a):
    what, name, i, args = a
    raw = RAW / ('m-' + name)
    until = json.loads((raw / 'meta.json').read_text())['marks']['calm']       # the walk home is not looked at
    client = Copy(raw / ('way%d.bin' % i), until)
    if what == 'steps':
        return steps(client)
    host = Copy(raw / 'way0.bin', until)
    if what == 'causes':
        return crossings(host, client, args)
    return {'stops': stops, 'plans': plans, 'chain': chain}[what](host, client)


def main(a):
    if len(a) < 2 or a[0] not in ('causes', 'stops', 'steps', 'plans', 'chain', 'story'):
        raise SystemExit(__doc__)
    what, name = a[:2]
    if what == 'story':
        c = [Copy(RAW / ('m-' + name) / ('way%d.bin' % i)) for i in (0, int(a[2]))]
        return story(*c, int(a[3]), *map(float, a[4:6]))
    n = len(list((RAW / ('m-' + name)).glob('way*.bin')))
    L = [float(x) for x in a[2:]] or [1.5, 4, 16]
    copies = range(0 if what == 'steps' else 1, n)
    try:                                                   # a match may run beside: it goes first
        import psutil
        psutil.Process().nice(psutil.BELOW_NORMAL_PRIORITY_CLASS)
    except (ImportError, AttributeError):
        pass
    with mp.Pool(min(3, len(copies))) as pool:
        got = pool.map(work, [(what, name, i, L) for i in copies], 1)
    if what == 'causes':
        for i, r in zip(copies, got):
            print('client %d, %% of the time beyond' % i, ', '.join('%s: %.2f' % x for x in r[1].items()))
        for l in L:
            E = [e for r in got for e in r[0][l]]
            over = collections.Counter()
            for e in E:
                over[e['why']] += e['over']
            print('beyond %g: %d times, %.0f unit seconds on %d clients' % (l, len(E), sum(over.values()) / 10, len(copies)))
            for w, v in over.most_common():
                p = sorted(e['peak'] for e in E if e['why'] == w)
                print('  %5.1f %% of the time, %5d times, farthest %5.1f (median)  %s' % (100 * v / sum(over.values()), len(p), p[len(p) // 2], w))
                q = [e for e in E if e['why'] == w and 'starts' in e]
                if q:
                    print('         of these ways begin', ', '.join('%s: %.0f %%' % (n, 100 * sum(e['over'] for e in q if a <= e['starts'] < b) / v) for n, a, b in (
                        ('< 0.05 apart', 0, .05), ('0.05 to 0.2', .05, .2), ('0.2 to 1', .2, 1), ('1 to 2', 1, 2), ('more', 2, 1e9))))
    elif what == 'chain':
        print_chain(got)
    else:
        for i, r in zip(copies, got):
            if what == 'plans':
                print('client', i)
                for k in sorted(r):
                    print('   %6d ways, others %5.1f %%  %s' % (r[k][0], 100 * r[k][1] / r[k][0], k))
            else:
                print('copy' if what == 'steps' else 'client', i, r)


if __name__ == '__main__':
    main(sys.argv[1:])
