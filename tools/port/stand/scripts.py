"""Script code for the matches: armies, bases and the orders of a player, given as the interface gives them.

No code here uses the game's random numbers for a decision: what is random comes from the match's seed (match.py), so a
match with the same seed gives the same orders."""

# country index, short name, line infantry, shooters, officer, drummer, cavalry, others (own units of the country and
# hired ones), peasants
NATIONS = {
    'pol': (6, 'pikemanpol', 'musketeerpol', 'officer', 'drummer', ('wingedhussar', 'dragoonpol', 'reiterpol')),
    'rus': (4, 'pikemanrus', 'strelet', 'officerrus', 'drummerrus', ('vityaz', 'cossackdon', 'dragoon18')),
    'fra': (1, 'pikeman', 'musketeer', 'officer', 'drummer', ('reiter', 'cuirassier', 'dragoon')),
    'aus': (0, 'pikeman', 'musketeeraus', 'officer', 'drummer', ('reiter', 'cuirassier', 'croat')),
    'tur': (10, 'pikemantur', 'jannisary', 'officertur', 'drummertur', ('spakh', 'tatar', 'lightinfantry')),
    'swe': (7, 'pikeman', 'musketeer', 'officer', 'drummer', ('reiterswe', 'hackapell', 'dragoon18')),
}
HIRED = ('grenadierdip', 'archerdip', 'roundshierdip', 'lightinfantrydip')
GUNS = ('cannon', 'howitzer')

HEAD = """var pl : Integer = GetPlayerHandleByIndex(%d);
var a : Pointer = StateMachineGetArgDataByInd(GetPlayerStateMachineHandle(pl), gc_argplayer_plr);
var i, made, skip : Integer;
var x, z : Float;
"""


def block(name, cid, n, width, x, z, step):
    """N units in rows, made one by one as a building makes them (WriteNew: created on the host, sent to all)"""
    return """for i:=0 to %d do
begin
   x := %.2f+(i mod %d)*%.2f; z := %.2f+(i div %d)*%.2f;
   if (GetMapCollisionTag(x, z, False)=0) then
   begin
      TPlayerArgs(a).fracename := 'units'; TPlayerArgs(a).fbasename := '%s';
      TPlayerArgs(a).fposx := x; TPlayerArgs(a).fposz := z; TPlayerArgs(a).fcid := -%d;
      PlayerExecuteStateByHandle(pl, 'WriteNew');
      made := made+1;
   end
   else skip := skip+1;
end;
""" % (n - 1, x, width, step, z, width, step, name, cid)


def army(nation, n):
    """[(name, count, row width, step)] of about N units: half of them in squads (36 men, officer, drummer)"""
    cid, pike, shot, officer, drummer, horse = NATIONS[nation]
    out, left, k = [], n, 0
    guns = max(2, n // 80)
    for g in GUNS:
        out.append((None, [(g, guns // 2, 10, 1.6)]))
        left -= guns // 2
    while left > 0:
        k += 1
        if k % 2:
            out.append(('squad', [(pike if k % 4 == 1 else shot, 38, 8, .55), (officer, 1, 1, 1), (drummer, 1, 1, 1)]))
            left -= 40
        else:
            name = (horse + HIRED)[k // 2 % (len(horse) + len(HIRED))]
            out.append((None, [(name, min(40, max(left, 1)), 8, .6)]))
            left -= 40
    return out


def spawn(player, nation, groups):
    """GROUPS: [(x, z, [(name, count, width, step)])]"""
    s = HEAD % player
    for x, z, units in groups:
        for j, (name, n, w, step) in enumerate(units):
            s += block(name, NATIONS[nation][0], n, w, x + (0, 1.2, 2.4)[j] if j else x, z - .7 if j else z, step)
    return s + "res := 'made='+IntToStr(made)+'|skip='+IntToStr(skip);\n"


def building(player, cid, sid, x, z, radius):
    """a finished building at the first free place near x, z (WriteNew makes it with all its hit points)"""
    return HEAD % player + """var j, k, tag : Integer;
var ok : Boolean;
for k:=0 to 14 do
for i:=0 to 7 do
if made=0 then
begin
   x := %.2f+cos(i*0.785398)*k*1.5; z := %.2f+sin(i*0.785398)*k*1.5;
   if (GetMapCollisionTagInRadius(x, z, %d, True)=0) and (GetMapCollisionTagInRadius(x, z, %d, False)=0) then
   begin
      TPlayerArgs(a).fracename := 'buildings'; TPlayerArgs(a).fbasename := '%s';
      TPlayerArgs(a).fposx := floor(x)+0.5; TPlayerArgs(a).fposz := floor(z)+0.5; TPlayerArgs(a).fcid := -%d;
      PlayerExecuteStateByHandle(pl, 'WriteNew');
      made := 1;
      res := 'uid='+IntToStr(GetGameObjectUniqueIdByHandle(TPlayerArgs(a).fresult))+'|x='+FloatToStr(floor(x)+0.5)+'|z='+FloatToStr(floor(z)+0.5);
   end;
end;
""" % (x, z, radius, radius, sid, cid)


EACH = """var pl : Integer = GetPlayerHandleByIndex(%(p)d);
var i, n : Integer;
for i:=GetPlayerGameObjectsCountByHandle(pl)-1 downto 0 do
begin
   var h : Integer = GetGameObjectHandleByIndex(i, pl);
   if (_misc_GetBaseObjID(h)=gc_baseid_obj) then
   begin
      var p : Pointer = _unit_GetTObj(h);
      if (not TObj(p).bdead) and (%(cond)s) then
      begin
         n := n+1;
         %(do)s
      end;
   end;
end;
res := 'n='+IntToStr(n);
"""
ISWALL = 'gObjProp[TObj(p).cid][TObj(p).id].bwall'
ISGATE = 'gObjProp[TObj(p).cid][TObj(p).id].bgate'


def palisade(player, cid, x0, x1, z, sprite=2):
    """a row of palisade pieces (sprite 14: the gate), finished at once"""
    xs = range(x0, x1 + 1)
    return """var pl : Integer = GetPlayerHandleByIndex(%d);
var sid : String; var n : Integer;
_misc_GetSIDBySprite(gc_obj_usage_weakwall, %d, %d, sid);
gIntegerList.Clear;
%s
res := 'wall='+IntToStr(n);
""" % (player, sprite, cid, '\n'.join('if _player_ConstructBuildingList(pl, %d, sid, %.1f, %.1f, gIntegerList, true, True)<>0 '
                                      'then n := n+1;' % (cid, x + .5, z + .5) for x in xs))


def finish_walls(player):
    return EACH % {'p': player, 'cond': ISWALL + ' and (not TObj(p).bbuilt)',
                   'do': 'TObj(p).hp := gPlayer[%d].objbase[TObj(p).cid][TObj(p).id].maxhp; _unit_ControlBuildProgress(h);'
                         % player}


def gate(player, open_):
    """the button of the gate, for the copy of PLAYER (eventunitcontrol.inc)"""
    return "gTmpIntList.Clear;\n" + EACH % {'p': player, 'cond': ISGATE, 'do': 'gTmpIntList.Add(h);'} + """
if (n>0) then
begin
   if (_net_IsServer) then
   begin
      for i:=0 to gTmpIntList.GetCount-1 do _unit_SetTagStates(gTmpIntList.Get(i), %s);
   end
   else
   begin
      var ap : Pointer = StateMachineGetArgDataByInd(GetPlayerStateMachineHandle(pl), gc_argplayer_plr);
      TPlayerArgs(ap).fbstate := %s;
      TPlayerArgs(ap).fintlst := gTmpIntList;
      PlayerExecuteStateByHandle(pl, 'WriteGate');
   end;
end;
""" % ('gc_statetag_visual_stage_0' if open_ else 'gc_statetag_visual_none', open_)


def click(k, n, x, z, attack):
    """a player's click on the ground: every n-th squad and single soldier selected, then the calls of
    gui/menu.inc/onmousedown.inc (groups, stretch brush, one order per group)"""
    return """var pl : Integer = GetPlayerHandleInterfaceIO;
var pi : Integer = GetPlayerIndexByHandle(pl);
var i, n, m, ns : Integer;
gSelectedObjects.Clear;
for i:=0 to GetPlayerGameObjectsCountByHandle(pl)-1 do
begin
   var h : Integer = GetGameObjectHandleByIndex(i, pl);
   if (_misc_GetBaseObjID(h)=gc_baseid_obj) then
   begin
      var p : Pointer = _unit_GetTObj(h);
      if (TObj(p).squad<0) and (not TObj(p).bdead) then
      if (GetGameObjectUniqueIdByHandle(h) mod %(n)d=%(k)d) then
      if (not gObjProp[TObj(p).cid][TObj(p).id].bbuilding) and (gObjProp[TObj(p).cid][TObj(p).id].usage<>gc_obj_usage_peasant) and GetGameObjectPlayableObjectByHandle(h) then gSelectedObjects.Add(h);
   end;
end;
for i:=0 to gPlayer[pi].squads.GetCount-1 do
begin
   var q : Pointer = gPlayer[pi].squads.Get(i);
   TSquad(q).fSelected := (TSquad(q).fUID mod %(n)d=%(k)d);
end;
_player_CreateGroupsFromSelected;
var grSel : Integer = GetPlayerGrHandleByHandle(pl, gc_group_selected);
GroupSetPickedByHandle(grSel, True);
ClearPlayerStretchBrushGroups(pl);
if GetGroupCountGameObjectsByHandle(grSel)>0 then AddPlayerStretchBrushGroupHandle(grSel);
for i:=gPlayer[pi].squads.GetCount-1 downto 0 do
begin
   var q : Pointer = gPlayer[pi].squads.Get(i);
   var g : Integer = GetPlayerGrHandleByHandle(pl, TSquad(q).fGroupName);
   GroupSetPickedByHandle(g, TSquad(q).fSelected);
   if TSquad(q).fSelected then AddPlayerStretchBrushGroupHandle(g);
end;
SLogicFrmRotateSetStaticDir(False);
ProcessPlayerSLogicFrmRotate(pl, %(x).3f, %(z).3f, 0, -1, True);
UserStretchGroupsCopyToTemporary;
var r : Integer = SLogicFrmRotateGetStretchResult;
if r>0 then
for i:=0 to GetPlayerCountOfGroupsByHandle(pl)-1 do
begin
   var g : Integer = GetGRHandleByPlayerHandleByIndex(pl, i);
   if GroupGetPickedByHandle(g) and (GetGroupCountGameObjectsByHandle(g)>0) then
   begin
      var sx, sy, dx, dy, dz, rx, ry : Float;
      var gx : Float = GetPlayerStretchBrushGroupTargetPositionX(g);
      var gy : Float = GetPlayerStretchBrushGroupTargetPositionY(g);
      var a : Float = GetPlayerStretchBrushGroupTargetAngle(g);
      GetStretchBrushDirByAngle(a, dx, dy);
      _group_GetShiftByDir(g, dx, dy, sx, sy);
      dx := 0; dy := 0; dz := -1;
      VectorRotateY(dx, dy, dz, a);
      var q : Pointer = _player_GetSquadByGroup(pi, g);
      var s : Integer = -1;
      if q<>nil then s := TSquad(q).fIndex;
      GetGroupUncollidedPositionByHandle(g, gx-sx, gy-sy, -1, rx, ry);
      _player_SetGroupPosition(pl, g, s, rx+sx, ry+sy, gx, gy, dx, dz, False, False, (i=0), False, %(mode)s);
      n := n+1; m := m+GetGroupCountGameObjectsByHandle(g); if s>=0 then ns := ns+1;
   end;
end;
_player_ClearGroups(pi);
gSelectedObjects.Clear;
for i:=0 to gPlayer[pi].squads.GetCount-1 do TSquad(gPlayer[pi].squads.Get(i)).fSelected := False;
res := 'o='+IntToStr(n)+'|q='+IntToStr(ns)+'|u='+IntToStr(m);
""" % {'k': k, 'n': n, 'x': x, 'z': z,
       'mode': 'gc_obj_order_move_mode_attack' if attack else 'gc_obj_order_move_mode_default'}


# the version of the orders, kept in every result: 1 storm also ordered an attack on a dead castle, 2 it does not
ORDERS = 2


def storm(player, k, n, uid):
    """the click on an enemy building: every n-th soldier and squad attacks the object UID"""
    return """var pl : Integer = GetPlayerHandleByIndex(%(p)d);
var i, m : Integer;
var t : Integer = GetGameObjectHandleByUniqueId(%(uid)d);
var list : TIntegerList;
var sq : TPtrList;
// a player cannot click on a building that is dead: such an order leaves the clients with a target that is freed later,
// and an original client then ends with an access violation (0x7C3312)
if t<>0 then
if (_unit_GetTObj(t)=nil) or TObj(_unit_GetTObj(t)).bdead or (not GetGameObjectPlayableObjectByHandle(t)) then t := 0;
if t<>0 then
begin
   for i:=0 to GetPlayerGameObjectsCountByHandle(pl)-1 do
   begin
      var h : Integer = GetGameObjectHandleByIndex(i, pl);
      if (_misc_GetBaseObjID(h)=gc_baseid_obj) then
      begin
         var p : Pointer = _unit_GetTObj(h);
         if (TObj(p).squad<0) and (not TObj(p).bdead) and (GetGameObjectUniqueIdByHandle(h) mod %(n)d=%(k)d) then
         if (not gObjProp[TObj(p).cid][TObj(p).id].bbuilding) and (gObjProp[TObj(p).cid][TObj(p).id].usage<>gc_obj_usage_peasant) then list.Add(h);
      end;
   end;
   for i:=0 to gPlayer[%(p)d].squads.GetCount-1 do
   begin
      var q : Pointer = gPlayer[%(p)d].squads.Get(i);
      if (TSquad(q).fUID mod %(n)d=%(k)d) then begin sq.AddPointer(q); m := m+TSquad(q).GetCount; end;
   end;
   _player_OrderUnitsToAttack(%(p)d, t, list, sq, True, True);
   res := 'o='+IntToStr(list.GetCount+sq.GetCount)+'|q='+IntToStr(sq.GetCount)+'|u='+IntToStr(m+list.GetCount);
end
else res := 'o=0|q=0|u=0|gone=1';
""" % {'p': player, 'k': k, 'n': n, 'uid': uid}


def make_squads(player, pike, shot, officer, limit):
    """the squad button for free officers, at most LIMIT of them: 36 men of the kind that stands near"""
    return """var pl : Integer = GetPlayerHandleByIndex(%(p)d);
var i, k, made, free : Integer;
var offs : TIntegerList;
for i:=0 to GetPlayerGameObjectsCountByHandle(pl)-1 do
begin
   var h : Integer = GetGameObjectHandleByIndex(i, pl);
   if (_misc_GetBaseObjID(h)=gc_baseid_obj) then
   if (GetGameObjectBaseNameByHandle(h)='%(off)s') then
   if (not TObj(_unit_GetTObj(h)).bdead) and (TObj(_unit_GetTObj(h)).squad<0) then offs.Add(h);
end;
for i:=0 to offs.GetCount-1 do
for k:=0 to 1 do
if made<%(limit)d then
begin
   var h : Integer = offs.Get(i);
   if TObj(_unit_GetTObj(h)).squad<0 then
   begin
      var sid : String = '%(pike)s';
      if ((i+k) mod 2=1) then sid := '%(shot)s';
      var fs : String = 'SQUARE36';
      if ((i mod 3)=1) then fs := 'LINE36';
      var f : Integer = _misc_GetFormationIndexBySID(fs);
      gTmpIntListGUISquadList.Clear;
      if _unit_MakeSquadList(h, f, -1, gc_gameplay_officersearchradius, sid, gTmpIntListGUISquadList, true) then
      begin
         var a : Pointer = StateMachineGetArgDataByInd(GetPlayerStateMachineHandle(pl), gc_argplayer_plr);
         TPlayerArgs(a).fid := %(p)d; TPlayerArgs(a).fsid := sid; TPlayerArgs(a).find := f;
         TPlayerArgs(a).fofficer := h; TPlayerArgs(a).fdrummer := 0; TPlayerArgs(a).fposition := True;
         TPlayerArgs(a).fbstate := False; TPlayerArgs(a).fintlst := nil;
         PlayerExecuteStateByHandle(pl, 'WriteSquadNew');
         made := made+1;
      end;
   end;
end;
res := 'made='+IntToStr(made)+'|officers='+IntToStr(offs.GetCount);
""" % {'p': player, 'pike': pike, 'shot': shot, 'off': officer, 'limit': limit}


def squad_button(player, what, r):
    """one button for one squad: fill (the first that lacks men), form, disband (the R-th squad)"""
    pick = {'fill': 'if (cand<0) and (TSquad(q).GetCount<TSquad(q).fBaseCount+1) then cand := i;',
            'form': 'if i=(%d mod gPlayer[%d].squads.GetCount) then cand := i;' % (r, player),
            'disband': 'if i=(%d mod gPlayer[%d].squads.GetCount) then cand := i;' % (r, player)}[what]
    form = ('LINE36', 'SQUARE36', 'KARE36')[r % 3]
    act = {'fill': '_player_FillSquad(pl, cand, True, True);',
           'form': "var fs : String = '%s'; _player_SetSquadFormation(pl, cand, _misc_GetFormationIndexBySID(fs), True, True);" % form,
           'disband': '_misc_DisbandSquad(pl, cand, True);'}[what]
    return """var pl : Integer = GetPlayerHandleByIndex(%(p)d);
var i, cand : Integer;
cand := -1;
for i:=0 to gPlayer[%(p)d].squads.GetCount-1 do
begin
   var q : Pointer = gPlayer[%(p)d].squads.Get(i);
   if (TSquad(q).fFormation>=0) and (TSquad(q).fBaseCount>=36) then begin %(pick)s end;
end;
if cand>=0 then
begin
   %(act)s
   res := 'squad='+IntToStr(cand);
end
else res := 'squad=none';
""" % {'p': player, 'pick': pick, 'act': act}


def produce(player, buildings, units):
    """the endless production button: the i-th unit in every building of the i-th kind"""
    s = """var pl : Integer = GetPlayerHandleByIndex(%d);
var i, n : Integer;
var list : TIntegerList;
""" % player
    for b, u in zip(buildings, units):
        s += """list.Clear;
for i:=0 to GetPlayerGameObjectsCountByHandle(pl)-1 do
begin
   var h : Integer = GetGameObjectHandleByIndex(i, pl);
   if (GetGameObjectBaseNameByHandle(h)='%s') then list.Add(h);
end;
if list.GetCount>0 then
begin
   var c : Integer = TObj(_unit_GetTObj(list.Get(0))).cid;
   var us : String = '%s';
   if _unit_ProduceUnit(pl, list, c, _unit_ConvertObjSIDToID(c, us), -1, True, True, True) then n := n+list.GetCount;
end;
""" % (b, u)
    return s + "res := 'n='+IntToStr(n);\n"


# every player rich and with room for new units; on every copy the same
RICH = """var i, j : Integer;
for i:=0 to 7 do
if gMap.players[i].bexists then
begin
   if _net_IsServer then for j:=1 to 6 do _res_SetResToPlayerByIndex(i, j, 900000);
   gPlayer[i].farm := gPlayer[i].farm+9000;
end;
"""

FACTS = """var i, j : Integer;
res := 'gt='+FloatToStr(GetGameTime)+'|next='+IntToStr(GetMapNextUniqId)+'|res=';
for i:=0 to 7 do
if gMap.players[i].bexists then
begin
   res := res+IntToStr(i)+':';
   for j:=1 to 6 do res := res+IntToStr(gPlayer[i].res[j])+',';
   res := res+IntToStr(gPlayer[i].squads.GetCount)+','+IntToStr(gPlayer[i].counter.farmused)+';';
end;
"""

# what a copy knows of every player: the names of the numbers, and how to ask
PLAYER = ('exists', 'left', 'victory', 'units and buildings', 'places used', 'score', 'idle peasants', 'idle mines', 'killed',
          'produced', 'gathered', 'spent on units', 'spent on buildings', 'workers', 'squads')
ENDING = """var i, j, k : Integer;
res := 'pl=';
for i:=0 to 7 do
if gMap.players[i].bexists then
begin
   var kill, prod, got, uni, bui, work : Integer;
   kill := 0; prod := 0; got := 0; uni := 0; bui := 0; work := 0;
   for j:=0 to gc_MaxCountryCount-1 do
   for k:=0 to gc_country_maxmembers-1 do
   begin
      kill := kill+gPlayer[i].stat.killed[j][k];
      prod := prod+gPlayer[i].stat.produced[j][k];
   end;
   for j:=0 to gc_ResCount-1 do
   begin
      got := got+gPlayer[i].stat.restotal[j]; uni := uni+gPlayer[i].stat.resonunits[j];
      bui := bui+gPlayer[i].stat.resonbuildings[j]; work := work+gPlayer[i].counter.workersonres[j];
   end;
   res := res+IntToStr(i)+':'+IntToStr(_misc_SwitchInt(0, 1, gPlayer[i].bexists))+','+IntToStr(_misc_SwitchInt(0, 1, gMap.players[i].bleave))+','+IntToStr(gPlayer[i].victorystate)+','+
      IntToStr(gPlayer[i].counter.total)+','+IntToStr(gPlayer[i].counter.farmused)+','+IntToStr(gPlayer[i].counter.scores)+','+
      IntToStr(gPlayer[i].counter.idlepeasants)+','+IntToStr(gPlayer[i].counter.idlemines)+','+IntToStr(kill)+','+IntToStr(prod)+','+
      IntToStr(got)+','+IntToStr(uni)+','+IntToStr(bui)+','+IntToStr(work)+','+IntToStr(gPlayer[i].squads.GetCount)+';';
end;
"""

# id, name, building, kind of use of everything a player has
TYPES = """var i, k : Integer;
var s : String;
for k:=0 to 7 do
if gMap.players[k].bexists then
begin
   var pl : Integer = GetPlayerHandleByIndex(k);
   for i:=0 to GetPlayerGameObjectsCountByHandle(pl)-1 do
   begin
      var h : Integer = GetGameObjectHandleByIndex(i, pl);
      if (_misc_GetBaseObjID(h)=gc_baseid_obj) then
      begin
         var p : Pointer = _unit_GetTObj(h);
         var q : String = ';'+IntToStr(TObj(p).cid*1000+TObj(p).id)+':';
         if not StrExists(s, q) then
         s := s+q+GetGameObjectBaseNameByHandle(h)+':'+BoolToStr(gObjProp[TObj(p).cid][TObj(p).id].bbuilding);
      end;
   end;
end;
res := 'types='+s;
"""

STARTS = """var i : Integer;
res := 'starts=';
for i:=0 to 7 do
if gMap.players[i].bexists then
res := res+IntToStr(i)+','+FloatToStr(gMap.players[i].startx)+','+FloatToStr(gMap.players[i].starty)+','+IntToStr(gMap.players[i].lanid)+','+IntToStr(gMap.players[i].cid)+';';
res := res+'|me='+IntToStr(GetPlayerIndexByHandle(GetPlayerHandleInterfaceIO));
"""
