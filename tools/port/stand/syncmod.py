"""A trial mod against units at other places (port/DETERMINISM.md, 5.18): changes to the scripts of the game, for every
copy of a match, original or port.

  syncmod.py write <data/scripts of a game> <folder> [name+name ...]     only the changed files, to be copied over a game
  match.py --mod all | name+name ...                                    a match with it

The changes are kept as pieces of text, old and new; a piece that is not there exactly once stops the work. So nothing is
written for scripts of another version."""
import sys
from pathlib import Path

CHANGES = {
    # the attack script names the place of the enemy to a unit it has just stopped
    'foreignplace': [('lib/unit.script', """   if (bSetSTP) then
   _unit_SetSTP(goHnd, stpx, stpz);
   _unit_SetSTO(goHnd, newSTO);
""", """   if (bSetSTP) and ((GetGameObjectStatesTagByHandle(goHnd) and (gc_statetag_move_walk or gc_statetag_execute_move))<>0) then
   _unit_SetSTP(goHnd, stpx, stpz);
   _unit_SetSTO(goHnd, newSTO);
""")],
    # clients never search for enemies, so for them it is always peace and the steps out of view are three times as long
    'coarsesteps': [('progress/progress.inc/nothing.inc', 'var fWarFactor : Float = Clamp(weight[i]/20, 0, 1);', 'var fWarFactor : Float = 1;')],
    # the men who wait at the same moment are planned together and change each other's ways
    'planalone': [('progress/progress.inc/nothing.inc', """      [*] = ;      if landPath then
      [*] = ;      TopologyGetPath
      [*] = ;      else
""", """      [*] = ;      if landPath then
      [*] = ;      begin
      [*] = ;         for i:=0 to count-1 do
      [*] = ;         begin
      [*] = ;            TopologyClearPathGameObjects;
      [*] = ;            TopologyAddPathGameObjectByHandle(TIntegerList(pList).Get(i));
      [*] = ;            TopologyGetPath;
      [*] = ;         end;
      [*] = ;      end
      [*] = ;      else
""")],
    # the players' turn comes in every frame, not when the worker thread gets round to it: nobody waits for a way
    'planatonce': [('common.inc/initmapgen.inc', "      [*] = ;Log('...InitMapGen finished...');\n",
                    "      [*] = ;Log('...InitMapGen finished...');\n      [*] = ;SetUseProgressPlayersThread(False);\n")],
    # a unit that the host stopped may stand half a unit away instead of one (1.25 in close combat, 2 for shooters)
    'closerstop': [('units/unit.inc/ontagstates.inc', """      [*] = ;            if (dist>(gc_objectEpsilonDist*allowdistmult)) then
      [*] = ;            begin
      [*] = ;               syncstp := True;
""", """      [*] = ;            if (dist>(gc_objectEpsilonDist*MinFloat(allowdistmult, 2))) then
      [*] = ;            begin
      [*] = ;               syncstp := True;
""")],
}


def names(text):
    n = list(CHANGES) if text == 'all' else [x for x in text.split('+') if x]
    if not set(n) <= set(CHANGES):
        raise SystemExit('there are: ' + ', '.join(CHANGES))
    return n


def changed(scripts, wanted):
    """{file: its new text} for the changes WANTED, from the folder SCRIPTS of the game"""
    out = {}
    for n in wanted:
        for file, old, new in CHANGES[n]:
            t = out.get(file) or (Path(scripts) / file).read_bytes().decode('latin-1').replace('\r\n', '\n')
            if t.count(old) != 1:
                raise SystemExit('%s: the place to change is there %d times in %s' % (n, t.count(old), file))
            out[file] = t.replace(old, new)
    return out


def write(scripts, folder, wanted):
    for file, text in changed(scripts, wanted).items():
        f = Path(folder) / file
        f.parent.mkdir(parents=True, exist_ok=True)
        f.write_bytes(text.encode('latin-1').replace(b'\n', b'\r\n'))


if __name__ == '__main__':
    if len(sys.argv) < 4 or sys.argv[1] != 'write':
        raise SystemExit(__doc__)
    write(sys.argv[2], sys.argv[3], names(sys.argv[4] if len(sys.argv) > 4 else 'all'))
