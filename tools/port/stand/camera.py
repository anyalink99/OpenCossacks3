"""Where the copies of a match look (match.py --camera crowd,away,away: one word for each copy, or one for all).

  crowd    the camera follows the largest crowd in which both sides stand, at the largest height the game gives without its
           free camera
  away     an empty corner of the map
  free     as before: nothing moves the camera

The camera of the stand can scroll away by itself, so its place is set again at every command tick (20 frames). What each
copy has in view is read back every 2 s (the corners of the view on the ground) and, twice in the battle, proved by the
rhythm of the walking units of the crowd: in view they move in every frame, out of view in larger steps (port/DESYNC.md 4.1).

  camera.py NAME ...     the units of the watched crowd and all others of the same match, how far they are from the host's
"""
import collections
import json
import math
import struct
import sys
import threading
import time

NEAR = 14                                                  # the crowd: units this near to its middle

VIEW = """
begin
   _control_MoveCameraToPosition(%.1f, %.1f, 0, True);
end;
"""
# the corners of the view on the ground, as the game's sound manager asks for them
QUAD = """var x1, x2, x3, x4, y, z1, z2, z3, z4 : Float;
GetCameraFrustumQuadrangle(x1, y, z1, x2, y, z2, x3, y, z3, x4, y, z4);
res := 'q='+FloatToStr(x1)+' '+FloatToStr(z1)+' '+FloatToStr(x2)+' '+FloatToStr(z2)+' '+FloatToStr(x3)+' '+FloatToStr(z3)+' '+FloatToStr(x4)+' '+FloatToStr(z4);
"""


def parse(text, n):
    names = text.split(',')
    names = names * n if len(names) == 1 else names
    if len(names) != n or set(names) - {'crowd', 'away', 'free'}:
        raise SystemExit('--camera: crowd, away or free, one for each copy')
    return names


def largest(units, team, last=None):
    """(x, z, number of units) of the crowd to look at. UNITS [(x, z, player)]. The one that is watched (LAST) stays until
    another one is half as large again, so that the camera follows and does not jump"""
    cells = collections.defaultdict(lambda: [0, 0])
    for x, z, p in units:
        cells[int(x // 8), int(z // 8)][team[p] - 1] += 1

    def score(i, j):
        a = [sum(cells[i + k, j + m][s] for k in (-1, 0, 1) for m in (-1, 0, 1) if (i + k, j + m) in cells) for s in (0, 1)]
        return min(a) + .1 * sum(a)
    best = max(list(cells), key=lambda c: score(*c), default=None)
    if best is None:
        return None
    mid = best[0] * 8 + 4, best[1] * 8 + 4
    if last and score(int(last[0] // 8), int(last[1] // 8)) * 1.5 > score(*best):
        mid = last[:2]
    here = [(x, z) for x, z, _ in units if math.hypot(x - mid[0], z - mid[1]) < NEAR]
    if not here:
        return mid + (0,)
    return sum(x for x, _ in here) / len(here), sum(z for _, z in here) / len(here), len(here)


def in_view(quad, x, z):
    """is the place inside of the four corners (in either direction round)?"""
    side = [(quad[i][0] - quad[i - 1][0]) * (z - quad[i - 1][1]) - (quad[i][1] - quad[i - 1][1]) * (x - quad[i - 1][0]) for i in range(4)]
    return all(s >= 0 for s in side) or all(s <= 0 for s in side)


class Tail:
    """the last full look of a sampler file that is still written"""

    def __init__(self, path):
        self.f, self.d = open(path, 'rb'), b''

    def units(self):
        from matchdata import EVENT, REC
        self.d += self.f.read()
        p, n, last = 0, len(self.d), None
        while p + (64 if self.d[p:p + 1] == b'T' else 36) <= n:
            c = self.d[p]
            if c == ord('T'):
                q = p + 4 + 60 + struct.unpack_from('<i', self.d, p + 60)[0] * 16
                if q + 4 > n:
                    break
                q += 4 + struct.unpack_from('<i', self.d, q)[0] * EVENT.size
            elif c == ord('F'):
                q = p + 36 + struct.unpack_from('<i', self.d, p + 32)[0] * REC.size
                if q <= n:
                    last = p + 36, q
            else:
                break
            if q > n:
                break
            p = q
        out = {r[0]: r for r in REC.iter_unpack(self.d[last[0]:last[1]])} if last else None
        self.d = self.d[p:]
        return out


class Rhythm:
    """how often a unit moves: its place read from memory again and again, as sampler.lpr finds it"""

    def __init__(self, copy):
        import desync
        import layout
        self.m, self.o = desync.Memory(copy.pid), layout.layout(copy.exe)

    def places(self, uids):
        m, o = self.m, self.o
        prj = m.u32(m.u32(o['dms']) + o['prj'])
        lst = m.u32(m.u32(m.u32(m.u32(prj + o['render']) + o['tree']) + o['part']) + o['objs'])
        items = m.u32(lst + o['lptr'])
        return [m.u32(m.u32(items + 4 * u) + o['pos']) + o['xyz'] for u in uids]

    def measure(self, uids, seconds=2.0):
        """the middle time between two moves of a walking unit in ms, None: too few walk"""
        at = self.places(uids)
        last, moved, gaps, end = {}, {}, [], time.perf_counter() + seconds
        while time.perf_counter() < end:
            for a in at:
                b, t = self.m.read(a, 12), time.perf_counter()
                if b != last.get(a):
                    if a in moved and t - moved[a] < .5:
                        gaps.append(t - moved[a])
                    last[a], moved[a] = b, t
            time.sleep(.001)
        gaps.sort()
        return round(1000 * gaps[len(gaps) // 2], 1) if len(gaps) >= 20 else None


class Camera(threading.Thread):
    def __init__(self, copies, looks, names, teams, bases, corner, ask):
        super().__init__(daemon=True)
        self.copies, self.names, self.teams, self.bases, self.corner, self.ask = copies, names, teams, bases, corner, ask
        self.tail, self.rows, self.rhythm, self.stop, self.last = Tail(looks), [], [], False, None
        self.lock, self.text, self.view = threading.Lock(), ['// no command\n'] * len(copies), [''] * len(copies)
        for i, c in enumerate(copies):
            c.put_bot = self.putter(i, c.put_bot)

    def putter(self, i, old):
        def put(text):
            with self.lock:
                self.text[i] = text
                old(text + self.view[i])
        self.__dict__.setdefault('old', {})[i] = old
        return put

    def look(self, i, x, z):
        with self.lock:
            self.view[i] = VIEW % (x, z)
            self.old[i](self.text[i] + self.view[i])

    def run(self):
        k = 0
        while not self.stop:
            t = time.time()
            us = self.tail.units()
            if us:
                live = [(r[1], r[2], r[10]) for r in us.values() if not r[12] & 1 and r[11] * 1000 + r[9] not in self.bases and r[10] < len(self.teams)]
                self.last = largest(live, self.teams, self.last) or self.last
            for i, what in enumerate(self.names):
                x, z = (self.last or (0, 0))[:2] if what == 'crowd' else self.corner
                if what != 'free' and (what == 'crowd' or not self.view[i]):
                    try:
                        self.look(i, x, z)
                    except OSError:
                        pass
            if self.last and k % 4 == 0:
                self.rows.append([t, self.last, self.quads()])
            if us and self.last and k in (60, 200):         # the proof, half a minute and 100 s after the start
                near = [u for u, r in us.items() if not r[12] & 1 and r[4] & 16 and math.hypot(r[1] - self.last[0], r[2] - self.last[1]) < 8]
                self.rhythm.append([t, len(near)] + [Rhythm(c).measure(near[:60]) if c.alive() else None for c in self.copies])
            k += 1
            time.sleep(max(.05, .5 - (time.time() - t)))
        for i in range(len(self.copies)):
            self.view[i] = ''

    def quads(self):
        out = []
        for c in self.copies:
            try:
                q = [float(x.replace(',', '.')) for x in self.ask(c, QUAD)['q'].split()]
                out.append([[q[j], q[j + 1]] for j in range(0, 8, 2)])
            except (TimeoutError, RuntimeError, KeyError, ValueError):
                out.append(None)
        return out


def measure(name):
    """for each client: units of the watched crowd and the others, share beyond 1, 4 and 16; how much of the crowd was in view"""
    import matchdata
    import siege
    import ways
    raw = ways.RAW / ('m-' + name)
    meta, cam = json.loads((raw / 'meta.json').read_text()), json.loads((raw / 'camera.json').read_text())
    bld, m = siege.types(meta['types'])[2], meta['marks']
    looks = [matchdata.Look(raw / ('look%d.bin' % i)) for i in range(len(list(raw.glob('look?.bin'))))]
    n, seen, k = [collections.Counter() for _ in looks], [[] for _ in looks], [0] * len(looks)
    for t, (cx, cz, _), quads in cam['rows']:
        if not m['battle'] <= t <= m['calm']:
            continue
        us = []
        for c, L in enumerate(looks):
            while k[c] + 1 < len(L.full) and abs(L.full[k[c] + 1][0] - t) <= abs(L.full[k[c]][0] - t):
                k[c] += 1
            us.append(L.units(k[c]))
        crowd = [r for r in us[0].values() if not r[12] & 1 and r[11] * 1000 + r[9] not in bld and math.hypot(r[1] - cx, r[2] - cz) < NEAR]
        for c, q in enumerate(quads):
            if q and crowd:
                seen[c].append(sum(in_view(q, r[1], r[2]) for r in crowd) / len(crowd))
        for c in range(1, len(looks)):
            for u, r in us[0].items():
                q = us[c].get(u)
                if q is None or (r[12] | q[12]) & 1 or r[11] * 1000 + r[9] in bld:
                    continue
                d, by = math.hypot(r[1] - q[1], r[2] - q[2]), 'crowd' if math.hypot(r[1] - cx, r[2] - cz) < NEAR else 'others'
                n[c][by] += 1
                for far in (1, 4, 16):
                    n[c]['%s > %d' % (by, far)] += d > far
                n[c][by + ' hp'] += r[3] != q[3]
    out = []
    for c in range(len(looks)):
        r = {'looks at': cam['names'][c], 'crowd in view, %': round(100 * sum(seen[c]) / len(seen[c]), 1) if seen[c] else None,
             'ms between two moves of the crowd': [x[2 + c] for x in cam['rhythm']]}
        for by in ('crowd', 'others') if c else ():
            r[by] = {'units': n[c][by], **{x.strip(): round(100 * n[c][by + ' ' + x] / max(n[c][by], 1), 2) for x in ('> 1', '> 4', '> 16', 'hp')}}
        out.append(r)
    return out


if __name__ == '__main__':
    for name_ in sys.argv[1:]:
        for i_, r_ in enumerate(measure(name_)):
            print(name_, 'client %d' % i_ if i_ else 'host    ', json.dumps(r_))
