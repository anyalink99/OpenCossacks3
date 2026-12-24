"""What do the units do when the clock of a copy steps or its program stood still?

  clockstep.py clock NAME ...                 what the clock of each copy did in the whole match (clock.json)
  clockstep.py NAME COPY [BEFORE] [AFTER]     match.py ... --ways 1 --keep 1 --stall 30:4 --out NAME

Finds the moments at which the game time of COPY makes a step (0.5 s and more against the wall clock) and prints one line for
every second around the first of each group, this copy and the host (copy 0) side by side: units, share that moves, longest
way in a tenth of a second, changes of state, of target and of order for each 100 units, hit points lost, units made, units
more than 4 apart from the host.
"""
import collections
import json
import sys

FAR, STEP = 4.0, .5


def steps(looks, least=STEP):
    """[(wall time, size)] of the steps of the game time against the wall clock; LOOKS [(wall time, game time)]. The speed is
    the usual one of these looks, so a slightly faster or slower clock is no step"""
    rate = sorted((b[1] - a[1]) / (b[0] - a[0]) for a, b in zip(looks, looks[1:]) if b[0] > a[0])
    rate = rate[len(rate) // 2] if rate else 1.0
    out = []
    for a, b in zip(looks, looks[1:]):
        d = (b[1] - a[1]) - rate * (b[0] - a[0])
        if abs(d) >= least:
            out.append((b[0], round(d, 2)))
    return out


def halts(looks, least=1.0):
    """[(from, to)] in which the game time did not move at all"""
    out, since = [], None
    for a, b in zip(looks, looks[1:]):
        if b[1] == a[1]:
            since = a[0] if since is None else since
        else:
            if since is not None and a[0] - since >= least:
                out.append((since, a[0]))
            since = None
    return out


def clocks(rows, least=.15):
    """what the clocks of the copies did, from ROWS of clock.json [wall time, game time of each copy]: one dict for each copy.
    A step is what goes beyond the time that passed since the clock last moved (at most 1 s: more is not made up by the game)
    by more than LEAST; the clock never goes back by itself"""
    out = []
    for i in range(1, len(rows[0])):
        apart = sorted(abs(r[i] - r[1]) for r in rows)
        rate = sorted((b[i] - a[i]) / (b[0] - a[0]) for a, b in zip(rows[::20], rows[20::20]) if b[0] > a[0])
        rate = rate[len(rate) // 2] if rate else 1.4
        back, ahead, moved = [], [], rows[0]
        for a, b in zip(rows, rows[1:]):
            d = b[i] - a[i]
            if d == 0:
                continue
            if d < -.005:
                back.append((b[0], d))
            elif d - rate * min(b[0] - moved[0] + .05, 1.05) > least:
                ahead.append((b[0], d - rate * min(b[0] - moved[0], 1)))
            moved = b
        stood = halts([(r[0], r[i]) for r in rows], 2.0)
        n = len(apart)
        r = {'game seconds a second': round((rows[-1][i] - rows[0][i]) / max(rows[-1][0] - rows[0][0], .001), 3), 'apart median, s': round(apart[n // 2], 3), 'apart p95, s': round(apart[int(.95 * n)], 3), 'apart most, s': round(apart[-1], 2),
             'apart over 0.3 s, % of the time': round(100 * sum(x > .3 for x in apart) / n, 1),
             'steps back': len(back), 'largest back, s': round(max((-d for _, d in back), default=0), 2),
             'steps back over 0.1 s': sum(d < -.1 for _, d in back),
             'steps forward': len(ahead), 'largest forward, s': round(max((d for _, d in ahead), default=0), 2),
             'stood 2 s and more': len(stood), 'longest stand, s': round(max((b - a for a, b in stood), default=0), 1),
             'ends behind the host, s': round(rows[-1][1] - rows[-1][i], 2),
             'at': [round(t, 2) for t, d in sorted(back + ahead) if abs(d) > .1]}
        out.append(r)
    return out


def jumped(ticks, events, at, speed=7.0, after=.4):
    """do units jump when the clock is set? TICKS: times of the looks at a copy, EVENTS: [time of the look, cells since the
    look before] of the units that went more than one cell, AT: times of the steps of its clock. What a unit can run in the
    time between (SPEED cells a second) does not count. {'at a step' and 'else': looks, jumps over 1.5 and 3, the longest}"""
    out = {k: {'looks': 0, 'over 1.5': 0, 'over 3': 0, 'longest': 0.0} for k in ('at a step', 'else')}
    before, k, at = {}, 0, sorted(at)
    for a, b in zip(ticks, ticks[1:]):
        while k < len(at) and at[k] < a - after:
            k += 1
        kind = 'at a step' if k < len(at) and at[k] <= b else 'else'
        before[b] = b - a, kind
        out[kind]['looks'] += 1
    for t, d in events:
        if t in before:
            dt, kind = before[t]
            over = d - speed * dt
            r = out[kind]
            r['over 1.5'] += over > 1.5
            r['over 3'] += over > 3
            r['longest'] = max(r['longest'], round(over, 1))
    return out


def last_halt(looks, least=1.0):
    """since when the clock has not moved at the end of the looks, None: it goes"""
    for a in reversed(looks):
        if a[1] != looks[-1][1]:
            break
        since = a[0]
    return since if looks[-1][0] - since >= least else None


def seconds(copy, at, before, after):
    """{second from AT: Counter} of what the units of COPY do"""
    out = collections.defaultdict(collections.Counter)
    sec = [int((t - at) // 1) for t, _ in copy.looks]
    for u in copy.units.values():
        for n in range(1, len(u.k)):
            s = sec[u.k[n]]
            if not -before <= s < after:
                continue
            c = out[s]
            d = ((u.x[n] - u.x[n - 1]) ** 2 + (u.z[n] - u.z[n - 1]) ** 2) ** .5
            c['looks'] += 1
            c['moves'] += d > .005
            c['far'] = max(c['far'], d)
        if u.k and -before <= sec[u.k[0]] < after:
            out[sec[u.k[0]]]['made'] += 1
        for a, b in zip(u.states, u.states[1:]):
            s = sec[b[0]]
            if -before <= s < after:
                c = out[s]
                c['state'] += a[2] != b[2]
                c['target'] += a[3] != b[3]
                c['order'] += a[12:16] != b[12:16]
                c['lost'] += max(0, a[16] - b[16])
    looks = collections.Counter(s for s in sec)
    for s, c in out.items():
        c['units'] = c['looks'] / max(looks[s], 1)
    return out


def apart(host, copy, at, before, after):
    """{second: share of the units more than FAR from the host's, at the same wall time}"""
    n = collections.defaultdict(lambda: [0, 0])
    for uid in host.units:
        a, b = host.rows(uid), copy.rows(uid)
        for t in a.keys() & b.keys():
            s = int((t / 10 - at) // 1)
            if -before <= s < after:
                n[s][0] += 1
                n[s][1] += (a[t][0] - b[t][0]) ** 2 + (a[t][1] - b[t][1]) ** 2 > FAR * FAR
    return {s: 100 * y / x for s, (x, y) in n.items()}


def main(argv):
    import matchdata
    import ways
    if argv[0] == 'clock':
        for name in argv[1:]:
            raw = ways.RAW / ('m-' + name)
            m = json.loads((raw / 'meta.json').read_text())['marks']
            rows = [r for r in json.loads((raw / 'clock.json').read_text()) if m['battle'] <= r[0] <= m.get('end', 1e99)]
            for i, r in enumerate(clocks(rows)):
                f, at = raw / ('look%d.bin' % i), r.pop('at')
                if f.exists():
                    L = matchdata.Look(f)
                    r['jumps'] = jumped([x[0] for x in L.ticks if m['battle'] <= x[0] <= m.get('end', 1e99)],
                                        [(e[0], e[5]) for e in L.events if e[1] == matchdata.JUMP], at)
                print(name, 'host    ' if not i else 'client %d' % i, json.dumps(r))
        return
    name, i = argv[0], int(argv[1])
    before, after = (int(x) for x in (argv[2:4] + ['5', '20'][len(argv) - 2:]))
    raw = ways.RAW / ('m-' + name)
    host, copy = (ways.Copy(raw / ('way%d.bin' % k)) for k in (0, i))
    print('halts of the host (wall time from its first look):', [(round(a - host.looks[0][0], 1), round(b - a, 1)) for a, b in halts(host.looks)])
    print('halts of the copy:', [(round(a - host.looks[0][0], 1), round(b - a, 1)) for a, b in halts(copy.looks)])
    found = steps(copy.looks)
    print('steps of the copy:', [(round(t - host.looks[0][0], 1), d) for t, d in found])
    last = -1e9
    for t, d in found + [(b, 0) for _, b in halts(copy.looks) + halts(host.looks)]:
        if abs(t - last) < after / 2:
            continue
        last = t
        a, b, f = seconds(host, t, before, after), seconds(copy, t, before, after), apart(host, copy, t, before, after)
        print('step or halt at %.1f: %+.2f s     (host | copy)' % (t - host.looks[0][0], d))
        print('   s   units        moves %      farthest/0.1 s  states/100   targets/100  orders/100   hp lost      made      > 4 apart %')
        for s in range(-before, after):
            x, y = a[s], b[s]
            per = lambda c, k: 100 * c[k] / max(c['units'], 1)   # noqa: E731
            mv = lambda c: 100 * c['moves'] / max(c['looks'], 1)   # noqa: E731
            print('%4d %5d %5d  %5.1f %5.1f  %6.2f %6.2f  %5.1f %5.1f  %5.1f %5.1f  %5.1f %5.1f  %6d %6d  %3d %3d  %5.1f' % (
                s, x['units'], y['units'], mv(x), mv(y), x['far'], y['far'], per(x, 'state'), per(y, 'state'), per(x, 'target'),
                per(y, 'target'), per(x, 'order'), per(y, 'order'), x['lost'], y['lost'], x['made'], y['made'], f.get(s, 0)))
        lost = [sum(c[s]['lost'] for s in range(0, after)) for c in (a, b)]
        print('   hit points lost in the %d s after it: host %d, copy %d' % (after, *lost))


if __name__ == '__main__':
    main(sys.argv[1:])
