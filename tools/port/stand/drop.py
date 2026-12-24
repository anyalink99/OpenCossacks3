"""One player drops out of a running network match: who else goes with him?

  match.py ... --hold 1 [--line ...]      a match whose copies stay, then
  drop.py TRY ...                         one after the other, each with the copies that are left

A TRY is WHO:HOW, with more words behind it:
  WHO   host (whoever is it now), client (the last one that is left), or the number of a copy
  HOW   kill (the program ends at once), hang (it stands still for good), cut (nothing passes on its line any more, the
        connection stays open; its line needs a relay), close (the connection breaks), leave (exit to the main menu)
  late=COPY=SECONDS     that copy stands still for so long from the drop on
  and=WHO:HOW=SECONDS   a second drop so many seconds later (0: at the same moment)
Every copy that is left is asked once a second. Prints what changes, the lines of the logs and in the end the units, ids and
resources of all that are left; drop.json in the raw folder has everything. A try ends when nothing has changed for 20 s and
everybody plays, or after 130 s."""
import collections
import json
import math
import re
import subprocess
import sys
import threading
import time

import psutil

import match as M
import pauses

STATE = """var i : Integer;
var s : String;
for i:=0 to gc_MaxPlayerCount-1 do
if (gMap.players[i].lanid>0) then
s := s+IntToStr(i)+':'+IntToStr(gMap.players[i].lanid)+':'+IntToStr(gPlayer[i].victorystate)+':'+BoolToStr(gMap.players[i].bleave)+':'+%s+';';
res := 'pause='+BoolToStr(GetProgressingPauseMode)+'|gt='+FloatToStr(GetGameTime)+'|clients='+IntToStr(LanGetClientsCount)+'|server='+BoolToStr(_net_IsServer)+'|online='+BoolToStr(_net_IsOnline)+'|host='+IntToStr(gLanHostID)+'|again='+BoolToStr(gLanRecreate.brecreatestarted)+'|players='+s;
"""
KNOWN = "BoolToStr(gMap.players[i].bconnected)+':'+BoolToStr(gMap.players[i].bknown)"     # fields of the mod
LEAVE = "_gui_SendTagToState('EventMenu', 106);\n"           # the button of the menu after its question, in the main thread
CALL = "GUIDelayExecuteState('DoAutoSave', 0.05);\nres := 'n=1';\n"
LINES = re.compile(r'Session|ecreate|ejoin|surrender|Kick|room breaker|LanDo|LanShutdown|not here|ErrorLog|xception|leave|isconnect|shutdown|^ERR', re.I)


class Asker(threading.Thread):
    """one copy, asked again and again; rows [(time, answer or None)]"""

    def __init__(self, copy, mod):
        super().__init__(daemon=True)
        self.copy, self.rows, self.stop, self.code = copy, [], False, STATE % (KNOWN if mod else "'-:-'")

    def run(self):
        while not self.stop:
            t = time.time()
            try:
                a = self.copy.command(self.code, timeout=6)
            except TimeoutError:
                a = None
            except (RuntimeError, OSError):
                a = {'ended': 'yes'}
            self.rows.append((t, a))
            time.sleep(max(0, 1 - (time.time() - t)))


WINDOW = """var elm : Integer = GetGUIElementIndexByNameParent('EndGame', _gui_GetTop);
var me : Integer = GetPlayerIndexByHandle(GetPlayerHandleInterfaceIO);
var see : Boolean = False;
if (elm<>0) then see := GetGUIElementVisible(elm);
res := 'window='+BoolToStr(see)+'|state='+IntToStr(gPlayer[me].victorystate)+'|spectator='+BoolToStr(gbool_gui_bspectator);
"""
ESCAPE = "_gui_SendTagToState('EventEndGame', gc_gui_hotkey_btnEscape);\n"      # the cross of the end window


def wrongly(said, gone, lost):
    """{player: copies that show it as lost or left although its copy still takes part}; copy i is player i"""
    out = {}
    for i, text in said.items():
        for p in re.findall(r'p(\d+)[^,]* (?:lost|left)', text):
            if int(p) not in gone and p not in lost:
                out.setdefault(int(p), []).append(i)
    return out


def window(c):
    return M.commands(c, WINDOW + "res := res+'|now='+IntToStr(gInterface.gamemode);\n")


def main_thread(c, script):
    (c.save / 'gui.script').write_text(script)
    M.commands(c, CALL, timeout=20)
    time.sleep(1)
    (c.save / 'gui.script').unlink(missing_ok=True)


def can_he_play(c, host):
    """closes the end window of copy C as the player would, then orders its whole army away from the middle of the map; how many
    of its units come nearer to that point within 10 s, on its own copy and on the host's"""
    out = {'before': window(c)}
    if out['before']['window'] == 'True':
        main_thread(c, ESCAPE)
        out['after the cross'] = window(c)
    pair = [c] + ([host] if host is not c else [])

    def places():
        return [{int(k): (float(v[4]), float(v[5])) for k, v in x[2].items() if v[0] == str(c.i) and 'dead=True' not in v}
                for x in M.net.objects(pair, settle=1)[0]]
    a = places()
    if not a[0]:
        return dict(out, units=0)
    x, z = (sum(p[k] for p in a[0].values()) / len(a[0]) for k in (0, 1))
    r = max(1, math.hypot(x, z))
    to = [max(-110, min(110, v * (1 + 25 / r))) for v in (x, z)]
    out['order'] = M.commands(c, M.S.click(0, 1, to[0], to[1], False), timeout=30)
    time.sleep(10)
    b = places()
    for name, p, q in zip(('on its own copy', 'on the host'), a, b):
        both = set(p) & set(q)
        out[name] = {'units': len(p), 'left': len(q), 'nearer': sum(math.dist(p[k], to) - math.dist(q[k], to) > 2 for k in both),
                     'farther': sum(math.dist(q[k], to) - math.dist(p[k], to) > 2 for k in both)}
    return out


def short(a):
    """what of an answer is worth a line, without the numbers that move all the time"""
    if a is None:
        return 'no answer'
    if 'ended' in a:
        return 'program ended'
    where = {'0': 'main menu', '1': 'plays', '3': 'watches'}.get(a.get('mode'), 'mode ' + a.get('mode', '?'))
    out = [where, 'stage ' + a.get('stage', '?')] + [w for k, w in (('pause', 'PAUSED'), ('server', 'is host'), ('again', 'joins again')) if a.get(k) == 'True']
    if a.get('online') == 'False':
        out.append('OFFLINE')
    out.append('%s clients' % a.get('clients'))
    for x in filter(None, a.get('players', '').split(';')):
        i, _, state, leave, connected, known = x.split(':')
        if state != '0' or leave == 'True' or connected == 'False' or known == 'False':
            out.append('p%s%s%s%s%s' % (i, {'0': '', '1': ' won', '2': ' lost'}.get(state, ' state ' + state), ' left' * (leave == 'True'),
                                        ' not connected' * (connected == 'False'), ' unknown' * (known == 'False')))
    return ', '.join(out)


def log_file(c):
    log = M.desync.Logs(c).path
    return log


def drop(c, how, raw):
    if how == 'kill':
        psutil.Process(c.pid).kill()                       # a copy of the stand, started by match.py
    elif how == 'hang':
        psutil.Process(c.pid).suspend()
    elif how == 'cut':
        (raw / ('relay%d.jsonl.hush' % c.i)).write_text('100000')
    elif how == 'close':
        (raw / ('relay%d.jsonl.stop' % c.i)).write_text('')
    elif how == 'leave':
        (c.save / 'gui.script').write_text(LEAVE)
        M.commands(c, CALL, timeout=20)


def one(cs, text, mod, raw):
    """one try; returns what happened"""
    words = text.split(',')
    who, how = words[0].split(':')
    ask = {c.i: Asker(c, mod) for c in cs}
    logs = {c.i: (log_file(c), log_file(c).stat().st_size if log_file(c) else 0) for c in cs}
    [a.start() for a in ask.values()]
    time.sleep(3)

    def find(name):
        if name.isdigit():
            return next(c for c in cs if c.i == int(name))
        now = [c for c in cs if ask[c.i].rows and (ask[c.i].rows[-1][1] or {}).get('server') == 'True']
        host = now[-1] if now else cs[0]
        return host if name == 'host' else [c for c in cs if c is not host][-1]
    first, extra, gone = find(who), [], []
    before = {i: short(a.rows[-1][1]) if a.rows else '?' for i, a in ask.items()}
    for w in words[1:]:
        k, *v = w.split('=')
        if k == 'late':
            extra.append((0, 'late', next(c for c in cs if c.i == int(v[0])), float(v[1])))
        elif k == 'and':
            extra.append((float(v[1]), 'drop', v[0], 0))
    known = {i: [x.split(':')[-1] for x in filter(None, (a.rows[-1][1] or {}).get('players', '').split(';'))] for i, a in ask.items() if a.rows}
    t0 = time.time()
    print('== %s: copy %d (%s)' % (text, first.i, 'host' if 'is host' in before[first.i] else 'client'), flush=True)

    def fall(c, how):
        gone.append((c, how, time.time() - t0))
        ask[c.i].stop = True
        drop(c, how, raw)

    def later(at, kind, x, s):
        time.sleep(at)
        if kind == 'late':
            p = psutil.Process(x.pid)
            p.suspend()
            time.sleep(s)
            p.resume()
        else:
            w, h = x.split(':')
            c = find(w)
            print('   %5.1f s a second one: copy %d' % (time.time() - t0, c.i), flush=True)
            fall(c, h)
    th = [threading.Thread(target=later, args=x, daemon=True) for x in extra]
    [t.start() for t in th]
    fall(first, how)
    if mod:
        print('   bknown of the players on each copy:', known, flush=True)
    said, changes, quiet = dict(before), [], time.time()
    longest = max([x[0] + x[3] for x in extra], default=0)
    while time.time() - t0 < (200 if how in ('cut', 'hang') else 130) + longest:
        time.sleep(.5)
        out = {c.i for c, _, _ in gone}
        for c in cs:
            if c.i in out or not ask[c.i].rows:
                continue
            at, a = ask[c.i].rows[-1]
            now = short(a)
            if now != said[c.i] and at > t0:
                said[c.i], quiet = now, time.time()
                changes.append((round(at - t0, 1), c.i, now, (a or {}).get('gt')))
                print('   %5.1f s copy %d: %s' % (at - t0, c.i, now), flush=True)
        left = [c for c in cs if c.i not in out]
        calm = all('PAUSED' not in said[c.i] and 'again' not in said[c.i] and 'no answer' not in said[c.i] for c in left)
        silent = not changes and any(h in ('cut', 'hang') for _, h, _ in gone)     # nobody has noticed it yet
        if not silent and time.time() - quiet > (20 if calm else 60) and time.time() - t0 > 25 + longest:
            break
    [t.join(1) for t in th]
    for a in ask.values():
        a.stop = True
    out = {c.i for c, _, _ in gone}
    left = [c for c in cs if c.i not in out]
    time.sleep(1.5)
    r = {'try': text, 'dropped': [(c.i, how, round(t, 1)) for c, how, t in gone], 'before': before, 'known': known, 'changes': changes, 'end': {c.i: said[c.i] for c in left}}
    # how long the game time of each copy stood
    r['stood, s'] = {}
    for c in left:
        g, most, since = None, 0, t0
        for t, a in ask[c.i].rows:
            if t < t0 or not a or 'gt' not in a:
                continue
            if a['gt'] != g:
                g, since = a['gt'], t
            most = max(most, t - since)
        r['stood, s'][c.i] = round(most, 1)
    r['log'] = {}
    for c in left:
        p, n = logs[c.i]
        if p:
            with open(p, 'rb') as f:
                f.seek(n)
                got = [x.strip()[:160] for x in f.read().decode('latin-1').splitlines() if LINES.search(x) and 'FileStream' not in x and 'bdead unit' not in x]
            r['log'][c.i] = got[:40]
            for x in got[:14]:
                print('      log %d: %s' % (c.i, x))
    play = [c for c in left if said[c.i].startswith('plays') and 'OFFLINE' not in said[c.i] and ' clients' in said[c.i]]
    if len(play) > 1:                                      # do they still have the same world?
        host = [c for c in play if 'is host' in said[c.i]]
        play = host + [c for c in play if c not in host]
        try:
            lists, _, _ = M.net.objects(play, settle=3, resume=False)
            import playback
            r['units against copy %d' % play[0].i] = {c.i: playback.compare(lists[0][2], x[2]) for c, x in zip(play[1:], lists[1:])}
            ends = [M.commands(c, M.S.ENDING) for c in play]
            r['players'] = ends
            r['next id'] = [M.commands(c, "res := 'n='+IntToStr(GetMapNextUniqId);")['n'] for c in play]
            play[0].command("if GetProgressingPauseMode then ExecuteState('WritePause');")          # all of it in one pause
            print('   units against copy %d:' % play[0].i, r['units against copy %d' % play[0].i], 'next id', r['next id'])
        except (TimeoutError, RuntimeError, KeyError, IndexError) as e:
            r['units'] = repr(e)
            print('   units not compared:', repr(e)[:100])
    lost = set(re.findall(r'p(\d+)[^,]* lost', ' '.join(before.values()))) | {str(i) for i in out}          # copy i is player i
    others = [i for i, x in r['end'].items() if not x.startswith('plays') or 'OFFLINE' in x or set(re.findall(r'p(\d+)[^,]* lost', x)) - lost]
    r['others out'] = others
    print('   END: %s | stood %s | others out or lost: %s' % (r['end'], r['stood, s'], others or 'nobody'), flush=True)
    r['wrongly lost'] = wrongly(r['end'], out, lost)
    print('   healthy players that are shown as lost:', r['wrongly lost'] or 'none', flush=True)
    r['orders'] = {}
    if play:
        hosts = [c for c in play if 'is host' in said[c.i]] or play[:1]
        marked = [c for c in play if c.i in r['wrongly lost']]
        for c in marked[:2] + [c for c in play if c not in marked and c is not hosts[0]][:1]:
            try:
                r['orders'][c.i] = can_he_play(c, hosts[0])
            except (TimeoutError, RuntimeError, KeyError, IndexError, ValueError) as e:
                r['orders'][c.i] = repr(e)[:200]
            print('   player %d (%s) orders its army away: %s' % (c.i, 'shown as lost' if c in marked else 'not lost', r['orders'][c.i]), flush=True)
    for c, how, _ in gone:                                 # a copy that hangs or is cut is of no more use
        if c.alive():
            psutil.Process(c.pid).kill()
        if how == 'cut':                                   # and its relay lets the server know at last
            (raw / ('relay%d.jsonl.stop' % c.i)).write_text('')
    return r, [c for c in left if c.alive()]


def main(tries):
    cs, mod = pauses.copies()
    raw = M.RAW / ('m-' + json.loads((M.WORK / 'held.json').read_text())[0][5])
    got, stop = [], raw / 'drop-stop'
    stop.unlink(missing_ok=True)
    watch = [subprocess.Popen([sys.executable, str(M.HERE / 'avlog.py'), str(c.pid), str(raw / ('drop-av%d.txt' % c.i)), str(stop), str(M.Probe(c).time_at)])
             for c in cs]                                  # exceptions and freezes, as in the match itself
    time.sleep(3)
    for t in tries:
        if len(cs) < 2:
            break
        try:
            r, cs = one(cs, t, mod, raw)
        except StopIteration:
            print('== %s: that copy is not there any more' % t)
            continue
        got.append(r)
        (raw / 'drop.json').write_text(json.dumps(got))
        time.sleep(4)
    stop.write_text('')
    for p in watch:
        try:
            p.wait(20)
        except subprocess.TimeoutExpired:
            p.kill()
    for f in sorted(raw.glob('drop-av*.txt')):
        n = collections.Counter(re.sub(r'\b\d+\.\d+\b', '', x.strip())[:110] for x in f.read_text(errors='replace').splitlines() if re.search(r'exception|FREEZE|C0000005', x, re.I))
        print('%s: %s' % (f.name, dict(n.most_common(6)) or 'nothing'))


if __name__ == '__main__':
    main(sys.argv[1:])
