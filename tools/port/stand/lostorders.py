"""How many orders does a player lose to the path index fault of 0x7CC1B8 (see pathcheck.py)?

Works on a match that `match.py ... --hold 1` left running, each copy a player. Every copy gets orders by the engine call
of a mouse click (ProcessPlayerSLogicFrmRotate, then one order per group), each tried exactly ONCE as with a click: the
script notes "begun" before and "done" after it; an order without "done" was lost. A squad gets an order, then up to three
more after 0.2 to 3 s; one selection is one squad, two or three squads, or all loose soldiers of a sixth of the army.

  lostorders.py <seconds> <out.json>          then match.py stop"""
import collections
import json
import random
import sys
import threading
import time
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
import match
import scripts as S

STATE = """var su, sz, sm, sq : Integer;
for i:=0 to GetPlayerCountOfGroupsByHandle(pl)-1 do
begin
   var gg : Integer = GetGRHandleByPlayerHandleByIndex(pl, i);
   if GroupGetPickedByHandle(gg) and (GetGroupCountGameObjectsByHandle(gg)>0) then
   begin
      var j : Integer;
      sq := sq+1;
      for j:=0 to GetGroupCountGameObjectsByHandle(gg)-1 do
      begin
         var hh : Integer = GetGroupGOHandleByGOIndexByHandle(gg, j);
         su := su+1;
         if GetGameObjectTrackPointMovementModeIntByHandle(hh)<>0 then sm := sm+1;
         if (GetGameObjectTrackPointCountByHandle(hh)>1) and (GetGameObjectTrackPointCurrentPointIndexByHandle(hh)=0) then sz := sz+1;
      end;
   end;
end;
var fa : Integer = OpenFileWrite(GetAppSaveDirectoryPath+'bench\\ack%d.txt');
WriteString(fa, 'units='+IntToStr(su)+'|groups='+IntToStr(sq)+'|walking='+IntToStr(sm)+'|first point='+IntToStr(sz));
CloseFile(fa);
"""


def order(squads, loose, x, z):
    """scripts.click with the squads of this list selected (and with LOOSE a sixth of the single soldiers)"""
    s = S.click(loose if loose >= 0 else 99, 6, x, z, False)
    a = "TSquad(q).fSelected := (TSquad(q).fUID mod 6=%d);" % (loose if loose >= 0 else 99)
    if s.count(a) != 1:
        raise RuntimeError('scripts.click has changed')
    s = s.replace(a, 'TSquad(q).fSelected := %s;' % (' or '.join('(i=%d)' % k for k in squads) or 'False'))
    call = 'SLogicFrmRotateSetStaticDir(False);'
    return s.replace(call, 'STATE' + call)


def once(copy, body):
    """tries BODY once; (answer of the state, time it began, number)"""
    b = copy.save / 'bench'
    copy.seq += 1
    while (b / ('ack%d.txt' % copy.seq)).exists() or (b / ('done%d.txt' % copy.seq)).exists():
        copy.seq += 1
    n = copy.seq
    # the file is tried again every frame; a second try of the same order is stopped by the note 'tried'
    code = ("var tried : String = GetAppSaveDirectoryPath+'bench\\try%d.txt';\nif not IsFileExists(tried) then\nbegin\n"
            "var ft : Integer = OpenFileWrite(tried);\nWriteString(ft, 'x');\nCloseFile(ft);\nvar res : String = '';\n%s\n"
            "var fd : Integer = OpenFileWrite(GetAppSaveDirectoryPath+'bench\\done%d.txt');\nWriteString(fd, res);\nCloseFile(fd);\n"
            "end;\n") % (n, body.replace('STATE', STATE % n), n)
    (b / ('cmd%d.script' % n)).write_text(code, encoding='latin-1')
    copy.put_bot("EvaluateFile(GetAppSaveDirectoryPath+'bench\\cmd%d.script');\n" % n)
    t = time.time()
    while time.time() - t < 5:
        a = match.net.bench.read_answer(b / ('ack%d.txt' % n))
        if a is not None:
            return a, time.time(), n
        time.sleep(.01)
    return None, time.time(), n


def play(copy, site, seconds, seed, out):
    rnd, last, end = random.Random(seed), {}, time.time() + seconds
    n = int(copy.command("res := 'n='+IntToStr(gPlayer[GetPlayerIndexByHandle(GetPlayerHandleInterfaceIO)].squads.GetCount);")['n'])
    todo = []
    while time.time() < end:
        if not todo:
            todo = list(range(n)) + ['loose%d' % k for k in range(6)]
            rnd.shuffle(todo)
        k = todo.pop()
        sel = [k] if isinstance(k, int) else []
        if sel and rnd.random() < .3:
            sel += rnd.sample([x for x in range(n) if x != k], min(n - 1, rnd.choice((1, 2))))
        keys = sel or [k]
        for j in range(1 + rnd.randint(0, 3)):
            if j:
                time.sleep(max(0, rnd.choice((.2, .5, 1, 2, 3)) - (time.time() - at)))
            x, z = site['x'] * .75 + rnd.uniform(-14, 14), site['z'] * .8 + rnd.uniform(-14, 14)
            a, at, num = once(copy, order(sel, -1 if sel else int(k[5:]), x, z))
            before = [at - last[q] for q in keys if q in last]
            out.append(dict(copy=copy.i, n=num, kind='loose' if not sel else 'one squad' if len(sel) == 1 else 'squads',
                            before=round(min(before), 2) if before else None, state=a))
            for q in keys:
                last[q] = at
        time.sleep(.3)


def main(seconds, path):
    cs = []
    for i, exe, relay, pid in json.loads((match.WORK / 'held.json').read_text()):
        c = match.Copy(i, exe, relay)
        c.pid = pid
        cs.append(c)
    sites = json.loads((match.RAW / 'm-P-hold' / 'meta.json').read_text())['sites']
    logs = [max((c.game / 'log').glob('cos_*.log'), key=lambda f: f.stat().st_mtime) for c in cs]
    errors = lambda: [f.read_bytes().count(b'OnException: ProgressGUI') for f in logs]   # noqa: E731
    e0, out = errors(), []
    th = [threading.Thread(target=play, args=(c, sites[c.i], seconds, 1000 + c.i % 2, out)) for c in cs[:len(sites)]]
    [t.start() for t in th]
    [t.join() for t in th]
    time.sleep(1)
    for r in out:
        b = cs[r['copy']].save / 'bench'
        r['lost'] = r['state'] is not None and not (b / ('done%d.txt' % r['n'])).exists()
    exes = [Path(c.exe).name for c in cs]
    r = {'exe': [('original' if match.layout.is_original(c.exe) else e) for c, e in zip(cs, exes)],
         'exceptions': [b - a for a, b in zip(e0, errors())], 'orders': out}
    Path(path).write_text(json.dumps(r) + '\n', newline='\n')
    show(r)


def when(x):
    """the situation of an order"""
    s, b = x['state'] or {}, x['before']
    if b is not None and b < 3.6:
        return 'again after %s s' % min((.2, .5, 1, 2, 3), key=lambda d: abs(d - b))
    return 'walking' if int(s.get('walking', 0)) * 4 > int(s.get('units', 1)) else 'standing'


def show(r):
    for i, e in enumerate(r['exe']):
        o = [x for x in r['orders'] if x['copy'] == i and x['state']]
        if not o:
            continue
        lost = [x for x in o if x['lost']]
        print('\ncopy %d %s %s: %d orders, %d lost (%.2f %%), exceptions in the log %d, no answer %d' % (
            i, 'host' if i == 0 else 'client', e, len(o), len(lost), 100 * len(lost) / len(o), r['exceptions'][i],
            sum(x['copy'] == i and not x['state'] for x in r['orders'])))
        for f in (when, lambda x: x['kind'], lambda x: 'a unit at its first point: ' + ('yes' if x['state']['first point'] != '0' else 'no')):
            c, l_ = collections.Counter(map(f, o)), collections.Counter(map(f, lost))
            print('   ' + '; '.join('%s %d of %d' % (k, l_[k], c[k]) for k in sorted(c)))


if __name__ == '__main__':
    if sys.argv[1] == 'show':
        show(json.loads(Path(sys.argv[2]).read_text()))
    else:
        main(float(sys.argv[1]), sys.argv[2])
