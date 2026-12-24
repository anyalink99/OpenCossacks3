"""A move order that is too short, made on purpose (port/DESYNC.md 11.4, case 1): on a held match (match.py --hold 1, teams 1x1)
the host lets N men of a squad of the client die and fills the squad in the same tick; then the client sends that squad.

  short.py OUT [N ...]      for each N another squad: places in the grid on the client, the order, what the host says and does

What it proves: whether the host can read the order. How often it happens in a match is a matter of match.py --mass."""
import json
import sys
import time

import match as M
import pauses

# squads of player 1 that are full, and how many men of the same kind stand free near by
FULL = """var i, j, k : Integer;
var s : String;
var pl : Integer = GetPlayerHandleByIndex(1);
for i:=0 to gPlayer[1].squads.GetCount-1 do
begin
   var q : Pointer = gPlayer[1].squads.Get(i);
   if (q<>nil) and (TSquad(q).fFormation>=0) then
   s := s+IntToStr(i)+':'+IntToStr(TSquad(q).fUID)+':'+IntToStr(TSquad(q).GetCount)+':'+IntToStr(TSquad(q).fBaseCount)+';';
end;
res := 'squads='+s;
"""
# on the host: six more men of the same kind beside the squad, for the fill
MORE = """var i, made : Integer;
var pl : Integer = GetPlayerHandleByIndex(1);
var q : Pointer = gPlayer[1].squads.Get(%(k)d);
var h : Integer;
for i:=0 to TSquad(q).GetCount-1 do
if (h=0) and (TSquad(q).Get(i)<>_squad_GetOfficer(q)) and (TSquad(q).Get(i)<>_squad_GetDrummer(q)) then h := TSquad(q).Get(i);
var name : String = GetGameObjectBaseNameByHandle(h);
var a : Pointer = StateMachineGetArgDataByInd(GetPlayerStateMachineHandle(pl), gc_argplayer_plr);
for i:=0 to 5 do
begin
   TPlayerArgs(a).fracename := GetGameObjectRaceNameByHandle(h);
   TPlayerArgs(a).fbasename := name;
   TPlayerArgs(a).fposx := GetGameObjectPositionXByHandle(h)+2+i*0.7;
   TPlayerArgs(a).fposz := GetGameObjectPositionZByHandle(h)+2;
   TPlayerArgs(a).fcid := -TObj(_unit_GetTObj(h)).cid;
   PlayerExecuteStateByHandle(pl, 'WriteNew');
   if TPlayerArgs(a).fresult<>0 then made := made+1;
end;
res := 'more='+IntToStr(made)+'|kind='+name;
"""
# on the host, in one script and so in one tick: N men die, the squad is filled. A death in a fight does the same: the tag, and in
# the same tick the unit's own state OnDeath, which takes it out of the squad. The package has the fill first and the death at its end
KILL = """var i, n : Integer;
var pl : Integer = GetPlayerHandleByIndex(1);
var q : Pointer = gPlayer[1].squads.Get(%(k)d);
var had : Integer = TSquad(q).GetCount;
var hs : TIntegerList;
for i:=0 to had-1 do
begin
   var h : Integer = TSquad(q).Get(i);
   if (h<>0) and (h<>_squad_GetOfficer(q)) and (h<>_squad_GetDrummer(q)) and (hs.GetCount<%(n)d) then hs.Add(h);
end;
for i:=0 to hs.GetCount-1 do
begin
   TObj(_unit_GetTObj(hs.Get(i))).hp := 0;
   _unit_SetTagStates(hs.Get(i), gc_statetag_essential_death);
   if not TObj(_unit_GetTObj(hs.Get(i))).bdead then GameObjectExecuteStateByHandle(hs.Get(i), 'OnDeath');
end;
var left : Integer = TSquad(q).GetCount;
_player_FillSquad(pl, %(k)d, True, True);
res := 'had='+IntToStr(had)+'|after the deaths='+IntToStr(left)+'|filled='+IntToStr(TSquad(q).GetCount);
"""
# the squad on a copy: members, members in the group, places of the group that are taken
GRID = """var i, j, n : Integer;
var pl : Integer = GetPlayerHandleByIndex(1);
var q : Pointer = gPlayer[1].squads.Get(%d);
var g : Integer = GetPlayerGrHandleByHandle(pl, TSquad(q).fGroupName);
for j:=0 to GroupGameObjectsGridGetRowsByHandle(g)-1 do
for i:=0 to GroupGameObjectsGridGetColumnsByHandle(g)-1 do
if (GetGroupGameObjectHandleByGridColRow(g, i, j)<>0) then n := n+1;
res := 'members='+IntToStr(TSquad(q).GetCount)+'|group='+IntToStr(GetGroupCountGameObjectsByHandle(g))+'|places='+IntToStr(n);
"""


def order(uid, x, z):
    """a click with only that squad"""
    s = M.S.click(0, 1, x, z, False)
    one, sq = 'if (TObj(p).squad<0) and (not TObj(p).bdead) then', 'TSquad(q).fSelected := (TSquad(q).fUID mod 1=0);'
    assert (s.count(one), s.count(sq)) == (1, 1)
    return s.replace(one, 'if False then').replace(sq, 'TSquad(q).fSelected := (TSquad(q).fUID=%d);' % uid)


def main(a):
    raw, ns = M.RAW / ('m-' + a[0]), [int(x) for x in a[1:]] or [1, 2, 3]
    cs, mod = pauses.copies()
    M.run.DESKTOP = M.run.open_hidden_desktop()
    host, c, out = cs[0], cs[1], []
    boxes = M.Boxes(cs, 3.0, raw)
    boxes.start()
    logs = [M.desync.Logs(x).path for x in cs]
    clocks = [M.Probe(x) for x in cs]
    count = lambda i, text: logs[i].read_bytes().count(text.encode())          # noqa: E731
    squads = [x.split(':') for x in M.commands(c, FULL)['squads'].split(';') if x]
    print('squads of the client', squads)
    for (k, uid, _, _), n in zip([x for x in squads if int(x[2]) >= int(x[3])], ns):
        r = {'squad': uid, 'men who die': n, 'windows before': len(boxes.found)}
        bad = count(0, 'ReadMove hnd=0'), count(1, 'WriteMove : checkcount<>')
        noted = [count(j, 'WriteMove : checkcount<>') for j in range(1, len(cs))]
        r['more'] = M.commands(host, MORE % {'k': int(k)}).get('more')
        time.sleep(2)
        r['host'] = M.commands(host, KILL % {'k': int(k), 'n': n})
        time.sleep(2)
        r['squad on the client'], r['on the host'] = M.commands(c, GRID % int(k)), M.commands(host, GRID % int(k))
        r['after the fill alone, host could not read / clients wrote too few'] = [
            count(0, 'ReadMove hnd=0') - bad[0], *(count(j, 'WriteMove : checkcount<>') - noted[j - 1] for j in range(1, len(cs)))]
        r['orders'] = []
        for x, z in ((10, 10), (-10, -10)):                # twice: does the second one fail as well?
            t = [p.time() for p in clocks]
            o = M.commands(c, order(int(uid), x, z))
            time.sleep(6)
            gone = [round(p.time() - q, 1) for p, q in zip(clocks, t)]
            r['orders'].append({'units': o.get('u'), 'game time that went by, host and client': gone})
        r['windows'] = len(boxes.found) - r.pop('windows before')
        r['host could not read a unit'], r['client wrote too few'] = count(0, 'ReadMove hnd=0') - bad[0], count(1, 'WriteMove : checkcount<>') - bad[1]
        r['at the end'] = M.commands(c, GRID % int(k)), M.commands(host, GRID % int(k))
        for y in (r['squad on the client'], r['on the host'], r['host'], *r['at the end']):
            for drop in ('t', 'myid'):
                y.pop(drop, None)
        out.append(r)
        print(json.dumps(r, indent=1))
    boxes.stop = True
    (raw / 'short.json').write_text(json.dumps(out))


if __name__ == '__main__':
    main(sys.argv[1:])
