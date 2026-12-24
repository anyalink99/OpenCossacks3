"""Large armies for a match (match.py --mass 1): formations of every size and shape, four hundred roundshiers built again and
again and joined into one formation, real production in many buildings, and men outside formations who crowd.

Every player against the others is --teams 1x1x1. The walls, gates and the economy are those of siege.py and economy.py. Orders
are clicks on the player's own copy; what a script finds free at that moment is that copy's own knowledge, as it is a player's.

  mass.py NAME [until=S]   what a match showed, by size of the formation, for loose men and for men fresh from production (in the
                           first S seconds of the battle)
"""
import collections
import json
import math
import random
import statistics
import sys
import threading
import time

import economy
import scripts as S
import siege

SIZES, SHAPES = (400, 196, 120, 72, 36, 15), ('SQUARE', 'LINE', 'KARE')
FORMED = .62                                               # the part of an army that stands in formations; the others stay loose
ROUND = 'roundshierdip'
STEP = .46
# the yard of a base beside it: the buildings that produce, and the point where their men gather
GRID = [(a, b) for a in (-12, -3, 6, 15, 24) for b in (0, -9, 9)]
YARD, GATHER, NEAR = 47, -28, 24
# the ground of the yard and the gathering point: half its breadth, its middle along the way, half its length
STRIP, MIDDLE, LONG = 20, -5, 46
WORKSHOPS = ['aca', 'bla'] + ['dip'] * 9 + ['bar'] * 3 + ['sta']


def alone(teams):
    """three players, each for himself: they stand in a triangle"""
    return len(teams) == 3 and len(set(teams)) == 3


def side(p):
    """where the base of player P stands across the way: the first alone on its side, the two others far from one another"""
    return (0, -78, 78)[p]


def yard(s):
    """the middle of the yard across the way: always away from the middle of the map, the enemy does not walk through it"""
    return -YARD if s['z'] < 0 else YARD


def kinds(nation):
    cid, pike, shot, officer, drummer, horse = S.NATIONS[nation]
    return (ROUND, pike, 'grenadierdip', shot)


def formations(nation, n):
    """[(kind, size, shape)] for an army of N, all sizes in turn, the largest first"""
    out, left, k = [], int(n * FORMED), 0
    while left >= SIZES[-1]:
        for size in SIZES:
            if size <= left:
                out.append((kinds(nation)[(k + k // 6) % 4], size, SHAPES[(k + k // 3) % 3]))
                left -= size + 2
                k += 1
    return sorted(out, key=lambda x: -x[1])


def loose(nation, n):
    """[(kind, count)]: the men outside formations, in crowds of up to 60"""
    horse, out, k = S.NATIONS[nation][5], [('cannon', max(2, n // 200)), ('howitzer', max(2, n // 400))], 0
    left = n - sum(c for _, c in out)
    pool = kinds(nation) + (horse[0], 'archerdip', horse[2], 'lightinfantrydip')
    while left > 0:
        out.append((pool[k % len(pool)], min(60, left)))
        left -= 60
        k += 1
    return out


def pack(blocks, half, front, back):
    """places for blocks [(breadth, depth)] on shelves across the way, from FRONT to BACK: [(a, b)] of their corners; None: no room"""
    out, a, b, deep = [], back, -half, 0
    for w, d in blocks:
        if b + w > half:
            a, b, deep = a - deep - .8, -half, 0
        out.append((a - d, b) if a - d >= front else None)
        b, deep = b + w + .8, max(deep, d)
    return out


def layout(nation, n):
    """[(a, b, kind, count, row, formation or None)]: where every block of an army stands before the base; an officer and a drummer
    before each formation"""
    fs = formations(nation, n)
    todo = [(k, size + size // 25 + 1, (k, size, shape)) for k, size, shape in fs]
    todo += [(k, c, None) for k, c in loose(nation, n - sum(x[1] + 2 for x in fs))]
    size = [(math.ceil(math.sqrt(c)) * (STEP if k not in S.GUNS else 1.6),) * 2 for k, c, _ in todo]
    size = [(w, d + (1.2 if f else 0)) for (w, d), (_, _, f) in zip(size, todo)]
    out = []
    for (k, c, f), at in zip(todo, pack(size, 32, -84, -21)):
        if at:
            out.append((at[0], at[1], k, c, math.ceil(math.sqrt(c)), f))
    return out


def spawn(s, player, nation, block):
    """the scripts that make one block, at most 200 men in each; the officer and the drummer in front"""
    a, b, kind, count, row, f = block
    cid, step, out = S.NATIONS[nation][0], 1.6 if kind in S.GUNS else STEP, []
    rows = max(1, 200 // row)
    for r in range(0, math.ceil(count / row), rows):
        x, z = siege.at(s, a + (1.2 if f else 0) + r * step, b)
        n = min(count - r * row, rows * row)
        out.append(S.HEAD % player + """for i:=0 to %d do
begin
   x := %.2f+(i div %d)*%.2f; z := %.2f+(i mod %d)*%.2f;
   if (GetMapCollisionTag(x, z, False)=0) then
   begin
      TPlayerArgs(a).fracename := 'units'; TPlayerArgs(a).fbasename := '%s';
      TPlayerArgs(a).fposx := x; TPlayerArgs(a).fposz := z; TPlayerArgs(a).fcid := -%d;
      PlayerExecuteStateByHandle(pl, 'WriteNew');
      made := made+1;
   end
   else skip := skip+1;
end;
res := 'made='+IntToStr(made)+'|skip='+IntToStr(skip);
""" % (n - 1, x, row, step * s['ux'], z, row, step, kind, cid))
    if f:
        x, z = siege.at(s, a, b + row * step / 2)
        out += [ringed(player, cid, S.NATIONS[nation][k], 1, x, z + .7 * (k - 3), 0) for k in (3, 4)]
    return out


def ringed(player, cid, kind, n, x, z, r):
    """N units at the first free places around x, z, from R outwards"""
    return S.HEAD % player + """for i:=0 to 599 do
if made<%d then
begin
   x := %.2f+cos(i*2.39996)*(%.2f+0.45*sqrt(i)); z := %.2f+sin(i*2.39996)*(%.2f+0.45*sqrt(i));
   if (GetMapCollisionTag(x, z, False)=0) then
   begin
      TPlayerArgs(a).fracename := 'units'; TPlayerArgs(a).fbasename := '%s';
      TPlayerArgs(a).fposx := x; TPlayerArgs(a).fposz := z; TPlayerArgs(a).fcid := -%d;
      PlayerExecuteStateByHandle(pl, 'WriteNew');
      made := made+1;
   end;
end;
res := 'made='+IntToStr(made)+'|skip=0';
""" % (n, x, r, z, r, kind, cid)


def around(s, player, nation, block, n, k):
    """N men of a block more, around its officer"""
    a, b, kind, count, row, f = block
    return ringed(player, S.NATIONS[nation][0], kind, n, *siege.at(s, a, b + row * STEP / 2), 1.5 * k)


# the free officers of a player: those at the gathering point into INS, the others into OFFS
FREE = """var offs, ins : TIntegerList;
for i:=0 to GetPlayerGameObjectsCountByHandle(pl)-1 do
begin
   var h : Integer = GetGameObjectHandleByIndex(i, pl);
   if (_misc_GetBaseObjID(h)=gc_baseid_obj) then
   if (GetGameObjectBaseNameByHandle(h)='%(off)s') then
   if (not TObj(_unit_GetTObj(h)).bdead) and (TObj(_unit_GetTObj(h)).squad<0) and GetGameObjectPlayableObjectByHandle(h) then
   if (Abs(GetGameObjectPositionXByHandle(h)-(%(x).1f))+Abs(GetGameObjectPositionZByHandle(h)-(%(z).1f))<%(r)d) then ins.Add(h) else offs.Add(h);
end;
var off : Integer;
"""
# the one of INS nearest to a place
NEAREST = """var far : Float = 1000;
for i:=0 to ins.GetCount-1 do
if (Abs(GetGameObjectPositionXByHandle(ins.Get(i))-(%(x).1f))+Abs(GetGameObjectPositionZByHandle(ins.Get(i))-(%(z).1f))<far) then
begin
   off := ins.Get(i);
   far := Abs(GetGameObjectPositionXByHandle(off)-(%(x).1f))+Abs(GetGameObjectPositionZByHandle(off)-(%(z).1f));
end;
"""
# what the squad button does with the free officer OFF, the formation FNAME and the kind of men SID
TAKE = """if (off<>0) then
begin
   var f : Integer = _misc_GetFormationIndexBySID(fname);
   gTmpIntListGUISquadList.Clear;
   if (f>=0) then
   if _unit_MakeSquadList(off, f, -1, gc_gameplay_officersearchradius, sid, gTmpIntListGUISquadList, true) then
   begin
      var a : Pointer = StateMachineGetArgDataByInd(GetPlayerStateMachineHandle(pl), gc_argplayer_plr);
      TPlayerArgs(a).fid := pi; TPlayerArgs(a).fsid := sid; TPlayerArgs(a).find := f;
      TPlayerArgs(a).fofficer := off; TPlayerArgs(a).fdrummer := 0; TPlayerArgs(a).fposition := True;
      TPlayerArgs(a).fbstate := False; TPlayerArgs(a).fintlst := nil;
      PlayerExecuteStateByHandle(pl, 'WriteSquadNew');
      n := 1;
   end;
end;
"""


def make(player, nation, x, z, kind, size, shape):
    """the squad button of the free officer at x, z"""
    return economy.HEAD % {'p': player} + FREE % {'off': S.NATIONS[nation][3], 'x': x, 'z': z, 'r': 14} + \
        NEAREST % {'x': x, 'z': z} + "var fname : String = '%s%d';\nvar sid : String = '%s';\n" % (shape, size, kind) + TAKE + \
        "res := 'n='+IntToStr(n)+'|officers='+IntToStr(ins.GetCount);\n"


def again(player, nation, gx, gz, kinds_, size, shape, r):
    """the squad button of any free officer, for new formations of all sizes in the battle: of those who stand somewhere with the
    first kind of men, or, if there are more than the four hundred need, of one at the gathering point with the second"""
    return economy.HEAD % {'p': player} + FREE % {'off': S.NATIONS[nation][3], 'x': gx, 'z': gz, 'r': NEAR} + """var fname : String = '%s%d';
var sid : String = '%s';
if offs.GetCount>0 then off := offs.Get(%d mod offs.GetCount)
else if ins.GetCount>2 then begin off := ins.Get(%d mod ins.GetCount); sid := '%s'; end;
""" % (shape, size, kinds_[0], r, r, kinds_[1]) + TAKE + "res := 'n='+IntToStr(n)+'|officers='+IntToStr(offs.GetCount+ins.GetCount);\n"


def strip(s):
    """where the four hundred gather and come from, as a condition on the unit H"""
    return "(Abs(GetGameObjectPositionXByHandle(h)-(%.1f))<%d) and (Abs(GetGameObjectPositionZByHandle(h)-(%.1f))<%d)" % (
        siege.at(s, MIDDLE, 0)[0], LONG, s['z'] + yard(s), STRIP)


def cycle(player, nation, s, turn):
    """the four hundred: if so many roundshiers wait there, the button for 400 of the officer nearest to the gathering point"""
    x, z = siege.at(s, GATHER, yard(s))
    count = NEAREST % {'x': x, 'z': z} + """var wait : Integer;
for i:=0 to GetPlayerGameObjectsCountByHandle(pl)-1 do
begin
   var h : Integer = GetGameObjectHandleByIndex(i, pl);
   if (_misc_GetBaseObjID(h)=gc_baseid_obj) then
   if (GetGameObjectBaseNameByHandle(h)='%s') then
   if (not TObj(_unit_GetTObj(h)).bdead) and (TObj(_unit_GetTObj(h)).squad<0) then
   if %s then wait := wait+1;
end;
if (wait<400) then off := 0;
var sid : String = '%s';
var fname : String = '%s400';
""" % (ROUND, strip(s), ROUND, SHAPES[turn % 3])
    return economy.HEAD % {'p': player} + FREE % {'off': S.NATIONS[nation][3], 'x': x, 'z': z, 'r': NEAR} + count + TAKE + \
        "res := 'n='+IntToStr(n)+'|wait='+IntToStr(wait)+'|officers='+IntToStr(ins.GetCount);\n"


ONE = 'if (TObj(p).squad<0) and (not TObj(p).bdead) then'      # how scripts.click takes a single unit


def spared(code, nation, s):
    """a click that leaves the roundshiers, officers and drummers who gather"""
    if code.count(ONE) != 1:
        return code
    return code.replace(ONE, ONE[:-5] + """ and not (%s and
         ((GetGameObjectBaseNameByHandle(h)='%s') or (GetGameObjectBaseNameByHandle(h)='%s') or (GetGameObjectBaseNameByHandle(h)='%s'))) then""" % (
        strip(s), ROUND, S.NATIONS[nation][3], S.NATIONS[nation][4]))


def send(player, gx, gz, x, z):
    """the click that sends every formation of 400 that still stands at the gathering point into the fight"""
    s, sq = S.click(0, 1, x, z, True), 'TSquad(q).fSelected := (TSquad(q).fUID mod 1=0);'
    assert (s.count(ONE), s.count(sq)) == (1, 1)
    return s.replace(ONE, 'if False then').replace(sq, """TSquad(q).fSelected := False;
   if (TSquad(q).fFormation>=0) and (TSquad(q).fBaseCount>=400) and (TSquad(q).GetCount>0) then
   begin
      var o : Integer = TSquad(q).Get(0);
      if (o<>0) then
      TSquad(q).fSelected := (Abs(GetGameObjectPositionXByHandle(o)-(%.1f))+Abs(GetGameObjectPositionZByHandle(o)-(%.1f))<%d);
   end;""" % (gx, gz, NEAR + 14))


def button(player, what, r):
    """fill, form or disband one of the formations of any size: its new shape has the same size"""
    whole = S.squad_button(player, what, r)
    old = 'TSquad(q).fBaseCount>=36'
    assert whole.count(old) == 1
    whole = whole.replace(old, 'TSquad(q).fBaseCount>=15')
    if what == 'fill':                                     # not always the first
        whole = whole.replace('if (cand<0) and (', 'if ((cand<0) or ((i mod 7)=%d)) and (' % (r % 7))
    if what == 'form':
        a = whole.index('var fs : String =')
        b = whole.index(';', a)
        whole = whole[:a] + """var was : Integer = TSquad(gPlayer[%d].squads.Get(cand)).fFormation;
   var fs : String = '%s'+IntToStr(gFormation[was].countunits)""" % (player, SHAPES[r % 3]) + whole[b:]
    return whole


def produce(player, what, gx, gz):
    """endless production in every idle building: WHAT = [(building, [units])], the k-th building of a kind makes the k-th unit.
    One call of the button starts one building only, so each gets its own. Then its rally point"""
    s = """var pl : Integer = GetPlayerHandleByIndex(%d);
var i, k, n : Integer;
var one : TIntegerList;
""" % player
    for kind, units in what:
        s += "k := 0;\nfor i:=0 to GetPlayerGameObjectsCountByHandle(pl)-1 do\nbegin\n   var h : Integer = GetGameObjectHandleByIndex(i, pl);\n" \
             "   if (GetGameObjectBaseNameByHandle(h)='%s') then\n   if TObj(_unit_GetTObj(h)).bbuilt and (not TObj(_unit_GetTObj(h)).bdead) then\n   begin\n" \
             "      var us : String = '%s';\n" % (kind, units[0])
        for j, u in enumerate(units[1:], 1):
            s += "      if (k mod %d)=%d then us := '%s';\n" % (len(units), j, u)
        s += """      k := k+1;
      if (TObj(_unit_GetTObj(h)).orders[0].itype=gc_obj_order_type_none) then
      begin
         one.Clear;
         one.Add(h);
         if _unit_ProduceUnit(pl, one, TObj(_unit_GetTObj(h)).cid, _unit_ConvertObjSIDToID(TObj(_unit_GetTObj(h)).cid, us), -1, True, True, True) then n := n+1;
%s      end;
   end;
end;
""" % ('' if kind.endswith('cen') else '         _unit_SetRallyPoint(h, %.1f, %.1f, True, True);\n' % (gx, gz))
    return s + "res := 'n='+IntToStr(n);\n"


def workshop(nation, peasant):
    """the first building of a kind stands inside the rings, where the gates may be shut: the officers come from another"""
    cid, pike, shot, officer, drummer, horse = S.NATIONS[nation]
    return [(nation + 'dip', ['grenadierdip'] + [ROUND] * 4), (nation + 'bar', [pike, officer, drummer, shot]),
            (nation + 'sta', [horse[0]]), (nation + 'cen', [peasant]), (nation + 'art', ['cannon'])]


def reserve(player, nation, places, target, r):
    """on the host: loose men where the army has fewer than TARGET, at most 160; the ids they got are noted"""
    ks = kinds(nation) + (S.NATIONS[nation][5][0],)
    s = """var alive : Integer = gPlayer[%d].counter.farmused;
var was : Integer = GetMapNextUniqId;
var lack : Integer = %d-alive;
if lack>160 then lack := 160;
""" % (player, target) + S.HEAD % player
    for j, (x, z) in enumerate(places):
        s += "if lack>%d then\nbegin\n%send;\n" % (40 * j + 20, S.block(ks[(r + j) % len(ks)], S.NATIONS[nation][0], 40, 8, x, z, .55))
    return s + "res := 'made='+IntToStr(made)+'|alive='+IntToStr(alive)+'|from='+IntToStr(was)+'|to='+IntToStr(GetMapNextUniqId);\n"


def plan(o, players, sites, T, orders):
    """ORDERS, those of siege.plan and the economy, and on top of them [(game time, copy, kind, script)]"""
    rnd, target = random.Random(o['seed'] * 15485863 + 11), o['units'] + int(o['economy'])
    gather = [siege.at(s, GATHER, yard(s)) for s in sites]
    out = [(t, p, kind, spared(code, o['nations'][p], sites[p]) if p < players and kind != 'home' else code)
           for t, p, kind, code in orders if kind not in ('produce', 'reserve', 'make', 'fill', 'form', 'disband')]
    for p in range(players):
        nation, s, (gx, gz) = o['nations'][p], sites[p], gather[p]
        foes = [q for q in range(players) if q != p]
        t = .1
        while t < T:                                       # also the buildings that are new or stopped
            out.append((t, p, 'work', produce(p, workshop(nation, s['pea']), gx, gz)))
            t += 20
        t, turn = 8 + p, p
        while t < T:
            out.append((t, p, 'cycle', cycle(p, nation, s, turn)))
            foe, turn = sites[rnd.choice(foes)], turn + 1
            out.append((t + 4, p, 'send', send(p, gx, gz, *siege.at(foe, -26, rnd.uniform(-10, 10)))))
            t += 5
        t = 4 + rnd.random() * 3
        while t < T:
            w, r = rnd.choices(('again', 'fill', 'form', 'disband'), (5, 5, 3, 2))[0], rnd.randrange(1000)
            ks = rnd.choice(kinds(nation)), rnd.choice(kinds(nation)[1:])
            out.append((t, p, w, again(p, nation, gx, gz, ks, rnd.choice(SIZES), rnd.choice(SHAPES), r) if w == 'again' else button(p, w, r)))
            t += rnd.uniform(2, 4)
        t = 5 + 1.5 * p
        while t < T:
            spots = [siege.at(s, rnd.uniform(-46, -26), rnd.uniform(-26, 26)) for _ in range(4)]
            out.append((t, 0, 'reserve', reserve(p, nation, spots, target, rnd.randrange(1000))))
            t += 5
    return out


# ------------------------------------------------------------------------------------------------- the base and the army

def build(commands, host, p, nation, s, say):
    """the yard: what produces, beside the rings"""
    cid, n = S.NATIONS[nation][0], 0
    for kind, (a, b) in zip(WORKSHOPS, GRID):
        x, z = siege.at(s, a, yard(s) + b)
        r = commands(host, S.building(p, cid, nation + kind, x, z, 3))
        if 'uid' in r:
            s['bui'].setdefault(kind, []).append((int(r['uid']), float(r['x']), float(r['z'])))
            n += 1
    say('   yard of player', p, n, 'of', len(WORKSHOPS), 'buildings', {k: len(v) for k, v in s['bui'].items()})


def crowd(commands, copies, o, players, sites, meta, say):
    """the armies on the host, then every formation with the button on the player's own copy; what could not be made is noted"""
    host, cost, rnd = copies[0], [], random.Random(o['seed'])
    meta['army'] = []
    for p in range(players):
        nation, s, n = o['nations'][p], sites[p], int(o['economy'])
        blocks, put, skip = layout(nation, o['units']), 0, 0
        for b in blocks:
            lack = 0
            for code in spawn(s, p, nation, b):
                t = time.time()
                a = commands(host, code)
                put, skip = put + int(a['made']), skip + int(a['skip'])
                cost.append((int(a['made']), round(time.time() - t, 3)))
                lack += int(a['skip'])
            for k in range(1, 9):                          # a formation needs all of them: around its officer, further and further
                if not b[5] or lack <= b[3] - b[5][1]:
                    break
                n_ = min(lack, 160)
                a = commands(host, around(s, p, nation, b, n_, k))
                put, lack = put + int(a['made']), lack - int(a['made'])
        for k in range((n + 14) // 15):                    # 15 peasants in a block, as match.crowd has them
            commands(host, S.spawn(p, nation, [(s['x'] - 6 * s['ux'] + 3 * (k % 2), s['z'] - 8 + 4 * (k // 2), [(s['pea'], min(15, n - 15 * k), 5, .5)])]))
        more = 0
        for _ in range(60):                                # trees and water took some places
            spots = [siege.at(s, rnd.uniform(-84, -26), rnd.uniform(-30, 30)) for _ in range(4)]
            a = commands(host, reserve(p, nation, spots, o['units'] + n, rnd.randrange(1000)))
            more += int(a['made'])
            if int(a['alive']) >= o['units'] + n:
                break
        meta['army'].append({'blocks': len(blocks), 'put': put, 'no place': skip, 'put later': more, 'alive': int(a['alive']) + int(a['made']),
                             'formations wanted': dict(collections.Counter(b[5][1] for b in blocks if b[5]))})
        say('   player', p, nation, meta['army'][-1])
    meta['cost']['spawn'] = cost
    time.sleep(3)
    got = [collections.Counter() for _ in range(players)]

    def squads(p):
        nation, s = o['nations'][p], sites[p]
        todo = [b for b in layout(nation, o['units']) if b[5]]
        for turn in range(4):                              # again for those that were not made, with some men more
            left = []
            for b in todo:
                if turn:
                    commands(host, around(s, p, nation, b, b[5][1] // 8 + 6, 1))
                    time.sleep(.4)
                x, z = siege.at(s, b[0], b[1] + b[4] * STEP / 2)
                a = commands(copies[p], make(p, nation, x, z, *b[5]))
                if a.get('n') == '1':
                    got[p][b[5][1]] += 1
                else:
                    left.append(b)
                    if turn == 3:
                        say('   no formation for player', p, b, a)
                time.sleep(.15)
            todo = left
            if not todo:
                break
            time.sleep(2)
    th = [threading.Thread(target=squads, args=(p,)) for p in range(players)]
    [t.start() for t in th]
    [t.join() for t in th]
    meta['squads'] = [dict(x) for x in got]
    say('   formations by size', meta['squads'])
    time.sleep(3)


# ------------------------------------------------------------------------------------------------- what a match showed

def buckets(n):
    """the size of a formation by its members at the moment when nothing better is known"""
    return min(SIZES, key=lambda s: abs(math.log(max(n, 1) / s)))


def groups(us, blds, size):
    """{uid: 'formation 400' ... | 'loose'} of the living units of one look; SIZE = {(player, index): men of the full formation}"""
    n = collections.Counter((r[10], r[8]) for r in us.values() if r[8] >= 0 and not r[12] & 1)
    out = {}
    for u, r in us.items():
        if r[12] & 1 or r[11] * 1000 + r[9] in blds:
            continue
        k = r[10], r[8]
        out[u] = 'loose' if r[8] < 0 else 'formation %d' % (size.get(k) or buckets(n[k]))
    return out


def made(old, new, least=12):
    """formations that are new in this look: [((player, index), [uids])], when so many have joined one that they were not in before"""
    joined = collections.defaultdict(list)
    for u, r in new.items():
        if r[8] >= 0 and not r[12] & 1 and u in old and (old[u][10], old[u][8]) != (r[10], r[8]):
            joined[r[10], r[8]].append(u)
    whole = collections.Counter((r[10], r[8]) for r in new.values() if r[8] >= 0 and not r[12] & 1)
    return [(k, v) for k, v in joined.items() if len(v) >= least and len(v) >= .9 * whole[k]]


def stood(ticks, since, least=3.5):
    """the clock when a copy first drew no picture for LEAST seconds, from the rows [clock, .., .., pictures since the last] of its
    looks; None: it never stood. What comes after that is another match on this copy"""
    last = since
    for x in ticks:
        if x[0] < since:
            continue
        if x[3] > 0:
            last = x[0]
        elif x[0] - last > least:
            return last
    return None


def measure(raw, until=None):
    from formation import listed
    from matchdata import Look
    meta = json.loads((raw / 'meta.json').read_text())
    kind = {int(x.split(':')[0]): x.split(':')[1] for x in meta['types'].split(';') if x.count(':') == 2}
    blds, m = {int(x.split(':')[0]) for x in meta['types'].split(';') if x.count(':') == 2 and x.endswith('True')}, meta['marks']
    looks = [Look(raw / ('look%d.bin' % i)) for i in range(len(list(raw.glob('look?.bin'))))]
    spares = [(int(x['r']['from']), int(x['r']['to'])) for x in meta['orders'] if x['kind'] == 'reserve' and 'to' in x['r']]
    rows = json.loads((raw / 'squads.json').read_text()) if (raw / 'squads.json').exists() else []
    size, cut = {}, [stood(L.ticks, m['battle']) for L in looks]
    if until:                                              # only the first UNTIL seconds, to compare with a match that stood then
        m['calm'] = m['end'] = min(m['calm'], m['battle'] + until)
    for t, row in rows[:1]:
        size = {k: v['base'] for k, v in listed(row[0] or {}).items()}
    H, N, k = looks[0], [collections.Counter() for _ in looks], [0] * len(looks)
    first, old, events, alive, near = {}, None, [], [], [0] * len(looks)
    came, lost, full = collections.Counter(), [collections.Counter() for _ in looks], collections.Counter()
    for i in range(len(H.full)):
        t = H.full[i][0]
        if not m['battle'] - 1 <= t <= m['end'] + 1:
            continue
        hu = H.units(i)
        for u, r in hu.items():
            if u not in first:
                spare = any(a <= u < b for a, b in spares)
                first[u] = t if old is not None and not spare else 0
                if old is not None and r[11] * 1000 + r[9] not in blds:
                    came[r[10], 'reserve' if spare else 'peasants' if kind.get(r[11] * 1000 + r[9], 'pea').startswith('pea') else 'production'] += 1
        new = made(old, hu) if old else []
        for key, uids in new:
            size[key] = buckets(len(uids) - 2)
            full[key[0], size[key]] += 1
        who = groups(hu, blds, size)
        alive.append((round(t - m['battle']), [sum(hu[u][10] == p for u in who) for p in range(meta['players'])]))
        parts = ['battle' if t <= m['calm'] else '30 s after' if t <= m['calm'] + 30 else 'later'] + (['end'] if m['end'] - 1.6 < t else [])
        old = hu
        for c, L in enumerate(looks):
            if not c:
                continue
            while k[c] + 1 < len(L.full) and abs(L.full[k[c] + 1][0] - t) <= abs(L.full[k[c]][0] - t):
                k[c] += 1
            if abs(L.full[k[c]][0] - t) > .3 or cut[c] and t > cut[c]:
                continue
            near[c] += 1
            us, n = L.units(k[c]), N[c]
            for u, g in who.items():
                y, r = us.get(u), hu[u]
                if y is None or y[12] & 1:
                    lost[c]['dead or missing on the client only'] += 1
                    continue
                if y[10] != r[10] or y[9] != r[9]:
                    lost[c]['other owner or type'] += 1
                    continue
                d = math.hypot(r[1] - y[1], r[2] - y[2])
                for part in parts:
                    for g_ in ('all', g) + (('from production in the last 60 s',) if first[u] and t - first[u] <= 60 else ()):
                        n[part, g_, 'n'] += 1
                        if d > 1:
                            n[part, g_, 1] += 1
                            n[part, g_, 4] += d > 4
                            n[part, g_, 16] += d > 16
            for u, r in us.items():
                if u not in hu and not r[12] & 1 and r[11] * 1000 + r[9] not in blds:
                    lost[c]['on the client only'] += 1
            for key, uids in new:                          # the places at the moment when the host has made it, the members 3 s later
                d = sorted(math.hypot(hu[u][1] - us[u][1], hu[u][2] - us[u][2]) for u in uids if u in us)
                a, b = (x.units(min(q + 3, len(x.full) - 1)) for x, q in ((H, i), (L, k[c])))
                mine, his = ({u for u in uids if u in x and not x[u][12] & 1 and (x[u][10], x[u][8]) == key} for x in (a, b))
                live = {u for u in uids if u in a and u in b and not (a[u][12] | b[u][12]) & 1}
                if d:
                    events.append({'t': round(t - m['battle'], 1), 'copy': c, 'player': key[0], 'men': len(uids), 'size': size[key],
                                   'median': round(statistics.median(d), 2), 'most': round(d[-1], 2), '> 1': sum(x > 1 for x in d), '> 4': sum(x > 4 for x in d),
                                   'other members': len((mine ^ his) & live)})
    out = {'stood after, s': [x and round(x - m['battle'], 1) for x in cut], 'apart': {}, 'alive': alive[::10], 'made': events, 'lost': [{a: round(b / max(near[c + 1], 1), 2) for a, b in x.items()} for c, x in enumerate(lost[1:])],
           'came': {str(p): {b: n for (a, b), n in came.items() if a == p} for p in range(meta['players'])},
           'made by size': {str(p): {b: n for (a, b), n in sorted(full.items()) if a == p} for p in range(meta['players'])}}
    looks_ = {part: sum(1 for x in H.full if a <= x[0] <= b) for part, a, b in (('battle', m['battle'] - 1, m['calm']), ('30 s after', m['calm'], m['calm'] + 30),
                                                                                  ('later', m['calm'] + 30, m['end'] + 1), ('end', m['end'] - 1.6, m['end'] + 1))}
    for key in sorted({(a, b) for n in N[1:] for a, b, _ in n}):
        n_ = [n[key + ('n',)] for n in N[1:]]
        out['apart']['%s: %s' % key] = {'units a look': round(max(n_) / max(looks_[key[0]], 1)), **{
            '> %d, %%' % far: [round(100 * n[key + (far,)] / max(x, 1), 2) for n, x in zip(N[1:], n_)] for far in (1, 4, 16)}}
    done = [x for x in meta['orders'] if x['kind'] == 'cycle' and x['r'].get('n') == '1']
    out['four hundreds asked for'] = {str(p): sum(x['copy'] == p for x in done) for p in range(meta['players'])}
    out['waiting'] = {str(p): [int(x['r'].get('wait', -1)) for x in meta['orders'] if x['kind'] == 'cycle' and x['copy'] == p][::4] for p in range(meta['players'])}
    g = lambda a, q: float(a.get(q) or 0)                                      # noqa: E731
    for name, a, b in (('battle', m['battle'], m['calm']), ('after', m['calm'], m['end'] + 5)):
        for c in range(len(looks)):
            q = [row[c] for t, row in rows if a - 16 <= t <= b + 16 and row[c] and 'search' in row[c]]
            if len(q) > 1:
                dt = max(g(q[-1], 'gt') - g(q[0], 'gt'), .1)
                out.setdefault('search, ' + name, []).append({x: round((g(q[-1], y) - g(q[0], y)) / dt, 1) for x, y in (
                    ('orders a game second', 'search'), ('searches a game second', 'tries'))} | {'every, s': q[-1].get('const')})
    return out


def main(argv):
    import match as M
    until = next((float(x[6:]) for x in argv if x.startswith('until=')), None)
    for name in argv:
        if name.startswith('until='):
            continue
        raw = M.RAW / ('m-' + name)
        r = measure(raw, until)
        (raw / ('mass-until.json' if until else 'mass.json')).write_text(json.dumps(r))
        print(name, '| A COPY STOOD, counted until then: %s s' % r['stood after, s'] if any(r['stood after, s']) else '', '| four hundreds asked for', r['four hundreds asked for'], '| made by size', r['made by size'], '| came', r['came'])
        for q, v in r.items():
            if q.startswith('search') or q == 'lost':
                print('  ', q, v)
        for q, v in r['apart'].items():
            print('   %-46s %6d units | %s' % (q, v['units a look'], ' | '.join('%s %s' % (a, ' '.join(map(str, b))) for a, b in v.items() if a[0] == '>')))
        for size in SIZES:
            for c in sorted({x['copy'] for x in r['made']}):
                e = [x for x in r['made'] if x['size'] == size and x['copy'] == c]
                if e:
                    print('   made: %3d men, client %d: %3d times | median apart %.2f, most %.1f | > 1: %.1f %%, > 4: %.1f %% | other members in %d' % (
                        size, c, len(e), statistics.median(x['median'] for x in e), max(x['most'] for x in e), 100 * sum(x['> 1'] for x in e) / sum(x['men'] for x in e),
                        100 * sum(x['> 4'] for x in e) / sum(x['men'] for x in e), sum(x['other members'] > 0 for x in e)))
        print('   living units:', '  '.join('%d s %s' % (t, '/'.join(map(str, v))) for t, v in r['alive'][::3]))


if __name__ == '__main__':
    main(sys.argv[1:])
