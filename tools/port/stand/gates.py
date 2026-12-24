"""Crowds through gates and gaps (match.py --gates 1 --teams 2x1): every player has a closed box of palisade in the open, with
two gates and two gaps of one piece in each long side. Crowds go through it again and again, from both sides at once; the gates open
and shut every 5 to 10 s, pieces are destroyed and built again. For the first 60 s of the game only the own men, then also the enemy's.

  --gates 1    a piece falls and stands again, finished at once, by a script on the host. This stops the game for good, with a mod
               or without (R-g-try, R-g-try-none), and it is the stand's own doing: _player_ConstructBuildingList closes the cells but
               does not refresh the zones of the path planner, as the wall tool and the gates do (_misc_UpdateWallTopology); a man
               whose way led through the hole never gets past its edge. Not for counts
  --gates 2    only what a player can do: the piece is removed with the key Del and drawn again with the mouse on the player's own
               copy, peasants build it

  gates.py NAME        counts for the host and every client, from the raw looks (match.py --keep 1)
"""
import collections
import json
import math
import random
import sys

import economy
import gamemod
import scripts as S
import siege

HALF, DEEP = 20, 5                                         # of a box, along x and along z
GATES, GAPS = (-12, 4), (-3, 6)                            # x of the gates (each takes 3 tiles) and of the gaps; 6 is beside a tower
CENTRES = (-76, 76, 0)                                     # z of the boxes of players 0, 1 (allies) and 2
AWAY = 11                                                  # where the crowds are sent, from the middle of a box
TRIES = 8                                                  # clicks on a hole, one a second: the game refuses the place while men stand in it
FIRST = 60                                                 # until then every player keeps to the own box
FOOT, HORSE = 4.3, 9.0                                     # 2 more than the fastest walk in a second (measured: 2.3 and 7.0)


def pieces(p):
    """({(x, z)} of the pieces, [(x, z)] of the gates, [(x, z)] of the gaps) of the box of player P"""
    zc, wall, doors, gaps = CENTRES[p], set(), [], []
    for z in (zc - DEEP, zc + DEEP):
        doors += [(x, z) for x in GATES]
        gaps += [(x, z) for x in GAPS]
        wall |= {(x, z) for x in range(-HALF, HALF + 1) if x not in GAPS and all(abs(x - g) > 1 for g in GATES)}
    for z in range(zc - DEEP + 1, zc + DEEP):
        wall |= {(-HALF, z), (HALF, z)}
    return wall, doors, gaps


def put(player, cid, places, sprite=2):
    """pieces of palisade at PLACES, as scripts.palisade"""
    return """var pl : Integer = GetPlayerHandleByIndex(%d);
var sid : String; var n : Integer;
_misc_GetSIDBySprite(gc_obj_usage_weakwall, %d, %d, sid);
gIntegerList.Clear;
%s
res := 'wall='+IntToStr(n);
""" % (player, sprite, cid, '\n'.join('if _player_ConstructBuildingList(pl, %d, sid, %.1f, %.1f, gIntegerList, true, True)<>0 '
                                      'then n := n+1;' % (cid, x + .5, z + .5) for x, z in places))


def destroy(player, x, z):
    """for the host: the piece of the player's palisade at x, z falls (no gate)"""
    return S.EACH % {'p': player, 'cond': S.ISWALL + ' and (not %s) and (Abs(GetGameObjectPositionXByHandle(h)-(%.1f))+'
                     'Abs(GetGameObjectPositionZByHandle(h)-(%.1f))<0.6)' % (S.ISGATE, x + .5, z + .5),
                     'do': 'TObj(p).hp := 0; _unit_SetTagStates(h, gc_statetag_essential_death);'}


def again(player, cid, x, z):
    """for the host: the piece is there again, finished"""
    a, b = put(player, cid, [(x, z)]), S.finish_walls(player)
    return a + b.replace('var pl : Integer = GetPlayerHandleByIndex(%d);\nvar i, n : Integer;' % player, 'var i : Integer; n := 0;', 1)


def remove(player, x, z):
    """the key Del of the player for the own piece of palisade at x, z (gui/menu.inc/onshortcut.inc), on the player's own copy"""
    return "gTmpIntList.Clear;\n" + S.EACH % {
        'p': player, 'cond': S.ISWALL + ' and (not %s) and (Abs(GetGameObjectPositionXByHandle(h)-(%.1f))+Abs(GetGameObjectPositionZByHandle(h)-'
        '(%.1f))<0.6)' % (S.ISGATE, x + .5, z + .5), 'do': 'gTmpIntList.Add(h);'} + """if n>0 then
begin
   var key : Integer = GetRandomKey;
   var ap : Pointer = StateMachineGetArgDataByInd(GetPlayerStateMachineHandle(pl), gc_argplayer_plr);
   TPlayerArgs(ap).fmode := 0;
   TPlayerArgs(ap).frnd := key;
   TPlayerArgs(ap).fintlst := gTmpIntList;
   PlayerExecuteStateByHandle(pl, 'WriteDeath');
   SetRandomKey(floor(Abs(key)));
end;
"""


# a refused place: which of the tests of _misc_CanPlaceBuilding is the reason (0: it is refused also without that test)
WHY = """if n=0 then
   for i:=0 to gWallCluster.Cells.GetCount-1 do
   begin
      var c : Pointer = gWallCluster.Cells.GetPointer(i);
      if (TWallCell(c).goHnd<>0) and (i=0) then
      begin
         var x : Float = TWallCell(c).x+0.5;
         var y : Float = TWallCell(c).y+0.5;
         why := '|men='+BoolToStr(_misc_CanPlaceBuilding(TWallCell(c).goHnd, pi, gc_obj_usage_weakwall, x, y, gc_path_mincoldist, -1, 0.5, gc_path_minemincoldist, True))
         +'|env='+BoolToStr(_misc_CanPlaceBuilding(TWallCell(c).goHnd, pi, gc_obj_usage_weakwall, x, y, gc_path_mincoldist, 0.26, -1, -1, True))
         +'|none='+BoolToStr(_misc_CanPlaceBuilding(TWallCell(c).goHnd, pi, gc_obj_usage_weakwall, x, y, gc_path_mincoldist, -1, -1, -1, True));
      end;
   end;
   """


def draw(player, cid, x, z, r, mod=False):
    """a line of palisade drawn over the hole at x, z, from the second place left of it to the second place right of it: what
    stands there is left out, as in the game; ten peasants build it. (Two clicks on one place make no piece.)"""
    a = economy.wall(player, cid, x - 2, z, x + 2, z, r)
    assert a.count('if n>2 then') == 1
    a = a.replace('if n>2 then', WHY + 'if n>0 then')
    if mod:                                                # the mod's own test, which its writewall.inc uses: a slope is no reason
        test = ('_misc_CanPlaceBuilding(TWallCell(c).goHnd, pi, gc_obj_usage_weakwall, TWallCell(c).x+0.5, TWallCell(c).y+0.5, '
                'gc_path_mincoldist, 0.26, 0.5, gc_path_minemincoldist, True)')
        assert a.count(test) == 1
        a = a.replace(test, '_misc_CanPlaceWallForConstruction(TWallCell(c).goHnd, pi, gc_obj_usage_weakwall, TWallCell(c).x+0.5, '
                            'TWallCell(c).y+0.5)')
    end = "res := 'n='+IntToStr(n);"
    assert a.count(end) == 1
    return 'var why : String;\n' + a.replace(end, "res := 'n='+IntToStr(n)+'|hands='+IntToStr(list.GetCount)+why;")


def build(commands, host, players, nations, say):
    out = []
    for p in range(players):
        cid, (wall, doors, gaps) = S.NATIONS[nations[p]][0], pieces(p)
        a = [commands(host, put(p, cid, sorted(wall)[k:k + 40])).get('wall') for k in range(0, len(wall), 40)]
        g = commands(host, put(p, cid, doors, 14)).get('wall')
        out.append({'pieces': [len(wall), sum(int(x) for x in a)], 'gates': [len(doors), int(g)], 'finished': commands(host, S.finish_walls(p)).get('n')})
        say('   box of player', p, out[-1])
    return out


def spots(p, army):
    """where the army stands at the start: rows beside the long sides, the allies only on the outer one"""
    zc, out = CENTRES[p], []
    for k, (_, units) in enumerate(army):
        r, c = divmod(k, 6)
        side = (-1) ** r if p == 2 else 1 if zc > 0 else -1
        d = 9 + 5.2 * (r // 2 if p == 2 else r)
        out.append((-18.5 + 6.4 * c, zc + side * d - (4 if side < 0 else 0), units))
    return out


# The boxes are set up by a script that does not refresh the zones of the path planner (see above). On every copy, each has its own
# zones, they are refreshed here. The answer: pieces of the box, and those of them that the planner still takes for open (a zone in
# the middle of the piece, right is -1), before and after the call
def zones(p):
    zc = CENTRES[p]
    return 'var old : Integer;\n' + S.EACH % {
        'p': p, 'cond': S.ISWALL + ' and (not %s) and (Abs(GetGameObjectPositionZByHandle(h)-(%d))<%d)' % (S.ISGATE, zc, DEEP + 2),
        'do': 'if TopologyGetZoneIndex(GetGameObjectPositionXByHandle(h), GetGameObjectPositionZByHandle(h))>=0 then old := old+1;'
    } + "res := 'pieces='+IntToStr(n)+'|old='+IntToStr(old);\n"


def refresh(p):
    zc = CENTRES[p]
    return zones(p) + '_misc_UpdateTopology(%d, %d, %d, %d);\n' % (-HALF - 4, zc - DEEP - 4, HALF + 5, zc + DEEP + 5)


def crowd(commands, copies, o, players, meta, say):
    if o['gates'] == 2:
        ask = lambda c, s: {k: v for k, v in commands(c, s).items() if k in ('pieces', 'old')}       # noqa: E731
        meta['zones'] = [[(ask(c, refresh(p)), ask(c, zones(p))) for p in range(players)] for c in copies]
        say('   zones of the planner', meta['zones'])
    for p in range(players):
        army = [g for g in S.army(o['nations'][p], o['units']) if g[1][0][0] not in S.GUNS]     # no guns: they would break the walls
        at, made, skip = spots(p, army), 0, 0
        for k in range(0, len(at), 5):
            a = commands(copies[0], S.spawn(p, o['nations'][p], at[k:k + 5]))
            made, skip = made + int(a['made']), skip + int(a['skip'])
        meta.setdefault('army', []).append(made)
        if o['gates'] == 2:                                # 20 peasants in the box
            pea = S.NATIONS[o['nations'][p]][0], {'aus': 'peaaus', 'fra': 'peaeng', 'pol': 'peapol'}.get(o['nations'][p], 'peaeng')
            commands(copies[0], S.spawn(p, o['nations'][p], [(-8, CENTRES[p] - 1, [(pea[1], 20, 10, .8)])]))
        say('   player', p, 'has', made, 'units, no place for', skip)


def plan(o, players, T):
    """[(game time, copy, kind, script)]"""
    rnd, out, groups = random.Random(o['seed'] * 7919 + 3), [], 3
    foe = {0: 2, 1: 2}
    for p in range(players):
        nation, zc, side = o['nations'][p], CENTRES[p], [1, -1, 1]
        cid = S.NATIONS[nation][0]
        t, k = 1.0 + .7 * p, 0
        while t < T:
            k, z = (k + 1) % groups, zc
            side[k] = -side[k]
            if t > FIRST and rnd.random() < .5:            # through the enemy's box
                z = CENTRES[foe.get(p, rnd.randrange(2))]
            out.append((t, p, 'through', S.click(k, groups, rnd.uniform(-10, 10), z + side[k] * AWAY, False)))
            t += rnd.uniform(4, 7) * o['pace']
        t, state = 5 + rnd.random() * 5, True
        while t < T:                                       # all four gates, or two of them
            state = not state
            out.append((t, p, 'open' if state else 'shut', siege.gates(p, state, rnd.randrange(2), rnd.choice((1, 1, 2)))))
            t += rnd.uniform(5, 10)
        wall = sorted(q for q in pieces(p)[0] if abs(q[1] - zc) == DEEP and abs(q[0]) < 16)
        t = 8 + rnd.random() * 4
        while t < T - 10:
            x, z = rnd.choice(wall)
            later = t + rnd.uniform(6, 9)
            out += [(t, 0, 'piece falls', destroy(p, x, z)), (later, 0, 'piece again', again(p, cid, x, z))] if o['gates'] < 2 else \
                [(t, p, 'Del', remove(p, x, z))] + \
                [(later + i, p, 'draw', draw(p, cid, x, z, rnd.randrange(1000), gamemod.is_mod(o.get('gamemod', '')))) for i in range(TRIES)]
            t += rnd.uniform(4, 7)
        for t in (FIRST + 15, FIRST + 45):
            if t < T:
                army = [g for g in S.army(nation, int(.2 * o['units'])) if g[1][0][0] not in S.GUNS]
                out.append((t + p, 0, 'reserve', S.spawn(p, nation, spots(p, army))))
        out.append((T + .5, p, 'home', S.click(0, 1, 0, zc + (AWAY + 6) * (1 if zc >= 0 else -1), False)))
    for c in range(o['copies']):
        out += [(t * 21, c, 'facts', S.FACTS) for t in range(int(T / 21) + 1)]
    return sorted(out, key=lambda x: x[0])


# ---------------------------------------------------------------------------------- the counts

def inside(x, z):
    """the box in which a place lies, None outside"""
    return next((p for p, zc in enumerate(CENTRES) if abs(x - .5) < HALF and abs(z - zc - .5) < DEEP), None)


def across(x, z):
    """(box, which side of it) for a place in front of a long side"""
    return next(((p, 1 if z > zc else -1) for p, zc in enumerate(CENTRES) if abs(x - .5) < HALF and DEEP + 1 < abs(z - zc - .5) < 14), None)


def measure(raw):
    from matchdata import Look
    from scripts import HIRED, NATIONS
    meta = json.loads((raw / 'meta.json').read_text())
    walls, gate_ids, blds = (set(x) for x in siege.types(meta['types']))
    name = {int(x.split(':')[0]): x.split(':')[1] for x in meta['types'].split(';') if x.count(':') == 2}
    horse = {k for k, n in name.items() if any(n in v[5] for v in NATIONS.values()) and n not in HIRED + ('lightinfantry',)}
    m = meta['marks']
    looks = [Look(raw / ('look%d.bin' % i)) for i in range(len(list(raw.glob('look?.bin'))))]
    g0, b = meta['g0'], m['battle']
    early = b + FIRST / 1.4                                # nobody meets an enemy before that
    parts = (('own men only', b, early), ('with enemies', early, m['calm']), ('after', m['calm'], m.get('end', m['calm'])))
    H, out, k, last, apart_since = looks[0], {}, [0] * len(looks), [None] * len(looks), [{} for _ in looks]
    for i in range(len(H.full)):
        t = H.full[i][0]
        part = next((q for q, a, z in parts if a <= t < z), None)
        if part is None:
            continue
        host = None
        for c, L in enumerate(looks):
            while k[c] + 1 < len(L.full) and abs(L.full[k[c] + 1][0] - t) <= abs(L.full[k[c]][0] - t):
                k[c] += 1
            if abs(L.full[k[c]][0] - t) > .4:
                continue
            us, n = L.units(k[c]), out.setdefault(part, [collections.Counter() for _ in looks])[c]
            w, g, _ = siege.cells(us, walls, gate_ids, 1 << siege.OPEN_BIT)
            doors = siege.gate_cells(w, g)
            shut = {q for q, open_ in doors.items() if not open_}
            men = {u: r for u, r in us.items() if r[11] * 1000 + r[9] not in blds and not r[12] & 1}
            n['looks'] += 1
            n['men'] += len(men)
            n['gates open'] += sum(v[2] for v in g.values())
            n['gates'] += len(g)
            for u, r in men.items():
                q = math.floor(r[1]), math.floor(r[2])
                n['stands in a wall'] += q in w
                n['stands in a shut gate'] += q in shut
            if last[c]:
                t_, old = last[c]
                dt = L.full[k[c]][0] - t_
                if .5 < dt < 1.6:
                    for u, r in men.items():
                        a = old.get(u)
                        if a:
                            d = math.hypot(r[1] - a[1], r[2] - a[2]) / dt
                            most = HORSE if r[11] * 1000 + r[9] in horse else FOOT
                            n['steps'] += 1
                            n['jumps'] += d > most
                            if d > most:
                                near = any(abs(r[1] - v[0]) < 6 and abs(r[2] - v[1]) < 6 for v in g.values())
                                n['jumps within 6 of a gate'] += near
                    for u, kind in siege.crossed(old, us, w, g, blds).items():
                        n['went through a ' + kind] += 1
            last[c] = L.full[k[c]][0], us
            if not c:
                host = men, g
                continue
            if host is None:
                continue
            hm, hg = host
            n['compared looks'] += 1
            n['gate open on one copy only'] += sum(1 for u in g if u in hg and g[u][2] != hg[u][2])
            sides = {}
            for u, r in men.items():
                q = hm.get(u)
                if q is None:
                    n['on the client only'] += 1
                    continue
                n['pairs'] += 1
                d = math.hypot(r[1] - q[1], r[2] - q[2])
                a, z = inside(r[1], r[2]), inside(q[1], q[2])
                at_box = a is not None or z is not None or across(r[1], r[2]) or across(q[1], q[2])
                for far in (1, 4, 16):
                    n['> %d' % far] += d > far
                    if at_box:
                        n['box > %d' % far] += d > far
                n['box'] += bool(at_box)
                x, y = across(r[1], r[2]), across(q[1], q[2])
                if (a is None) != (z is None) or (x and y and x[0] == y[0] and x[1] != y[1]):
                    sides[u] = apart_since[c].get(u, t)
                    n['other side of the wall'] += 1
                    n['other side for 5 s and more'] += t - sides[u] >= 5
                    n['other side for 15 s and more'] += t - sides[u] >= 15
            apart_since[c] = sides
    res = {}
    for part, ns in out.items():
        rows = []
        for c, n in enumerate(ns):
            k_, p_ = max(n['looks'], 1), max(n['pairs'], 1)
            row = {'looks': n['looks'], 'men': round(n['men'] / k_), 'gates open, %': round(100 * n['gates open'] / max(n['gates'], 1))}
            for x in ('stands in a wall', 'stands in a shut gate'):
                row[x + ', men a look'] = round(n[x] / k_, 2)
            for x in ('jumps', 'jumps within 6 of a gate', 'went through a wall', 'went through a shut gate', 'went through a open gate'):
                row[x + ', a minute'] = round(60 * n[x] / k_, 1)
            if c:
                for far in (1, 4, 16):
                    row['> %d, %%' % far] = round(100 * n['> %d' % far] / p_, 2)
                    row['at a box > %d, %%' % far] = round(100 * n['box > %d' % far] / max(n['box'], 1), 2)
                for x in ('other side of the wall', 'other side for 5 s and more', 'other side for 15 s and more', 'on the client only',
                          'gate open on one copy only'):
                    row[x + ', a look'] = round(n[x] / max(n['compared looks'], 1), 2)
            rows.append(row)
        res[part] = rows
    return res


def main(argv):
    import match as M
    for name in argv:
        raw = M.RAW / ('m-' + name)
        r = measure(raw)
        (raw / 'gates.json').write_text(json.dumps(r))
        print(name)
        for part, rows in r.items():
            print('  ' + part)
            for x in rows[1]:
                print('     %-42s %s' % (x, '  '.join('%8s' % row.get(x, '-') for row in rows)))


if __name__ == '__main__':
    main(sys.argv[1:])
