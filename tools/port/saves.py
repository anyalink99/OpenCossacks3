"""Save and replay compatibility stand: the original game and the port write saves and replays, each loads the
files of both, and the results are compared byte by byte (the formats and the results: tools/port/SAVES.md).

A copy is OC3Save<i>.exe (a copy of the exe under test) with OC3Save<i>.ini and the save folder
Documents/oc3save<i>: a window of 800x600, the lowest graphics, vertical sync, no sound, on the hidden desktop of
the quiet runs. It is always started with -restart, so it runs next to other copies of the game, and it only plays
single player games. It is driven as bench.py drives its copy: script code through <save folder>/bot.script.
The original is stopped at the end of a load by a debugger, the port by Diagnostics.PauseAfterLoad of its ini.

  saves.py check GAME.. [--zip]   the acceptance check: every save and replay of these games is loaded by the
                          original and by the port and saved again by both at the same moment. PASS (exit code 0) if
                          every differing byte has a known cause. With --zip the resaves are archives; their contents
                          are compared, and the ones of the original are packed again by the port's zlib: the same
                          bytes. A new zlib has to pass this
  saves.py play EXE GAME [--at S1,S2,..] [--seconds S] [--zip] [--replay] [--key K0,K1] [--players N]
                          a game against computer players, paused and saved at the given game times (seconds); with
                          --seconds it runs to that time without a pause, all objects noted every 5 s of game time;
                          with --zip each save also as an archive, with --replay also the replay
  saves.py load EXE FILE [--label L] [--zip]   FILE (.map or .rep) loaded, the game stands still, saved again at
                          once: <name>-<L>.map and .rep next to it; the objects against the ones noted at the save
  saves.py go EXE FILE [--label L] [--seconds S]   FILE (.map) loaded and played on, the objects noted every 5 s
  saves.py replay EXE FILE [--label L] [--seconds S]   FILE (.rep) played to its end (or to S); the objects
                          every 5 s against the ones noted while it was recorded
  saves.py compare A B    two notes of go or replay (.json)
  saves.py diff A B [--full]   two files: container, sections, differing byte ranges with the nearest names
  saves.py info FILE      the container and the sections of a file
  saves.py stop           the copy of this stand
EXE: original, port or a file. The files go to .local/port/saves/GAME."""
import json
import math
import os
import re
import shutil
import struct
import subprocess
import sys
import time
import zlib
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
import run    # noqa: E402
import bench  # noqa: E402
import net    # noqa: E402

ROOT = Path(__file__).resolve().parents[2]
GAME = ROOT / '.local' / 'port' / 'game'
STORE = ROOT / '.local' / 'port' / 'saves'
BUILT = ROOT / '.local' / 'port' / 'bin-win32' / 'OpenCossacks3.exe'
EXES = {'original': GAME / 'cossacks_gog.exe', 'port': BUILT if BUILT.exists() else GAME / 'OpenCossacks3.exe'}
say = bench.say

# ------------------------------------------------------------------------------------------ the files


def unpack(path):
    """(container facts, payload): a save is a zip archive with one deflated file, a replay the bare stream"""
    d = Path(path).read_bytes()
    if d[:4] != b'PK\x03\x04':
        return {'container': 'none', 'size': len(d)}, d
    ver, flag, method, dos, crc, csize, usize, nlen, xlen = struct.unpack('<HHHIIIIHH', d[4:30])
    name = d[30:30 + nlen].decode('latin-1')
    comp = d[30 + nlen + xlen:30 + nlen + xlen + csize]
    data = zlib.decompressobj(-15).decompress(comp)
    rest = d[30 + nlen + xlen + csize:]
    return {'container': 'zip', 'size': len(d), 'version': ver, 'flags': flag, 'method': method,
            'dostime': '%08x' % dos, 'crc': '%08x' % crc, 'crc_ok': zlib.crc32(data) == crc, 'csize': csize,
            'usize': usize, 'usize_ok': usize == len(data),
            'name': name, 'extra': xlen, 'tail': rest.hex()}, data


MARKERS = ('GameMapSnapShotBegin', 'GameMapSnapShotEnd', 'GameMapRecordBegin', 'GameMapRecordEnd', 'GameMapBegin',
           'TerrainMapBegin', 'MergeCameraBegin', 'MergeCameraEnd', 'MergeModulesBegin', 'MergeModulesEnd',
           'TerrainMapEnd', 'EnvironmentBegin', 'EnvironmentEnd', 'GameMapEnd')


def sections(p):
    """[(name, start, end)]: the stream cut at the marker strings (Integer length + characters)"""
    cuts, pos = [('Header', 0)], 0
    for m in MARKERS:
        k = p.find(struct.pack('<i', len(m)) + m.encode(), pos)
        if k >= 0:
            cuts.append((m, k))
            pos = k + 4 + len(m)
    ends = [c[1] for c in cuts[1:]] + [len(p)]
    return [(n, s, e) for (n, s), e in zip(cuts, ends)]


STR = re.compile(rb'(?s)([\x01-\xff]\x00\x00\x00)([\x20-\x7e]{2,255})')


def strings_before(p, at, count=3, back=6000):
    """the length-prefixed names before AT, the nearest last"""
    out = []
    lo = max(0, at - back)
    for m in re.finditer(rb'(?s)(.)\x00\x00\x00(?=([\x20-\x7e]{2,255}))', p[lo:at]):
        n = m.group(1)[0]
        s = p[lo + m.start() + 4:lo + m.start() + 4 + n]
        if n >= 2 and len(s) == n and all(32 <= c < 127 for c in s):
            out.append((lo + m.start(), s.decode()))
    return out[-count:]


def ranges(a, b, gap=8):
    """the differing ranges of two byte strings of one length"""
    out, i, n = [], 0, min(len(a), len(b))
    step = 4096
    while i < n:
        if a[i:i + step] == b[i:i + step]:
            i += step
            continue
        for j in range(i, min(i + step, n)):
            if a[j] != b[j]:
                if out and j - out[-1][1] <= gap:
                    out[-1][1] = j + 1
                else:
                    out.append([j, j + 1])
        i += step
    return out


def cause(p, at, sec, replay=False):
    """why the byte AT of the stream P may differ between two saves of one state, or '' (tools/port/SAVES.md)"""
    name, start = sec
    off = at - start
    if name == 'GameMapBegin' and 16 <= off < 24:
        return 'running time of the program'
    if replay and name == 'Header' and 61 <= off < 93:
        return 'identity of the map, drawn at every start'
    if name == 'Header' and 62 + p[start + 61] <= off < 93:
        return 'rest of a longer identity (map of the menu)'
    if name == 'MergeCameraEnd' and 18 + p[start + 18] < off < 18 + 256:
        return 'rest of a string buffer (stack)'
    k = p.rfind(b'\x09\0\0\0gScanGrid', max(0, at - 60), at)
    if k >= 0 and p[k + 13:k + 17] == b'\x13\0\0\0' and 44 <= at - k < 48:
        return 'length of gScanGrid (result variable not set by the original)'
    if (at >= 14 and p[at - 1] in (0, 1) and p[at - 13:at - 9] == b'\x14\0\0\0'
            and p.rfind(b'GameObjectEnd', 0, at) > p.rfind(b'GameObjectBegin', 0, at)):
        return 'unused byte of a group (stack)'
    return ''


def group_time(pa, pb, at):
    """the byte AT belongs to the time since the last movement of a group: the Single in front of the position of the
    group, which stands a second time some lines before it; the two values are at most 2 units in the last
    place apart"""
    if pa.rfind(b'GameObjectEnd', 0, at) < pa.rfind(b'GameObjectBegin', 0, at):
        return False
    for x in range(at - 3, at + 1):
        place = pa[x + 4:x + 16]
        if any(place) and place == pb[x + 4:x + 16] and pa.rfind(place, x - 600, x) >= 0:
            return abs(struct.unpack_from('<i', pa, x)[0] - struct.unpack_from('<i', pb, x)[0]) <= 2
    return False


def explain(pa, pb, replay=False):
    """({cause: bytes}, [unexplained (section, offset, bytes of A, bytes of B)])"""
    if len(pa) != len(pb):
        return {}, [('length', 0, str(len(pa)), str(len(pb)))]
    secs = sections(pa)
    known, bad, i = {}, [], 0
    for lo, hi in ranges(pa, pb, 0):
        for at in range(lo, hi):
            if pa[at] == pb[at]:
                continue
            while secs[i][2] <= at:
                i += 1
            c = cause(pa, at, secs[i][:2], replay)
            if not c and group_time(pa, pb, at):
                c = 'time since the last movement of a group (last bit, from the running time)'
                known[c] = known.get(c, 0) + 1
            elif c and c == cause(pb, at, secs[i][:2], replay):
                known[c] = known.get(c, 0) + 1
            else:
                bad.append((secs[i][0], at - secs[i][1], pa[at:at + 8].hex(), pb[at:at + 8].hex()))
    return known, bad


def picture(a, b, c):
    """(largest step between the bitmaps A and B outside the box in which A and C, two runs of one program, differ,
    mean step inside); the box is 4 pixels wider on every side"""
    k = a.index(b'BM')
    w, h = struct.unpack_from('<ii', a, k + 18)
    line, first = (w * 3 + 3) // 4 * 4, k + struct.unpack_from('<I', a, k + 10)[0]
    if a[:first] != b[:first]:
        return 255, 0
    at = [((n - first) % line // 3, (n - first) // line) for n in range(first, first + line * h) if a[n] != c[n]]
    xs, ys = [p[0] for p in at], [p[1] for p in at]
    x0, x1, y0, y1 = (min(xs) - 4, max(xs) + 4, min(ys) - 4, max(ys) + 4) if at else (1, 0, 1, 0)
    out, total, count = 0, 0, 0
    for n in range(first, first + line * h):
        step = abs(a[n] - b[n])
        x, y = (n - first) % line // 3, (n - first) // line
        if x0 <= x <= x1 and y0 <= y <= y1:
            total, count = total + step, count + 1
        else:
            out = max(out, step)
    return out, total / max(count, 1)


def unsteady(rest, po, pp, pc):
    """the entries of REST (unexplained places between the resaves PO of the original and PP of the port) that stay
    unexplained when a second resave PC of the original is known: values its own two runs differ in are accepted (the
    file does not hold them, they come from the menu), the picture if it only differs in the water, which moves with
    the running time of the program"""
    if len(po) != len(pc):
        return rest
    where = {name: (s, e) for name, s, e in sections(po)}
    left = []
    for r in rest:
        if r[0] not in where:
            return rest
        s, e = where[r[0]]
        at = s + r[1]
        if r[0] != 'GameMapSnapShotBegin' and po[at - 3:at + 4] == pc[at - 3:at + 4]:
            left.append(r)
    if any(r[0] == 'GameMapSnapShotBegin' for r in rest):
        s, e = where['GameMapSnapShotBegin']
        out, inside = picture(po[s:e], pp[s:e], pc[s:e])
        say('picture: largest step outside the moving water %d, mean step inside %.2f' % (out, inside))
        if out > 1 or inside > 8:
            left.append(('GameMapSnapShotBegin', 0, str(out), '%.2f' % inside))
    return left


def diff(a, b, full=False, out=print):
    """the two files compared; the number of differing sections beside the container's own time stamp"""
    ia, pa = unpack(a)
    ib, pb = unpack(b)
    out('A %s: %s' % (Path(a).name, json.dumps({k: v for k, v in ia.items() if k != 'tail'})))
    out('B %s: %s' % (Path(b).name, json.dumps({k: v for k, v in ib.items() if k != 'tail'})))
    if pa == pb:
        out('the contents are the same (%d bytes)' % len(pa))
        return 0
    sa, sb = sections(pa), sections(pb)
    if [s[0] for s in sa] != [s[0] for s in sb]:
        out('the sections differ: %s / %s' % ([s[0] for s in sa], [s[0] for s in sb]))
    bad = 0
    db = {s[0]: s for s in sb}
    for name, s, e in sa:
        if name not in db:
            continue
        _, s2, e2 = db[name]
        x, y = pa[s:e], pb[s2:e2]
        if x == y:
            out('  %-22s %9d bytes  the same' % (name, len(x)))
            continue
        bad += 1
        if len(x) == len(y):
            rs = ranges(x, y)
            out('  %-22s %9d bytes  %d differing ranges, %d bytes' % (
                name, len(x), len(rs), sum(r[1] - r[0] for r in rs)))
        else:
            k = next((i for i in range(min(len(x), len(y))) if x[i] != y[i]), min(len(x), len(y)))
            rs = [[k, k + 16]]
            t = next((i for i in range(1, min(len(x), len(y)) - k) if x[-i] != y[-i]), 0)
            out('  %-22s %9d / %d bytes; the first difference at +%d, the last at -%d' % (name, len(x), len(y), k, t))
        for r in rs if full else rs[:12]:
            lo, hi = r
            cut = slice(lo, min(hi, lo + 24))
            names = ' < '.join('%s(-%d)' % (n, s + lo - o) for o, n in reversed(strings_before(pa, s + lo)))
            out('      +%d..%d  %s | %s   after %s' % (lo, hi, x[cut].hex(), y[cut].hex(), names))
        if not full and len(rs) > 12:
            out('      ... %d more' % (len(rs) - 12))
    return bad


# ------------------------------------------------------------------------------------------ the copy

class SaveCopy(net.Copy):
    def __init__(self, index=0, exe=None):
        super().__init__(index, exe)
        self.name = 'OC3Save%d' % index
        self.game = net.GAME
        self.save = net.DOCS / ('oc3save%d' % index)
        self.began = 0.0
        self.hold = True                            # the port stands still at the end of a load

    def prepare(self):
        """the ini and the save folder of the copy. The progress of the interface and of the players runs on the main
        thread: bot.script runs in the interface's progress; on its own thread that waits for the main thread, which
        a save makes wait for it"""
        ini = run.game_ini(net.GAME)
        ini = re.sub(r'(?m)^\s*Diagnostics\.(GLArrayCheck|ReserveLowMB|ShowFPS|PauseAfterLoad)\s*=.*\n?', '', ini)
        ini = re.sub(r'(?m)^(\s*)GameSaveDirectoryPath\s*=.*$', r'\1GameSaveDirectoryPath = %s\n'
                     r'\1Diagnostics.PauseAfterLoad = %s' % (self.save.name, str(self.hold).lower()), ini, count=1)
        (net.GAME / (self.name + '.ini')).write_text(ini, encoding='latin-1')
        if not self.save.exists():
            src = net.DOCS / run.QUIET_PROFILE
            if not src.exists():
                src = net.DOCS / run.user_profile(net.GAME)
            shutil.copytree(src, self.save, ignore=shutil.ignore_patterns('bench', 'bot.script', 'logs', '*.dmp'))
        settings = net.SETTINGS + (('UseMultithreadedMode', 'False'),)
        for pattern, values in (('resource.lib', (('DisplayMode', 'dmWindow'),)), ('profiles/*/profile.cfg', settings),
                                ('profiles/*/profile.dat', (('sndmute', '1'),))):
            for f in self.save.glob(pattern):
                text = f.read_text(encoding='latin-1')
                for k, v in values:
                    text = run.set_key(text, k, v)
                f.write_text(text, encoding='latin-1')
        (self.save / 'bench').mkdir(exist_ok=True)
        for f in list((self.save / 'bench').glob('*')) + [self.save / 'bot.script']:
            f.unlink(missing_ok=True)

    def start(self):
        """the exe is a copy that lets others read the data files it has open (net.share_reading), nothing else in it
        is changed; it starts with -restart: past the start-up mutex, which any other copy may hold"""
        self.prepare()
        image, tables = net.share_reading(self.exe.read_bytes())
        if not tables:
            raise SystemExit('%s: no table of share modes' % self.exe.name)
        target = net.GAME / (self.name + '.exe')
        target.unlink(missing_ok=True)
        target.write_bytes(image)
        run.DESKTOP = run.open_hidden_desktop()
        self.p = run.DesktopProcess([target, '-restart'], net.GAME, run.HIDDEN_DESKTOP)
        self.pid = self.p.pid
        say(self.name, 'started', self.exe.name, 'pid', self.pid)

    def begin(self):
        load = cpu()
        while load >= 50:
            say('the processor is at %d%%, waiting' % load)
            time.sleep(20)
            load = cpu()
        stop()
        self.began = time.time() - 2
        self.start()
        STORE.mkdir(parents=True, exist_ok=True)
        (STORE / 'pid.txt').write_text(str(self.pid))
        self.wait_for(lambda a: a['mode'] == '0' and a['state'], timeout=240)
        time.sleep(2)
        return self

    def profile(self):
        return sorted(p for p in self.save.glob('profiles/*') if p.is_dir())[0]

    def command(self, body, timeout=120, then=None):
        """as net.Copy.command; THEN is the bot.script the game goes on with (nothing by default)"""
        r = super().command(body, timeout)
        if then is not None:
            self.put_bot(then)
        return r

    def end(self):
        if self.p is not None and self.p.poll() is None:
            self.p.kill()
        (STORE / 'pid.txt').unlink(missing_ok=True)
        self.check_log()

    def check_log(self):
        """The game opens its files exclusively: a file of the data that another program reads at that moment is
        "missing" (without data/pattern/pattern.lib a map is another map). A run whose log reports a data file as
        missing that is there does not count."""
        logs = [f for f in (net.GAME / 'log').glob('cos_*.log') if f.stat().st_mtime >= self.began]
        for f in logs:
            bad = [x for x in re.findall(r'FileStreamExists: (\.\\data\\[^\r\n]+)', f.read_text(encoding='latin-1'))
                   if (net.GAME / x.strip()).is_file()]
            if bad:
                raise RuntimeError('this run does not count, the game did not find %s (%s)' % (
                    ', '.join(sorted(set(bad))), f.name))

    def objects(self):
        """(facts, {(player, uid): fields}): the game time, the pause, every object of the players"""
        f = self.save / 'objects.txt'
        f.unlink(missing_ok=True)
        self.command(OBJECTS)
        return self.read_objects()

    def read_objects(self):
        return parse_objects((self.save / 'objects.txt').read_bytes())


def original(exe):
    return Path(exe).name == 'cossacks_gog.exe'


def parse_objects(d):
    rows = d[4:4 + struct.unpack('<i', d[:4])[0]].decode('latin-1').split('\r\n')
    fields = [r.split('|') for r in rows[1:] if r]
    return dict(x.split('=', 1) for x in rows[0].split('|')), {'%s:%s' % (f[0], f[1]): f[2:] for f in fields}


def cpu():
    r = os.popen('powershell -NoProfile -Command '
                 '"(Get-CimInstance Win32_Processor | Measure-Object LoadPercentage -Average).Average"').read()
    try:
        return float(r.strip().replace(',', '.'))
    except ValueError:
        return 0.0


def stop():
    """the copy this stand started before (by its pid, checked by its name)"""
    f = STORE / 'pid.txt'
    if not f.exists():
        return
    pid = f.read_text().strip()
    if 'OC3Save' in os.popen('tasklist /FI "PID eq %s" /NH' % pid).read():
        os.system('taskkill /F /PID %s >NUL' % pid)
        time.sleep(1)
    f.unlink(missing_ok=True)


OBJECTS = r"""var s : String = 'gt='+FloatToStr(GetGameTime)+'|paused='+BoolToStr(GetProgressingPauseMode)+'|rec='+
   BoolToStr(GetRecordEnabled)+'|recmode='+IntToStr(GetRecordManagerGameMode);
var p, i, h, r : Integer;
for p:=0 to gc_MaxPlayerCount-1 do
begin
   s := s+'|r'+IntToStr(p)+'=';
   for r:=0 to gc_ResCount-1 do
   s := s+FloatToStr(gPlayer[p].res[r])+',';
   s := s+'|a'+IntToStr(p)+'='+IntToStr(gPlayer[p].unitcount)+','+IntToStr(gPlayer[p].farm)+','+
      IntToStr(gPlayer[p].squads.GetCount)+','+IntToStr(gPlayer[p].aidata.armyList.GetCount);
end;
s := s+#13+#10;
for p:=0 to gc_MaxPlayerCount-1 do
begin
   var pl : Integer = GetPlayerHandleByIndex(p);
   if (pl<>0) then
   for i:=0 to GetPlayerGameObjectsCountByHandle(pl)-1 do
   begin
      h := GetGameObjectHandleByIndex(i, pl);
      s := s+IntToStr(p)+'|'+IntToStr(GetGameObjectUniqueIdByHandle(h))+'|'+GetGameObjectBaseNameByHandle(h)+'|'+
         IntToStr(GetGameObjectStatesTagByHandle(h))+'|'+FloatToStr(GetGameObjectPositionXByHandle(h))+'|'+
         FloatToStr(GetGameObjectPositionZByHandle(h));
      if (_misc_GetBaseObjID(h)=gc_baseid_obj) then
      begin
         var pobj : Pointer = _unit_GetTObj(h);
         if (pobj<>nil) then
         s := s+'|'+BoolToStr(TObj(pobj).bdead)+'|'+BoolToStr(TObj(pobj).bbuilt)+'|'+FloatToStr(TObj(pobj).hp)+'|'+
            IntToStr(TObj(pobj).orders[0].itype);
      end;
      s := s+#13+#10;
   end;
end;
var fo : Integer = OpenFileWrite(GetAppSaveDirectoryPath+'objects.txt');
WriteString(fo, s);
CloseFile(fo);"""

# bot.script of a game that is recorded or played back: the time and the state in last.txt at each run, and all
# objects at the first run in every fifth second of the game time (no pause: the game goes on as it would). The game
# opens its files exclusively and stops at one it cannot open: it writes last.txt only while there is none, and the
# stand reads it and deletes it
SAMPLER = r"""if (not IsFileExists(GetAppSaveDirectoryPath+'last.txt')) then
begin
var ft : Integer = OpenFileWrite(GetAppSaveDirectoryPath+'last.txt');
WriteString(ft, 'gt='+FloatToStr(GetGameTime)+'|total='+FloatToStr(GetTotalTime)+'|mode='+
   IntToStr(gInterface.gamemode)+'|stage='+IntToStr(gMap.gamestage)+'|recmode='+IntToStr(GetRecordManagerGameMode)+
   '|pause='+BoolToStr(GetProgressingPauseMode)+'|map='+GetCurrentMapFileName);
CloseFile(ft);
end;
var smp : String = GetAppSaveDirectoryPath+'bench\\sample'+IntToStr(Floor(GetGameTime/5)*5)+'.txt';
var on : Boolean = ((gInterface.gamemode=1) or (gInterface.gamemode=4)) and (gMap.gamestage=2);
if (StrPos('loaded', GetCurrentMapFileName)>0) then       // a mission has another mode and stage
   on := True;
if on and (not IsFileExists(smp)) then
begin
""" + OBJECTS.replace("GetAppSaveDirectoryPath+'objects.txt'", 'smp') + "\nend;\n"

GAME_TIME = r"""res := 'gt='+FloatToStr(GetGameTime)+'|paused='+BoolToStr(GetProgressingPauseMode)+'|recmode='+
   IntToStr(GetRecordManagerGameMode)+'|map='+ExtractFileName(GetCurrentMapFileName);"""
BOOL = {False: 'False', True: 'True'}
# the data turn the zip archive off (init.script), so a save is written as it is unless it is turned on here
SAVE = """var t0 : Float = GetRealTime;
SetUseZLib(%s);
UserProfileSaveMap('%s');
SetUseZLib(False);
res := 't0='+FloatToStr(t0)+'|t1='+FloatToStr(GetRealTime);"""
PAUSE = "SetProgressingPauseMode(True);\n"
RESUME = "SetProgressingPauseMode(False);\n"


def num(s):
    return float(s.replace(',', '.'))


def run_until(c, seconds, step=0.5):
    """the game runs until the game time SECONDS, then it is paused; the game time it stopped at"""
    c.command(RESUME)
    while True:
        gt = num(c.command(GAME_TIME)['gt'])
        if gt >= seconds:
            break
        time.sleep(min(max(step, (seconds - gt) / 2), 5))
    return num(c.command(PAUSE + GAME_TIME)['gt'])


def compare_objects(a, b, limit=6):
    """(same, lines): two lists of objects (dict of player:uid -> fields)"""
    lines = []
    only_a, only_b = sorted(set(a) - set(b)), sorted(set(b) - set(a))
    diffs = [k for k in sorted(set(a) & set(b)) if any(x != y for x, y in zip(a[k], b[k]))]
    far = 0.0
    kinds = 0
    for k in diffs:
        if a[k][0] != b[k][0]:
            kinds += 1
        far = max(far, abs(num(a[k][2]) - num(b[k][2])), abs(num(a[k][3]) - num(b[k][3])))
    lines.append('%d / %d objects, only in the first %d, only in the second %d, '
                 'other fields differ in %d (other type %d, largest coordinate difference %.4f)' % (
                     len(a), len(b), len(only_a), len(only_b), len(diffs), kinds, far))
    for k in only_a[:limit]:
        lines.append('   only in the first: %s %s' % (k, a[k]))
    for k in only_b[:limit]:
        lines.append('   only in the second: %s %s' % (k, b[k]))
    for k in diffs[:limit]:
        lines.append('   %s: %s | %s' % (k, a[k], b[k]))
    return not only_a and not only_b and not diffs, lines


def note(path, facts, objs):
    Path(str(path) + '.json').write_text(json.dumps({'facts': facts, 'objects': objs}))


def noted(path):
    j = json.loads(Path(str(path) + '.json').read_text())
    return j['facts'], j['objects']


def sampled(c, seconds):
    """lets the game go on with the sampler until the game time SECONDS or the end of a replay (its total time);
    (last state, {game second: (facts, objects)})"""
    last, since, state = None, time.time(), None
    (c.save / 'last.txt').unlink(missing_ok=True)
    c.put_bot(SAMPLER)
    while c.alive() and time.time() - since < 60:
        time.sleep(1)
        r = bench.read_answer(c.save / 'last.txt')
        if r:
            try:
                (c.save / 'last.txt').unlink(missing_ok=True)
            except PermissionError:
                pass
        if r and r != last:
            if last is None or r['gt'] != last['gt']:
                since = time.time() - (0 if state is None else 45)   # 60 s for the load, 15 s without progress later
            last = r
            if r['mode'] in ('1', '4') and r['stage'] == '2' or 'loaded' in r.get('map', ''):
                state = r
                if num(r['gt']) >= seconds or (r['mode'] == '4' and num(r['gt']) >= num(r['total']) + 1):
                    break                               # a replay: the game runs on behind the last package
    out = {}
    for f in (c.save / 'bench').glob('sample*.txt'):
        out[int(f.stem[6:])] = parse_objects(f.read_bytes())
    return last, out


def clear_samples(c):
    for f in (c.save / 'bench').glob('sample*.txt'):
        f.unlink()


def replay(exe, path, label, seconds):
    """FILE played from the main menu; the samples against the ones of the recording"""
    path = Path(path)
    want = json.loads(Path(str(path) + '.samples.json').read_text())
    c = SaveCopy(0, exe)
    c.hold = False
    c.begin()
    try:
        dst = c.profile() / 'replays' / 'loaded.rep'
        dst.parent.mkdir(exist_ok=True)
        shutil.copy2(path, dst)
        clear_samples(c)
        c.command("UserProfileRefreshReplaysList;\nUserProfileLoadReplay('loaded');")
        last, got = sampled(c, seconds or 1e9)
        say('end of the playback:', last)
        Path(str(path) + '.%s.json' % label).write_text(json.dumps({'last': last, 'samples': got}))
        compare_samples(want['samples'], got)
    finally:
        c.end()


def nowhere(objects):
    """the objects (of one sample) whose position is not a number: a fault of the program that played the game"""
    return sorted(k for k, o in objects.items() if any(not math.isfinite(num(x)) for x in o[2:4]))


def nan_report(samples, name):
    """says how many objects of these samples have no position; the number of such objects"""
    seen = {}
    for s in sorted(samples, key=int):
        for k in nowhere(samples[s][1]):
            seen.setdefault(k, int(s))
    say('%s %s: %d samples, %d positions, objects without a position (NaN): %d%s' % (
        'FAIL' if seen else 'ok', name, len(samples), sum(len(x[1]) for x in samples.values()), len(seen),
        ''.join(', %s from %d s' % x for x in sorted(seen.items())[:10])))
    return len(seen)


def compare_samples(a, b, na='recording', nb='playback'):
    """two lists of samples compared second by second; (the seconds both have, the ones in which objects are missing,
    extra or of another type, the largest distance of an object)"""
    a, b = ({int(k): v for k, v in x.items()} for x in (a, b))
    nan_report(a, na)
    nan_report(b, nb)
    wrong, far = [], 0.0
    for s in sorted(set(a) | set(b)):
        if s not in a or s not in b:
            say('%5d s: only in the %s' % (s, na if s in a else nb))
            continue
        (fa, oa), (fb, ob) = a[s], b[s]
        both = set(oa) & set(ob)
        placed = both - set(nowhere(oa)) - set(nowhere(ob))
        dist = sorted(math.dist([num(x) for x in oa[k][2:4]], [num(x) for x in ob[k][2:4]]) for k in placed)
        stock = [[num(x) for p in range(8) for x in f['r%d' % p].split(',')[:-1]] for f in (fa, fb)]
        res = max(abs(x - y) for x, y in zip(*stock))
        kinds = sum(oa[k][0] != ob[k][0] for k in both)
        orders = sum(x != y for k in both for x, y in zip(oa[k][7:], ob[k][7:]))
        counts = [k for k in fa if k[0] == 'a' and k[1:].isdigit() and k in fb and fa[k] != fb[k]]
        say('%5d s: game time %.3f | %.3f, objects %d | %d, missing %d, extra %d, other type %d, other order %d, '
            'distance median %.3f max %.3f, above 1: %d, largest resource difference %g%s' % (
                s, num(fa['gt']), num(fb['gt']), len(oa), len(ob), len(set(oa) - both), len(set(ob) - both), kinds,
                orders, dist[len(dist) // 2] if dist else 0, dist[-1] if dist else 0, sum(x > 1 for x in dist), res,
                ''.join(', player %s units,farm,squads,armies %s | %s' % (k[1:], fa[k], fb[k]) for k in counts)))
        if len(both) != len(oa) or len(both) != len(ob) or kinds:
            wrong.append(s)
        far = max(far, dist[-1] if dist else 0)
    return sorted(set(a) & set(b)), wrong, far


def play(exe, name, at, replay, seconds=0, zipped=False, key='12345,678', players=3):
    d = STORE / name
    d.mkdir(parents=True, exist_ok=True)
    c = SaveCopy(0, exe).begin()
    try:
        c.command("_gui_SendTagToState('EventMainMenu', 102);")
        time.sleep(2)
        k0, k1 = key.split(',')
        c.command(bench.SKIRMISH.replace('for i := 0 to 3 do', 'for i := 0 to %d do' % (players - 1))
                  .replace('randkey0 := 12345', 'randkey0 := ' + k0).replace('randkey1 := 678', 'randkey1 := ' + k1))
        time.sleep(1)
        c.command("_gui_SendTagToState('EventCustomGame', 103);")
        c.wait_for(lambda a: a['mode'] == '1' and a['stage'] == '2', timeout=600)
        samples = None
        if seconds:
            clear_samples(c)
            samples = dict(zip(('last', 'samples'), sampled(c, seconds)))
            nan_report(samples['samples'], name)
            at = [t for t in at if t > seconds] or [seconds]
        for t in at:
            gt = run_until(c, t)
            f = 's%03d' % t
            facts, objs = c.objects()
            nan_report({t: (facts, objs)}, '%s %s' % (name, f))
            took = {}
            for g in [f] + ([f + 'z'] if zipped else []):    # the same moment once more, as a zip archive
                r = c.command(SAVE % (BOOL[g != f], g), timeout=300)
                took[g] = round((num(r['t1']) - num(r['t0'])) * 86400, 2)
                shutil.copy2(c.profile() / 'saves' / (g + '.map'), d / (g + '.map'))
                note(d / (g + '.map'), facts, objs)
            say(name, f, 'game time', gt, 'paused', facts['paused'], 'record', facts['rec'], facts['recmode'],
                len(objs), 'objects',
                (d / (f + '.map')).stat().st_size, 'bytes, seconds to save', took)
            if replay:                                        # at the same pause as the save
                c.command("_map_RestoreSettings;\nUserProfileSaveReplay('r', gMap.name);", timeout=300)
                shutil.copy2(c.profile() / 'replays' / 'r.rep', d / (f + '.rep'))
                note(d / (f + '.rep'), facts, objs)
                if samples:
                    (d / (f + '.rep.samples.json')).write_text(json.dumps(samples))
                say(name, 'replay', (d / (f + '.rep')).stat().st_size, 'bytes, game time', facts['gt'])
    finally:
        c.end()


# bot.script of the time a file loads: at its first run in the loaded game, which stands still, it writes the objects
# and saves the game (not for a replay) and the replay
TRAP = r"""if (((gInterface.gamemode=4) and (gMap.gamestage=2)) or (StrPos('loaded', GetCurrentMapFileName)>0)) and
   (not IsFileExists(GetAppSaveDirectoryPath+'trap.txt')) then
begin
SetProgressingPauseMode(True);
var fz : Integer = OpenFileWrite(GetAppSaveDirectoryPath+'trap.txt');
WriteString(fz, 'gt='+FloatToStr(GetGameTime)+'|paused='+BoolToStr(GetProgressingPauseMode)+'|recmode='+
   IntToStr(GetRecordManagerGameMode)+'|map='+gMap.name);
CloseFile(fz);
%(objects)s
SetUseZLib(%(zip)s);
%(save)s
_map_RestoreSettings;
UserProfileSaveReplay('again', gMap.name);
SetUseZLib(False);
end;
"""

# The original has no switch for a pause after a load. A debugger stops it at the end of its load routine (0x714940,
# the project in [ebp-4]) and sets what SetProgressPauseMode (0x7175D0) sets, so both programs stand at the same point.
# At the start of the load it sets RandSeed (0x8F2008) to 1 and makes Randomize (0x4033B8, called for the terrain, the
# clouds and the air of a map) return at once: the scripts of the game draw 6 timers of every unit anew in a load
# (_serial_ObjPost), with the same seed they are the same. The port's switch does all of this.
PAUSE_ORIGINAL = ['set pagination off', 'attach %d', 'handle SIGSEGV nostop noprint pass',
                  'break *0x714940', 'break *0x715dfa', 'printf "ARMED\\n"', 'continue',
                  'set var *(int*)0x8f2008 = 1', 'set var *(unsigned char*)0x4033b8 = 0xc3', 'continue',
                  'set var *(unsigned char*)0x4033b8 = 0x83',
                  'set var *(char*)(*(int*)(*(int*)(*(int*)($ebp-4)+0x58)+0x34)+0xd2) = 1',
                  'set var *(char*)(*(int*)(*(int*)($ebp-4)+0x70)+0x98) = 1', 'printf "PAUSED\\n"', 'delete', 'detach']


def pause_original(c):
    """gdb on the copy, waiting for the end of the next load"""
    args = [str(run.GDB), '-q', '-batch']
    for x in PAUSE_ORIGINAL:
        args += ['-ex', x % c.pid if '%d' in x else x]
    log = open(STORE / 'gdb.txt', 'wb')
    g = subprocess.Popen(args, stdout=log, stderr=subprocess.STDOUT, stdin=subprocess.DEVNULL)
    t0 = time.time()
    while b'ARMED' not in (STORE / 'gdb.txt').read_bytes():
        if time.time() - t0 > 60 or g.poll() is not None:
            raise RuntimeError('gdb: ' + (STORE / 'gdb.txt').read_text(errors='replace')[-400:])
        time.sleep(0.2)
    time.sleep(1)
    return g


def load(exe, path, label, zipped=False):
    """FILE (.map or .rep) loaded; the game stands still at the end of the load; saved again at once"""
    path = Path(path)
    is_replay = path.suffix == '.rep'
    c = SaveCopy(0, exe)
    c.hold = not is_replay
    c.begin()
    dbg = None
    try:
        dst = c.profile() / ('replays' if is_replay else 'saves') / ('loaded' + path.suffix)
        dst.parent.mkdir(exist_ok=True)
        shutil.copy2(path, dst)
        again = {'.map': c.profile() / 'saves' / 'again.map', '.rep': c.profile() / 'replays' / 'again.rep'}
        for f in [c.save / 'trap.txt', c.save / 'objects.txt'] + list(again.values()):
            f.unlink(missing_ok=True)
        (c.save / 'bench' / 'trap.script').write_text(TRAP % {
            'objects': OBJECTS, 'zip': BOOL[zipped],
            'save': '' if is_replay else "UserProfileSaveMap('again');"}, encoding='latin-1')
        time.sleep(float(os.environ.get('OC3_MENU_SECONDS', 0)))   # players without a game keep times of the menu
        if original(exe) and not is_replay:      # a replay makes its map after the load routine: paused by the script
            dbg = pause_original(c)
        c.command("gint_gui_progresstick := 19;\nUserProfileRefresh%sList;\nUserProfileLoad%s('loaded');" % (
            ('Replays', 'Replay') if is_replay else ('Saves', 'Map')),
            then="EvaluateFile(GetAppSaveDirectoryPath+'bench\\trap.script');\n")
        trap = None
        t0 = time.time()
        while trap is None:
            if time.time() - t0 > 300 or not c.alive():
                raise TimeoutError('%s: %s did not load' % (c.name, path.name))
            time.sleep(0.5)
            trap = bench.read_answer(c.save / 'trap.txt')
        say('loaded:', trap)
        c.command('', timeout=300)
        facts, objs = c.read_objects()
        nan_report({0: (facts, objs)}, '%s-%s' % (path.stem, label))
        for ext, f in again.items():
            if f.exists():
                out = path.with_name('%s-%s%s' % (path.stem, label, ext))
                shutil.copy2(f, out)
                note(out, facts, objs)
                say('saved again:', out.name, out.stat().st_size, 'bytes')
        if Path(str(path) + '.json').exists() and not is_replay:
            f0, o0 = noted(path)
            same, lines = compare_objects(o0, objs)
            for line in lines:
                say(line)
            for k in f0:
                if f0[k] != facts.get(k):
                    say('  %s: %s | %s' % (k, f0[k], facts.get(k)))
    finally:
        c.end()
        if dbg is not None:
            try:
                dbg.wait(20)
            except subprocess.TimeoutExpired:
                dbg.kill()


def go(exe, path, label, seconds):
    """FILE (.map) loaded and played on for SECONDS of game time without an order of the human player; the samples go
    to FILE.<label>.go.json"""
    path = Path(path)
    note = path
    if not Path(str(path) + '.json').exists():      # a file put there by hand: the note of a resave (check, load)
        note = next(path.parent.glob(path.stem + '-*.map.json'), None)
        if not note:
            raise RuntimeError('no note of %s: run check or load first' % path.name)
        note = note.with_suffix('')
    c = SaveCopy(0, exe)
    c.hold = False
    c.begin()
    try:
        dst = c.profile() / 'saves' / 'loaded.map'
        shutil.copy2(path, dst)
        clear_samples(c)
        c.command("UserProfileRefreshSavesList;\nUserProfileLoadMap('loaded');")
        last, got = sampled(c, num(noted(note)[0]['gt']) + seconds)
        out = Path('%s.%s.go.json' % (path, label))
        out.write_text(json.dumps({'last': last, 'samples': got}))
        say('played on to', last and last['gt'], len(got), 'samples:', out.name)
        nan_report(got, label)
        return got
    finally:
        c.end()


def stage(f):
    """a file for the matrix: written by a game or put there by hand (a mission map), not a resave"""
    return f.suffix in ('.map', '.rep') and '-' not in f.stem


def check(dirs, zipped):
    """the matrix: every save and replay of the games DIRS loaded by the original and by the port, saved again by both
    at the same moment; passes if no object is without a position and every differing byte has a known cause or lies
    in a value that also differs between two runs of the original (up to three more, only for this). With --zip the
    resaves are zip archives, and the ones the original wrote are packed again with the zlib of the port (OC3Tests):
    the same bytes"""
    bad = 0
    zips = STORE / 'zips'
    shutil.rmtree(zips, ignore_errors=True)
    zips.mkdir(parents=True)
    n = 0
    for d in dirs:
        for f in sorted(x for x in (STORE / d).iterdir() if stage(x)):
            got, lost = {}, 0
            for who in ('original', 'port'):
                label = 'c' + who[0] + ('z' if zipped else '')
                out = f.with_name('%s-%s%s' % (f.stem, label, f.suffix))
                out.unlink(missing_ok=True)
                try:
                    load(EXES[who], f, label, zipped)
                except (RuntimeError, TimeoutError) as e:
                    say('FAIL %s/%s: %s: %s' % (d, f.name, who, e))
                    continue
                if out.exists():
                    got[who] = unpack(out)
                    lost += nan_report({0: noted(out)}, out.name)
                    if got[who][0]['container'] == 'zip' and who == 'original':
                        shutil.copy2(out, zips / ('%s-%s.map' % (d, out.stem)))
            n += 1
            if len(got) < 2:
                bad += 1
                continue
            (io, po), (ip, pp) = got['original'], got['port']
            known, rest = explain(po, pp, f.suffix == '.rep')
            count = len(rest)
            for _ in range(3 if len(po) == len(pp) else 0):     # more runs of the original as the control: a counter
                if rest:                                        # of the menu can be the same in two of them by chance
                    load(EXES['original'], f, 'control', zipped)
                    rest = unsteady(rest, po, pp, unpack(f.with_name('%s-control%s' % (f.stem, f.suffix)))[1])
            if count > len(rest):
                known['also differs between two runs of the original'] = count - len(rest)
            facts = [k for k in ('container', 'version', 'flags', 'method', 'name', 'extra', 'usize')
                     if io.get(k) != ip.get(k)]
            broken = [w for w, (i, _) in got.items() if not i.get('crc_ok', True) or not i.get('usize_ok', True)]
            ok = not rest and not facts and not broken and not lost
            bad += not ok
            say('%s %s/%s: %d | %d bytes, unpacked %d | %d, known differences %s, others %d %s%s%s%s' % (
                'pass' if ok else 'FAIL', d, f.name, io['size'], ip['size'], len(po), len(pp), known, len(rest),
                rest[:5], ', container differs in %s' % facts if facts else '',
                ', broken archive of %s' % broken if broken else '', ', %d without a position' % lost if lost else ''))
    if any(zips.iterdir()):
        r = subprocess.run([str(BUILT.with_name('OC3Tests.exe')), '--suite=TTestSaves', '--format=plain'],
                           capture_output=True, text=True, env=dict(os.environ, OC3_ZIP_DIR=str(zips)))
        for line in r.stdout.splitlines():
            if ' -> ' in line or 'entries' in line or 'Failed' in line:
                say(line.strip())
        ok = all(re.search(x, r.stdout) for x in (r'Number of failures:\s+0', r'Number of errors:\s+0', 'entries'))
        bad += not ok
        say('%s the archives of the original packed again by the port' % ('pass' if ok else 'FAIL'))
    say('%s: %d files, %d failed' % ('PASS' if n and not bad else 'FAIL', n, bad))
    return 0 if n and not bad else 1


def options(a):
    pos, opt, i = [], {}, 0
    while i < len(a):
        if a[i].startswith('--'):
            if i + 1 < len(a) and not a[i + 1].startswith('--') and a[i] not in ('--full', '--replay', '--zip'):
                opt[a[i]] = a[i + 1]
                i += 1
            else:
                opt[a[i]] = '1'
        else:
            pos.append(a[i])
        i += 1
    return pos, opt


def main():
    pos, opt = options(sys.argv[1:])
    if not pos:
        print(__doc__)
        return
    cmd, rest = pos[0], pos[1:]
    if cmd == 'play':
        at = opt.get('--at', '' if '--seconds' in opt else '30,120')
        play(EXES.get(rest[0], rest[0]), rest[1], [int(x) for x in at.split(',') if x], '--replay' in opt,
             int(opt.get('--seconds', 0)), '--zip' in opt, opt.get('--key', '12345,678'), int(opt.get('--players', 3)))
    elif cmd == 'load':
        load(EXES.get(rest[0], rest[0]), rest[1], opt.get('--label', rest[0]), '--zip' in opt)
    elif cmd == 'replay':
        replay(EXES.get(rest[0], rest[0]), rest[1], opt.get('--label', rest[0]), int(opt.get('--seconds', 0)))
    elif cmd == 'go':
        go(EXES.get(rest[0], rest[0]), rest[1], opt.get('--label', rest[0]), int(opt.get('--seconds', 180)))
    elif cmd == 'compare':
        a, b = (json.loads(Path(x).read_text())['samples'] for x in rest[:2])
        same, wrong, far = compare_samples(a, b, 'first', 'second')
        say('%d common samples, other objects in %s, largest distance %.3f' % (len(same), wrong or 'none', far))
    elif cmd == 'check':
        sys.exit(check(rest, '--zip' in opt))
    elif cmd == 'diff':
        diff(rest[0], rest[1], '--full' in opt)
    elif cmd == 'info':
        i, p = unpack(rest[0])
        print(json.dumps(i, indent=1))
        for n, s, e in sections(p):
            print('%9d %9d  %s' % (s, e - s, n))
    elif cmd == 'stop':
        stop()
    else:
        print(__doc__)


if __name__ == '__main__':
    main()
