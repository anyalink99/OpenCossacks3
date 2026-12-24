"""What a match showed: the files of sampler.lpr of all copies, compared with the host's; see desync.py match.

  matchdata.py <raw folder>              the summary again, from the raw data (match.py --keep 1 leaves it)
  matchdata.py table <a.json> <b.json>   summaries side by side, one line for each client
  matchdata.py compare [client=N] <files>   with and without protections: mean and spread over the matches
  matchdata.py box <box1.pkl>            the package a client had in hand when a message box opened

Distances ("cells" in the labels) are units of length of the game, times in seconds of the computer's clock unless it says
game time. A client's unit is compared with the host's unit of the same unique id at the same moment of the clock."""
import bisect
import collections
import json
import math
import multiprocessing as mp
import pickle
import re
import struct
import sys
from pathlib import Path

REC = struct.Struct('<iffiIiffhhBBBB')     # uid x z hp tag sto sx sz squad id player country flags order
EVENT = struct.Struct('<iiiiffIi')         # kind uid i1 i2 x z tag i3
SENDER = struct.Struct('<IIq')
WALK, ATTACK = 1 << 4, 1 << 7
NEW, DEAD, GONE, ORDER, WALKS, SECOND, JUMP = 1, 2, 3, 4, 5, 6, 7
UID, X, Z, HP, TAG, STO, SX, SZ, SQUAD, ID, PL, CID, FLAGS, OTYPE = range(14)


class Look:
    """one file of the sampler: the ticks, and the places of the full looks in the file"""

    def __init__(self, path):
        self.path = path
        d = Path(path).read_bytes()
        self.d, self.ticks, self.full, self.events, self.exit = d, [], [], [], None
        p, n = 0, len(d)
        while p + 4 <= n:
            c = d[p]
            try:
                if c == ord('T'):
                    t, took, gt, frames, dts, dtm, gap, nxt, ns = struct.unpack_from('<dddidddii', d, p + 4)
                    p += 4 + 60 + 0
                    send = [SENDER.unpack_from(d, p + i * 16) for i in range(ns)]
                    p += ns * 16
                    ne = struct.unpack_from('<i', d, p)[0]
                    p += 4
                    if p + ne * EVENT.size > n:
                        break
                    self.events += [(t,) + e for e in EVENT.iter_unpack(d[p:p + ne * EVENT.size])]
                    p += ne * EVENT.size
                    self.ticks.append((t, took, gt, frames, dts, dtm, gap, nxt, {s[0]: (s[1], s[2]) for s in send}))
                elif c == ord('F'):
                    t, took, gt, nxt, k = struct.unpack_from('<dddii', d, p + 4)
                    p += 36
                    if p + k * REC.size > n:
                        break
                    self.full.append((t, gt, nxt, p, k))
                    p += k * REC.size
                elif c == ord('X'):
                    self.exit = struct.unpack_from('<di', d, p + 4)
                    break
                else:
                    raise ValueError('bad block %d at %d' % (c, p))
            except struct.error:                              # the file was cut off
                break

    def units(self, i):
        t, gt, nxt, p, k = self.full[i]
        return {r[0]: r for r in REC.iter_unpack(self.d[p:p + k * REC.size])}


def pct(v, q):
    v = sorted(v)
    return round(v[min(len(v) - 1, int(len(v) * q))], 3) if v else None


def spread(v):
    return {'n': len(v), 'median': pct(v, .5), 'p90': pct(v, .9), 'p99': pct(v, .99), 'max': pct(v, 1)}


def share(a, b, digits=2):
    return round(100 * a / b, digits) if b else None


def through(sites, old, new, bset, out):
    """notes who crossed the line of a palisade between two looks of one copy: out[site] = {uid: does a piece of the
    palisade stand there}, the gate itself left out"""
    for k, s in enumerate(sites):
        z = s['gz']
        here = [x[X] - s['gx'] for x in new.values() if x[CID] * 1000 + x[ID] in bset and not x[FLAGS] & 1 and
                abs(x[Z] - z) < .8 and abs(x[X] - s['gx']) < 10]
        for u, x in new.items():
            w = old.get(u)
            if w is None or (w[Z] - z) * (x[Z] - z) >= 0:
                continue
            at = w[X] + (x[X] - w[X]) * (z - w[Z]) / (x[Z] - w[Z]) - s['gx']
            if abs(at) < 8.5:
                out[k].setdefault(u, abs(at) > 2 and any(abs(b - at) < .3 for b in here))


def jumps(events, speed, t0, t1):
    """places that changed between two looks (0.2 s) by more than the unit can run in that game time: what the player sees
    as a jump. Counted by the cells beyond what the speed allows"""
    far, who = [], set()
    for e in events:
        if e[1] == JUMP and t0 <= e[0] <= t1 and e[4] in speed:
            over = e[5] - speed[e[4]] * max(e[6], 0)
            if over > .5 + .5 * speed[e[4]] * max(e[6], 0):
                far.append(over)
                who.add(e[2])
    return {'all': len(far), '> 1': sum(x > 1 for x in far), '> 4': sum(x > 4 for x in far), 'units': len(who),
            'median': pct(far, .5), 'max': pct(far, 1)}


def steady(series, length):
    """the battle without the times after a stall: when a copy was more than 0.3 s of game time apart, that second and the
    next 20 are left out. The computer itself can stall all copies (another match beside), which no protection changes"""
    out, bad = collections.Counter(), -99
    for s in series:
        if not 0 <= s[0] <= length:
            continue
        if abs(s[9]) > .3:
            bad = s[0]
        if s[0] - bad <= 20:
            out['left out'] += 1
            continue
        out['seconds'] += 1
        for k, v in zip(('n', '> 1', '> 4', '> 16', 'hit points differ'), s[1:6]):
            out[k] += v
    r = {k: share(out[k], out['n'], 3) for k in ('> 1', '> 4', '> 16', 'hit points differ')}
    return dict(r, **{'seconds': out['seconds'], 'seconds left out': out['left out']})


def near_buildings(looks, bset, sites, known):
    """the cells less than 5 from a building (not of a palisade); KNOWN keeps the cells of each building"""
    out = set()
    for u, x in looks.items():
        if x[CID] * 1000 + x[ID] in bset and not x[FLAGS] & 1:
            if u not in known:
                known[u] = () if any(gate_near(s, x) for s in sites) else {
                    (int(x[X]) + i, int(x[Z]) + k) for i in range(-5, 6) for k in range(-5, 6)}
            out.update(known[u])
    return out


def gate_near(s, x):
    return abs(x[X] - s['gx']) < 13 and abs(x[Z] - s['gz']) < 5


def client(args):
    """one client against the host; the numbers of the battle and of the last look"""
    raw, i, meta, blds = args
    raw = Path(raw)
    H, C = Look(raw / 'look0.bin'), Look(raw / ('look%d.bin' % i))
    m = meta['marks']
    t0, t1, t2 = m['battle'], m['calm'], m.get('end', m['calm'] + 1)
    ct = [f[0] for f in C.full]
    S = collections.Counter()
    since, runs, series, castle = {}, [], [], collections.defaultdict(list)
    dead_on = {'host': {}, 'client': {}}          # uid -> first look at which only this copy had it dead or gone
    ghosts = {'host': [], 'client': []}
    pairs, last, bset = 0, None, set(blds)
    sites, before = meta.get('sites', []), None
    passed = {'h': [{} for _ in sites], 'c': [{} for _ in sites]}
    drift, standing, bmax = [], [], collections.Counter()
    ran, gone = collections.defaultdict(list), None
    where, known, aim, blows = collections.Counter(), {}, collections.Counter(), collections.Counter()
    aims, apart = collections.Counter(), {}
    for a, (t, gt, nxt, _, _) in enumerate(H.full):
        if t < t0 - 1 or t > t2 + .5:
            continue
        j = bisect.bisect_left(ct, t - .1)
        if j >= len(ct) or abs(ct[j] - t) > .15:
            S['looks without a partner'] += 1
            continue
        h, c = H.units(a), C.units(j)
        pairs += 1
        fight = t0 <= t <= t1
        if before:
            through(sites, before[0], h, bset, passed['h'])
            through(sites, before[1], c, bset, passed['c'])
            for who, look, prev in (('host', h, before[0]), ('here', c, before[1])):
                for u, x in look.items():                     # who aims at a castle, and does it lose hit points then
                    if x[STO] in meta['castles'] and not x[FLAGS] & 1 and x[STO] in look and x[STO] in prev:
                        less = look[x[STO]][HP] < prev[x[STO]][HP]
                        aim[who, 'order %d, tag %06x' % (x[OTYPE], x[TAG]), less] += 1
            for u, x in h.items():                            # how fast each type of unit runs, on the host
                w = before[0].get(u)
                if w and x[TAG] & w[TAG] & WALK and gt > gone and u % 4 == 0:
                    ran[x[CID] * 1000 + x[ID]].append(math.hypot(x[X] - w[X], x[Z] - w[Z]) / (gt - gone))
        before, gone = (h, c), gt
        row = collections.Counter()
        close = near_buildings(h, bset, sites, known) if fight else ()
        for u, x in h.items():
            y = c.get(u)
            hd = x[FLAGS] & 1
            if y is None or (y[FLAGS] & 1) != hd:
                who = 'host' if hd else 'client'
                if y is None and hd:                          # dying: removed at different moments
                    continue
                dead_on[who].setdefault(u, t)
                row['only dead on ' + who] += 1
                continue
            for who in ('host', 'client'):
                if u in dead_on[who]:
                    ghosts[who].append(t - dead_on[who].pop(u))
            if hd:
                continue
            if x[PL] != y[PL] or x[CID] != y[CID] or x[ID] != y[ID]:
                row['owner' if x[ID] == y[ID] and x[CID] == y[CID] else 'type'] += 1
                S['owner or type'] += 1
                continue
            if x[CID] * 1000 + x[ID] in bset:
                row['buildings'] += 1
                if x[HP] != y[HP]:
                    row['bhp'] += 1
                    d = abs(x[HP] - y[HP])
                    bmax[u] = max(bmax[u], d)
                if u in meta['castles']:
                    castle[u].append((round(t - t0, 1), x[HP], y[HP]))
                continue
            if fight and x[TAG] & y[TAG] & ATTACK:                # a client hits its own target, however far that is
                blows['all'] += 1
                if x[STO] != y[STO]:
                    k = 'no target here' if not y[STO] else 'no target on the host' if not x[STO] else 'another target here'
                    blows[k] += 1
                    z = c.get(y[STO])
                    if x[STO] and z and math.hypot(z[X] - y[X], z[Z] - y[Z]) > 8:
                        blows['another target, over 8 cells away'] += 1
            d = math.hypot(x[X] - y[X], x[Z] - y[Z])
            if fight:
                k = ('same target' if x[STO] else 'no target on both') if x[STO] == y[STO] else \
                    'no target here' if not y[STO] else 'no target on the host' if not x[STO] else 'another target'
                if x[STO] != y[STO]:
                    apart[u] = t
                late = t - apart.get(u, -99) <= 5
                aims[k, 'n'] += 1
                aims[k, '> 1'] += d > 1
                aims[k, '> 4'] += d > 4
                aims['all', 'n'] += 1
                aims['all', '> 4'] += d > 4
                aims['all', 'other target in the last 5 s'] += late
                if d > 4 and u not in since:                      # it has just come away from its place
                    aims['come away', 'n'] += 1
                    aims['come away', 'other target in the last 5 s'] += late
            w = 'walk' if x[TAG] & WALK else 'stand'
            row['n'] += 1
            row['n ' + w] += 1
            row['both stand'] += not (x[TAG] | y[TAG]) & WALK
            if d > 1:
                row['1'] += 1
                row['1 ' + w] += 1
                if d > 4:
                    row['4'] += 1
                    row['4 ' + w] += 1
                    row['4 both stand'] += not (x[TAG] | y[TAG]) & WALK
                    if u not in since:
                        since[u] = t
                    if d > 16:
                        row['16'] += 1
                        row['16 ' + w] += 1
            if d <= 4 and u in since:
                runs.append(t - since.pop(u))
            if fight:
                # where units are away from their place; and two copies that lead a unit to the same goal by other ways
                goal = math.hypot(x[SX] - x[X], x[SZ] - x[Z])
                k = 'at a gate or palisade' if any(gate_near(s, x) for s in sites) else \
                    'at a building' if (int(x[X]), int(x[Z])) in close else \
                    'open, long way' if w == 'walk' and goal > 25 else 'open, walking' if w == 'walk' else 'open, standing'
                where[k, 'n'] += 1
                where[k, '> 1'] += d > 1
                where[k, '> 4'] += d > 4
                if x[TAG] & y[TAG] & WALK and goal > 4 and abs(x[SX] - y[SX]) + abs(x[SZ] - y[SZ]) < .02:
                    k = 'same goal, long way' if goal > 25 else 'same goal, short way'
                    beside = abs((y[X] - x[X]) * (x[SZ] - x[Z]) - (y[Z] - x[Z]) * (x[SX] - x[X])) / goal
                    where[k, 'n'] += 1
                    where[k, '> 1'] += d > 1
                    where[k, '> 4'] += d > 4
                    where[k, 'beside > 1'] += beside > 1
                    where[k, 'beside > 3'] += beside > 3
                drift.append(d) if not pairs % 5 else None
            if x[HP] != y[HP]:
                row['hp'] += 1
                row['hpsum'] += abs(x[HP] - y[HP])
            if (x[SQUAD] >= 0) != (y[SQUAD] >= 0) or x[SQUAD] != y[SQUAD]:
                row['squad'] += 1
        for u, y in c.items():
            if u not in h and not y[FLAGS] & 1:               # gone on the host, alive here
                row['only dead on host'] += 1
                dead_on['host'].setdefault(u, t)
        for u in [u for u in since if u not in h or u not in c]:
            del since[u]
        for u in [u for u in dead_on['host'] if u not in c]:
            ghosts['host'].append(t - dead_on['host'].pop(u))
        for u in [u for u in dead_on['client'] if u not in h]:
            ghosts['client'].append(t - dead_on['client'].pop(u))
        row['next'], row['dt'] = C.full[j][2] - nxt, C.full[j][1] - gt
        for k, v in row.items():
            if k not in ('next', 'dt'):
                S[('fight ' if fight else 'calm ') + k] += v
        series.append((round(t - t0, 1), row['n'], row['1'], row['4'], row['16'], row['hp'], row['only dead on host'],
                       row['only dead on client'], row['next'], round(row['dt'], 2), row['type'] + row['owner'], row['squad'],
                       row['bhp']))
        last = row
    # deaths by the events of every look (0.2 s): when does the client's unit die after the host's
    hd, cd = {}, {}
    for L, out in ((H, hd), (C, cd)):
        for e in L.events:
            if e[1] == DEAD or (e[1] == GONE and not e[3]):
                out.setdefault(e[2], e[0])
    in_time = [u for u, t in hd.items() if t0 <= t <= t2]
    lag = [cd[u] - hd[u] for u in in_time if u in cd]
    never = [u for u in in_time if u not in cd]
    # the deaths that came late and the jumps on the host, one by one: when, which type, where
    names = meta.get('names', {})
    first = {}
    for e in H.events:
        if e[1] == DEAD:
            first.setdefault(e[2], (names.get(e[4], e[4]), round(e[5], 1), round(e[6], 1), '%08x' % e[7]))
    late = [[round(hd[u] - t0, 1), round(cd[u] - hd[u], 1), u, first.get(u)] for u in in_time if u in cd and cd[u] - hd[u] > 1]
    wrong = [u for u, t in cd.items() if t0 <= t <= t2 and u not in hd]
    r = {'looks': pairs, 'deaths': {'host': len(in_time), 'delay': spread(lag), 'later than 1 s': sum(x > 1 for x in lag),
                                    'never on the client': len(never), 'only on the client': len(wrong),
                                    'dead on the host only, looks (s)': spread(ghosts['host']),
                                    'dead on the client only, looks (s)': spread(ghosts['client']),
                                    'still at the end': {k: len(v) for k, v in dead_on.items()}}}
    for part in ('fight', 'calm'):
        g = lambda k: S[part + ' ' + k]   # noqa: E731
        r[part] = {'units': round(g('n') / max(1, sum(1 for s in series if (0 <= s[0] <= t1 - t0) == (part == 'fight')))),
                   'share walking': share(g('n walk'), g('n'))}
        for lim in ('1', '4', '16'):
            r[part]['> ' + lim] = share(g(lim), g('n'))
            r[part]['> %s standing' % lim] = share(g(lim + ' stand'), g('n stand'))
            r[part]['> %s walking' % lim] = share(g(lim + ' walk'), g('n walk'))
        r[part].update({'> 4, both stand': share(g('4 both stand'), g('both stand')), 'hit points differ': share(g('hp'), g('n')),
                        'mean difference where they differ': round(g('hpsum') / g('hp'), 1) if g('hp') else 0,
                        'buildings with other hit points': share(g('bhp'), g('buildings')),
                        'other squad': share(g('squad'), g('n')), 'other owner': g('owner'), 'other type': g('type')})
    if last:
        n = last['n']
        r['end'] = {'units': n, '> 1': share(last['1'], n), '> 4': share(last['4'], n), '> 16': share(last['16'], n),
                    '> 4 count': last['4'], 'both stand and > 4': last['4 both stand'],
                    'hit points differ': share(last['hp'], n), 'buildings with other hit points': last['bhp'],
                    'alive on the client only': last['only dead on host'], 'dead on the client only': last['only dead on client'],
                    'other owner': last['owner'], 'other type': last['type'], 'other squad': last['squad'],
                    'next id': last['next'], 'game time': round(last['dt'], 2)}
    r['distance'] = spread(drift)
    r['steady'] = steady(series, t1 - t0)
    r['where'] = {}
    for k, what in sorted(where):
        r['where'].setdefault(k, {})[what] = where[k, what] if what == 'n' else share(where[k, what], where[k, 'n'])
    speed = {k: pct(v, .98) for k, v in ran.items() if len(v) > 20 and k not in bset}
    r['late deaths: s, delay, id, type and place'] = sorted(late)[:40]
    over = [(int(e[0] - t0), names.get(e[4], e[4])) for e in H.events if e[1] == JUMP and t0 <= e[0] <= t1 and e[4] in speed and
            e[5] - speed[e[4]] * max(e[6], 0) > .5 + .5 * speed[e[4]] * max(e[6], 0)]
    r['jumps on the host: second and type'] = collections.Counter('%d s %s' % x for x in over).most_common(12)
    r['jumps'] = {'here': jumps(C.events, speed, t0, t1), 'on the host': jumps(H.events, speed, t0, t1),
                  'fastest unit, cells per game second': max(speed.values(), default=None)}
    r['away > 4 for (s)'] = dict(spread(runs), still=len(since))
    r['buildings: largest difference of hit points'] = {str(u): v for u, v in bmax.most_common(6)}
    r['palisades'] = [{'through on the host': len(a), 'through here': len(b), 'not the same units': len(set(a) ^ set(b)),
                       'where a piece stands, host and here': [sum(q.values()) for q in (a, b)]}
                      for a, b in zip(passed['h'], passed['c'])]
    r['castles'] = {}
    for u, v in castle.items():
        d = [abs(a - b) for _, a, b in v]
        r['castles'][str(u)] = {'player': meta['castles'].index(u), 'hp first': v[0][1], 'hp last host': v[-1][1],
                                'hp last client': v[-1][2], 'looks that differ': share(sum(x > 0 for x in d), len(d)),
                                'mean difference': round(sum(d) / len(d), 1), 'max difference': max(d),
                                'max after 5 s': max([min(d[k:k + 5]) for k in range(max(1, len(d) - 4))])}
    r['units that aim at a castle (looks); it lost hit points'] = [
        [who, what, less, k] for (who, what, less), k in aim.most_common(24)]
    r['units that attack on both copies (looks)'] = dict(blows)
    r['target and place'] = {}
    for k, what in aims:
        r['target and place'].setdefault(k, {})[what] = aims[k, what] if what == 'n' else share(aims[k, what], aims[k, 'n'])
    for k, v in r['target and place'].items():
        if k not in ('all', 'come away'):
            v['share of all units'] = share(v['n'], aims['all', 'n'])
            v['share of the units > 4 away'] = share(aims[k, '> 4'], aims['all', '> 4'])
    r['next id'] = {'largest': max([abs(s[8]) for s in series], default=0), 'end': series[-1][8] if series else None}
    r['game time'] = {'least': min([s[9] for s in series], default=0), 'most': max([s[9] for s in series], default=0),
                      'end': series[-1][9] if series else None}
    return i, r, series, {str(u): v for u, v in castle.items()}


def follow(meta, raw):
    """the move orders of every player: on the host, walking on the host, walking on the client that gave them"""
    looks = [Look(raw / ('look%d.bin' % i)) for i in range(meta['players'])]
    H = collections.defaultdict(list)
    for e in looks[0].events:
        H[e[2]].append(e)
    out = {}
    for p, L in enumerate(looks):
        # what the copy did, one after another. A squad button also writes moves into the units (their new places), so a
        # move counts only when the last thing done was a click and nothing else ended just before
        did = sorted((o['a'], o['b'], o['kind'] in ('move', 'retreat', 'gateway', 'home')) for o in meta['orders']
                     if o['copy'] == p and o['kind'] != 'facts')
        starts = [d[0] for d in did]
        mine = collections.defaultdict(list)
        for e in L.events:
            mine[e[2]].append(e)
        n = has = walk = cwalk = behind = 0
        late, w, cw = [], [], []
        for u, es in mine.items():
            given = []
            for e in es:
                if e[1] == ORDER and e[3] == 1 and e[4] == p:
                    k = bisect.bisect_right(starts, e[0] + .01) - 1
                    if k >= 0 and did[k][2] and e[0] <= did[k][1] + .45 and (
                            not k or did[k - 1][2] or did[k - 1][1] < e[0] - .45):
                        given.append(e)
            for q, e in enumerate(given):
                end = given[q + 1][0] if q + 1 < len(given) else e[0] + 30
                dead = min([x[0] for x in H[u] if x[1] in (DEAD, GONE)], default=1e18)
                if dead < e[0] + 3 or end < e[0] + 2:
                    continue
                n += 1
                same = lambda x: abs(x[5] - e[5]) < .01 and abs(x[6] - e[6]) < .01   # noqa: E731
                a = [x[0] for x in H[u] if x[1] in (ORDER, SECOND) and x[3] == 1 and same(x) and e[0] - .3 <= x[0] <= end + .3]
                b = [x[0] for x in H[u] if x[1] == WALKS and math.hypot(x[5] - e[5], x[6] - e[6]) < 1 and e[0] - .3 <= x[0] <= end]
                c = [x[0] for x in es if x[1] == WALKS and math.hypot(x[5] - e[5], x[6] - e[6]) < 1 and e[0] - .3 <= x[0] <= end]
                behind += bool(a) and not any(x[1] == ORDER and x[0] == a[0] and same(x) for x in H[u])
                if a or b:
                    has += 1
                    late.append(max(0, (a or b)[0] - e[0]))
                if b:
                    walk += 1
                    w.append(max(0, b[0] - e[0]))
                if c:
                    cwalk += 1
                    cw.append(max(0, c[0] - e[0]))
        out[str(p)] = {'unit orders': n, 'not seen on the host': n - has, 'behind an order of the host itself': behind,
                       'never walked on the host': has - walk,
                       'walked on the player\'s copy': cwalk, 'on the host after (s)': spread(late),
                       'host walks after (s)': spread(w), 'player sees it walk after (s)': spread(cw),
                       'held up over 3 s': share(sum(x > 3 for x in w), len(w))}
    return out


def one_copy(args):
    """frames, stalls, packages of one copy"""
    raw, i, meta = args
    L = Look(Path(raw) / ('look%d.bin' % i))
    m = meta['marks']
    r = {}
    for part, a, b in (('spawn', m['built'], m['spawned']), ('fight', m['battle'], m['calm']), ('calm', m['calm'], m.get('end', m['calm']))):
        k = [x for x in L.ticks if a <= x[0] <= b]
        if len(k) < 2:
            continue
        n = sum(x[3] for x in k)
        r[part] = {'frame ms mean': round(1000 * sum(x[4] for x in k) / n, 1) if n else None,
                   'p90 of the longest in 0.2 s': pct([1000 * x[6] for x in k], .9), 'longest ms': round(1000 * max(x[6] for x in k)),
                   'stalls over 1 s': sum(x[6] > 1 and k[q + 1][6] < x[6] for q, x in enumerate(k[:-1])),
                   'game time': round(k[-1][2] - k[0][2], 1), 'seconds': round(k[-1][0] - k[0][0], 1)}
        kb = {}
        for s in k[-1][8]:
            n0 = k[0][8].get(s, (0, 0))
            kb[str(s)] = round((k[-1][8][s][1] - n0[1]) / (k[-1][0] - k[0][0]) / 1000, 2)
        r[part]['packages kB/s by sender'] = kb
        r[part]['look ms'] = round(1000 * sum(x[1] for x in k) / len(k), 1)
    if L.ticks:
        r['replay MB'] = round(sum(b for _, b in L.ticks[-1][8].values()) / 1e6, 2)
        r['units made'] = L.ticks[-1][7]
    r['ended'] = L.exit
    return r


def verify(raw, n):
    """the sampler against the script's own list (net.py objects) of the same paused game"""
    f, out = Path(raw) / 'verify.json', []
    if not f.exists():
        return None
    for i, (paused, gt, objs) in enumerate(json.loads(f.read_text())):
        L = Look(Path(raw) / ('look%d.bin' % i))
        u = L.units(len(L.full) - 1)
        script = {int(k): v for k, v in objs.items() if len(v) > 8}
        both = set(u) & set(script)
        far = max([math.hypot(u[k][X] - float(script[k][4]), u[k][Z] - float(script[k][5])) for k in both], default=0)
        out.append({'paused': paused, 'script': len(script), 'sampler': len(u), 'both': len(both),
                    'largest distance': round(far, 4),
                    'other hit points': sum(u[k][HP] != int(script[k][8].split('=')[1]) for k in both),
                    'other state': sum(u[k][TAG] != int(script[k][3]) & 0xFFFFFFFF for k in both),
                    'other owner': sum(u[k][PL] != int(script[k][0]) for k in both)})
    return out


def numbers(t):
    """{player: [six resources, squads, places used]} of a FACTS answer"""
    return {int(x.split(':')[0]): [int(v) for v in x.split(':')[1].split(',')] for x in t['res'].split(';') if ':' in x}


def memory(rows, marks, short):
    """the least that was free in the match, and what each copy took (private MB) in the menu, at the start and the end of the
    battle and at most"""
    def at(t):
        near = min(rows, key=lambda x: abs(x[0] - t))
        return [x and x[1] for x in near[3]]
    n = max(len(x[3]) for x in rows)
    out = {'least free, MB': min(x[1] for x in rows), 'least the system could promise, MB': min(x[2] for x in rows), 'ran out': short,
           'most of each copy, MB': [max([x[3][i][1] for x in rows if len(x[3]) > i and x[3][i]], default=None) for i in range(n)]}
    out.update({'each copy, %s, MB' % k: at(marks[k]) for k in ('menu', 'battle', 'calm', 'end') if k in marks})
    return out


def players_end(answers):
    """{player: {name of the number: its value on every copy, host first}}, from the answers to scripts.ENDING"""
    import scripts
    out = {}
    for i, a in enumerate(answers):
        for x in (a or {}).get('pl', '').split(';'):
            if ':' in x:
                p, v = x.split(':')
                for k, y in zip(scripts.PLAYER, v.split(',')):
                    out.setdefault(p, {}).setdefault(k, [None] * len(answers))[i] = int(y)
    return out


def summary(raw):
    raw = Path(raw)
    meta = json.loads((raw / 'meta.json').read_text())
    o, m = meta['o'], meta['marks']
    r = {'name': o['out'], 'exe': [Path(e).name for e in o['exe']], 'teams': o['teams'], 'units per player': o['units'], 'seed': o['seed'],
         'orders version': meta.get('orders version', 1), 'line': o['line'],
         'sync': o.get('sync', '').replace('none', ''), 'nations': o['nations'][:meta['players']], 'failed': meta.get('failed'), 'alive': meta['alive'],
         'game stands at the end': meta.get('stands')}
    if o.get('gamemod'):
        r['mod of the players'], r['checksums'] = o['gamemod'], meta.get('checksums')
    if meta.get('memory'):
        r['memory'] = memory(meta['memory'], m, meta.get('memory short'))
    k = ('start', 'menu', 'game', 'built', 'spawned', 'battle', 'calm', 'end')
    r['seconds of the parts'] = {b: round(m[b] - m[a], 1) for a, b in zip(k, k[1:]) if a in m and b in m}
    if 'battle' not in m or 'calm' not in m:
        return r
    types = {}
    for x in meta['types'].split(';'):
        q = x.split(':')
        if len(q) == 3:
            types[int(q[0])] = (q[1], q[2] == 'True')
    meta['castles'] = [s['castle'] for s in meta['sites']]
    meta['names'] = {k: v[0] for k, v in types.items()}
    blds = [k for k, v in types.items() if v[1]]
    n = len(o['exe'])
    with mp.Pool(min(n, 4)) as pool:
        cl = pool.map(client, [(str(raw), i, meta, blds) for i in range(1, n)])
        r['copies'] = pool.map(one_copy, [(str(raw), i, meta) for i in range(n)])
    for c, e in zip(r['copies'], o['exe']):
        c['exe'] = Path(e).name
    r['clients'] = {str(x[0]): x[1] for x in cl}
    (raw / 'series.json').write_text(json.dumps({'columns': [
        's', 'units', '>1', '>4', '>16', 'hp', 'dead on host only', 'dead on client only', 'next id', 'game time',
        'type or owner', 'squad', 'building hp'], 'clients': {str(x[0]): x[2] for x in cl},
        'castles: s, hit points on the host, here': {str(x[0]): x[3] for x in cl}}))
    r['orders'] = follow(meta, raw)
    given = collections.Counter((x['copy'], x['kind']) for x in meta['orders'])
    r['orders given'] = {str(c): {k: v for (d, k), v in sorted(given.items()) if d == c} for c in range(n)}
    r['orders planned'], r['script errors'] = meta['planned'], sum('error' in x['r'] for x in meta['orders'])
    r['longest wait for an order (s)'] = round(max([x['b'] - x['a'] for x in meta['orders']], default=0), 2)
    r['boxes'] = [dict(b, t=round(b['t'] - m['battle'], 1)) for b in meta.get('boxes', [])]
    r['short orders'] = []
    for f in sorted(raw.glob('box*.pkl')):
        i, got = pickle.loads(f.read_bytes())
        if i == 0:
            r['short orders'] += [[k, m] for k, _, m in short_orders(got) if any(x[2] < x[1] for x in m)]
    r['logs'] = meta.get('logs')
    r['protections'] = meta.get('guard')
    r['log_first'] = [{k: [re.sub(r'[A-Za-z]:\\\S*\\', '', t)[:200] for t in v if 'FileStreamExists' not in t] for k, v in x.items()}
                      for x in meta.get('log_first') or []]
    if meta.get('facts_end'):
        f = [numbers(x) if x else {} for x in meta['facts_end']]
        r['resources at the end, largest difference'] = {
            str(i): max([abs(a - b) for p in f[0] for a, b in zip(f[0][p][:6], f[i][p][:6])]) if f[i] and f[0] else None
            for i in range(1, n)}
        r['squads at the end'] = [{str(p): v[6] for p, v in x.items()} for x in f]
    if meta.get('players_end'):
        r['players at the end'] = players_end(meta['players_end'])
    if meta.get('players_over'):
        r['players after the surrender'] = players_end(meta['players_over'])
    r['sampler against script'] = verify(raw, n)
    c = [x for x in meta.get('cpu') or [] if isinstance(x, (int, float))]      # older matches: a list of wrong values
    r['load of the computer, %'] = round(sum(c) / len(c), 1) if c else None
    r['copies of other matches beside'] = meta.get('other copies')
    s = meta['cost'].get('spawn', [])
    if s:
        r['spawn'] = {'units': sum(a for a, _ in s), 'calls': len(s), 'seconds': round(sum(b for _, b in s), 1),
                      'longest call': max(b for _, b in s)}
    r['squads made'] = meta.get('squads')
    r['bad lines'] = {f.stem[5:] or 'one copy': relay([json.loads(x) for x in f.read_text().splitlines()], m)
                      for f in sorted(raw.glob('relay*.jsonl'))}
    return r


def relay(rows, m):
    """what a line did during the battle: ROWS of the log of relay.py, M the marks of the match"""
    v = [x for x in rows if m['battle'] <= x[0] <= m['calm']]
    if len(v) < 2:
        return None
    d = v[-1][0] - v[0][0]
    out = {'kB/s up, down': [round((v[-1][k] - v[0][k]) / d / 1000, 2) for k in (1, 2)],
           'largest queue kB up, down': [round(max(x[k] for x in v) / 1000, 1) for k in (3, 4)],
           'queue kB at the end up, down': [round(v[-1][k] / 1000, 1) for k in (3, 4)]}
    if len(v[0]) > 5:                                      # the longest of each second
        for k, name in ((5, 'up'), (6, 'down')):
            t = sorted(x[k] for x in v if x[k])
            if t:
                out['ms in the line, ' + name] = {'median': t[len(t) // 2], 'p90': t[int(.9 * len(t))], 'max': t[-1]}
    return out


def show(r):
    print('== %s: %s, %s, %d per player, line %s%s' % (r['name'], ','.join(Path(e).stem for e in r['exe']), r['teams'],
          r['units per player'], r['line'], ' FAILED ' + r['failed'] if r['failed'] else ''),
          '| copies that stand at the end: %s' % r['game stands at the end'])
    if 'clients' not in r:
        return
    print('   load of the computer', r['load of the computer, %'], 'spawn', r.get('spawn'), 'parts', r['seconds of the parts'])
    for i, c in enumerate(r['copies']):
        f = c.get('fight', {})
        print('   copy %d %-22s frame %s ms, longest %s, game time %s in %s s, kB/s %s, replay %s MB' % (
            i, c['exe'], f.get('frame ms mean'), f.get('longest ms'), f.get('game time'), f.get('seconds'),
            f.get('packages kB/s by sender'), c.get('replay MB')))
    for i, c in r['clients'].items():
        f, e, d = c['fight'], c.get('end', {}), c['deaths']
        print('   client %s: fight, %d units: >1 %s %% >4 %s %% >16 %s %% (standing >4 %s, walking %s), hp differ %s %%; away for %s'
              % (i, f['units'], f['> 1'], f['> 4'], f['> 16'], f['> 4 standing'], f['> 4 walking'], f['hit points differ'],
                 c['away > 4 for (s)']))
        print('      deaths %d, delay %s, never %d, only here %d | next id %s | game time %s' % (
            d['host'], d['delay'], d['never on the client'], d['only on the client'], c['next id'], c['game time']))
        print('      palisades', c['palisades'])
        print('      castles', c['castles'])
        print('      end', e)
    for p, x in r['orders'].items():
        print('   orders of player', p, x)
    if r['sampler against script']:
        print('   sampler against script', r['sampler against script'])
    print('   boxes', r['boxes'], 'logs', r['logs'])


COLUMNS = (('match', lambda r, i, c: r['name']), ('sync', lambda r, i, c: r.get('sync', '')), ('client', lambda r, i, c: i + ' ' + kind(r['exe'][int(i)])),
           ('units', lambda r, i, c: c['fight']['units']), ('> 1 %', lambda r, i, c: c['fight']['> 1']),
           ('> 4 %', lambda r, i, c: c['fight']['> 4']), ('> 16 %', lambda r, i, c: c['fight']['> 16']),
           ('both stand > 4 %', lambda r, i, c: c['fight']['> 4, both stand']),
           ('away median / 90 % s', lambda r, i, c: '%s / %s' % (c['away > 4 for (s)']['median'], c['away > 4 for (s)']['p90'])),
           ('end > 4', lambda r, i, c: c.get('end', {}).get('> 4 count')),
           ('deaths', lambda r, i, c: c['deaths']['host']),
           ('delay median / max s', lambda r, i, c: '%s / %s' % (c['deaths']['delay']['median'], c['deaths']['delay']['max'])),
           ('never / only here', lambda r, i, c: '%d / %d' % (c['deaths']['never on the client'], c['deaths']['only on the client'])),
           ('hp %', lambda r, i, c: c['fight']['hit points differ']),
           ('castle max', lambda r, i, c: max([v['max difference'] for v in c['castles'].values()], default=0)),
           ('owner, type at the end', lambda r, i, c: '%s, %s' % (c.get('end', {}).get('other owner'), c.get('end', {}).get('other type'))),
           ('id at the end', lambda r, i, c: c['next id']['end']),
           ('clock s', lambda r, i, c: '%s..%s' % (c['game time']['least'], c['game time']['most'])),
           ('frame ms host / here', lambda r, i, c: '%s / %s' % tuple(r['copies'][k].get('fight', {}).get('frame ms mean') for k in (0, int(i)))),
           ('kB/s', lambda r, i, c: round(sum(r['copies'][int(i)].get('fight', {}).get('packages kB/s by sender', {}).values()), 1)),
           ('boxes', lambda r, i, c: len(r['boxes'])))


def kind(exe):
    return exe if len(exe) < 12 else Path(exe).stem


def table(files):
    print('| ' + ' | '.join(k for k, _ in COLUMNS) + ' |')
    print('|' + '---|' * len(COLUMNS))
    for f in files:
        r = json.loads(Path(f).read_text())
        for i, c in r.get('clients', {}).items():
            print('| ' + ' | '.join(str(g(r, i, c)) for _, g in COLUMNS) + ' |')
        if 'clients' not in r:
            print('| %s | FAILED %s |' % (r['name'], r['failed']))


def total(d):
    return sum(d.values()) if d else None


def orders(r, k):
    v = [x[k] for p, x in r['orders'].items() if p != '0']
    return sum(v) / len(v) if v else None


def castles(c, k):
    return max([v[k] for v in c['castles'].values()], default=0)


SAME = 'same target', 'no target on both'


def AIM(c, k, what):
    return c['target and place'][k][what] or 0


BLOWS = 'units that attack on both copies (looks)'


def blow(c, k):
    return 100 * c[BLOWS].get(k, 0) / c[BLOWS]['all']


# what a match is judged by: name, value of a client (R the match, I the client, C its numbers), digits
MEASURES = (
    ('units away > 1 cell, %', lambda r, i, c: c['fight']['> 1'], 2),
    ('away > 4, %', lambda r, i, c: c['fight']['> 4'], 2),
    ('away > 16, %', lambda r, i, c: c['fight']['> 16'], 3),
    ('without stalls: away > 1, %', lambda r, i, c: c['steady']['> 1'], 2),
    ('  away > 4, %', lambda r, i, c: c['steady']['> 4'], 2),
    ('  away > 16, %', lambda r, i, c: c['steady']['> 16'], 3),
    ('  other hit points, %', lambda r, i, c: c['steady']['hit points differ'], 2),
    ('  seconds left out for stalls', lambda r, i, c: c['steady']['seconds left out'], 0),
    ('both stand and away > 4, %', lambda r, i, c: c['fight']['> 4, both stand'], 2),
    ('away > 4 lasts, median s', lambda r, i, c: c['away > 4 for (s)']['median'], 1),
    ('away > 4 lasts, 90 % s', lambda r, i, c: c['away > 4 for (s)']['p90'], 1),
    ('after the calm: away > 4, units', lambda r, i, c: c['end']['> 4 count'], 1),
    ('after the calm: both stand, away > 4', lambda r, i, c: c['end']['both stand and > 4'], 1),
    ('deaths on the host', lambda r, i, c: c['deaths']['host'], 0),
    ('death later than 1 s', lambda r, i, c: c['deaths']['later than 1 s'], 1),
    ('longest delay of a death, s', lambda r, i, c: c['deaths']['delay']['max'], 2),
    ('never dead here + only dead here', lambda r, i, c: c['deaths']['never on the client'] + c['deaths']['only on the client'], 1),
    ('units with other hit points, %', lambda r, i, c: c['fight']['hit points differ'], 2),
    ('  mean difference there', lambda r, i, c: c['fight']['mean difference where they differ'], 1),
    ('  after the calm, %', lambda r, i, c: c['end']['hit points differ'], 2),
    ('buildings with other hit points, %', lambda r, i, c: c['fight']['buildings with other hit points'], 2),
    # not the largest or the mean difference: a castle that dies falls below 2000 hit points at once (WriteDeath), and a
    # look between the fall on the host and the package on the client sees thousands for less than a second
    ('castle, longer than 5 s', lambda r, i, c: castles(c, 'max after 5 s'), 0),
    ('attackers with no target here, %', lambda r, i, c: blow(c, 'no target here'), 2),
    ('attackers with another target here, %', lambda r, i, c: blow(c, 'another target here'), 3),
    ('  over 8 cells away, looks', lambda r, i, c: c[BLOWS].get('another target, over 8 cells away', 0), 0),
    ('units with another target than on the host, %', lambda r, i, c: 100 - sum(AIM(c, k, 'share of all units') for k in SAME), 2),
    ('  of the units > 4 away, %', lambda r, i, c: 100 - sum(AIM(c, k, 'share of the units > 4 away') for k in SAME), 2),
    ('  came > 4 away within 5 s of it, %', lambda r, i, c: AIM(c, 'come away', 'other target in the last 5 s'), 1),
    ('  all units within 5 s of it, %', lambda r, i, c: AIM(c, 'all', 'other target in the last 5 s'), 1),
    ('  another target: > 4 away, %', lambda r, i, c: AIM(c, 'another target', '> 4'), 2),
    ('  no target here: > 4 away, %', lambda r, i, c: AIM(c, 'no target here', '> 4'), 2),
    ('  same target: > 4 away, %', lambda r, i, c: AIM(c, 'same target', '> 4'), 2),
    ('  no target on both: > 4 away, %', lambda r, i, c: AIM(c, 'no target on both', '> 4'), 2),
    ('palisade, not the same units', lambda r, i, c: sum(x['not the same units'] for x in c['palisades']), 0),
    ('jumps seen in the battle', lambda r, i, c: c['jumps']['here']['all'], 0),
    ('  more than 1 cell', lambda r, i, c: c['jumps']['here']['> 1'], 0),
    ('  more than 4 cells', lambda r, i, c: c['jumps']['here']['> 4'], 0),
    ('  units that jumped', lambda r, i, c: c['jumps']['here']['units'], 0),
    ('  the same count on the host', lambda r, i, c: c['jumps']['on the host']['all'], 0),
    ('gate or palisade, away > 4, %', lambda r, i, c: c['where']['at a gate or palisade']['> 4'], 2),
    ('at a building, away > 4, %', lambda r, i, c: c['where']['at a building']['> 4'], 2),
    ('open, long way, away > 4, %', lambda r, i, c: c['where']['open, long way']['> 4'], 2),
    ('open, walking, away > 4, %', lambda r, i, c: c['where']['open, walking']['> 4'], 2),
    ('open, standing, away > 4, %', lambda r, i, c: c['where']['open, standing']['> 4'], 2),
    ('same goal, long way, > 1 beside, %', lambda r, i, c: c['where']['same goal, long way']['beside > 1'], 2),
    ('same goal, long way, > 3 beside, %', lambda r, i, c: c['where']['same goal, long way']['beside > 3'], 2),
    ('same goal, short way, > 1 beside, %', lambda r, i, c: c['where']['same goal, short way']['beside > 1'], 2),
    ('same goal, short way, > 3 beside, %', lambda r, i, c: c['where']['same goal, short way']['beside > 3'], 2),
    ('orders of a client not seen on the host', lambda r, i, c: orders(r, 'not seen on the host'), 1),
    ('  held up over 3 s, %', lambda r, i, c: orders(r, 'held up over 3 s'), 2),
    ('client clock apart at most, s', lambda r, i, c: max(-c['game time']['least'], c['game time']['most']), 2),
    ('ids apart at the end', lambda r, i, c: abs(c['next id']['end']), 1),
    ('host packages, kB/s', lambda r, i, c: total(r['copies'][0]['fight']['packages kB/s by sender']), 2),
    ('  in the calm, kB/s', lambda r, i, c: total(r['copies'][0]['calm']['packages kB/s by sender']), 2),
    ('replay, MB', lambda r, i, c: r['copies'][0]['replay MB'], 2),
    ('host frame, ms', lambda r, i, c: r['copies'][0]['fight']['frame ms mean'], 2),
    ('host, longest frame ms', lambda r, i, c: r['copies'][0]['fight']['longest ms'], 0),
    ('client frame, ms', lambda r, i, c: r['copies'][int(i)]['fight']['frame ms mean'], 2),
    ('copies of another match beside', lambda r, i, c: sum(r['copies of other matches beside']) / len(r['copies of other matches beside']), 1),
    ('load of the computer, %', lambda r, i, c: r.get('load of the computer, %'), 1),
    ('message boxes', lambda r, i, c: sum(b['class'] != 'STANDS' for b in r['boxes']), 1),
    ('client: exceptions in the log', lambda r, i, c: r['logs'][int(i)].get('exception', 0), 0),
    ('seconds from the end of the battle to the last look', lambda r, i, c: r['seconds of the parts']['end'], 0),
    ('copies that stood for good', lambda r, i, c: len(r['game stands at the end'] or ()), 1),
)


def compare(files, only=None):
    """matches with and without protections, put together by the sync field and the host's exe: every measure as mean (least..most) of the
    matches, each match being the mean of its clients (ONLY: one client, so that a bad line does not hide in a mean).
    The pairs are matches with the same seed: in how many of them the protected one has the lower value"""
    got = collections.defaultdict(list)
    for f in files:
        r = json.loads(Path(f).read_text())
        if 'clients' not in r:
            print('left out:', r['name'], r['failed'])
            continue
        got[r['sync'], Path(r['exe'][0]).stem].append(r)
    if len({e for _, e in got}) == 1:                      # the host's exe is named only when there are several
        got = {s: v for (s, _), v in got.items()}
    else:
        got = {(s or 'off') + ' ' + e: v for (s, e), v in got.items()}
    names = sorted(got, key=lambda s: (s != '' and not s.startswith('off'), s))
    print('| measure | ' + ' | '.join('%s, %d matches' % (s or 'off', len(got[s])) for s in names) + ' | lower in pairs |')
    print('|---|' + '---|' * (len(names) + 1))
    for name, value, digits in MEASURES:
        cells, by_seed = [], []
        for s in names:
            v = []
            for r in got[s]:
                w = []
                for i, c in r['clients'].items():
                    try:
                        if only is None or i == only:
                            w.append(value(r, i, c))
                    except (KeyError, TypeError, IndexError):
                        pass
                w = [x for x in w if x is not None]
                if w:
                    v.append((r['seed'], sum(w) / len(w)))
            by_seed.append(v)
            x = [b for _, b in v]
            cells.append('%.*f (%.*f..%.*f)' % (digits, sum(x) / len(x), digits, min(x), digits, max(x)) if x else '-')
        pairs = ''
        if len(names) == 2:
            a, b = (collections.defaultdict(list) for _ in range(2))
            for d, v in zip((a, b), by_seed):
                for seed, x in v:
                    d[seed].append(x)
            both = [(x, y) for k in a if k in b for x, y in zip(a[k], b[k])]
            pairs = '%d of %d' % (sum(y < x for x, y in both), len(both))
            if both and all(x == y for x, y in both):
                pairs = 'equal'
        print('| %s | %s | %s |' % (name, ' | '.join(cells), pairs))


class Dump:
    """the memory of a crashed copy, kept by match.py (memory<n>.gz)"""

    def __init__(self, path):
        import gzip
        self.at, self.parts = [], []
        with gzip.open(path, 'rb') as f:
            while True:
                h = f.read(16)
                if len(h) < 16:
                    break
                a, n = struct.unpack('<QQ', h)
                self.at.append(a)
                self.parts.append(f.read(n))

    def read(self, a, n):
        out = b''
        while n > 0:
            k = bisect.bisect_right(self.at, a) - 1
            if k < 0 or a >= self.at[k] + len(self.parts[k]):
                break
            d = self.parts[k][a - self.at[k]:a - self.at[k] + n]
            out, a, n = out + d, a + len(d), n - len(d)
        return out

    def u32(self, a):
        d = self.read(a, 4)
        return struct.unpack('<I', d)[0] if len(d) == 4 else 0


def in_hand(got, i):
    """the first package of the host that copy I has not finished: a client keeps a package after it has carried it out"""
    host = [p[14:] for p in got[0][1]]
    for p in reversed(got[i][1]):
        if p[14:] in host:
            k = len(host) - 1 - host[::-1].index(p[14:])
            return host[k + 1] if k + 1 < len(host) else None
    return None


READMOVE = 11                              # the state ReadMove of a player's script


def moves(p):
    """the move orders of a client's package (without its head): (place, units announced, units written). The original
    client can announce one unit too many (port/DESYNC.md, 11.4); then the rest of the package cannot be read"""
    at = [k for k in range(len(p) - 23) if p[k] == 0 and p[k + 1] == 3 and p[k + 2] < 12 and p[k + 3] == READMOVE and
          p[k + 4] == 0 and p[k + 13] < 2 and p[k + 14] < 2 and 0 < struct.unpack_from('<i', p, k + 19)[0] < 5000]
    out = []
    for a, b in zip(at, at[1:] + [len(p)]):
        n = struct.unpack_from('<i', p, a + 19)[0]
        rest = b - a - 23                                   # the units, then a squad (0 or 2 bytes and more) and flags
        out.append((a, n, min(n, rest // 12)))
    return out


def short_orders(got):
    """a window on the host: the packages of the clients that it has not carried out, and their move orders"""
    host = {p[14:] for p in got[0][1]}
    return [(k, len(p) - 14, moves(p[14:])) for k in range(1, len(got)) for p in got[k][1] if p[14:] not in host]


def box(path):
    i, got = pickle.loads(Path(path).read_bytes())
    if i == 0:
        for k, size, m in short_orders(got):
            print('from copy %d, %d bytes not carried out by the host: move orders (place, announced, written)' % (k, size), m)
            bad = [q for q, x in enumerate(m) if x[2] < x[1]]
            if bad:
                print('   order %d of %d is too short; the orders after it, %d units, are lost' % (
                    bad[0] + 1, len(m), sum(x[2] for x in m[bad[0] + 1:])))
    p = in_hand(got, i) if i else None
    print('copy', i, 'packages of every copy', [g[0] for g in got])
    if p is None:
        print('the package in hand was not found')
        return
    print(len(p), 'bytes')
    for k in range(0, min(len(p), 1024), 32):
        print('%5d  %s  %s' % (k, p[k:k + 32].hex(' '), ''.join(chr(c) if 32 <= c < 127 else '.' for c in p[k:k + 32])))


if __name__ == '__main__':
    if sys.argv[1] == 'box':
        box(sys.argv[2])
        sys.exit()
    if sys.argv[1] == 'compare':                           # compare [client=N] files
        n = [x[7:] for x in sys.argv[2:] if x.startswith('client=')]
        compare([x for x in sys.argv[2:] if not x.startswith('client=')], n[0] if n else None)
        sys.exit()
    if sys.argv[1] == 'table':
        table(sys.argv[2:])
        sys.exit()
    x = summary(sys.argv[1])
    out = Path(__file__).resolve().parents[1] / 'desync-results' / (x['name'] + '.json')
    out.parent.mkdir(exist_ok=True)
    out.write_text(json.dumps(x, indent=1) + '\n')
    show(x)
