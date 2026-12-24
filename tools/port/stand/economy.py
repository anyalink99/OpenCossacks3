"""Peasants, buildings, mines, upgrades and walls for a match (match.py --economy N: N peasants for each player).

Every order is given on the player's own copy by the calls of the interface (gui/menu.inc/onmousedown.inc and
eventunitcontrol.inc), so it goes over the network as a player's click does. What is chosen comes from the seed; what a copy
finds free or idle at that moment is its own knowledge, as it is a player's.
"""
import random

HEAD = """var pl : Integer = GetPlayerHandleByIndex(%(p)d);
var pi : Integer = %(p)d;
var i, j, n : Integer;
var list : TIntegerList;
"""

# the peasants of a player into LIST: those without work first, then others, COUNT at most
HANDS = HEAD + """var again : Integer;
for again:=0 to 1 do
for i:=0 to GetPlayerGameObjectsCountByHandle(pl)-1 do
if list.GetCount<%(count)d then
begin
   var h : Integer = GetGameObjectHandleByIndex(i, pl);
   if (_misc_GetBaseObjID(h)=gc_baseid_obj) then
   begin
      var p : Pointer = _unit_GetTObj(h);
      if (gObjProp[TObj(p).cid][TObj(p).id].usage=gc_obj_usage_peasant) and (not TObj(p).bdead) and (TObj(p).insideofuid=0) then
      if ((again=0) and (TObj(p).orders[0].itype=gc_obj_order_type_none)) or
         ((again=1) and (TObj(p).orders[0].itype=gc_obj_order_type_gainres) and (GetGameObjectUniqueIdByHandle(h) mod 5=%(r)d mod 5)) then
      list.Add(h);
   end;
end;
"""

RESOURCES = ('wood', 'stone', 'food')


def gather(player, what, x, z, r, count=12):
    """a click on the resource nearest to x, z"""
    return HANDS % {'p': player, 'count': count, 'r': r} + """if list.GetCount>0 then
_player_OrderUnitsListToGainRes(list, %.1f, %.1f, gc_resource_type_%s, True);
res := 'n='+IntToStr(list.GetCount);
""" % (x, z, what)


def construct(player, cid, sid, x, z, r, count=8):
    """the peasants build SID at the first free place around x, z; the place is tried with the grey
    building of the interface, which belongs to the service player as there (else it would take an id of the match)"""
    return HANDS % {'p': player, 'count': count, 'r': r} + """var sid : String = '%(sid)s';
var x, z : Float;
if (list.GetCount>0) and (_player_CheckAccessControlRequirements(pl, %(cid)d, sid)=gc_result_checkaccesscontrolreq_ok) then
begin
   var d : Integer = _player_CreateConstructionDummyBySID(GetPlayerHandleByIndex(gc_playerind_misc), %(cid)d, sid, %(x).1f, %(z).1f);
   var us : Integer = gObjProp[%(cid)d][_unit_ConvertObjSIDToID(%(cid)d, sid)].usage;
   for i:=0 to 11 do
   for j:=0 to 7 do
   if n=0 then
   begin
      x := floor((%(x).1f+cos(j*0.785398)*i*2)*2)/2+0.25; z := floor((%(z).1f+sin(j*0.785398)*i*2)*2)/2+0.25;
      if _misc_CanPlaceBuilding(d, pi, us, x, z, gc_path_mincoldist, 0.26, 0.5, gc_path_minemincoldist, True) then n := 1;
   end;
   GameObjectDestroyByHandle(d);
   if n>0 then _player_ConstructBuildingList(pl, %(cid)d, sid, x, z, list, True, True);
end;
res := 'n='+IntToStr(n);
""" % {'cid': cid, 'sid': sid, 'x': x, 'z': z}


def mine(player, cid, x, z, r, count=6):
    """a mine on the deposit nearest to x, z"""
    return HANDS % {'p': player, 'count': count, 'r': r} + """var kind, dep : Integer;
var x, z : Float;
_unit_FindMinePositionAndType(%(x).1f, %(z).1f, 40, kind, dep, x, z);
if (dep<>0) and (list.GetCount>0) then
begin
   var sid : String;
   case kind of
      gc_resource_type_gold : sid := gc_basename_minegold;
      gc_resource_type_iron : sid := gc_basename_mineiron;
      gc_resource_type_coal : sid := gc_basename_minecoal;
   end;
   var d : Integer = _player_CreateConstructionDummyBySID(GetPlayerHandleByIndex(gc_playerind_misc), %(cid)d, sid, x, z);
   if _misc_CanPlaceBuilding(d, pi, gc_obj_usage_mine, x, z, 0, 0.26, 0, -1, True) then n := 1;
   GameObjectDestroyByHandle(d);
   if n>0 then _player_ConstructBuildingList(pl, %(cid)d, sid, x, z, list, True, True);
end;
res := 'n='+IntToStr(n);
""" % {'cid': cid, 'x': x, 'z': z}


def enter(player, r, count=5):
    """into a mine of the player that has room"""
    return HANDS % {'p': player, 'count': count, 'r': r} + """var squads : TPtrList;
var m, k : Integer;
for i:=0 to GetPlayerGameObjectsCountByHandle(pl)-1 do
begin
   var h : Integer = GetGameObjectHandleByIndex(i, pl);
   if (_misc_GetBaseObjID(h)=gc_baseid_obj) then
   begin
      var p : Pointer = _unit_GetTObj(h);
      if (gObjProp[TObj(p).cid][TObj(p).id].usage=gc_obj_usage_mine) and TObj(p).bbuilt and (not TObj(p).bdead) then
      begin
         k := k+1;
         if (m=0) or (k mod 3=%d mod 3) then m := h;
      end;
   end;
end;
if (m<>0) and (list.GetCount>0) then
begin
   _player_OrderUnitsToGoInside(pi, list, squads, m, True, True);
   n := list.GetCount;
end;
res := 'n='+IntToStr(n);
""" % r


def upgrade(player, r):
    """the r-th of the upgrades whose buttons can be pressed now, in any building"""
    return HEAD % {'p': player} + """var hs, us : TIntegerList;
for i:=0 to GetPlayerGameObjectsCountByHandle(pl)-1 do
begin
   var h : Integer = GetGameObjectHandleByIndex(i, pl);
   if (_misc_GetBaseObjID(h)=gc_baseid_obj) then
   begin
      var p : Pointer = _unit_GetTObj(h);
      var c : Integer = TObj(p).cid;
      if gObjProp[c][TObj(p).id].bbuilding and TObj(p).bbuilt and (not TObj(p).bdead) and (TObj(p).orders[0].itype<>gc_obj_order_type_performupgrade) then
      begin
         var b : String = GetGameObjectBaseNameByHandle(h);
         var place : Integer = _country_GetUpgradePlaceIndexBySID(c, b, False);
         if place>=0 then
         for j:=0 to gc_country_upgradeplace_maxcount-1 do
         begin
            var u : String = gCountry[c].upgradeplace[place].upgrade[j];
            if u='' then break;
            var k : Integer = _country_GetUpgradeIndexByUpgradeID(c, u, False);
            if (k>0) then
            if gCountry[c].upgrade[k].enabled and (not gCountry[c].upgrade[k].bindividual) and (not gPlayer[pi].upgstate[c][k].done) and (not gPlayer[pi].upgstate[c][k].inprogress) then
            if _player_CheckAccessControlRequirements(pl, c, u)=gc_result_checkaccesscontrolreq_ok then
            begin
               hs.Add(h); us.Add(k);
            end;
         end;
      end;
   end;
end;
if us.GetCount>0 then
begin
   i := %d mod us.GetCount;
   list.Add(hs.Get(i));
   _unit_MakeUpgrade(pl, list, us.Get(i), True, True);
   n := us.Get(i);
end;
res := 'n='+IntToStr(n)+'|choice='+IntToStr(us.GetCount);
""" % r


def wall(player, cid, x0, z0, x1, z1, r, count=10):
    """a palisade drawn with the mouse from one point to another: the calls of the two clicks. Not where no piece finds a place:
    there the original script (writewall.inc) stops with an exception, again in every tick that repeats the order"""
    return HANDS % {'p': player, 'count': count, 'r': r} + """if list.GetCount>0 then
begin
   var sid : String;
   _misc_GetSIDBySprite(gc_obj_usage_weakwall, 2, %(cid)d, sid);
   gWallCluster.SetWallBuildMode(pi, %(cid)d, gc_obj_usage_weakwall);
   gWallCluster.FirstWall := False;
   gWallCluster.ConnectToPoint(%(x0)d, %(z0)d);
   gWallCluster.CreateSprites;
   _misc_UpdateWall(gWallCluster);
   gWallCluster.KeepSegment;
   gWallCluster.UndoSegment;
   gWallCluster.ConnectToPoint(%(x1)d, %(z1)d);
   gWallCluster.CreateSprites;
   _misc_UpdateWall(gWallCluster);
   for i:=0 to gWallCluster.Cells.GetCount-1 do
   begin
      var c : Pointer = gWallCluster.Cells.GetPointer(i);
      if TWallCell(c).goHnd<>0 then
      if _misc_CanPlaceBuilding(TWallCell(c).goHnd, pi, gc_obj_usage_weakwall, TWallCell(c).x+0.5, TWallCell(c).y+0.5, gc_path_mincoldist, 0.26, 0.5, gc_path_minemincoldist, True) then n := n+1;
   end;
   var a : Pointer = StateMachineGetArgDataByInd(GetPlayerStateMachineHandle(pl), gc_argplayer_plr);
   TPlayerArgs(a).fintlst := list;
   TPlayerArgs(a).fcid := %(cid)d;
   sid := SubStr(sid, 1, 6);                               // the kind of wall without its direction
   TPlayerArgs(a).fid := _unit_ConvertObjSIDToID(%(cid)d, sid);
   gWallClusterCreate := gWallCluster;
   if n>2 then PlayerExecuteStateByHandle(pl, 'WriteWall');
   gWallCluster.Clear(False);
   gWallCluster.SetWallBuildMode(-1, -1, -1);
   gWallClusterCreate.SetWallBuildMode(-1, -1, -1);
end;
res := 'n='+IntToStr(n);
""" % {'cid': cid, 'x0': x0, 'z0': z0, 'x1': x1, 'z1': z1}


SURRENDER = "_misc_Surrender(False);\nres := 'n=1';\n"


def names(nation):
    """the buildings a player of NATION asks for, in this order again and again"""
    com = {'rus': 'rus', 'tur': 'tur'}.get(nation, 'eur')
    return [com + 'mil', nation + 'bla', nation + 'hou', com + 'sto', nation + 'aca', nation + 'hou', nation + 'tem', nation + 'art',
            com + 'mar', nation + 'hou', com + 'tow']


def plan(seed, players, sites, nations, cids, T):
    """[(game time, player, kind, script)] for the whole match"""
    rnd, out = random.Random(seed * 7919 + 1), []
    for p in range(players):
        s, k, t = sites[p], 0, 1 + rnd.random()
        side = s['ux']
        spot = lambda a, b: (s['x'] + side * rnd.uniform(-a, a), s['z'] + rnd.uniform(-b, b))   # noqa: E731,B023
        for what in RESOURCES[:2]:
            out.append((t, p, 'gather', gather(p, what, *spot(6, 6), rnd.randrange(1000), 15)))
            t += 1
        while t < T:
            w = rnd.choices(('construct', 'gather', 'mine', 'enter', 'upgrade', 'wall'), (5, 5, 2, 3, 5, 1))[0]
            r = rnd.randrange(1000)
            if w == 'construct':
                out.append((t, p, w, construct(p, cids[p], names(nations[p])[k % 11], *spot(16, 22), r)))
                k += 1
            elif w == 'gather':
                out.append((t, p, w, gather(p, rnd.choice(RESOURCES), *spot(14, 20), r)))
            elif w == 'mine':
                out.append((t, p, w, mine(p, cids[p], *spot(40, 40), r)))
            elif w == 'enter':
                out.append((t, p, w, enter(p, r)))
            elif w == 'upgrade':
                out.append((t, p, w, upgrade(p, r)))
            else:
                x, z = (int(v) for v in spot(20, 24))
                out.append((t, p, w, wall(p, cids[p], x, z, x + rnd.randrange(-9, 10), z + rnd.randrange(-9, 10), r)))
            t += rnd.uniform(3, 6)
    return out
