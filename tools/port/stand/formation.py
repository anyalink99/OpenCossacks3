"""Officers, drummers and men of the formations of a match, each kind for itself (raw looks of match.py --keep 1).

  formation.py NAME      in the battle and after it, by kind: how far the clients' units are from the host's, deaths, how often a
                         unit begins or ends an attack; beside a wall and elsewhere. Writes formation.json into the raw folder

A formation is a squad with an officer or a drummer. The kinds are those of the host's copy at that moment: officer, drummer, man
(another member of a formation), single (every other unit that can walk).
'attack on or off' counts changes between two full looks: a unit that switches faster than the looks is counted too low, never too high."""
import collections
import json
import math
import sys
import threading
import time

from matchdata import ATTACK, CID, FLAGS, HP, ID, PL, SQUAD, TAG, X, Z, Look

# every squad of a formation on one copy: player, unique id, members, sum of their unique ids, has an officer, has a drummer, radius
SQUADS = """var i, j, p : Integer;
var s : String;
for p:=0 to gc_MaxPlayerCount-1 do
for i:=0 to gPlayer[p].squads.GetCount-1 do
begin
   var q : Pointer = gPlayer[p].squads.Get(i);
   if (q<>nil) and (TSquad(q).fFormation>=0) then
   begin
      var sum : Integer = 0;
      for j:=0 to TSquad(q).GetCount-1 do
      begin
         var h : Integer = TSquad(q).Get(j);
         if (h<>0) then sum := sum+GetGameObjectUniqueIdByHandle(h);
      end;
      s := s+IntToStr(p)+':'+IntToStr(TSquad(q).fUID)+':'+IntToStr(TSquad(q).GetCount)+':'+IntToStr(sum)+':'+BoolToStr(_squad_GetOfficer(q)<>0)+':'+BoolToStr(_squad_GetDrummer(q)<>0)+':'+%s+';';
   end;
end;
res := 'gt='+FloatToStr(GetGameTime)+'|squads='+s;
"""
RADIUS = "FloatToStr(TSquad(q).fSearchRadius)"             # a field of the mod
# for match.py --mass: also the men of the full formation and its number, and the counters that gamemod.counted puts into the
# search for a free place: orders given, searches begun, the time between two of a unit
BASE = "+':'+IntToStr(TSquad(q).fBaseCount)+':'+IntToStr(TSquad(q).fIndex)"
SEARCH = "res := res+'|search='+IntToStr(gint_stand_orders)+'|tries='+IntToStr(gint_stand_tries)+'|const='+FloatToStr(gc_unit_TimeFindBestPosition);\n"


class Squads(threading.Thread):
    """asks all copies at the same moment, every EVERY seconds; rows [time, [answer or None of each copy]]"""

    def __init__(self, copies, commands, mod, every, mass=False, count=False):
        super().__init__(daemon=True)
        self.copies, self.commands, self.every, self.rows, self.stop = copies, commands, every, [], False
        self.code = SQUADS % ((RADIUS if mod else "'-'") + (BASE if mass else '')) + (SEARCH if count else '')

    def ask(self):
        row = [None] * len(self.copies)

        def one(i, c):
            try:
                row[i] = self.commands(c, self.code, timeout=20)
            except (TimeoutError, RuntimeError, OSError):
                pass
        t = time.time()
        th = [threading.Thread(target=one, args=x) for x in enumerate(self.copies)]
        [x.start() for x in th]
        [x.join() for x in th]
        self.rows.append([round(t, 2), row])

    def run(self):
        while not self.stop:
            self.ask()
            for _ in range(int(self.every * 5)):
                if not self.stop:
                    time.sleep(.2)


def squads(a):
    """{(player, id): (members, sum, officer, drummer, radius)} of one answer"""
    return {(x[0], x[1]): tuple(x[2:7]) for x in (y.split(':') for y in a['squads'].split(';')) if len(x) in (7, 9)}


def listed(a):
    """{(player, number): {'base': men of the full formation, 'men': members now}} of an answer with BASE"""
    return {(int(x[0]), int(x[8])): {'base': int(x[7]), 'men': int(x[2])} for x in (y.split(':') for y in a.get('squads', '').split(';')) if len(x) == 9}


def compare(rows):
    """the squads of every copy against the host's; a difference counts as lasting when it is there in two looks one after the
    other. 'first look' is the proof of what was made: formations, with an officer, with a drummer, on each copy"""
    out, before = collections.Counter(), {}
    radii, first = collections.Counter(), None
    for t, row in rows:
        if any(a is None for a in row):
            out['looks without an answer'] += 1
            before = {}
            continue
        every = [squads(a) for a in row]
        first = first or [(len(s), sum(v[2] == 'True' for v in s.values()), sum(v[3] == 'True' for v in s.values())) for s in every]
        out['looks'] += 1
        h, now = every[0], {}
        out['squads on the host'] += len(h)
        for v in h.values():
            radii[v[4]] += 1
        for c, s in enumerate(every[1:], 1):
            for k in set(h) | set(s):
                a, b = h.get(k), s.get(k)
                for what, x, y in (('squad on one copy only', a is None, b is None), ('members', a and a[:2], b and b[:2]),
                                   ('officer or drummer', a and a[2:4], b and b[2:4]), ('search radius', a and a[4], b and b[4])):
                    if x != y and (what == 'squad on one copy only' or (a and b)):
                        out[what] += 1
                        now[c, k, what] = x, y
                        if before.get((c, k, what)) == (x, y):
                            out[what + ', lasting'] += 1
        before = now
    return dict(out, **{'first look: formations, with officer, with drummer, each copy': first, 'radius on the host': dict(radii.most_common(8))})


def states(data):
    """[(uid, tag)] of the state changes in one package of the host (action 9, the last thing in a package): 9, seed (3 bytes),
    count, then for each unit its id (3 bytes), a byte (1 a target object follows, 2 a target place, 4 an angle), the tag. None: not found"""
    i, n = data.find(b'\x09'), len(data)
    while i >= 0:
        if i + 8 <= n:
            count, p, out = int.from_bytes(data[i + 4:i + 8], 'little'), i + 8, []
            if 0 < count <= (n - p) // 8:
                while len(out) < count and p + 8 <= n and data[p + 3] & 8:
                    f = data[p + 3]
                    out.append((int.from_bytes(data[p:p + 3], 'little'), int.from_bytes(data[p + 4:p + 8], 'little')))
                    p += 8 + 3 * (f & 1) + 8 * (f >> 1 & 1) + 4 * (f >> 2 & 1)
                if len(out) == count and p == n:
                    return out
        i = data.find(b'\x09', i + 1)
    return None


def sent(packages):
    """{uid: [state changes sent, how often the attack went on or off]} of the packages of a time, and how many had none"""
    out, was, none = {}, {}, 0
    for d in packages:
        got = states(d)
        none += got is None
        for u, tag in got or ():
            n = out.setdefault(u, [0, 0])
            n[0] += 1
            n[1] += u in was and (was[u] ^ tag) & ATTACK != 0
            was[u] = tag
    return out, none


KINDS = ('man', 'officer', 'drummer', 'single')


def names(text):
    """{country * 1000 + id: base name}, from the answers to scripts.TYPES"""
    q = [x.split(':') for x in text.split(';')]
    return {int(x[0]): x[1] for x in q if len(x) == 3}


def roles(us, name):
    """{uid: kind} for the living units of one look"""
    kind, formed = {}, set()
    for u, r in us.items():
        if r[FLAGS] & 1:
            continue
        n = name.get(r[CID] * 1000 + r[ID], '')
        k = 'officer' if 'officer' in n else 'drummer' if 'drummer' in n or 'bagpiper' in n else None
        if k and r[SQUAD] >= 0:
            formed.add((r[PL], r[SQUAD]))
        kind[u] = k
    return {u: ('single' if (us[u][PL], us[u][SQUAD]) not in formed or us[u][SQUAD] < 0 else k or 'man') for u, k in kind.items()}


def measure(raw):
    from siege import types
    meta = json.loads((raw / 'meta.json').read_text())
    name, m = names(meta['types']), meta['marks']
    walls, gates, blds = (set(x) for x in types(meta['types']))
    looks = [Look(raw / ('look%d.bin' % i)) for i in range(len(list(raw.glob('look?.bin'))))]
    H, N = looks[0], [collections.Counter() for _ in looks]
    k, before, flips, time_, died = [0] * len(looks), None, collections.Counter(), collections.Counter(), collections.Counter()
    sizes, seen = collections.Counter(), {'battle': collections.defaultdict(collections.Counter), 'after': collections.defaultdict(collections.Counter)}
    for i in range(len(H.full)):
        t = H.full[i][0]
        if not m['battle'] <= t <= m.get('end', m['calm']):
            continue
        part = 'battle' if t <= m['calm'] else 'after'
        hu = {u: r for u, r in H.units(i).items() if r[CID] * 1000 + r[ID] not in blds}
        role = roles(hu, name)
        for u, q in role.items():
            seen[part][u][q] += 1
        near = {(math.floor(r[X]) + a, math.floor(r[Z]) + b) for r in H.units(i).values() if r[CID] * 1000 + r[ID] in walls | gates
                for a in range(-3, 4) for b in range(-3, 4)}
        if before:
            t_, old, orole = before
            for u, q in role.items():
                if u in old and orole.get(u) == q:
                    time_[part, q] += t - t_
                    a, b = old[u][TAG] & ATTACK, hu[u][TAG] & ATTACK
                    flips[part, q] += a != b
                    sizes[part, q, 'attacks'] += b != 0
                    sizes[part, q, 'looks'] += 1
            for u, q in orole.items():
                if u not in hu or hu[u][FLAGS] & 1:
                    died[part, q] += 1
        before = t, hu, role
        for c, L in enumerate(looks):
            if not c:
                continue
            while k[c] + 1 < len(L.full) and abs(L.full[k[c] + 1][0] - t) <= abs(L.full[k[c]][0] - t):
                k[c] += 1
            if abs(L.full[k[c]][0] - t) > .15:
                continue
            us = L.units(k[c])
            for u, q in role.items():
                y, r = us.get(u), hu[u]
                if y is None or y[FLAGS] & 1:
                    continue
                d = math.hypot(r[X] - y[X], r[Z] - y[Z])
                for key in ((part, q),) + (((part, q + ' beside a wall'),) if (math.floor(r[X]), math.floor(r[Z])) in near else ()):
                    n = N[c]
                    n[key + ('n',)] += 1
                    for far in (1, 4, 16):
                        n[key + ('> %d, %%' % far,)] += d > far
                    n[key + ('other hit points, %',)] += r[HP] != y[HP]
                    n[key + ('other squad, %',)] += (r[SQUAD] >= 0) != (y[SQUAD] >= 0)
                    n[key + ('attacks on one copy only, %',)] += (r[TAG] ^ y[TAG]) & ATTACK != 0
    out, sends = {}, collections.Counter()
    if (raw / 'sent.json').exists():                       # by what the unit was most of the time
        for part, (n, _) in json.loads((raw / 'sent.json').read_text()).items():
            for u, (a, b) in n.items():
                q = seen[part].get(int(u))
                if q:
                    sends[part, q.most_common(1)[0][0], 0] += a
                    sends[part, q.most_common(1)[0][0], 1] += b
    for part in ('battle', 'after'):
        for q in KINDS + tuple(x + ' beside a wall' for x in KINDS):
            row = {}
            tot = [n[part, q, 'n'] for n in N[1:]]
            if not sum(tot):
                continue
            for w in ('> 1, %', '> 4, %', '> 16, %', 'other hit points, %', 'other squad, %', 'attacks on one copy only, %'):
                row[w] = [round(100 * n[part, q, w] / max(x, 1), 2) for n, x in zip(N[1:], tot)]
            if q in KINDS:
                mins = time_[part, q] / 60
                row.update({'unit minutes on the host': round(mins), 'deaths': died[part, q], 'deaths a unit and minute': round(died[part, q] / max(mins, .01), 3),
                            'attack on or off, a unit and minute': round(flips[part, q] / max(mins, .01), 2),
                            'states sent, a unit and minute': round(sends[part, q, 0] / max(mins, .01), 2),
                            'attack on or off in what was sent, a unit and minute': round(sends[part, q, 1] / max(mins, .01), 2),
                            'attacks, % of the time': round(100 * sizes[part, q, 'attacks'] / max(sizes[part, q, 'looks'], 1), 1)})
            out['%s: %s' % (part, q)] = row
    return out


def main(argv):
    import match as M
    for name in argv:
        raw = M.RAW / ('m-' + name)
        r = measure(raw)
        if (raw / 'squads.json').exists():
            r['squads on all copies'] = compare(json.loads((raw / 'squads.json').read_text()))
        (raw / 'formation.json').write_text(json.dumps(r))
        print(name)
        for k, v in r.items():
            print('  %-32s %s' % (k, ' | '.join('%s %s' % (a, ' '.join(map(str, b)) if isinstance(b, list) else b) for a, b in v.items())))


if __name__ == '__main__':
    main(sys.argv[1:])
