"""A siege for a match (match.py --siege 1): two rings with gates around every base, armies that go in and out of them, gates
that open and shut on a crowd, walls drawn where units stand and where the money runs out, whole armies in one another, and
the economy of economy.py the whole time. Every order is a click on the player's own copy, as in scripts.py and economy.py.

A place at a base is told by A, along the way from the middle of the map (negative: in front of the castle), and B, across.

  siege.py NAME        what the walls and gates did, from the raw looks of a match (match.py --keep 1)
"""
import collections
import heapq
import json
import math
import random
import sys
import time

import economy
import scripts as S

STONE, WOOD = 'gc_obj_usage_hardwall', 'gc_obj_usage_weakwall'
# front, back, half the breadth, the wall, its gates as (a, b); a base has 62 across for itself
RINGS = ((-12, 26, 20, STONE, ((-12, -8), (-12, 8), (8, -20), (8, 20))),
         (-18, 32, 27, WOOD, ((-18, -14), (-18, 0), (-18, 14), (4, -27), (4, 27))))
FROM_MIDDLE = 78


def at(s, a, b):
    return s['x'] + a * s['ux'], s['z'] + b


def ring(player, cid, s, r):
    """one closed line of wall, drawn with a click at every corner"""
    front, back, half, usage, _ = r
    pts = [at(s, front, 0), at(s, front, half), at(s, back, half), at(s, back, -half), at(s, front, -half), at(s, front, -1)]
    draw = ''.join("""gWallCluster.UndoSegment;
gWallCluster.ConnectToPoint(%d, %d);
gWallCluster.CreateSprites;
_misc_UpdateWall(gWallCluster);
gWallCluster.KeepSegment;
""" % (math.floor(x), math.floor(z)) for x, z in pts[1:])
    return economy.HEAD % {'p': player} + """var sid : String;
_misc_GetSIDBySprite(%(us)s, 2, %(cid)d, sid);
gWallCluster.SetWallBuildMode(pi, %(cid)d, %(us)s);
gWallCluster.FirstWall := False;
gWallCluster.ConnectToPoint(%(x)d, %(z)d);
gWallCluster.CreateSprites;
_misc_UpdateWall(gWallCluster);
gWallCluster.KeepSegment;
%(draw)sn := gWallCluster.Cells.GetCount;
var a : Pointer = StateMachineGetArgDataByInd(GetPlayerStateMachineHandle(pl), gc_argplayer_plr);
TPlayerArgs(a).fintlst := list;
TPlayerArgs(a).fcid := %(cid)d;
sid := SubStr(sid, 1, 6);                               // the kind of wall without its direction
   TPlayerArgs(a).fid := _unit_ConvertObjSIDToID(%(cid)d, sid);
gWallClusterCreate := gWallCluster;
PlayerExecuteStateByHandle(pl, 'WriteWall');
gWallCluster.Clear(False);
gWallCluster.SetWallBuildMode(-1, -1, -1);
gWallClusterCreate.SetWallBuildMode(-1, -1, -1);
res := 'n='+IntToStr(n);
""" % {'us': usage, 'cid': cid, 'x': math.floor(pts[0][0]), 'z': math.floor(pts[0][1]), 'draw': draw}


def make_gates(player, places):
    """the button "gate" of the piece of wall nearest to each place that can become one"""
    s = economy.HEAD % {'p': player} + """var hs : TIntegerList;
var h, k, u, place, best : Integer;
var d, dmin : Float;
var b, up : String;
for i:=0 to GetPlayerGameObjectsCountByHandle(pl)-1 do
begin
   h := GetGameObjectHandleByIndex(i, pl);
   if (_misc_GetBaseObjID(h)=gc_baseid_obj) then
   if gObjProp[TObj(_unit_GetTObj(h)).cid][TObj(_unit_GetTObj(h)).id].bwall then hs.Add(h);
end;
"""
    for x, z in places:
        s += """best := 0; dmin := 6;
for i:=0 to hs.GetCount-1 do
begin
   h := hs.Get(i);
   d := Abs(GetGameObjectPositionXByHandle(h)-(%.1f))+Abs(GetGameObjectPositionZByHandle(h)-(%.1f));
   if (d<dmin) then
   if (TObj(_unit_GetTObj(h)).orders[0].itype=gc_obj_order_type_none) and (_misc_GetGateBaseSprite(h)>=0) then begin best := h; dmin := d; end;
end;
if best<>0 then
begin
   j := TObj(_unit_GetTObj(best)).cid;
   b := SubStr(GetGameObjectBaseNameByHandle(best), 1, 6);
   place := _country_GetUpgradePlaceIndexBySID(j, b, False);
   if place>=0 then
   begin
      up := gCountry[j].upgradeplace[place].upgrade[0];
      u := _country_GetUpgradeIndexByUpgradeID(j, up, False);
      list.Clear;
      list.Add(best);
      if u>0 then _unit_MakeUpgrade(pl, list, u, True, True);
      n := n+1;
   end;
end;
""" % (x, z)
    return s + "res := 'n='+IntToStr(n);\n"


def gates(player, open_, part, parts):
    """the button of the gate for those of the player's gates whose number modulo PARTS is PART"""
    cond = S.ISGATE + ' and TObj(p).bbuilt'
    if parts > 1:
        cond += ' and (GetGameObjectUniqueIdByHandle(h) mod %d=%d)' % (parts, part)
    whole = S.gate(player, open_)
    assert whole.count(S.ISGATE) == 1
    return whole.replace(S.ISGATE, cond)


def shoot(player, x, z, guns_only=True, k=0, n=6):
    """the click with the guns (or also with every n-th man) on the piece of an enemy's wall or gate nearest to x, z"""
    men = '' if guns_only else ' or ((TObj(p).squad<0) and (GetGameObjectUniqueIdByHandle(h) mod %d=%d))' % (n, k)
    return economy.HEAD % {'p': player} + """var t, q : Integer;
var squads : TPtrList;
var d, dmin : Float;
dmin := 40;
for q:=0 to gc_MaxPlayerCount-1 do
if gMap.players[q].bexists and (gMap.players[q].team<>gMap.players[pi].team) then
for i:=0 to GetPlayerGameObjectsCountByHandle(GetPlayerHandleByIndex(q))-1 do
begin
   var h : Integer = GetGameObjectHandleByIndex(i, GetPlayerHandleByIndex(q));
   if (_misc_GetBaseObjID(h)=gc_baseid_obj) then
   begin
      var p : Pointer = _unit_GetTObj(h);
      if gObjProp[TObj(p).cid][TObj(p).id].bwall and (not TObj(p).bdead) and GetGameObjectPlayableObjectByHandle(h) then
      begin
         d := Abs(GetGameObjectPositionXByHandle(h)-(%.1f))+Abs(GetGameObjectPositionZByHandle(h)-(%.1f));
         if d<dmin then begin t := h; dmin := d; end;
      end;
   end;
end;
if t<>0 then
begin
   for i:=0 to GetPlayerGameObjectsCountByHandle(pl)-1 do
   begin
      var h : Integer = GetGameObjectHandleByIndex(i, pl);
      if (_misc_GetBaseObjID(h)=gc_baseid_obj) then
      begin
         var p : Pointer = _unit_GetTObj(h);
         if (not TObj(p).bdead) and (not gObjProp[TObj(p).cid][TObj(p).id].bbuilding) then
         if (gObjProp[TObj(p).cid][TObj(p).id].usage<>gc_obj_usage_peasant) then
         if gObjProp[TObj(p).cid][TObj(p).id].bartillery%s then list.Add(h);
      end;
   end;
   if list.GetCount>0 then _player_OrderUnitsToAttack(pi, t, list, squads, True, True);
   n := list.GetCount;
end;
res := 'n='+IntToStr(n);
""" % (x, z, men)


def wall(player, cid, usage, x0, z0, x1, z1, r, count=10):
    """a line of wall with two clicks, as economy.wall, of stone or wood"""
    a = economy.wall(player, cid, x0, z0, x1, z1, r, count)
    return a.replace('gc_obj_usage_weakwall', usage)


def money(player, amount):
    """for the host: wood and stone of the player"""
    return """if _net_IsServer then
begin
   _res_SetResToPlayerByIndex(%d, gc_resource_type_wood, %d);
   _res_SetResToPlayerByIndex(%d, gc_resource_type_stone, %d);
end;
res := 'n=1';
""" % (player, amount, player, amount)


# the buildings that can produce, and what: the button "endless" in each that stands idle
def produce(player, nation, peasant):
    cid, pike, shot, officer, drummer, horse = S.NATIONS[nation]
    s = """var pl : Integer = GetPlayerHandleByIndex(%d);
var i, n : Integer;
var list : TIntegerList;
""" % player
    for kind, unit in (('bar', pike), ('sta', horse[0]), ('dip', 'grenadierdip'), ('cen', peasant), ('art', 'cannon')):
        s += """list.Clear;
for i:=0 to GetPlayerGameObjectsCountByHandle(pl)-1 do
begin
   var h : Integer = GetGameObjectHandleByIndex(i, pl);
   if (GetGameObjectBaseNameByHandle(h)='%s') then
   if TObj(_unit_GetTObj(h)).bbuilt and (not TObj(_unit_GetTObj(h)).bdead) and (TObj(_unit_GetTObj(h)).orders[0].itype=gc_obj_order_type_none) then list.Add(h);
end;
if list.GetCount>0 then
begin
   var c : Integer = TObj(_unit_GetTObj(list.Get(0))).cid;
   var us : String = '%s';
   if _unit_ProduceUnit(pl, list, c, _unit_ConvertObjSIDToID(c, us), -1, True, True, True) then n := n+list.GetCount;
end;
""" % (nation + kind, unit)
    return s + "res := 'n='+IntToStr(n);\n"


def plan(o, players, teams, sites, T):
    """[(game time, copy, kind, script)]: what comes on top of the economy and the squad buttons of match.plan"""
    rnd, out, groups = random.Random(o['seed'] * 104729 + 5), [], 6
    for p in range(players):
        nation = o['nations'][p]
        cid = S.NATIONS[nation][0]
        foes = [q for q in range(players) if teams[q] != teams[p]]
        me = sites[p]
        opposite = sites[foes[[q for q in range(players) if teams[q] == teams[p]].index(p) % len(foes)]]
        go = lambda t, kind, k, x, z, attack: out.append((t, p, kind, S.click(k, groups, x, z, attack)))   # noqa: E731,B023
        for t in (.5, .3 * T, .6 * T, .85 * T):
            out.append((t + p * .1, p, 'produce', produce(p, nation, me['pea'])))
        # first everybody into the middle, army into army; in the middle of the match again, all to one point
        for t0, wide in ((2.0, 12), (.45 * T, 0)):
            for k in range(groups):
                go(t0 + .3 * k, 'clash', k, rnd.uniform(-3, 3), (me['z'] + opposite['z']) / 2 + rnd.uniform(-wide, wide), True)
        t, k = .1 * T + rnd.random() * 3, rnd.randrange(groups)
        while t < T:
            k, foe, r = (k + 1) % groups, sites[rnd.choice(foes)], rnd.random()
            if .42 * T < t < .52 * T:                      # that crowd is left alone
                t += 3
                continue
            if r < .12:                                    # home, through one's own gates, and out again
                go(t, 'home gate', k, *at(me, rnd.uniform(-8, 4), rnd.uniform(-12, 12)), False)
            elif r < .27:
                go(t, 'sortie', k, *at(me, -24, rnd.uniform(-20, 20)), rnd.random() < .5)
            elif r < .57:                                  # into the enemy's rings; if the gates are shut, against them
                go(t, 'assault', k, *at(foe, rnd.uniform(-8, 6), rnd.uniform(-14, 14)), rnd.random() < .6)
            elif r < .67:                                  # three groups to one point
                x, z = at(foe, -20, rnd.uniform(-15, 15))
                for j in range(3):
                    go(t + .2 * j, 'one point', (k + j) % groups, x, z, False)
            elif r < .8:                                   # exactly into a gate
                a, b = rnd.choice(rnd.choice(RINGS)[4])
                go(t, 'narrow', k, *at(rnd.choice((me, foe)), a, b), False)
            else:
                go(t, 'field', k, rnd.uniform(-18, 18), (me['z'] + foe['z']) / 2 + rnd.uniform(-18, 18), True)
            t += rnd.uniform(2, 4) * o['pace']
        # gates: some or all of them every few seconds; for a while all are shut, so that the enemy stands before them
        t, shut = 6 + rnd.random() * 4, (.55 * T, .72 * T) if teams[p] == 1 else (.25 * T, .42 * T)
        out.append((shut[0], p, 'shut all', gates(p, False, 0, 1)))
        out.append((shut[1], p, 'open all', gates(p, True, 0, 1)))
        while t < T:
            if not shut[0] - 3 < t < shut[1]:
                open_ = rnd.random() < .5
                out.append((t, p, 'open' if open_ else 'shut', gates(p, open_, rnd.randrange(3), rnd.choice((1, 3, 3)))))
            t += rnd.uniform(3, 6)
        t = 10 + rnd.random() * 5
        while t < T:                                       # the guns, sometimes with men, at gates and walls
            foe = sites[rnd.choice(foes)]
            a, b = rnd.choice(rnd.choice(RINGS)[4])
            out.append((t, p, 'shoot', shoot(p, *at(foe, a, b + rnd.choice((0, 0, 4))), rnd.random() < .7, rnd.randrange(groups))))
            t += rnd.uniform(7, 12)
        t = 8 + rnd.random() * 6
        while t < T:                                       # new walls: before the enemy, in the crowd, across the own gates
            x, z = (int(v) for v in rnd.choice((at(me, -22, rnd.uniform(-20, 20)), at(me, -30, rnd.uniform(-20, 20)),
                                                at(me, rnd.uniform(-15, 28), rnd.uniform(-24, 24)))))
            out.append((t, p, 'draw', wall(p, cid, rnd.choice((STONE, WOOD)), x, z, x + rnd.randrange(-6, 7),
                                           z + rnd.choice((-1, 1)) * rnd.randrange(6, 16), rnd.randrange(1000))))
            t += rnd.uniform(9, 16)
        for f in (.2, .5, .75):                            # the money ends in the middle of the line
            t = f * T + 3 * p
            x, z = (int(v) for v in at(me, -24 - 2 * p % 5, -12))
            out += [(t, 0, 'poor', money(p, 60)), (t + 4, p, 'draw poor', wall(p, cid, rnd.choice((STONE, WOOD)), x, z, x, z + 24, 3)),
                    (t + 9, 0, 'rich', money(p, 900000))]
        t = 15 + rnd.random() * 10
        while t < T:                                       # new gates, anywhere in the own walls
            a, b = rnd.uniform(-18, 30), rnd.uniform(-27, 27)
            out.append((t, p, 'new gate', make_gates(p, [at(me, a, b)])))
            t += rnd.uniform(14, 24)
    return out


# ---------------------------------------------------------------------------------- what the walls and gates did

def cells(look, walls, gate_ids, open_tag):
    """({cell: uid} of the finished pieces of wall, {uid: (x, z, open)} of the gates, the uids of all pieces) of one look"""
    w, g, every = {}, {}, set()
    for u, r in look.items():
        t = r[11] * 1000 + r[9]
        if r[12] & 1:
            continue
        if t in gate_ids:
            g[u] = (r[1], r[2], bool(r[4] & open_tag))
        elif t in walls:
            every.add(u)
            if r[12] & 2:
                w[math.floor(r[1]), math.floor(r[2])] = u
    return w, g, every


def gate_cells(w, g):
    """{cell: open} of the gates: a gate takes the place of three pieces of wall, its own cell and the next on both sides"""
    out = {}
    for x, z, open_ in g.values():
        c = math.floor(x), math.floor(z)
        along = [(i, j) for i, j in ((1, 0), (0, 1)) if (c[0] + 2 * i, c[1] + 2 * j) in w or (c[0] - 2 * i, c[1] - 2 * j) in w]
        for i, j in along if len(along) == 1 else ():
            out[c[0] + i, c[1] + j] = out[c[0] - i, c[1] - j] = open_
        out[c] = open_
    return out


def way_round(a, b, shut, most):
    """is there a way from cell A to cell B no longer than MOST that does not touch a cell of SHUT (nor its corner)?"""
    best, todo = {a: 0.0}, [(0.0, a)]
    while todo:
        d, c = heapq.heappop(todo)
        if c == b:
            return True
        if d > best[c]:
            continue
        for i in (-1, 0, 1):
            for j in (-1, 0, 1):
                n = c[0] + i, c[1] + j
                e = d + math.hypot(i, j)
                if n == c or e + math.hypot(b[0] - n[0], b[1] - n[1]) > most or n in shut or e >= best.get(n, 1e9) or \
                        i and j and ((c[0] + i, c[1]) in shut or (c[0], c[1] + j) in shut):
                    continue
                best[n] = e
                heapq.heappush(todo, (e, n))
    return False


def crossed(old, new, w, g, blds):
    """units that went through a finished piece of wall or a gate between two looks: {uid: 'wall' | 'shut gate' | 'open gate'}.
    A look a second: the straight line between two places may cut a corner that the unit went round. So a wall or shut gate
    counts only if there is no way round it that the unit could have run in this time"""
    gates = gate_cells(w, g)
    shut, out = set(w) | {c for c, open_ in gates.items() if not open_}, {}
    for u, b in new.items():
        a = old.get(u)
        if a is None or b[11] * 1000 + b[9] in blds or (b[12] | a[12]) & 1:
            continue
        dx, dz = b[1] - a[1], b[2] - a[2]
        d = math.hypot(dx, dz)
        if not .3 < d < 8:
            continue
        ca, cb, hit = (math.floor(a[1]), math.floor(a[2])), (math.floor(b[1]), math.floor(b[2])), None
        for k in range(1, int(d * 4)):
            c = math.floor(a[1] + dx * k / int(d * 4)), math.floor(a[2] + dz * k / int(d * 4))
            if c in shut and c not in (ca, cb):
                hit = 'wall' if c in w else 'shut gate'
                break
            if c in gates:
                hit = 'open gate'
        if hit in ('wall', 'shut gate') and (ca in shut or cb in shut or way_round(ca, cb, shut, 1.4 * d + 2.5)):
            continue
        if hit:
            out[u] = hit
    return out


def inside(s, x, z, r):
    front, back, half = RINGS[r][:3]
    return front < (x - s['x']) * s['ux'] < back and abs(z - s['z']) < half


def measure(raw):
    """the counts of a match, for the host and every client"""
    from matchdata import Look
    meta = json.loads((raw / 'meta.json').read_text())
    walls, gate_ids, blds = (set(x) for x in types(meta['types']))
    sites, m = meta['sites'], meta['marks']
    looks = [Look(raw / ('look%d.bin' % i)) for i in range(len(list(raw.glob('look?.bin'))))]
    H, out = looks[0], [collections.Counter() for _ in looks]
    who, last, since = [collections.defaultdict(set) for _ in looks], [None] * len(looks), [{} for _ in looks]
    stuck, runs = [{} for _ in looks], [collections.defaultdict(list) for _ in looks]
    k = [0] * len(looks)
    for i in range(len(H.full)):
        t = H.full[i][0]
        if not m['battle'] <= t <= m['end']:
            continue
        host = None
        for c, L in enumerate(looks):
            while k[c] + 1 < len(L.full) and abs(L.full[k[c] + 1][0] - t) <= abs(L.full[k[c]][0] - t):
                k[c] += 1
            if abs(L.full[k[c]][0] - t) > .4:
                continue
            us = L.units(k[c])
            w, g, every = cells(us, walls, gate_ids, 1 << OPEN_BIT)
            n = out[c]
            n['looks'] += 1
            n['pieces of wall, mean'] += len(w)
            n['gates, mean'] += len(g)
            n['open gates, mean'] += sum(x[2] for x in g.values())
            if last[c]:
                for u, kind in crossed(last[c], us, w, g, blds).items():
                    n['went through a ' + kind] += 1
                    who[c][kind].add(u)
            last[c] = us
            # walks, but has stayed within 0.7 for 10 s, less than 3 from a wall or gate
            for u, r in us.items():
                if r[11] * 1000 + r[9] in blds or r[12] & 1 or not r[4] & 16:
                    stuck[c].pop(u, None)
                    continue
                p = stuck[c].get(u)
                if p is None or math.hypot(p[1] - r[1], p[2] - r[2]) > .7:
                    stuck[c][u] = (t, r[1], r[2])
                elif t - p[0] >= 10:
                    x, z = math.floor(r[1]), math.floor(r[2])
                    by = any((x + i, z + j) in w for i in range(-3, 4) for j in range(-3, 4)) or \
                        any(abs(r[1] - q[0]) < 3 and abs(r[2] - q[1]) < 3 for q in g.values())
                    n['stuck with an order, unit seconds ' + ('at a wall or gate' if by else 'elsewhere')] += 1
            if c == 0:
                host = us, every, g
                continue
            hu, hw, hg = host                              # hw, every: the pieces, finished or not
            n['compared'] += 1
            for name, a, b in (('wall', hw, every), ('gate', set(hg), set(g)),
                               ('building', {u for u, r in hu.items() if r[11] * 1000 + r[9] in blds and not r[12] & 1} - hw - set(hg),
                                {u for u, r in us.items() if r[11] * 1000 + r[9] in blds and not r[12] & 1} - every - set(g))):
                keep(runs[c], since[c], name + ' on the host only', a - b, t)
                keep(runs[c], since[c], name + ' on the client only', b - a, t)
            keep(runs[c], since[c], 'gate open on one copy only', {u for u in g if u in hg and g[u][2] != hg[u][2]}, t)
            ins, at_gate = set(), {(math.floor(x) + i, math.floor(z) + j) for x, z, _ in hg.values() for i in range(-6, 7)
                                   for j in range(-6, 7) if i * i + j * j <= 36}
            for u, r in us.items():
                q = hu.get(u)
                if q is None or r[11] * 1000 + r[9] in blds or (r[12] | q[12]) & 1:
                    continue
                n['units compared'] += 1
                d, by = math.hypot(r[1] - q[1], r[2] - q[2]), 'within 6 of a gate' if (math.floor(q[1]), math.floor(q[2])) in at_gate else 'elsewhere'
                by = 'after the battle ' + by if t > m['calm'] else by
                n[by] += 1
                for far in (1, 4, 16):
                    n['%s, > %d' % (by, far)] += d > far
                if any(inside(s, r[1], r[2], j) != inside(s, q[1], q[2], j) for s in sites for j in (0, 1)):
                    n['inside a ring on one copy only'] += 1
                    ins.add(u)
            keep(runs[c], since[c], 'inside a ring on one copy only', ins, t)
    res = []
    for c, n in enumerate(out):
        r = {q: round(v / max(n['looks'], 1), 1) if 'mean' in q else v for q, v in n.items()}
        r['units through'] = {q: len(v) for q, v in who[c].items()}
        if c:
            r['not the same units through'] = {q: len(who[c][q] ^ who[0][q]) for q in ('wall', 'shut gate', 'open gate')}
            r['inside a ring on one copy only, %'] = round(100 * n['inside a ring on one copy only'] / max(n['units compared'], 1), 2)
            for by in (when + where for when in ('', 'after the battle ') for where in ('within 6 of a gate', 'elsewhere')):
                for far in (1, 4, 16):
                    r['%s, > %d, %%' % (by, far)] = round(100 * r.pop('%s, > %d' % (by, far), 0) / max(n[by], 1), 2)
            r['differences'] = {}
            for q, v in sorted(runs[c].items()):
                for u, (a, _) in list(since[c].items()):   # those that last until the end
                    if u[0] == q:
                        v.append(since[c][u][1] - a)
                r['differences'][q] = {'times': len(v), 'over 3 s': sum(x > 3 for x in v), 'over 10 s': sum(x > 10 for x in v),
                                       'longest s': round(max(v), 1)}
        res.append(r)
    return res


def keep(runs, since, name, now, t):
    """notes how long the things NOW have been in the state NAME"""
    for u in now:
        a = since.setdefault((name, u), [t, t])
        a[1] = t
        runs[name]                                         # so the name is there even while the first one lasts
    for key in [x for x in since if x[0] == name and x[1] not in now]:
        a, b = since.pop(key)
        runs[name].append(b - a)


OPEN_BIT = 21                                              # gc_statetag_visual_stage_0


def types(text):
    """(walls, gates, all buildings) as country * 1000 + id, from the answers to scripts.TYPES"""
    w, g, b = set(), set(), set()
    for x in text.split(';'):
        q = x.split(':')
        if len(q) == 3 and q[2] == 'True':
            k = int(q[0])
            b.add(k)
            (w if q[1][3:].startswith(('swa_', 'wwa_')) or 'wwa_' in q[1] else g if 'sga_' in q[1] or 'wga_' in q[1] else set()).add(k)
    return w, g, b


def batch(codes):
    """several orders in one command, done once even when one of them ends with an exception (a command that fails would be run
    again at every tick); the answers follow one another in 'all'"""
    return """var once : String = GetAppSaveDirectoryPath+'bench\\once%d.txt';
var all : String;
if IsFileExists(once) then res := 'again=1'
else
begin
   CloseFile(OpenFileWrite(once));
%s
   res := 'all='+all;
end;
""" % (time.time_ns(), '\n'.join("begin\nres := '';\n%s\nall := all+StrReplace(res, '|', ',')+'#';\nend;" % c for c in codes))


if __name__ == '__main__':
    from ways import RAW
    for name in sys.argv[1:]:
        r = measure(RAW / ('m-' + name))
        (RAW / ('m-' + name) / 'siege.json').write_text(json.dumps(r))
        for c, x in enumerate(r):
            print(name, 'host' if not c else 'client %d' % c, json.dumps(x, indent=1))
