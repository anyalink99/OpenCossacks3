"""Network test stand: several copies of the game against a lanserver on this computer.

Each copy is OC3Net<i>.exe (a copy of the exe under test: the original cossacks_gog.exe or the port) with its own
OC3Net<i>.ini and save folder Documents/oc3net<i> (made once from the quiet test profile: a window of 800x600,
the lowest graphics, vertical sync, no sound). The copies run on the hidden desktop of the quiet runs; the second
and later ones are started with -restart, which lets the original start next to a running copy (its start-up
mutex). The game data's servers.dat must name one server, on this computer; the
stand takes its address from there.

The copies are driven as bench.py drives one: script code put into <save folder>/bot.script, which the game data
runs on the main thread every 20 GUI ticks, and an answer file per command.

  net.py start N [--exe original|port|<file>]   N copies, each in the main menu
  net.py do I <code or file.script>              script code on copy I (I = all: every copy)
  net.py login I [NICK]                          copy I enters the lanserver as NICK (at least 4 characters)
  net.py state                                   the mode, state and lobby facts of every copy
  net.py room                                    copy 0 makes a room, the others join it and say they are ready
  net.py go [--ai K]                             copy 0 starts the game (K computer players more), all wait for it
  net.py fp SECONDS                              every copy writes the fingerprint of its simulation, compared
  net.py check                                   the host pauses the game; the fingerprints of the paused copies
  net.py run N [--ai K] [--seconds S] [--exe ...]  all of it: N copies, the lanserver, a game, S s compared
                                                 (--exe port,original: the host the port, the others the original)
  net.py stop                                    every copy of this stand
The pids of the copies are kept in .local/port/net/pids.txt, the fingerprints in <save folder>/fp.
What the network of the game does and what this stand found: tools/port/NETWORK.md."""
import os
import re
import shutil
import sys
import time
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
import run    # noqa: E402
import bench  # noqa: E402

ROOT = Path(__file__).resolve().parents[2]
GAME = ROOT / '.local' / 'port' / 'game'
STATE = ROOT / '.local' / 'port' / 'net'
DOCS = Path(os.environ.get('USERPROFILE', '')) / 'Documents'
EXES = {'original': GAME / 'cossacks_gog.exe', 'port': GAME / 'OpenCossacks3.exe'}
SETTINGS = (('Width', '800'), ('Height', '600'), ('HDRType', 'htNone'), ('DOFEnable', 'False'),
            ('SSAOEnable', 'False'), ('FXAAEnable', 'False'), ('AntiAliasing', 'aaNone'), ('WaterReflection', 'wrmLow'),
            ('ShadowMapEnabled', 'False'), ('PFX', 'False'), ('VSyncMode', 'vsmSync'), ('svgMusic', '0'),
            ('svgAmbient', '0'), ('svgSFX', '0'), ('svgVoice', '0'), ('svgInterface', '0'), ('Master', '0'))


def say(*a):
    bench.say(*a)


def server():
    """(host, port) of the only server in the game data's servers.dat; it must be on this computer"""
    t = (GAME / 'data' / 'resources' / 'servers.dat').read_text(encoding='latin-1')
    live = [l.strip() for l in t.splitlines() if '=' in l and not l.strip().startswith('//')]
    m = re.fullmatch(r'\*\s*=\s*(127\.\d+\.\d+\.\d+):(\d+)', live[0]) if len(live) == 1 else None
    if not m:
        raise SystemExit('data/resources/servers.dat must name one server, on this computer (127.x.x.x), it has: %s' % live)
    return m.group(1), int(m.group(2))


class Copy:
    def __init__(self, index, exe=None):
        self.i = index
        self.name = 'OC3Net%d' % index
        self.save = DOCS / ('oc3net%d' % index)
        self.exe = Path(exe) if exe else None
        self.seq = 0
        self.p = None
        self.pid = None
        self._mtime = 0.0

    def prepare(self):
        ini = run.game_ini(GAME)
        ini = re.sub(r'(?m)^(\s*GameSaveDirectoryPath\s*=).*$', r'\1' + self.save.name, ini, count=1)
        ini = re.sub(r'(?m)^\s*Diagnostics\.(GLArrayCheck|ReserveLowMB|ShowFPS)\s*=.*\n?', '', ini)
        (GAME / (self.name + '.ini')).write_text(ini, encoding='latin-1')
        if not self.save.exists():
            src = DOCS / run.QUIET_PROFILE
            if not src.exists():
                src = DOCS / run.user_profile(GAME)
            shutil.copytree(src, self.save, ignore=shutil.ignore_patterns('bench', 'bot.script', 'logs', '*.dmp'))
        res = self.save / 'resource.lib'
        if res.exists():
            res.write_text(run.set_key(res.read_text(encoding='latin-1'), 'DisplayMode', 'dmWindow'), encoding='latin-1')
        for cfg in self.save.glob('profiles/*/profile.cfg'):
            t = cfg.read_text(encoding='latin-1')
            for k, v in SETTINGS:
                t = run.set_key(t, k, v)
            cfg.write_text(t, encoding='latin-1')
        for dat in self.save.glob('profiles/*/profile.dat'):
            dat.write_text(run.set_key(dat.read_text(encoding='latin-1'), 'sndmute', '1'), encoding='latin-1')
        (self.save / 'bench').mkdir(exist_ok=True)
        for f in list((self.save / 'bench').glob('*')) + [self.save / 'bot.script']:
            f.unlink(missing_ok=True)

    def start(self, restart):
        self.prepare()
        target = GAME / (self.name + '.exe')
        for _ in range(50):
            try:
                target.unlink(missing_ok=True)
                break
            except PermissionError:
                time.sleep(0.1)
        shutil.copy2(self.exe, target)
        run.DESKTOP = run.open_hidden_desktop()
        args = [target] + (['-restart'] if restart else [])
        self.p = run.DesktopProcess(args, GAME, run.HIDDEN_DESKTOP)
        self.pid = self.p.pid
        say(self.name, 'started', self.exe.name, 'pid', self.pid)

    def alive(self):
        if self.p is not None:
            return self.p.poll() is None
        return self.pid is not None and str(self.pid) in os.popen('tasklist /FI "PID eq %d" /NH' % self.pid).read()

    # ---- commands (as bench.Game.command, with this copy's save folder)

    def put_bot(self, code):
        tmp = self.save / 'bot.tmp'
        tmp.write_text(code, encoding='latin-1')
        t = max(self._mtime + 4, float(int(time.time()) + 4))
        self._mtime = t
        os.utime(tmp, (t, t))
        os.replace(tmp, self.save / 'bot.script')

    def command(self, body, timeout=120):
        self.seq += 1
        while (self.save / 'bench' / ('ack%d.txt' % self.seq)).exists():
            self.seq += 1
        ack = 'bench\\ack%d.txt' % self.seq
        code = ("var benchAck : String = GetAppSaveDirectoryPath+'%s';\n"
                "if not IsFileExists(benchAck) then\n"
                "begin\n"
                "var res : String = '';\n"
                "%s\n"
                "var fs : Integer = OpenFileWrite(benchAck);\n"
                "WriteString(fs, res+'|t='+DateTimeNow('yyyy-mm-dd hh:nn:ss.zzz')+'|mode='+IntToStr(gInterface.gamemode)+"
                "'|stage='+IntToStr(gMap.gamestage)+'|state='+GetCurrentStateName+'|lanmode='+IntToStr(GetLanMode)+"
                "'|myid='+IntToStr(LanMyInfoID)+'|shell='+IntToStr(gInternetShell.prevstate));\n"
                "CloseFile(fs);\n"
                "end;\n") % (ack, body)
        (self.save / 'bench' / ('cmd%d.script' % self.seq)).write_text(code, encoding='latin-1')
        self.put_bot("EvaluateFile(GetAppSaveDirectoryPath+'bench\\cmd%d.script');\n" % self.seq)
        path = self.save / 'bench' / ('ack%d.txt' % self.seq)
        t = time.time()
        while time.time() - t < timeout:
            a = bench.read_answer(path)
            if a is not None:
                self.put_bot('// no command\n')
                return a
            if not self.alive():
                raise RuntimeError('%s ended during a command' % self.name)
            time.sleep(0.05)
        self.put_bot('// no command\n')
        raise TimeoutError('%s: no answer in %d s' % (self.name, timeout))

    def wait_for(self, cond, timeout=120, poll=0.5):
        t = time.time()
        while time.time() - t < timeout:
            a = self.command('', timeout=max(60, timeout - (time.time() - t)))   # no commands while a map loads
            if cond(a):
                return a
            time.sleep(poll)
        raise TimeoutError('%s: not reached in %d s' % (self.name, timeout))

    def login(self, nick):
        """logs in as the menu does, with a made-up account: the same name in every field"""
        if len(nick) < 4:
            raise SystemExit('a nickname must be at least 4 characters long: ' + nick)
        host, port = server()
        body = ("gProfileTmp.netemail := '%(n)s@local';\ngProfileTmp.netpass := '%(n)s';\ngProfileTmp.netcdkey := '%(n)s';\n"
                "LanSetMyEmail(gProfileTmp.netemail);\nLanSetMyPassword(gProfileTmp.netpass);\n"
                "LanSetMyCDKey(gProfileTmp.netcdkey);\n"
                "gstring_gui_connectserver := gProfileTmp.netemail+':%(n)s:%(n)s@%(h)s:%(p)d';\n"
                "gint_gui_connectserverstate := 2;\n"
                "LanShutdown;\nLanPublicServerEnter('%(h)s', %(p)d);\n") % {'n': nick, 'h': host, 'p': port}
        return self.command(body)


# a room as the game's menu makes one (gui/menu.inc/eventcreatejoinroom.inc, cTagCreate): the name, the password
# and the kind (0: custom game, r: rated, h: historical battle) with the data checksum, tab-separated
CREATE = """_map_ResetMapSettings(gMap, False, True, False, False, False, False);
gMap.bbattle := False;
gInternetShell.bratingroom := False;
gInternetShell.bhistoricalbattle := False;
LanCreateGame('', #34+'harness'+#34+#9+#34+''+#34+#9+'0'+gstring_checksum, '0', gc_MaxPlayerCount-1);
LanClSetMyTeam(gc_MaxPlayerCount+1);
LanPublicServerUpdateClientInfo(LanMyInfoID);
LanPublicServerUpdateInfo;
res := 'checksum='+gstring_checksum;"""

# joining the first room with a free place (cTagJoin of the same file, without its dialog)
JOIN = """var host : Integer = 0;
var pSessions : Integer = _parser_ParserTemporary(True);
LanPublicServerSessionsToParser(pSessions);
var i : Integer;
for i:=0 to ParserGetCountByHandle(pSessions)-1 do
begin
   var p : Integer = ParserSelectByHandleByIndex(pSessions, i);
   if (host=0) and (ParserGetIntValueByKeyByHandle(p, 'MaxPlayers')>ParserGetIntValueByKeyByHandle(p, 'Clients')) then
   host := ParserGetIntValueByKeyByHandle(p, 'Master');
end;
res := 'sessions='+IntToStr(ParserGetCountByHandle(pSessions))+'|host='+IntToStr(host);
if host<>0 then
begin
   for i:=0 to gc_MaxPlayerCount-1 do
   _map_ResetMapPlayer(gMap.players[i], i, False);
   gstring_roomchecksum := '0'+gstring_checksum;
   gInternetShell.bratingroom := False;
   gInternetShell.bhistoricalbattle := False;
   gint_gui_lanrequestjoinsessionid := host;
   LanJoinGame('', IntToStr(host), False);
   LanPublicServerUpdateInfo;
   LanPublicServerUpdateClientInfo(LanMyInfoID);
end;"""

READY = "LanSendParser(gc_LAN_ROOM_READY, _parser_ParserEmpty);\nres := 'ready=1';"

# the host's start (eventcustomgame.inc, cTagStartGame): every player Polish, no teams, the smallest map, the
# same map every time; %(ai)d computer players of normal difficulty in the free places
START = """var i : Integer;
var humancount : Integer = 0;
var ai : Integer = %(ai)d;
for i:=0 to gc_MaxPlayerCount-1 do
begin
   if (not gMap.players[i].bexists) and (ai>0) then
   begin
      gMap.players[i].bexists := True;
      gMap.players[i].bclosed := False;
      gMap.players[i].bhuman := False;
      gMap.players[i].bai := True;
      gMap.players[i].aidifficulty := gc_player_difficulty_normal;
      ai := ai-1;
   end;
   if (gMap.players[i].bexists) then
   begin
      gMap.players[i].cid := 6;
      gMap.players[i].team := 0;
      gMap.players[i].color := i;
      if (gMap.players[i].lanid>0) then humancount := humancount+1;
   end;
end;
gMap.settings.gen.mapsize := 3;
gMap.settings.gen.resourcestart := 2;
gMap.settings.gen.season := 0;
gMap.settings.gen.randkey0 := 12345;
gMap.settings.gen.randkey1 := 678;
gMap.settings.additional.peacetime := gc_mapsettings_peacetime_15;
res := 'humans='+IntToStr(humancount)+'|server='+BoolToStr(_net_IsServer);
if _net_IsServer then
begin
   gMap.gamestage := gc_map_gamestage_waitingloading;
   if (humancount>1) then
   begin
      var pLan : Integer = _parser_ParserTemporary(True);
      gMap.dlcs := gProfile.lastknowndlcs;
      gMap.brating := False;
      gbool_gui_hidenicks := False;
      _misc_SetupMapPlayersInfo();
      StateMachineGlobalVariablesSaveToParser(pLan, 'gMap', False, False);
      LanSendParser(gc_LAN_GENERATE, pLan);
   end;
   LanLockServer;
   LanDoStart();
   res := res+'|started=1';
end;"""

# the fingerprint of the simulation, written each time the game runs bot.script (every 20 GUI ticks) into
# fp/<game time in ms>.txt: per player the number of objects and the sums of their x and z
FINGERPRINT = r"""if (gInterface.gamemode=1) then
begin
   var gt : Float = GetGameTime;
   var s : String = 'gt='+FloatToStr(gt);
   var p, i, n, h : Integer;
   var sx, sz : Float;
   for p:=0 to gc_MaxPlayerCount-1 do
   begin
      var pl : Integer = GetPlayerHandleByIndex(p);
      if (pl<>0) then
      begin
         n := GetPlayerGameObjectsCountByHandle(pl);
         sx := 0;
         sz := 0;
         for i:=0 to n-1 do
         begin
            h := GetGameObjectHandleByIndex(i, pl);
            sx := sx+GetGameObjectPositionXByHandle(h);
            sz := sz+GetGameObjectPositionZByHandle(h);
         end;
         s := s+'|p'+IntToStr(p)+'='+IntToStr(n)+','+FloatToStr(sx)+','+FloatToStr(sz);
      end;
   end;
   var fs : Integer = OpenFileWrite(GetAppSaveDirectoryPath+'fp\'+IntToStr(Round(gt*1000))+'.txt');
   WriteString(fs, s);
   CloseFile(fs);
end;"""


def read_fp(path):
    import struct
    d = path.read_bytes()
    n = struct.unpack('<i', d[:4])[0]
    kv = dict(x.split('=', 1) for x in d[4:4 + n].decode('latin-1').split('|'))
    gt = float(kv.pop('gt'))
    return gt, {k: tuple(float(v) for v in val.split(',')) for k, val in kv.items()}


def fingerprints(copies, seconds):
    """every copy writes fingerprints for SECONDS; the series of each copy, [(game time, {player: values})]"""
    for c in copies:
        (c.save / 'fp').mkdir(exist_ok=True)
        for f in (c.save / 'fp').glob('*'):
            f.unlink()
    for c in copies:
        c.put_bot(FINGERPRINT + '\n')
    time.sleep(seconds)
    for c in copies:
        c.put_bot('// no command\n')
    time.sleep(2)
    out = []
    for c in copies:
        fs = sorted((c.save / 'fp').glob('*.txt'), key=lambda p: int(p.stem))
        series = []
        for f in fs:
            try:
                series.append(read_fp(f))
            except (ValueError, OSError):
                pass
        out.append(series)
    import json
    (STATE / 'fp-last.json').write_text(json.dumps(out))
    return out


def compare(copies, series, window=0.5):
    """the copies against copy 0 (the host). The game times of the copies differ (each advances by its own frame
    times) and the fingerprints are taken at different moments, so a sample of a copy is compared with the host
    only where the host's object count of that player stays the same for WINDOW seconds around its game time;
    a different count there is a difference of the simulation. Positions of moving objects differ a little
    without any desynchronisation: the largest difference of the position sums is shown, not judged. Also the
    offset of the game times: the mean of (copy - host) at the moments where a count changes on both."""
    base = series[0]
    lines = []
    ok = True

    def stable(pl, gt):
        vals = {fp.get(pl, (0,))[0] for g, fp in base if abs(g - gt) <= window}
        return vals.pop() if len(vals) == 1 else None

    for c, s in zip(copies[1:], series[1:]):
        if not s or not base:
            lines.append('%s: no fingerprints' % c.name)
            ok = False
            continue
        n, diffs, worst_pos, first = 0, 0, 0.0, None
        for gt, fp in s:
            for pl, v in fp.items():
                want = stable(pl, gt)
                if want is None:
                    continue
                n += 1
                if v[0] != want:
                    diffs += 1
                    first = first or '%s at %.2f s: %d against %d' % (pl, gt, v[0], want)
            j = min(range(len(base)), key=lambda k: abs(base[k][0] - gt))
            for pl, v in fp.items():
                bv = base[j][1].get(pl, (0, 0, 0))
                worst_pos = max(worst_pos, abs(v[1] - bv[1]), abs(v[2] - bv[2]))
        last = s[-1][1]
        lines.append('%s: %d counts compared, %d differ%s; largest position sum difference %.1f; last: %s' % (
            c.name, n, diffs, ' (first: %s)' % first if first else '', worst_pos,
            ' '.join('%s=%d' % (k, v[0]) for k, v in sorted(last.items()) if v[0])))
        ok = ok and n > 0 and diffs == 0
    b = base[-1][1] if base else {}
    lines.insert(0, '%s (host): %d samples over %.1f s of game time; last: %s' % (
        copies[0].name, len(base), base[-1][0] - base[0][0] if base else 0,
        ' '.join('%s=%d' % (k, v[0]) for k, v in sorted(b.items()) if v[0])))
    return ok, lines


# the fingerprint as the answer of a command (as FINGERPRINT, into res)
FP_RES = FINGERPRINT.replace(r"""   var fs : Integer = OpenFileWrite(GetAppSaveDirectoryPath+'fp\'+IntToStr(Round(gt*1000))+'.txt');
   WriteString(fs, s);
   CloseFile(fs);""", "   res := 'fp='+StrReplace(s, '|', ';')+'|paused='+BoolToStr(GetProgressingPauseMode);")


def parse_fp(text):
    kv = dict(x.split('=', 1) for x in text.split(';'))
    gt = float(kv.pop('gt'))
    return gt, {k: tuple(float(v) for v in val.split(',')) for k, val in kv.items()}


def check(copies, settle=5.0):
    """the host pauses the game (WritePause, as its pause key: the host stops at once, a client when the
    package reaches it); when every copy is paused, the fingerprints are compared: the object counts of every
    player must be the same, the position sums show how far the copies ran apart; then the game goes on"""
    host = copies[0]
    pause = "if not GetProgressingPauseMode then ExecuteState('WritePause');\nres := 'paused='+BoolToStr(GetProgressingPauseMode);"
    host.command(pause)
    time.sleep(settle)
    fps = []
    for c in copies:
        a = c.command(FP_RES)
        fps.append((a.get('paused'), parse_fp(a['fp'])))
    host.command("if GetProgressingPauseMode then ExecuteState('WritePause');")
    lines, ok = [], True
    hgt, hfp = fps[0][1]
    lines.append('%s (host): paused=%s game time %.3f; %s' % (host.name, fps[0][0], hgt, ' '.join(
        '%s=%d' % (k, v[0]) for k, v in sorted(hfp.items()) if v[0])))
    for c, (paused, (gt, fp)) in zip(copies[1:], fps[1:]):
        counts = [k for k in hfp if fp.get(k, (0,))[0] != hfp[k][0]]
        pos = max([abs(fp.get(k, (0, 0, 0))[i] - hfp[k][i]) for k in hfp for i in (1, 2)] or [0])
        lines.append('%s: paused=%s game time %.3f (%+.3f s); object counts %s; largest position sum '
                     'difference %.2f' % (c.name, paused, gt, gt - hgt,
                                          'the same' if not counts else 'DIFFER: ' + ', '.join(
                                              '%s %d/%d' % (k, fp.get(k, (0,))[0], hfp[k][0]) for k in counts),
                                          pos))
        ok = ok and not counts and paused == 'True'
    return ok, lines


def room(copies):
    say(copies[0].name, copies[0].command(CREATE))
    time.sleep(3)
    for c in copies[1:]:
        say(c.name, c.command(JOIN))
        time.sleep(3)
    for c in copies[1:]:
        say(c.name, c.command(READY))


def go(copies, ai):
    say(copies[0].name, copies[0].command(START % {'ai': ai}))
    for c in copies:
        a = c.wait_for(lambda a: a.get('mode') == '1' and a.get('stage') == '2', timeout=600, poll=2)
        say(c.name, 'in the game, game time', a.get('t'))


def pids_file():
    STATE.mkdir(parents=True, exist_ok=True)
    return STATE / 'pids.txt'


def saved_copies():
    out = []
    try:
        for line in pids_file().read_text().split():
            i, pid = line.split(':')
            c = Copy(int(i))
            c.pid = int(pid)
            out.append(c)
    except (OSError, ValueError):
        pass
    return out


def write_pids(copies):
    pids_file().write_text('\n'.join('%d:%d' % (c.i, c.pid) for c in copies) + '\n')


def stop():
    import subprocess
    for c in saved_copies():
        if c.alive():
            subprocess.run(['taskkill', '/PID', str(c.pid), '/F'], capture_output=True)
            say(c.name, 'stopped pid', c.pid)
    pids_file().write_text('')


def start(n, exe):
    """N copies; EXE is one exe for all or a list, one per copy (the last one for the rest)"""
    server()                                         # stops here if it is not on this computer
    stop()
    exes = exe if isinstance(exe, list) else [exe]
    copies = []
    for i in range(n):
        c = Copy(i, exes[min(i, len(exes) - 1)])
        c.start(restart=i > 0)
        copies.append(c)
        write_pids(copies)
        c.wait_for(lambda a: a.get('state') not in (None, ''), timeout=180)
        say(c.name, 'menu', c.command('')['state'])
    return copies


def main():
    a = sys.argv[1:]
    if not a:
        print(__doc__)
        return
    if a[0] == 'start':
        exe = EXES.get(a[3], a[3]) if len(a) > 3 and a[2] == '--exe' else EXES['original']
        start(int(a[1]), exe)
        return
    elif a[0] == 'stop':
        stop()
    elif a[0] == 'check':
        ok, lines = check(saved_copies())
        for line in lines:
            say(line)
        say('same objects on every copy' if ok else 'DIFFERENT')
    elif a[0] == 'room':
        room(saved_copies())
    elif a[0] == 'go':
        go(saved_copies(), int(a[2]) if len(a) > 2 and a[1] == '--ai' else 0)
    elif a[0] == 'fp':
        copies = saved_copies()
        if a[1:2] == ['--last']:
            import json
            ser = [[(g, {k: tuple(v) for k, v in fp.items()}) for g, fp in s]
                   for s in json.loads((STATE / 'fp-last.json').read_text())]
        else:
            ser = fingerprints(copies, float(a[1]) if len(a) > 1 else 30)
        ok, lines = compare(copies, ser)
        for line in lines:
            say(line)
        say('same objects on every copy' if ok else 'DIFFERENT')
    elif a[0] == 'run':
        opts = dict(zip(a[2::2], a[3::2]))
        exe = [EXES.get(e, e) for e in opts.get('--exe', 'original').split(',')]   # port,original: per copy
        copies = start(int(a[1]), exe)
        for c in copies:
            say(c.name, c.login('net%d' % c.i))
        time.sleep(5)
        room(copies)                                  # one copy alone: its room with computer players
        time.sleep(3)
        go(copies, int(opts.get('--ai', '0')))
        ok, lines = compare(copies, fingerprints(copies, float(opts.get('--seconds', '60'))))
        for line in lines:
            say(line)
        say('same objects on every copy' if ok else 'DIFFERENT')
    elif a[0] in ('do', 'login', 'state'):
        copies = saved_copies()
        sel = copies if a[0] == 'state' or a[1] == 'all' else [c for c in copies if c.i == int(a[1])]
        for c in sel:
            if a[0] == 'do':
                body = ' '.join(a[2:])
                if body.endswith('.script') and Path(body).exists():
                    body = Path(body).read_text(encoding='latin-1')
                r = c.command(body)
            elif a[0] == 'login':
                r = c.login(a[2] if len(a) > 2 else 'net%d' % c.i)
            else:
                r = c.command('')
            say(c.name, r)
    else:
        print(__doc__)


if __name__ == '__main__':
    main()
