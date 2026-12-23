"""Switches the lost order of 0x7CC1B8 on and off (see pathcheck.py), in a match that match.py --hold 1 left running.

All men of one squad get a path of three points, then the squad gets a move order by the engine calls of a player's click. The only difference between two tries is the current point of the path: 1 (reads points 1 and 0) or
0 (reads points 0 and -1). The place of a group is worked out once a frame at most; the reset makes sure that
it was not done before the order in this frame.

  desync.py match --exe original,original --teams 1x0 ... --hold 1;  pathtest.py <copy>;  match.py stop"""
import json
import sys
import time
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
import lostorders
import match

CREATE = '_player_CreateGroupsFromSelected;'          # only now the men of a squad are in its group
PATH = """var ph : Integer = GetPlayerHandleInterfaceIO;
var sq0 : Pointer = gPlayer[GetPlayerIndexByHandle(ph)].squads.Get(%(squad)d);
var gq : Integer = GetPlayerGrHandleByHandle(ph, TSquad(sq0).fGroupName);
var k : Integer;
for k:=0 to GetGroupCountGameObjectsByHandle(gq)-1 do
begin
   var h : Integer = GetGroupGOHandleByGOIndexByHandle(gq, k);
   var x : Float = GetGameObjectPositionXByHandle(h);
   var z : Float = GetGameObjectPositionZByHandle(h);
   GameObjectTrackPointClearByHandle(h);
   GameObjectTrackPointAddByHandle(h, x+4, 0, z);
   GameObjectTrackPointAddByHandle(h, x+8, 0, z);
   GameObjectTrackPointAddByHandle(h, x+12, 0, z);
   SetGameObjectTrackPointCurrentPointIndexByHandle(h, %(current)d);
end;
GroupResetLastTimeFastCalcCentralPosition(gq);
"""


def main(copy):
    i, exe, relay, pid = json.loads((match.WORK / 'held.json').read_text())[copy]
    c = match.Copy(i, exe, relay)
    c.pid = pid
    log = max((c.game / 'log').glob('cos_*.log'), key=lambda f: f.stat().st_mtime)
    site = json.loads((match.RAW / 'm-P-hold' / 'meta.json').read_text())['sites'][copy]
    x, z = site['x'] * .75, site['z'] * .8
    n = int(c.command("res := 'n='+IntToStr(gPlayer[GetPlayerIndexByHandle(GetPlayerHandleInterfaceIO)].squads.GetCount);")['n'])
    for current in (1, 0, 1, 0):
        before, tries = log.read_bytes().count(b'OnException: ProgressGUI'), []
        for k in range(n):
            a, _, num = lostorders.once(c, lostorders.order([k], -1, x, z).replace(
                CREATE, CREATE + '\n' + PATH % {'squad': k, 'current': current}, 1))
            tries.append(num)
            time.sleep(.08)
        time.sleep(.5)
        lost = [k for k, num in enumerate(tries) if not (c.save / 'bench' / ('done%d.txt' % num)).exists()]
        print(Path(exe).name, 'current point', current, '->', len(lost), 'of', n, 'orders lost, squads', lost, '| exceptions',
              log.read_bytes().count(b'OnException: ProgressGUI') - before, flush=True)


if __name__ == '__main__':
    main(int(sys.argv[1]))
