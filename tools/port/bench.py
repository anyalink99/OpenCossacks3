"""Performance harness: the same scenario on the original game and on the port, measured the same way.

The game is driven through its own script engine: the game data runs <save folder>/bot.script on the main thread
every 20 GUI ticks (gui/menu.inc/doprogress.inc). The harness puts each command into a file of its own and has
bot.script run it; the command runs once (it checks for its answer file first) and writes an answer with the
game's wall clock, its mode and state. Nothing of ours is inside the exe, so the original is measured as it is.

Frames per second: a script thread of the game reads the engine's frame counter and its frames per second (the
counter starts again every second) and adds up whole seconds: frames over their time, the slowest and the fastest
second. Times of the screens (editor, main menu, start of a game): a script thread watches for the new mode or
state and for two more frames drawn, from the moment the command was run. Memory comes from Windows (working
set, private bytes, address space of the 32-bit process, GDI objects).

The scenario: start until the main menu; the editor; 1000 and then 5000 Polish winged hussars (HUSSAR_STEP);
the main menu; the editor again with 1000 Polish houses; the main menu; a single player game (3 computer
players, all Polish, no teams, the smallest map, Thousands, 15 minutes of peace, a fixed map key) from the start
button until it runs. Fixed camera views (CAMERAS), a picture of each view. Nothing is destroyed: destroying
thousands of objects in the editor makes the original show "Context deactivation failed" (the port does not).

The game runs as CossacksBench.exe (a copy of the exe under test) with CossacksBench.ini and the profile folder
Documents/oc3bench (made once from the user's profile; SETTINGS are put in at every start: the highest graphics,
no sound, the drawing area 1280x768), on the hidden desktop of the quiet runs.

  bench.py run [--exe original|port|<file>] [--label NAME] [--visible]
  bench.py show <result.json> [<result.json> ...]     the results side by side
  bench.py mean <result.json> ... [--out mean.json]  every run's numbers and their mean
  bench.py mean --md <result.json> ...               the same as a markdown table (tools/port/BENCH.md)
  bench.py compare <mean.json> <mean.json> ... [--names a,b,..]   a markdown table, the first file the base
  bench.py start | do <code or file.script|fps|mem> ... | stop     a game for trying commands
  bench.py probe [--exe ...]                           start, main menu, frames per second, memory, quit

Results: .local/port/bench/<label>-<date>.json and the pictures in .local/port/bench/<label>-<date>/.
The base to compare the port with: tools/port/bench-baseline/original-run1..4.json (the original exe, four runs
in a visible window) and their mean, original-mean.json / original-mean.txt. The series of the port:
tools/port/bench-results/<date>-<label>/. What it is for, when to run it, the current numbers and their history:
tools/port/BENCH.md."""
import argparse
import ctypes
import ctypes.wintypes as wt
import datetime
import json
import os
import re
import shutil
import struct
import sys
import time
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
import run  # noqa: E402

ROOT = Path(__file__).resolve().parents[2]
GAME = ROOT / '.local' / 'port' / 'game'
OUT = ROOT / '.local' / 'port' / 'bench'
NAME = 'CossacksBench'
PROFILE = 'oc3bench'
DOCS = Path(os.environ.get('USERPROFILE', '')) / 'Documents'
SAVE = DOCS / PROFILE
EXES = {'original': GAME / 'cossacks_gog.exe', 'port': GAME / 'Cossacks.exe'}
VIEW_W, VIEW_H = 1280, 768
# the profile settings of every run: the highest the game's own settings menu offers (data/resources/config.res:
# the High preset with the larger shadow map, DOF and particles; the menu offers no other HDR type and no
# antialiasing), no vertical sync (frames are not held to the monitor), no sound, a window of VIEW_W x VIEW_H
SETTINGS = {'Width': str(VIEW_W), 'Height': str(VIEW_H), 'HDRType': 'htPseudoHDR', 'ShaderType': 'stSM30',
            'AntiAliasing': 'aaNone', 'TextureFilteringQuality': 'tfAnisotropic16x', 'DDSDetailLevel': '0',
            'WaterReflection': 'wrmHigh', 'ShadowMap': '4096', 'ShadowMapEnabled': 'True', 'SSAOEnable': 'True',
            'FXAAEnable': 'True', 'DOFEnable': 'True', 'PFX': 'True', 'VSyncMode': 'vsmNoSync',
            'svgMusic': '0', 'svgAmbient': '0', 'svgSFX': '0', 'svgVoice': '0', 'svgInterface': '0', 'Master': '0'}
u32 = ctypes.windll.user32
T0 = time.time()


def say(*a):
    print('%6.1fs' % (time.time() - T0), *a, flush=True)


# ------------------------------------------------------------------------------------------ the bench copy

def prepare():
    """CossacksBench.ini (the user's ini with its own save folder, no development switches, the port's overlay
    off) and the profile with SETTINGS (made once from the user's profile, the settings put in at every start)"""
    ini = (GAME / 'cossacks.ini').read_text(encoding='latin-1')
    ini = re.sub(r'(?m)^(\s*GameSaveDirectoryPath\s*=).*$', r'\1' + PROFILE, ini, count=1)
    ini = re.sub(r'(?m)^\s*Diagnostics\.[A-Za-z]+\s*=.*\n?', '', ini)
    ini = re.sub(r'(?m)^(\s*)(GameSaveDirectoryPath\s*=.*)$', r'\1\2\n\1Diagnostics.ShowFPS = true', ini, count=1)
    (GAME / (NAME + '.ini')).write_text(ini, encoding='latin-1')
    if not SAVE.exists():
        src = DOCS / re.search(r'(?m)^\s*GameSaveDirectoryPath\s*=\s*(\S+)', (GAME / 'cossacks.ini').read_text(
            encoding='latin-1')).group(1)
        shutil.copytree(src, SAVE)
    for cfg in SAVE.glob('profiles/*/profile.cfg'):
        t = cfg.read_text(encoding='latin-1')
        for k, v in SETTINGS.items():
            t = run.set_key(t, k, v)
        cfg.write_text(t, encoding='latin-1')
    for dat in SAVE.glob('profiles/*/profile.dat'):
        d = dat.read_text(encoding='latin-1')
        d = run.set_key(d, 'mousescrollspeed', '0')     # no camera scrolling by the mouse at the window edge
        d = run.set_key(d, 'bfreezoom', '-1')            # the free camera of the game's settings (higher views)
        d = run.set_key(d, 'sndmute', '1')
        dat.write_text(d, encoding='latin-1')
    res = SAVE / 'resource.lib'
    if res.exists():
        res.write_text(run.set_key(res.read_text(encoding='latin-1'), 'DisplayMode', 'dmWindow'), encoding='latin-1')
    (SAVE / 'bench').mkdir(exist_ok=True)
    for f in list((SAVE / 'bench').glob('*')) + [SAVE / 'bot.script']:
        f.unlink(missing_ok=True)


_last_mtime = [0.0]


def put_bot(code):
    """bot.script with new contents. The game keeps the files it read and takes a file again only when its time
    of change differs (seen in whole seconds or coarser): two commands written within the same second ran the
    older one again, without a word in the log. Every new contents get a time of change 4 s after the last one"""
    tmp = SAVE / 'bot.tmp'
    tmp.write_text(code, encoding='latin-1')
    t = max(_last_mtime[0] + 4, float(int(time.time()) + 4))
    _last_mtime[0] = t
    os.utime(tmp, (t, t))
    os.replace(tmp, SAVE / 'bot.script')


def read_answer(path):
    """an answer file: the game's WriteString (a 4-byte length, then the text); None while it is incomplete"""
    try:
        d = path.read_bytes()
    except OSError:
        return None
    if len(d) < 4:
        return None
    n = struct.unpack('<i', d[:4])[0]
    if len(d) < 4 + n:
        return None
    return dict(kv.split('=', 1) for kv in d[4:4 + n].decode('latin-1').split('|') if '=' in kv)


def game_time(s):
    return datetime.datetime.strptime(s, '%Y-%m-%d %H:%M:%S.%f').timestamp()


class Game:
    def __init__(self, exe, visible=False):
        self.exe, self.visible, self.seq, self.p = Path(exe), visible, 0, None

    # ---- the process

    def start(self):
        prepare()
        target = GAME / (NAME + '.exe')
        for _ in range(50):
            try:
                target.unlink(missing_ok=True)
                break
            except PermissionError:
                time.sleep(0.1)
        shutil.copy2(self.exe, target)
        if self.visible:
            import subprocess
            self.p = subprocess.Popen([str(target)], cwd=str(GAME))
        else:
            run.DESKTOP = run.open_hidden_desktop()
            self.p = run.DesktopProcess([target], GAME, run.HIDDEN_DESKTOP)
        self.started = time.time()
        say('started', self.exe.name, 'pid', self.p.pid, 'visible' if self.visible else 'hidden desktop')

    def alive(self):
        return self.p is not None and self.p.poll() is None

    def kill(self):
        if self.alive():
            self.p.kill()
            say('stopped pid', self.p.pid)

    def windows(self):
        """(top window, drawing window)"""
        tops = [h for h in run.windows_of({self.p.pid}) if run.cls(h) not in ('TApplication',)]
        best = (0, 0)
        for t in tops:
            for c in run.children(t) + [t]:
                l, tp, r, b = run.rect(c)
                if (r - l) * (b - tp) > best[0]:
                    best = ((r - l) * (b - tp), c, t)
        return (best[2], best[1]) if best[0] else (0, 0)

    def view_size(self):
        _, v = self.windows()
        r = wt.RECT()
        if v and u32.GetClientRect(v, ctypes.byref(r)):
            return r.right, r.bottom
        return 0, 0

    def fix_size(self):
        """the drawing area to VIEW_W x VIEW_H (the game maximizes its window; it makes a new drawing window when
        the size changes)"""
        for _ in range(10):
            top, view = self.windows()
            if (self.view_size()) == (VIEW_W, VIEW_H):
                return True
            if not top:
                time.sleep(0.3)
                continue
            if u32.IsZoomed(top) or u32.IsIconic(top):
                u32.ShowWindow(top, 4)                      # SW_SHOWNOACTIVATE: not maximized
                time.sleep(0.5)                             # the restored size, before anything is measured
                continue
            # the window and its drawing area measured together, after the restore: with the drawing area of
            # the maximized window and the frame of the restored one the window became 136 x 39 and drew nothing
            l, t, r, b = run.rect(top)
            w, h = self.view_size()
            if w > 0 and h > 0:
                u32.SetWindowPos(top, 0, 0, 0, r - l + VIEW_W - w, b - t + VIEW_H - h, 0x0014)
            time.sleep(0.5)
        return self.view_size() == (VIEW_W, VIEW_H)

    def sized(self):
        """fix_size, and an error when the drawing area is not VIEW_W x VIEW_H"""
        if not self.fix_size():
            raise RuntimeError('the drawing area is %d x %d, not %d x %d' % (self.view_size() + (VIEW_W, VIEW_H)))

    def message_boxes(self):
        """the texts of the game's message boxes (dialog class #32770) that are open"""
        out = []
        for h in run.windows_of({self.p.pid}):
            if run.cls(h) != '#32770':
                continue
            texts = []
            for c in run.children(h) + [h]:
                n = u32.GetWindowTextLengthW(c)
                b = ctypes.create_unicode_buffer(n + 1)
                u32.GetWindowTextW(c, b, n + 1)
                if b.value:
                    texts.append(b.value)
            out.append(' | '.join(texts))
        return out

    # ---- commands

    def command(self, body, timeout=120, what=''):
        """run script code on the game's main thread; the answer: the values the code put into res (a string of
        key=value|...), plus the game's clock, frame counter, mode and state"""
        self.seq += 1
        while (SAVE / 'bench' / ('ack%d.txt' % self.seq)).exists():   # numbers of an earlier harness run
            self.seq += 1
        ack = 'bench\\ack%d.txt' % self.seq
        code = ("var benchAck : String = GetAppSaveDirectoryPath+'%s';\n"
                "if not IsFileExists(benchAck) then\n"
                "begin\n"
                "var res : String = '';\n"
                "%s\n"
                "var fs : Integer = OpenFileWrite(benchAck);\n"
                "WriteString(fs, res+'|t='+DateTimeNow('yyyy-mm-dd hh:nn:ss.zzz')+'|frames='+IntToStr(FrameCount)+"
                "'|mode='+IntToStr(gInterface.gamemode)+'|stage='+IntToStr(gMap.gamestage)+"
                "'|gametime='+FloatToStr(GetGameTime)+'|fps='+FloatToStr(FramesPerSecond)+'|ticks='+IntToStr(gint_gui_progresstick));\n"
                "CloseFile(fs);\n"
                "end;\n") % (ack, body)
        (SAVE / 'bench' / ('cmd%d.script' % self.seq)).write_text(code, encoding='latin-1')
        put_bot("EvaluateFile(GetAppSaveDirectoryPath+'bench\\cmd%d.script');\n" % self.seq)
        path = SAVE / 'bench' / ('ack%d.txt' % self.seq)
        t = time.time()
        while time.time() - t < timeout:
            a = read_answer(path)
            if a is not None:
                self.idle()
                a['host'] = time.time()
                a['gt'] = game_time(a['t'])
                # the game's clock is local time; this Python may run with another TZ: the offset in whole
                # quarters of an hour, from the moment the answer was read
                a['gt'] += round((a['host'] - a['gt']) / 900) * 900
                return a
            if not self.alive():
                raise RuntimeError('the game ended (code %s) during %s' % (self.p.poll(), what or body[:60]))
            time.sleep(0.02)
        self.idle()
        raise TimeoutError('no answer in %d s to %s' % (timeout, what or body[:60]))

    @staticmethod
    def idle():
        """bot.script without a command. It is not deleted while the game runs: the game keeps believing it
        exists (its IsFileExists answers yes), fails to open it, and its GUI progress then stops with an exception
        at every tick before it counts the tick"""
        put_bot('// no command\n')

    def wait_for(self, cond, timeout=120, what='', poll=0.25):
        """repeat an empty command until its answer satisfies cond"""
        t = time.time()
        while time.time() - t < timeout:
            a = self.command('', what=what)
            if cond(a):
                return a
            time.sleep(poll)
        raise TimeoutError('%s: not reached in %d s' % (what, timeout))

    # ---- measurements

    def memory(self):
        import psutil
        p = psutil.Process(self.p.pid)
        m = p.memory_info()
        out = {'working_set_mb': round(m.rss / 2**20, 1), 'private_mb': round(m.private / 2**20, 1),
               'peak_working_set_mb': round(m.peak_wset / 2**20, 1)}
        a = run.address_space(self.p.pid)
        g = re.search(r'address space used (\d+) MB, largest free block (\d+) MB', a)
        if g:
            out['address_space_mb'], out['largest_free_mb'] = int(g.group(1)), int(g.group(2))
        g = re.search(r'gdi (\d+), user (\d+)', run.gui_objects(self.p.pid))
        if g:
            out['gdi'], out['user'] = int(g.group(1)), int(g.group(2))
        return out

    def fps(self, seconds=10, settle=2.0, action='', cond=''):
        """frames per second over `seconds` whole seconds of the engine's own counter.

        The engine counts the frames since its paint timer last reset the counter (once a second) and works out
        frames per second over that time. A script thread of the game reads both every millisecond (it only
        reads) and, when the counter falls back to zero, adds the last count of the ended second and the time it
        covered (count / rate): frames over time of whole seconds, and the slowest and the fastest second."""
        import psutil
        proc = psutil.Process(self.p.pid)
        if not cond:
            time.sleep(settle)
        self.seq += 1
        n = self.seq
        out = 'bench\\fps%d.txt' % n
        code = ("var fs, c, pc, periods, n : Integer;\n"
                "var f, pf, frames, secs, minfps, maxfps : Float;\n"
                "var list : String = '';\n"
                "minfps := 1000000000.0;\n"
                + ("Sleep(%d);\n" % int(settle * 1000) if cond else '') +
                "pc := FrameCount; pf := FramesPerSecond;\n"
                "while (periods<%d) and (n<%d) do\n"
                "begin\n"
                "   Sleep(1);\n"
                "   n := n+1;\n"
                "   c := FrameCount; f := FramesPerSecond;\n"
                "   if (c<pc) then\n"
                "   begin\n"
                "      if (pf>0) and (periods>0) then\n"
                "      begin\n"
                "         frames := frames+pc; secs := secs+pc/pf;\n"
                "         if (pf<minfps) then minfps := pf;\n"
                "         if (pf>maxfps) then maxfps := pf;\n"
                "         list := list+FloatToStr(pf)+' ';\n"
                "      end;\n"
                "      periods := periods+1;\n"
                "   end;\n"
                "   pc := c; pf := f;\n"
                "end;\n"
                "fs := OpenFileWrite(GetAppSaveDirectoryPath+'%s');\n"
                "WriteString(fs, 'frames='+FloatToStr(frames)+'|secs='+FloatToStr(secs)+'|min='+FloatToStr(minfps)+"
                "'|max='+FloatToStr(maxfps)+'|periods='+IntToStr(periods-1)+'|loops='+IntToStr(n)+'|list='+list);\n"
                "CloseFile(fs);\n") % (seconds + 1, (seconds + 5) * 2000, out)
        src = SAVE / 'bench' / ('fps%d.script' % n)
        src.write_text(code, encoding='latin-1')
        c0, h0 = sum(proc.cpu_times()[:2]), time.time()
        self.command("EvaluateFileThread(GetAppSaveDirectoryPath+'bench\\fps%d.script');\n" % n, what='fps thread')
        if action:                                      # its own command: in one with the thread start the
            self.command(action, what='action', timeout=300)   # thread never finished
        path = SAVE / 'bench' / ('fps%d.txt' % n)
        t = time.time()
        while time.time() - t < seconds + settle + 60:
            r = read_answer(path)
            if r is not None:
                break
            if not self.alive():
                raise RuntimeError('the game ended during the fps measurement')
            time.sleep(0.1)
        else:
            raise TimeoutError('no fps result')
        c1, h1 = sum(proc.cpu_times()[:2]), time.time()
        frames, secs = float(r['frames']), float(r['secs'])
        fps = frames / secs if secs else 0
        return {'fps': round(fps, 2), 'frame_ms': round(1000 / fps, 3) if fps else None,
                'fps_slowest_second': round(float(r['min']), 2), 'fps_fastest_second': round(float(r['max']), 2),
                'per_second': [round(float(x), 1) for x in r.get('list', '').split()],
                'seconds': round(secs, 3), 'frames': int(frames), 'periods': int(r['periods']),
                'cpu_percent': round((c1 - c0) / (h1 - h0) * 100, 1)}


    def thread_result(self, name, code, timeout):
        """run code in a script thread of the game (it only reads the game's state); its answer file"""
        src = SAVE / 'bench' / (name + '.script')
        src.write_text(code, encoding='latin-1')
        return "EvaluateFileThread(GetAppSaveDirectoryPath+'bench\\%s.script');" % name

    def wait_file(self, name, timeout, what):
        path = SAVE / 'bench' / (name + '.txt')
        t = time.time()
        while time.time() - t < timeout:
            r = read_answer(path)
            if r is not None:
                return r
            if not self.alive():
                raise RuntimeError('the game ended during ' + what)
            time.sleep(0.05)
        raise TimeoutError('%s: no result in %d s' % (what, timeout))

    def transition(self, action, cond, what, timeout=300):
        """seconds from the action (script code run on the main thread) until cond (a script expression) holds
        and the engine has drawn two more frames; a script thread of the game watches every ~15 ms"""
        self.seq += 1
        name = 'watch%d' % self.seq
        code = ("var fs, c, pc, changes, n : Integer;\n"
                "while (not (%s)) and (n<%d) do\n"
                "begin\n   Sleep(1);\n   n := n+1;\nend;\n"
                "var tcond : String = DateTimeNow('yyyy-mm-dd hh:nn:ss.zzz');\n"
                "pc := FrameCount;\n"
                "while (changes<2) and (n<%d) do\n"
                "begin\n   Sleep(1);\n   n := n+1;\n   c := FrameCount;\n"
                "   if (c<>pc) then\n   begin\n      changes := changes+1;\n      pc := c;\n   end;\nend;\n"
                "fs := OpenFileWrite(GetAppSaveDirectoryPath+'bench\\%s.txt');\n"
                "WriteString(fs, 'cond='+tcond+'|ready='+DateTimeNow('yyyy-mm-dd hh:nn:ss.zzz')+'|n='+IntToStr(n));\n"
                "CloseFile(fs);\n") % (cond, timeout * 100, timeout * 100, name)
        start = self.thread_result(name, code, timeout)
        a = self.command("res := 'from='+DateTimeNow('yyyy-mm-dd hh:nn:ss.zzz');\n" + start + "\n" + action,
                         what=what)
        r = self.wait_file(name, timeout + 30, what)
        t0 = game_time(a['from'])
        return {'seconds': round(game_time(r['ready']) - t0, 3), 'condition_seconds': round(game_time(r['cond']) - t0, 3)}

    def shot(self, path):
        """the game's own picture of the view without the interface, as PNG"""
        import stand
        self.seq += 1
        bmp = SAVE / 'bench' / ('shot%d.bmp' % self.seq)
        self.command("CreateSnapShotExt(False, GetAppSaveDirectoryPath+'bench\\shot%d.bmp', 0, 0);" % self.seq,
                     what='screenshot')
        for _ in range(100):
            try:
                img = stand.read_bmp(bmp)
                break
            except Exception:
                time.sleep(0.1)
        else:
            return None
        path.parent.mkdir(parents=True, exist_ok=True)
        run.png(path, img.w, img.h, img.d)
        bmp.unlink(missing_ok=True)
        return path.name


# ------------------------------------------------------------------------------------------ the scenario

# camera views: the eye above the ground, the direction of the game's default editor view (height 58 over 89.29
# back), the focal length, the eye moved back by `back`; the camera does not move by itself (no smoothing)
CAMERAS = {'units': (140, 14, 400), 'buildings': (140, 30, 190)}


def camera(name):
    h, back, focal = CAMERAS[name]
    k = 89.2942810058594 / 58.0000038146973
    return ("SetCameraFocalLengthInfo({f}, {f}, 0.5);\n"
            "if (not GetCameraExist('@bench{n}')) then AddCameraInfo('@bench{n}');\n"
            "SetCameraInfoSmoothingTime(0);\nSetCameraInfoSmoothingChange(False);\n"
            "CameraInfoSaveWithProperties('@bench{n}', 0, {y}, {z}, 0, {y2}, {z2});\n"
            "CameraInfoLoadToCurrentView('@bench{n}');\nSetCameraElasticMoveTurnOff();\n").format(
        n=name, f=focal, y=h, z=h * k + back, y2=h + 0.0529899597168, z2=h * k + back + 0.0848083496093)


# the grid step of the hussars: closer than two collision radii (0.32), so they push each other
HUSSAR_STEP = 0.5


def hussars(step, part):
    """Polish winged hussars of the interface player on a 100 x 50 grid of `step` around the centre:
    part 1 the 40 x 25 block in the middle (1000), part 2 the rest (4000)"""
    inner = '(i>=30) and (i<70) and (j>=12) and (j<37)'
    return ("var plHnd : Integer = GetPlayerHandleInterfaceIO;\nvar i, j : Integer;\n"
            "for i := 0 to 99 do\nfor j := 0 to 49 do\n"
            "if ({c}) then\n"
            "CreatePlayerGameObjectHandleByHandle(plHnd, 'units', 'wingedhussar', (i-49.5)*{s}, 0, (j-24.5)*{s});\n"
            "res := 'objects='+IntToStr(GetPlayerGameObjectsCountByHandle(plHnd));\n").format(
        c=inner if part == 1 else 'not (%s)' % inner, s=step)


HOUSES = ("var plHnd : Integer = GetPlayerHandleInterfaceIO;\nvar i, j, n : Integer;\n"
          "for j := 0 to 31 do\nfor i := 0 to 31 do\nif (n<1000) then\nbegin\n"
          "   CreatePlayerGameObjectHandleByHandle(plHnd, 'buildings', 'polhou', (i-15.5)*3.9, 0, (j-15.5)*3.9);\n"
          "   n := n+1;\nend;\n"
          "res := 'objects='+IntToStr(GetPlayerGameObjectsCountByHandle(plHnd));\n")

# how far the objects of the interface player spread: the width and depth of the area they cover
SPREAD = ("var plHnd : Integer = GetPlayerHandleInterfaceIO;\nvar i, h : Integer;\n"
          "var x, z, minx, maxx, minz, maxz : Float;\n"
          "minx := 1000000; minz := 1000000; maxx := -1000000; maxz := -1000000;\n"
          "for i := 0 to GetPlayerGameObjectsCountByHandle(plHnd)-1 do\nbegin\n"
          "   h := GetGameObjectHandleByIndex(i, plHnd);\n"
          "   x := GetGameObjectPositionXByHandle(h); z := GetGameObjectPositionZByHandle(h);\n"
          "   if (x<minx) then minx := x;\n   if (x>maxx) then maxx := x;\n"
          "   if (z<minz) then minz := z;\n   if (z>maxz) then maxz := z;\nend;\n"
          "res := 'objects='+IntToStr(GetPlayerGameObjectsCountByHandle(plHnd))+"
          "'|width='+FloatToStr(maxx-minx)+'|depth='+FloatToStr(maxz-minz);\n")

# a single player game: the player and three computer players of normal difficulty, all Polish, each on his own
# (no teams), the smallest map, start resources Thousands, 15 minutes of peace, the same map every time
SKIRMISH = ("_map_ResetMapSettings(gMap, True, False, True, False, False, False);\n"
            "var i : Integer;\n"
            "for i := 0 to 3 do\nbegin\n"
            "   gMap.players[i].bexists := True;\n   gMap.players[i].bclosed := False;\n"
            "   gMap.players[i].bhuman := (i=0);\n   gMap.players[i].bai := (i>0);\n"
            "   gMap.players[i].aidifficulty := gc_player_difficulty_normal;\n"
            "   gMap.players[i].cid := 6;\n   gMap.players[i].team := 0;\n   gMap.players[i].color := i;\n"
            "end;\n"
            "gMap.settings.gen.mapsize := 3;\ngMap.settings.gen.resourcestart := 2;\n"
            "gMap.settings.gen.season := 0;\n"
            "gMap.settings.gen.randkey0 := 12345;\ngMap.settings.gen.randkey1 := 678;\n"
            "gMap.settings.additional.peacetime := gc_mapsettings_peacetime_15;\n")


def scenario(g, out, shots):
    """the steps; each adds its numbers to out (a dict of step -> values)"""
    def step(name, **v):
        out.setdefault(name, {}).update(v)
        say(name, json.dumps(v))

    def measure(name, cam_shot=True, seconds=10, action='', cond='', settle=2.0):
        if g.view_size() != (VIEW_W, VIEW_H):
            g.sized()
        f = g.fps(seconds=seconds, action=action, cond=cond, settle=settle)
        m = g.memory()
        v = {'fps': f, 'memory': m}
        if cam_shot:
            v['shot'] = g.shot(shots / (name + '.png'))
        step(name, **v)

    # the main menu
    m = g.wait_for(lambda r: r['mode'] == '0', what='main menu', timeout=180)
    step('start', seconds_to_main_menu=round(m['gt'] - g.started, 3))
    g.sized()
    time.sleep(3)
    measure('main_menu', cam_shot=False)

    def enter_editor(name):
        tr = g.transition("_gui_SendTagToState('EventMainMenu', 107);", 'gInterface.gamemode=2', name)
        time.sleep(2)
        step(name, enter=tr, memory=g.memory())

    def exit_to_menu(name):
        tr = g.transition("_gui_SendTagToState('EventMenu', 106);", 'gInterface.gamemode=0', name)
        time.sleep(2)
        step(name, exit=tr, memory=g.memory())

    enter_editor('editor')
    g.command(camera('units'), what='camera')
    measure('editor_empty')
    for part, count in ((1, 1000), (2, 5000)):
        t0 = time.time()
        a = g.command(hussars(HUSSAR_STEP, part), what='hussars', timeout=300)
        name = 'hussars_%d' % count
        step(name, objects=int(a['objects']), place_seconds=round(time.time() - t0, 2),
             spread_before=g.command(SPREAD, what='spread'))
        g.command(camera('units'), what='camera')
        measure(name)
        step(name, spread_after=g.command(SPREAD, what='spread'))
    exit_to_menu('menu_after_hussars')

    enter_editor('editor_again')
    g.command(camera('buildings'), what='camera')
    a = g.command(HOUSES, what='houses', timeout=300)
    step('houses_1000', objects=int(a['objects']))
    g.command(camera('buildings'), what='camera')
    measure('houses_1000')
    exit_to_menu('menu_after_houses')

    # the single player game
    g.command("_gui_SendTagToState('EventMainMenu', 102);", what='custom game')
    time.sleep(2)
    g.command(SKIRMISH, what='game settings')
    time.sleep(1)
    tr = g.transition("_gui_SendTagToState('EventCustomGame', 103);", 'gMap.gamestage=2', 'game start', timeout=600)
    time.sleep(3)
    step('skirmish', start=tr)
    measure('skirmish')


def run_bench(exe, label, visible):
    OUT.mkdir(parents=True, exist_ok=True)
    stamp = datetime.datetime.now().strftime('%Y%m%d-%H%M%S')
    name = '%s-%s' % (label, stamp)
    shots = OUT / name
    res = {'label': label, 'exe': exe.name, 'exe_size': exe.stat().st_size, 'when': stamp,
           'view': [VIEW_W, VIEW_H], 'settings': SETTINGS, 'cameras': CAMERAS, 'hussar_step': HUSSAR_STEP, 'steps': {}}
    g = Game(exe, visible)
    g.start()
    try:
        scenario(g, res['steps'], shots)
        res['complete'] = True
    except Exception as e:
        res['complete'] = False
        res['error'] = '%s: %s' % (type(e).__name__, e)
        say('FAILED', res['error'])
    finally:
        g.kill()
        path = OUT / (name + '.json')
        path.write_text(json.dumps(res, indent=1), encoding='utf-8')
        say('results', path.relative_to(ROOT))
    return res


def show(paths):
    """main numbers of several results side by side"""
    rs = [json.loads(Path(p).read_text(encoding='utf-8')) for p in paths]
    rows = []
    names = []
    for r in rs:
        for k in r['steps']:
            if isinstance(r['steps'][k], dict) and k not in names:
                names.append(k)

    def cell(r, k, what):
        s = r['steps'].get(k, {})
        if what == 'fps':
            f = s.get('fps')
            return '%.1f (%.1f ms, min %.1f)' % (f['fps'], f['frame_ms'] or 0, f['fps_slowest_second']) if f else ''
        if what == 'mem':
            m = s.get('memory')
            return '%.0f/%.0f MB' % (m['working_set_mb'], m['private_mb']) if m else ''
        if what == 'time':
            for key in ('seconds_to_main_menu',):
                if key in s:
                    return '%.2f s' % s[key]
            for key in ('enter', 'exit', 'start'):
                if key in s:
                    return '%.2f s' % s[key]['seconds']
        return ''
    head = ['step'] + ['%s %s' % (r['label'], r['when']) for r in rs]
    for k in names:
        for what in ('time', 'fps', 'mem'):
            cells = [cell(r, k, what) for r in rs]
            if any(cells):
                rows.append(['%s %s' % (k, what)] + cells)
    wid = [max(len(str(x[i])) for x in rows + [head]) for i in range(len(head))]
    for row in [head] + rows:
        print('  '.join(str(c).ljust(w) for c, w in zip(row, wid)))


# the numbers of a step that are compared: (label, path in the step's values)
METRICS = [('time s', ('seconds_to_main_menu',)), ('time s', ('enter', 'seconds')), ('time s', ('exit', 'seconds')),
           ('time s', ('start', 'seconds')), ('fps', ('fps', 'fps')), ('frame ms', ('fps', 'frame_ms')),
           ('slowest second fps', ('fps', 'fps_slowest_second')), ('working set MB', ('memory', 'working_set_mb')),
           ('private MB', ('memory', 'private_mb')), ('address space MB', ('memory', 'address_space_mb'))]


def metric_rows(r):
    """(step, label) -> value of one result"""
    out = {}
    for k, s in r['steps'].items():
        if not isinstance(s, dict):
            continue
        for label, path in METRICS:
            v = s
            for key in path:
                v = v.get(key) if isinstance(v, dict) else None
            if isinstance(v, (int, float)):
                out[(k, label)] = v
    return out


def mean(paths, out_path=None):
    """every run's numbers and their arithmetic mean (min and max too); a table, and JSON when out_path is given"""
    rs = [json.loads(Path(p).read_text(encoding='utf-8')) for p in paths]
    rows = [metric_rows(r) for r in rs]
    keys = []
    for m in rows:
        for k in m:
            if k not in keys:
                keys.append(k)
    res = {'runs': [Path(p).name for p in paths], 'exe': sorted({r['exe'] for r in rs}),
           'view': rs[0]['view'], 'settings': rs[0]['settings'], 'cameras': rs[0]['cameras'],
           'hussar_step': rs[0].get('hussar_step'), 'steps': {}}
    table = [['step', 'number'] + ['run %d' % (i + 1) for i in range(len(rs))] + ['mean', 'spread %']]
    for k in keys:
        vals = [m.get(k) for m in rows]
        got = [v for v in vals if v is not None]
        avg = sum(got) / len(got)
        spread = (max(got) - min(got)) / avg * 100 if avg else 0
        res['steps'].setdefault(k[0], {})[k[1]] = {'values': vals, 'mean': round(avg, 3), 'min': min(got),
                                                     'max': max(got)}
        fmt = (lambda v: '' if v is None else ('%.3f' % v if ('time' in k[1] or 'ms' in k[1]) else '%.1f' % v))
        table.append([k[0], k[1]] + [fmt(v) for v in vals] + [fmt(avg), '%.1f' % spread])
    wid = [max(len(row[i]) for row in table) for i in range(len(table[0]))]
    for row in table:
        print('  '.join(c.ljust(w) for c, w in zip(row, wid)))
    if out_path:
        Path(out_path).write_text(json.dumps(res, indent=1), encoding='utf-8')
    return res


# the numbers of the markdown tables (tools/port/BENCH.md): (step, number, row text, True when more is better)
KEY = [('start', 'time s', 'Start to the main menu, s', False),
       ('main_menu', 'fps', 'Main menu, fps', True),
       ('editor', 'time s', 'Main menu to the editor, s', False),
       ('editor_empty', 'fps', 'Empty editor, fps', True),
       ('hussars_1000', 'fps', '1000 hussars, fps', True),
       ('hussars_5000', 'fps', '5000 hussars, fps', True),
       ('menu_after_hussars', 'time s', 'Editor to the main menu (5000 hussars), s', False),
       ('houses_1000', 'fps', '1000 houses, fps', True),
       ('menu_after_houses', 'time s', 'Editor to the main menu (1000 houses), s', False),
       ('skirmish', 'time s', 'Start button to a running game, s', False),
       ('skirmish', 'fps', 'Single player game, fps', True),
       ('main_menu', 'private MB', 'Main menu, private memory, MB', False),
       ('skirmish', 'working set MB', 'Single player game, working set, MB', False),
       ('skirmish', 'private MB', 'Single player game, private memory, MB', False)]


def num(v, label):
    return '%.2f' % v if 'time' in label else '%.1f' % v if v < 100 else '%.0f' % v


def mean_values(path):
    """(step, number) -> value of a mean JSON (bench.py mean --out) or of one result JSON"""
    d = json.loads(Path(path).read_text(encoding='utf-8'))
    if 'runs' in d:
        return {(s, k): v['mean'] for s, ks in d['steps'].items() for k, v in ks.items()}, len(d['runs'])
    return metric_rows(d), 1


def compare(paths, names):
    """a markdown table: the first file is the base, the others with their difference from it"""
    sys.stdout.reconfigure(encoding='utf-8')
    cols = [mean_values(p) for p in paths]
    names = names or [Path(p).stem for p in paths]
    print('| | ' + ' | '.join('%s (%d run%s)' % (n, c[1], 's' if c[1] > 1 else '') for n, c in zip(names, cols)) + ' |')
    print('|---|' + '---:|' * len(cols))
    for step, label, text, more in KEY:
        base = cols[0][0].get((step, label))
        cells = []
        for i, (vals, _) in enumerate(cols):
            v = vals.get((step, label))
            if v is None:
                cells.append('')
            elif i == 0 or not base:
                cells.append(num(v, label))
            else:
                d = (v - base) / base * 100
                worse = (d < 0) if more else (d > 0)
                mark = '' if abs(d) < 5 else (' 🔴' if worse else ' 🟢')
                cells.append('%s (%+.0f%%)%s' % (num(v, label), d, mark))
        print('| %s | %s |' % (text, ' | '.join(cells)))


def runs_md(paths):
    """a markdown table of the runs of one series with their mean and spread"""
    rows = [metric_rows(json.loads(Path(p).read_text(encoding='utf-8'))) for p in paths]
    print('| | ' + ' | '.join('run %d' % (i + 1) for i in range(len(rows))) + ' | mean | spread |')
    print('|---|' + '---:|' * (len(rows) + 2))
    for step, label, text, more in KEY:
        vals = [r.get((step, label)) for r in rows]
        got = [v for v in vals if v is not None]
        if not got:
            continue
        avg = sum(got) / len(got)
        sp = (max(got) - min(got)) / avg * 100 if avg else 0
        print('| %s | %s | **%s** | %.0f%% |' % (text, ' | '.join('' if v is None else num(v, label) for v in vals),
                                                num(avg, label), sp))


# ------------------------------------------------------------------------------------------ main

def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('cmd', choices=['run', 'show', 'mean', 'compare', 'probe', 'start', 'do', 'stop'])
    ap.add_argument('--md', action='store_true')
    ap.add_argument('--names')
    ap.add_argument('--out')
    ap.add_argument('files', nargs='*')
    ap.add_argument('--exe', default='original')
    ap.add_argument('--label')
    ap.add_argument('--visible', action='store_true')
    a = ap.parse_args()
    exe = EXES.get(a.exe, Path(a.exe))
    state = OUT / 'session.json'
    if a.cmd == 'start':                               # a game for trying commands: start, do, stop
        OUT.mkdir(parents=True, exist_ok=True)
        g = Game(exe, a.visible)
        g.start()
        m = g.wait_for(lambda r: r['mode'] == '0', what='main menu', timeout=120)
        g.sized()
        state.write_text(json.dumps({'pid': g.p.pid, 'seq': g.seq}))
        say('main menu', m, g.view_size())
        return
    if a.cmd in ('do', 'stop'):
        s = json.loads(state.read_text())
        g = Game(exe)

        class P:
            pid = s['pid']

            def poll(self):
                import psutil
                return None if psutil.pid_exists(self.pid) else 0

            def kill(self):
                import psutil
                psutil.Process(self.pid).kill()
        g.p, g.seq = P(), s['seq'] + 1000
        if a.cmd == 'stop':
            g.kill()
            return
        for f in a.files:
            code = Path(f).read_text(encoding='latin-1') if f.endswith('.script') else f
            if code == 'fps':
                say(json.dumps(g.fps(seconds=5)))
            elif code == 'mem':
                say(g.memory())
            else:
                say(g.command(code, timeout=300))
        s['seq'] = g.seq - 1000
        state.write_text(json.dumps(s))
        return
    if a.cmd == 'run':
        run_bench(exe, a.label or a.exe, a.visible)
        return
    if a.cmd == 'show':
        show(a.files)
        return
    if a.cmd == 'mean':
        if a.md:
            runs_md(a.files)
        else:
            mean(a.files, a.out)
        return
    if a.cmd == 'compare':
        compare(a.files, a.names.split(',') if a.names else None)
        return
    if a.cmd == 'probe':
        g = Game(exe, a.visible)
        g.start()
        try:
            m = g.wait_for(lambda r: r['mode'] == '0', what='main menu', timeout=120)
            say('main menu: game clock %.2f s after the start' % (m['gt'] - g.started), m)
            say('resized' if g.fix_size() else 'NOT resized', g.view_size())
            say('menu', json.dumps(g.fps(seconds=5)))
            say('memory', g.memory())
        finally:
            g.kill()


if __name__ == '__main__':
    main()
