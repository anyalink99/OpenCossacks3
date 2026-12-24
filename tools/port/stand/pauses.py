"""Stalls, silences and saves in a running network match: which copy stands for how long, and does every copy go on?

  match.py ... --hold 1 --line open --behind clients      a match whose copies stay
  pauses.py stall COPY SECONDS [WATCH]       the program of COPY stands still that long (a long load, a disk, another window)
  pauses.py silence COPY SECONDS [WATCH]     nothing passes on the line of COPY that long (its line must have a relay)
  pauses.py save COPY [WATCH] [silence:COPY:SECONDS | stall:COPY:SECONDS | save:COPY ...]    COPY saves the match (a mod
                                             only: the game's button is off in network matches); the others happen 1 s later
  pauses.py key COPY [WATCH]                 the pause key
  pauses.py set OPTION 0|1                   an option of the mod's room on all copies
  pauses.py pair COPY COPY                   the pause key, then both copies save in that one pause; the files and the units
                                             of both go to the raw folder: playback.py saves NAME reads them
  pauses.py view                             what each copy has in view: the four corners on the ground
  pauses.py go                               every copy goes on: the stand itself ends a pause that stayed
  pauses.py show WATCH                       nothing happens, the copies are watched
Prints for every copy its pause flag and game time every 2 s and in the end how long its game time stood."""
import json
import shutil
import sys
import threading
import time

import psutil

import clockstep
import match as M

STATE = """res := 'pause='+BoolToStr(GetProgressingPauseMode)+'|key='+BoolToStr(gbool_gui_pausestate)+'|clients='+IntToStr(LanGetClientsCount)+'|server='+BoolToStr(_net_IsServer)%s;
"""
MOD = "+'|save='+IntToStr(gOnlineSaveStage)"
# the time of the last clock message: 0 with the mod, so every message sets the clock; above 0 the game's own smooth way
SYNC = "+'|sync='+BoolToStr(gfloat_gui_lanlastgametimesyncreceived>0)"
# the button "save" of the mod's dialog (menu.inc/eventmodalmessage.inc). A client has no such button, its way is the chat
# command "savegame NAME", which differs in one point: never compressed. The game's own save is off in a match with others
SAVE = "%s\nres := 'n=1';\n"
SAVES = {True: SAVE % "_onlineSave_Request('stand');", False: SAVE % "_onlineSave_RequestWithCompression('stand', False);"}
KEY = "GUIExecuteState('WritePause');\nres := 'n=1';\n"


SET = "gMap.settings.additional.%s := %s;\nres := 'now='+BoolToStr(gMap.settings.additional.%s);\n"
GO = "SetProgressingPauseMode(False);\ngbool_gui_pausestate := False;\nGUIExecuteState('ShowPause');\nres := 'n=1';\n"


def copies():
    rows = json.loads((M.WORK / 'held.json').read_text())
    if not rows:
        raise SystemExit('no copies are held (match.py --hold 1)')
    if rows[0][4]:
        M.with_gamemod(rows[0][4])
    out = []
    for i, exe, relay, pid, *_ in rows:
        c = M.Copy(i, exe, relay)
        c.pid = pid
        out.append(c)
    return out, M.gamemod.is_mod(rows[0][4])


class Watch:
    """the clocks 20 times a second, and the answers of the copies"""

    def __init__(self, cs, mod):
        self.cs, self.ask = cs, STATE % ((MOD if mod else '') + SYNC)
        self.clock = M.Clock(cs)
        self.clock.start()
        self.t0 = time.time()

    def states(self):
        out = [None] * len(self.cs)

        def one(i):
            try:
                out[i] = M.commands(self.cs[i], self.ask, timeout=4)
            except (TimeoutError, RuntimeError) as e:
                out[i] = {'none': repr(e)[:30]}
        th = [threading.Thread(target=one, args=(i,)) for i in range(len(self.cs))]
        [t.start() for t in th]
        [t.join() for t in th]
        row = self.clock.rows[-1]
        print('%6.1f s  ' % (time.time() - self.t0) + '   '.join('%d: %7.1f %s' % (i, row[1 + i], ' '.join(
            '%s=%s' % x for x in (s or {}).items() if x[0] != 't')) for i, s in enumerate(out)), flush=True)

    def end(self, least=1.0):
        self.clock.stop = True
        time.sleep(.2)
        rows = self.clock.rows
        for i in range(len(self.cs)):
            looks = [(r[0] - self.t0, r[1 + i]) for r in rows]
            h = clockstep.halts(looks, least)
            tail = clockstep.last_halt(looks)
            print('copy %d stood: %s%s' % (i, ', '.join('%.1f s from %.1f' % (b - a, a) for a, b in h) or 'never',
                                          '; STILL STANDS since %.1f' % tail if tail is not None else ''),
                  '| steps of its clock:', [(round(t, 1), d) for t, d in clockstep.steps(looks)][:12])


def stall(c, seconds):
    p = psutil.Process(c.pid)
    p.suspend()
    try:
        time.sleep(seconds)
    finally:
        p.resume()


def silence(c, seconds):
    raw = M.RAW / ('m-' + json.loads((M.WORK / 'held.json').read_text())[0][5])
    (raw / ('relay%d.jsonl.hush' % c.i)).write_text(str(seconds))
    time.sleep(seconds)


def pair(cs, two, mod):
    import playback
    raw = M.RAW / ('m-' + json.loads((M.WORK / 'held.json').read_text())[0][5])
    w = Watch(cs, mod)
    M.commands(cs[0], KEY)
    time.sleep(3)
    w.states()
    lists, _, _ = M.net.objects([cs[i] for i in two], settle=1, resume=False)
    took = []
    for i in two:
        f, t = playback.profile(cs[i]) / 'saves' / 'stand.map', time.time()
        f.unlink(missing_ok=True)
        M.commands(cs[i], SAVES[i == 0])
        size = -1
        while time.time() - t < 200:
            time.sleep(.2)
            new = f.stat().st_size if f.exists() else -1
            if 0 < new == size and M.commands(cs[i], "res := 'n='+IntToStr(gOnlineSaveStage);")['n'] == '0':
                break
            size = new
        took.append([round(time.time() - t, 1), size])
        shutil.copy2(f, raw / ('save%d.map' % i))
        w.states()
    again, _, _ = M.net.objects([cs[i] for i in two], settle=0, resume=False)
    (raw / 'pair.json').write_text(json.dumps({'copies': two, 'lists': lists, 'took': took}))
    print('   saved: seconds and bytes', took, '| the units after the saves against before:',
          [playback.compare(a[2], b[2]) for a, b in zip(lists, again)])
    M.commands(cs[0], KEY)
    watching(w, 14)


def watching(w, seconds):
    end = time.time() + seconds
    while time.time() < end:
        t = time.time()
        w.states()
        time.sleep(max(0, 2 - (time.time() - t)))
    w.end()


def main(a):
    cs, mod = copies()
    if a[0] in ('set', 'go'):
        code = GO if a[0] == 'go' else SET % (a[1], a[2] == '1', a[1])
        print('  ', *a, [M.commands(c, code).get('now', 'done') for c in cs])
        return
    if a[0] == 'pair':
        return pair(cs, [int(a[1]), int(a[2])], mod)
    if a[0] == 'view':
        for c in cs:
            print('   view of copy', c.i, M.commands(c, M.camera.QUAD).get('q'))
        return
    if a[0] in ('key', 'show'):
        w = Watch(cs, mod)
        if a[0] == 'key':
            print('   key of copy', a[1], M.commands(cs[int(a[1])], KEY).get('n'))
        watching(w, float(a[-1]) if len(a) > (a[0] == 'key') + 1 else 6)
        return
    c, rest = cs[int(a[1])], a[2:]
    w = Watch(cs, mod)
    w.states()
    seconds = float(rest.pop(0)) if a[0] != 'save' else 0
    watch = float(rest.pop(0)) if rest and ':' not in rest[0] else 40
    if a[0] == 'save':
        if not mod:
            raise SystemExit('the save of the game is off in a match with others')
        print('   save', M.commands(c, SAVES[c.i == 0]))
    else:
        threading.Thread(target={'stall': stall, 'silence': silence}[a[0]], args=(c, seconds), daemon=True).start()
    for x in rest:
        what, i, *s = x.split(':')
        if what == 'save':
            threading.Timer(1, lambda i=i: print('   save too', M.commands(cs[int(i)], SAVES[i == '0']))).start()
        else:
            threading.Timer(1, {'stall': stall, 'silence': silence}[what], args=(cs[int(i)], float(s[0]))).start()
    watching(w, seconds + watch)


if __name__ == '__main__':
    main(sys.argv[1:])
