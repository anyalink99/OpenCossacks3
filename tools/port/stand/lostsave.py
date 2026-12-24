"""The host is lost while the match is being saved. On a held match (match.py --hold 1), one try after the other, each with the
host of that moment, as long as two others are left.

  lostsave.py OUT TRY...     wait:  a client saves while the program of another client stands still for 8 s, so that the save
                                    waits for its answer; the host is ended 1.5 s after the order to save
                             write:D  a client saves, the host is ended D seconds after the order
                             host:D   the host itself saves and is ended D seconds after the order
                             none:    the host is ended without a save, to compare
Watches the copies that are left for WATCH seconds: pause, game time, stage of the save, who is the server. A copy that stands then
gets the keys Pause and Escape at its window, then the events of the buttons "menu" and "exit to the main menu".
A mod only: the game has the code for a save of the host (menu.inc/writesave.inc, readsave.inc: every copy saves when the message
comes and lifts its pause in the same script), but its button, F5, the chat command and the automatic save are off in a match with others."""
import json
import subprocess
import sys
import threading
import time

import psutil

import clockstep
import match as M
import pauses

WATCH = 40
KEYS = (('Pause', 19), ('Escape', 27))                    # F10 as a message stops the program in the menu loop of its window
FULL = """var menu : Integer = GetGUIElementIndexByNameParent('menu', _gui_GetTop);
var seen : Boolean = False;
if menu<>0 then seen := GetGUIElementVisible(menu);
res := 'stage='+IntToStr(gOnlineSaveStage)+'|pause='+BoolToStr(GetProgressingPauseMode)+'|server='+BoolToStr(_net_IsServer)+'|clients='+IntToStr(LanGetClientsCount)+
   '|match='+IntToStr(gMap.gamestage)+'|menu='+BoolToStr(seen)+'|mode='+IntToStr(gInterface.gamemode);
"""
SHOW = "_gui_SendTagToState('EventMenu', gc_gui_event_tagShow);\nres := 'n=1';\n"
LEAVE = "_gui_SendTagToState('EventMenu', 106);\nres := 'n=1';\n"


def judge(rows, t0, least=1.0):
    """[(clock, game time)] of one copy after the loss at T0: {'stood s', 'still stands since', 'went on after'}"""
    looks = [(t - t0, g) for t, g in rows if t >= t0 and g is not None]
    halts = clockstep.halts(looks, least)
    tail = clockstep.last_halt(looks)
    return {'stood': [(round(a, 1), round(b - a, 1)) for a, b in halts], 'still stands since': None if tail is None else round(tail, 1),
            'game time that went by': round(looks[-1][1] - looks[0][1], 1) if looks else None}


def listeners(cs, raw, stop):
    """avlog.py on every copy that is left: where it stands when its game time does not move (av-lost<i>.txt)"""
    return [subprocess.Popen([sys.executable, str(M.HERE / 'avlog.py'), str(c.pid), str(raw / ('av-lost%d.txt' % c.i)), str(stop),
                              str(M.Probe(c).time_at)]) for c in cs]


def press(c, key):
    """a key of the keyboard as a message to the window of a copy on the hidden desktop"""
    M.run.user32.PostMessageW.argtypes = [M.run.wt.HWND, M.run.wt.UINT, M.run.wt.WPARAM, M.run.wt.LPARAM]
    for h in M.all_windows({c.pid}):
        if M.run.cls(h) == 'TMainForm':
            M.run.user32.PostMessageW(h, 0x100, key, 0x450001)
            time.sleep(.08)
            M.run.user32.PostMessageW(h, 0x101, key, 0xC0450001 - (1 << 32))


def ways_out(c):
    """what the player of a copy that stands can do: [(what, what the copy says, how far its game time went in 4 s)]"""
    p, out = M.Probe(c), []

    def note(what, wait=4):
        a = p.time()
        time.sleep(wait)
        try:
            says = M.commands(c, FULL, timeout=8)
        except (TimeoutError, RuntimeError) as e:
            says = repr(e)[:60]
        out.append((what, says, round(p.time() - a, 2)))
        print('   copy %d after %s: %s' % (c.i, what, out[-1][1:]), flush=True)
    note('nothing')
    for name, key in KEYS:
        press(c, key)
        note(name)
    for name, code in (('the event of the menu button', SHOW), ('the event of the button that leaves the match', LEAVE)):
        try:
            M.commands(c, code, timeout=8)
        except (TimeoutError, RuntimeError) as e:
            print('   copy %d: %s' % (c.i, repr(e)[:80]))
        note(name, 6)
    return out


def one(cs, what, mod, raw):
    alive = [c for c in cs if c.alive()]
    for c in list(alive):
        try:
            c.st = M.commands(c, pauses.STATE % (pauses.MOD if mod else ''), timeout=8)
        except TimeoutError as e:                          # it stands since the try before
            print('left out: %s' % e)
            alive.remove(c)
    host = next((c for c in alive if c.st['server'] == 'True'), None)
    if host is None or len(alive) < 2:
        return {'try': what, 'left out': '%d copies answer, %s is the host' % (len(alive), 'none' if host is None else host.i)}
    others = [c for c in alive if c is not host]
    kind, _, d = what.partition(':')
    if kind == 'wait' and len(others) < 2:
        return {'try': what, 'left out': 'only %d copies left' % len(alive)}
    w = pauses.Watch(others, mod)
    box = M.Boxes(others, 3, raw, mod)                     # windows of a copy that stands
    box.start()
    writer = host if kind == 'host' else others[0]
    if kind == 'wait':
        threading.Thread(target=pauses.stall, args=(others[-1], 8), daemon=True).start()
        time.sleep(.3)
    t = time.time()
    if kind != 'none':
        M.commands(writer, pauses.SAVES[writer is host])
    time.sleep(max(0, {'wait': 1.5, 'none': 0}.get(kind, float(d or .5)) - (time.time() - t)))
    psutil.Process(host.pid).kill()
    t0 = time.time()
    print('== %s: copy %d saves, the host (copy %d) is ended %.1f s after the order' % (what, writer.i, host.i, t0 - t))
    while time.time() < t0 + WATCH:
        a = time.time()
        w.states()
        time.sleep(max(0, 3 - (time.time() - a)))
    w.clock.stop = box.stop = True
    box.join(30)
    r = {'try': what, 'host': host.i, 'saves': writer.i, 'after the order, s': round(t0 - t, 2),
         'copies': {c.i: judge([(x[0], x[1 + k]) for x in w.clock.rows], t0) for k, c in enumerate(others)},
         'windows': [dict(x, copy=others[x['copy']].i) for x in box.found]}
    for c in others:
        try:
            r['copies'][c.i]['at the end'] = {k: v for k, v in M.commands(c, w.ask, timeout=8).items() if k not in ('t', 'myid')}
        except (TimeoutError, RuntimeError) as e:
            r['copies'][c.i]['at the end'] = repr(e)[:60]
    r['ways out'] = {c.i: ways_out(c) for c in others if r['copies'][c.i]['still stands since'] is not None}
    print(json.dumps(r, indent=1), flush=True)
    return r


def main(a):
    cs, mod = pauses.copies()
    M.run.DESKTOP = M.run.open_hidden_desktop()
    out, raw = [], M.RAW / ('m-' + a[0])
    stop = raw / 'stop-lost'
    stop.unlink(missing_ok=True)
    (raw / 'memory.none').touch()                          # where the copies stand is in av-lost<i>.txt, no memory needed
    listen = listeners([c for c in cs if c.alive()], raw, stop)
    try:
        for what in a[1:]:
            if sum(c.alive() for c in cs) < 3:
                print('== %s left out, fewer than 3 copies' % what)
                break
            out.append(one(cs, what, mod, raw))
            time.sleep(5)
    finally:
        stop.touch()
        for p in listen:
            p.wait(20)
    (raw / 'lostsave.json').write_text(json.dumps(out))


if __name__ == '__main__':
    main(sys.argv[1:])
