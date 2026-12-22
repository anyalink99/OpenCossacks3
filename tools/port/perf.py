"""Where the time of the main thread goes: the same measurement on the original game and on the port.

The scenario is bench.py's (the same scripts, cameras and settings), run by a light copy of the game (net.py: its own
exe, ini and save folder, the data are links) on the hidden desktop. During each step a sampler of this program
stops the main thread about 1000 times a second, reads its registers and its stack, and lets it go on. Each sample
is weighted with the processor cycles the thread used since the one before (QueryThreadCycleTime), so the time it
waits does not count as work. Frames come from the engine's own counter, read from the memory of the game.

Routines: the original's from archive/pre-decomp-research/derived/cossacks_idr.map, the port's from its symbols (of
the .dbg of a release build). The names of the port carry the address of the original's routine, so the times of
both stand side by side.

  perf.py run EXE LABEL [--steps menu,editor,...] [--plain] [--ini KEY=VALUE ...]
                                       original | port | a file; the samples go to .local/port/perf/LABEL.pkl
                                       --plain: frames and cycles only, no sampling (for comparisons of builds)
  perf.py numbers LABEL ...            frames per second, cycles and milliseconds of the main thread per frame
  perf.py median PREFIX ...            the medians of the runs PREFIX-1, PREFIX-2, ... with their spread
  perf.py top LABEL STEP [--n 40]      the routines with the most time of their own, by class of cause
  perf.py pair ORIGINAL PORT STEP      time with everything called, per routine of the original, both side by side
  perf.py own ORIGINAL PORT STEP       the time inside each routine, both side by side, the largest differences first
  perf.py callers LABEL STEP NAME      who calls a routine, and what it calls
What came out: tools/port/PERFORMANCE.md."""
import bisect
import collections
import ctypes
import ctypes.wintypes as wt
import functools
import pickle
import random
import re
import shutil
import statistics
import struct
import sys
import threading
import time
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
import run    # noqa: E402
import net    # noqa: E402
import bench  # noqa: E402
import scriptcode as sc  # noqa: E402

ROOT = Path(__file__).resolve().parents[2]
FOLDER = ROOT / '.local' / 'port' / 'run'
OUT = ROOT / '.local' / 'port' / 'perf'
IDR = ROOT / 'archive' / 'pre-decomp-research' / 'derived' / 'cossacks_idr.map'
GAME = net.GAME
BASE = GAME.resolve().parent / 'net' / 'base'
EXES = {'original': GAME / 'cossacks_gog.exe', 'port': ROOT / '.local' / 'port' / 'bin-win32' / 'OpenCossacks3.exe'}
NAME = 'OC3Perf'
SAVE = net.DOCS / 'oc3perf'
STEPS = ('start', 'menu', 'editor', 'h1000', 'h5000', 'exit_hussars', 'houses', 'exit_houses', 'game_start', 'game')
k32 = sc.k32
k32.OpenThread.restype = k32.OpenProcess.restype = wt.HANDLE
k32.QueryThreadCycleTime.argtypes = [wt.HANDLE, ctypes.c_void_p]
k32.SuspendThread.argtypes = k32.ResumeThread.argtypes = [wt.HANDLE]
k32.VirtualQueryEx.argtypes = [wt.HANDLE, ctypes.c_void_p, ctypes.c_void_p, ctypes.c_size_t]
k32.VirtualQueryEx.restype = ctypes.c_size_t
say = bench.say


class THREADENTRY32(ctypes.Structure):
    _fields_ = [('dwSize', wt.DWORD), ('cntUsage', wt.DWORD), ('tid', wt.DWORD), ('pid', wt.DWORD),
                ('a', ctypes.c_long), ('b', ctypes.c_long), ('c', wt.DWORD)]


class MBI(ctypes.Structure):
    _fields_ = [('Base', ctypes.c_uint64), ('AllocBase', ctypes.c_uint64), ('AllocProt', wt.DWORD), ('p', wt.DWORD),
                ('Size', ctypes.c_uint64), ('State', wt.DWORD), ('Protect', wt.DWORD), ('Type', wt.DWORD),
                ('q', wt.DWORD)]


def threads(pid):
    snap = k32.CreateToolhelp32Snapshot(4, 0)
    e = THREADENTRY32()
    e.dwSize = ctypes.sizeof(e)
    out, ok = [], k32.Thread32First(ctypes.c_void_p(snap), ctypes.byref(e))
    while ok:
        if e.pid == pid:
            out.append(e.tid)
        ok = k32.Thread32Next(ctypes.c_void_p(snap), ctypes.byref(e))
    k32.CloseHandle(ctypes.c_void_p(snap))
    return out


# ------------------------------------------------------------------------------------------ the sampler

class Sampler:
    """samples of the main thread of a process: (time, cycles since the last one, frame count, eip, esp, ebp,
    [(distance from esp, value) of every stack word that points into the code of the exe])"""

    def __init__(self, pid, port, symbols, sampling=True):
        self.pid, self.port, self.sym, self.sampling = pid, port, symbols, sampling
        self.h = k32.OpenProcess(0x0410, False, pid)
        self.t = k32.OpenThread(0x004A, False, min(threads(pid), key=self.created))
        self.buf = ctypes.create_string_buffer(1 << 18)
        self.ctx = sc.Context(ContextFlags=0x10003)
        self.on = False
        self.top = 0
        ctypes.windll.winmm.timeBeginPeriod(1)

    @staticmethod
    def created(tid):
        h = k32.OpenThread(0x0040, False, tid)
        c, x = ctypes.c_uint64(1 << 63), (ctypes.c_uint64 * 3)()
        k32.GetThreadTimes(ctypes.c_void_p(h), ctypes.byref(c), x, ctypes.byref(x, 8), ctypes.byref(x, 16))
        k32.CloseHandle(ctypes.c_void_p(h))
        return c.value

    def d(self, a):
        b = ctypes.c_uint32()
        return b.value if a and k32.ReadProcessMemory(self.h, a, ctypes.byref(b), 4, None) else 0

    def cycles(self):
        c = ctypes.c_uint64()
        k32.QueryThreadCycleTime(self.t, ctypes.byref(c))
        return c.value

    def counter(self):
        """the address of the engine's frame counter: TXDMScript.Project.Viewer, its scene viewer, the buffer
        (0x6B46F0, 0x57D080, 0x57A2B4)"""
        s = self.port * 4                                # TPersistent and TComponent are 4 bytes larger in FPC
        p = self.d(self.sym)
        self.chain = [p]
        viewer = self.d(self.d(p + self.off[0]) + self.off[1])
        mode = self.d(viewer + 0x3C + s) & 0xFF
        if mode == 1:
            b = self.d(self.d(viewer + 0x34 + s) + (0x36C if self.port else 0x208))
        elif mode in (2, 3):
            b = self.d(self.d(viewer + (0x30 if mode == 2 else 0x38) + s) + 0x30 + s)
        else:
            return 0
        return b + 0x140 + s if b else 0

    def sample(self):
        if k32.SuspendThread(self.t) == 0xFFFFFFFF:
            return None
        c = self.ctx
        ok = k32.Wow64GetThreadContext(self.t, ctypes.byref(c))
        n = 0
        if ok:
            if not self.low <= c.Esp < self.top:
                m = MBI()
                k32.VirtualQueryEx(self.h, c.Esp, ctypes.byref(m), ctypes.sizeof(m))
                self.low, self.top = m.Base, m.Base + m.Size
            n = min(self.top - c.Esp, len(self.buf)) & ~3
            if not k32.ReadProcessMemory(self.h, c.Esp, self.buf, n, None):
                n = 0
        cy = self.cycles()
        k32.ResumeThread(self.t)
        if not ok:
            return None
        words = []
        raw = ctypes.string_at(self.buf, n)
        hi, mid = raw[3::4], raw[2::4]
        i = hi.find(0)
        lo, up = self.code[0] >> 16, self.code[1] >> 16
        while i >= 0:
            if lo <= mid[i] <= up:
                v = struct.unpack_from('<I', raw, i * 4)[0]
                if v in self.returns:
                    words.append((i * 4, v))
            i = hi.find(0, i + 1)
        return cy, c.Eip, c.Esp, c.Ebp, words

    low = 0

    def begin(self):
        self.data = {'samples': [], 't0': time.time(), 'c0': self.cycles(), 'frames': 0}
        self.on = True
        self.th = threading.Thread(target=self.loop, daemon=True)
        self.th.start()

    def loop(self):
        a, last, base, n = 0, None, 0, 0
        cy0 = self.data['c0']
        out = self.data['samples']
        while self.on:
            time.sleep(random.uniform(0.0004, 0.0012) if self.sampling else 0.001)
            if n % 500 == 0:
                a = self.counter() if self.sym else 0
                last = None if a == 0 else last
            n += 1
            f = self.d(a) if a else 0
            if a and last is not None:
                self.data['frames'] += f - last if f >= last else f
            last = f if a else None
            if self.sampling:
                s = self.sample()
                if s:
                    out.append((time.time(), max(0, s[0] - cy0), self.data['frames']) + s[1:])
                    cy0 = s[0]

    def end(self):
        self.on = False
        self.th.join()
        d, self.data = self.data, None
        d['t1'], d['c1'] = time.time(), self.cycles()
        return d


def modules(pid):
    """(base, size, file) of the 32-bit modules of a process"""
    h = k32.OpenProcess(0x0410, False, pid)
    ps = ctypes.WinDLL('psapi')
    a, need = (ctypes.c_uint64 * 512)(), wt.DWORD()
    ps.EnumProcessModulesEx(ctypes.c_void_p(h), a, ctypes.sizeof(a), ctypes.byref(need), 1)
    out = []
    for i in range(need.value // 8):
        b, info = ctypes.create_unicode_buffer(520), (ctypes.c_uint64 * 3)()
        ps.GetModuleFileNameExW(ctypes.c_void_p(h), ctypes.c_uint64(a[i]), b, 520)
        ps.GetModuleInformation(ctypes.c_void_p(h), ctypes.c_uint64(a[i]), info, 24)
        out.append((a[i], info[1] & 0xFFFFFFFF, b.value))
    k32.CloseHandle(ctypes.c_void_p(h))
    return sorted(out)


# ------------------------------------------------------------------------------------------ the names

def addresses():
    """symbol text (unit, class, method of the port) -> address of the original's routine, from the comments of the
    port's sources, for the routines whose name does not carry it"""
    out = {}
    head = re.compile(r'^(?:class\s+)?(?:procedure|function|constructor|destructor)\s+([\w.]+)', re.I)
    for d in ('game', 'compat'):
        for f in (ROOT / 'port' / d).glob('*.pas'):
            lines = f.read_text(encoding='latin-1').splitlines()
            impl = next((i for i, x in enumerate(lines) if x.strip().lower() == 'implementation'), 0)
            for i in range(impl, len(lines)):
                m = head.match(lines[i])
                if not m or 'sub_00' in m.group(1).lower():
                    continue
                near = lines[i] + ' ' + (lines[i - 1] if lines[i - 1].lstrip().startswith('{') else '')
                v = re.search(r'\{[^}]*?\b(?:0x)?([4-8][0-9A-F]{5})\b', near)
                if v:
                    out.setdefault((f.stem.upper(), m.group(1).upper()), int(v.group(1), 16))
    # the declarations with their address behind them:  procedure Name(...);   { 0x712345 }
    dec = re.compile(r'^\s+(?:class\s+)?(?:procedure|function|constructor|destructor)\s+(\w+).*'
                     r'\{ (?:VMT[^}]*)?0x([0-9A-Fa-f]{6})')
    cls = re.compile(r'^\s*(\w+)\s*=\s*class\b')
    for f in (ROOT / 'port' / 'game').glob('*.pas'):
        c = None
        for x in f.read_text(encoding='latin-1').splitlines():
            m = cls.match(x)
            c = m.group(1) if m else c
            m = dec.match(x)
            if m and c:
                out.setdefault((f.stem.upper(), (c + '.' + m.group(1)).upper()), int(m.group(2), 16))
    return out


def debug_names(dbg, image):
    """{start: name} of the routines without a symbol (they are not in the interface of a unit): their places from
    .debug_frame, their names from the DWARF entries with the same start and end"""
    d = image.d
    pe = struct.unpack_from('<I', d, 0x3c)[0]
    n, _, ptr, nsym, so = struct.unpack_from('<HIIIH', d, pe + 6)
    strings, part = ptr + nsym * 18, {}
    for i in range(n):
        nm, vs, _, rs, ro = struct.unpack_from('<8sIIII', d, pe + 24 + so + i * 40)
        if nm[:1] == b'/':
            o = strings + int(nm[1:].rstrip(b'\0'))
            nm = d[o:d.index(b'\0', o)]
        part[nm.rstrip(b'\0')] = (ro, vs or rs)
    if b'.debug_frame' not in part:
        return {}, {}
    ro, size = part[b'.debug_frame']
    size, p, places = min(size, len(d) - ro), 0, {}
    while p < size - 8:
        n, c = struct.unpack_from('<II', d, ro + p)
        if n and c != 0xFFFFFFFF:
            a, length = struct.unpack_from('<II', d, ro + p + 8)
            places[a] = length
        p += 4 + n
    out = {a: '?' for a in places}
    ro, size = part[b'.debug_info']
    entry = re.compile(rb'([A-Za-z_][\w$]*)\x00[\x00\x01].{0,7}?(..[\x40-\xBF]\x00)(..[\x40-\xBF]\x00)', re.S)
    for m in entry.finditer(d, ro, ro + size):
        a, b = struct.unpack('<II', m.group(2) + m.group(3))
        if a in places and abs(b - a - places[a]) <= 1:
            out[a] = m.group(1).decode('latin-1')
    return out, places


class Names:
    """the routines of an exe: address -> (start, name, address of the original's routine or None)"""

    def __init__(self, exe, port):
        self.port = port
        im = self.image = sc.Image(exe)
        t = next(s for s in im.secs if s[0].startswith((b'.text', b'CODE')))
        self.code = (im.base + t[2], im.base + t[2] + min(t[1] or t[3], t[3] or t[1]))
        items, self.symbols = {}, {}
        if port:
            dbg = Path(exe).with_suffix('.dbg')
            si = sc.Image(dbg) if not im.symbols and dbg.exists() else im
            self.symbols, known = si.symbols, addresses()
            for a, n in si.names.items():
                if self.code[0] <= a < self.code[1]:
                    items[a] = (n, self.original(n, known))
            units = sorted((a, n[11:]) for n, a in si.symbols.items() if n.startswith('DEBUGSTART_$'))
            at = [a for a, _ in units]
            for a in [a for a, x in items.items() if x[0].startswith(('DEBUGSTART_', 'DEBUGEND_'))]:
                del items[a]                             # marks of the linker, not routines
            unit = {}
            names, self.places = debug_names(dbg, si)
            self.place_starts = sorted(self.places)
            for a, n in names.items():
                if a not in items and self.code[0] <= a < self.code[1]:
                    i = bisect.bisect(at, a) - 1
                    n = (units[i][1].lstrip('$') if i >= 0 else 'UNIT') + '_$$_' + n.upper()
                    unit[a] = (n, self.original(n, known))
            items.update(unit)
        else:
            for x in IDR.read_text(encoding='latin-1').splitlines():
                m = re.match(r'\s*0001:[0-9A-F]{8}\s+(.*)_([0-9A-F]{8})$', x)
                if m:
                    a = int(m.group(2), 16)
                    items.setdefault(a, (m.group(1), a))
        self.items = items
        # return addresses: the bytes in front of them are a call; the target of a direct one
        d = im.read(self.code[0], self.code[1] - self.code[0])
        self.returns = {}
        lo, hi = self.code
        for m in re.finditer(rb'\xE8', d):
            i = m.start()
            if i + 5 <= len(d):
                to = (lo + i + 5 + struct.unpack_from('<i', d, i + 1)[0]) & 0xFFFFFFFF
                if lo <= to < hi:
                    self.returns[lo + i + 5] = to
        for i in range(len(d) - 7):
            if d[i] == 0xFF and d[i + 1] & 0x38 == 0x10:
                mod, rm = d[i + 1] >> 6, d[i + 1] & 7
                n = 2 + (rm == 4 and mod != 3) + (1 if mod == 1 else 4 if mod == 2 or mod == 0 and rm == 5 else 0)
                self.returns.setdefault(lo + i + n, 0)
        if port:                                         # routines of the RTL without a symbol: targets of calls
            self.starts = sorted(items)
            for to in set(self.returns.values()) - set(items):
                s = self.find(to) if to else None
                if s and not to & 15 and im.read(to - 1, 1) in (b'\0', b'\x90', b'\xC3', b'\xCC') and \
                        not any(a <= to < a + n for a, n in (self.debug_near(to),)):
                    n = items[s][0].split('$$_')
                    items[to] = ('%s.%s+%X' % (n[0], re.sub(r'\$.*', '', n[-1]), to - s), None)
        self.starts = sorted(items)
        # jump thunks (jmp [import], jmp routine)
        self.thunk = {}
        for a in self.starts:
            b = im.read(a, 6)
            if b[:1] == b'\xE9':
                self.thunk[a] = (a + 5 + struct.unpack('<i', b[1:5])[0]) & 0xFFFFFFFF
            elif b[:2] == b'\xFF\x25':
                self.thunk[a] = 0

    @staticmethod
    def original(n, known):
        m = re.search(r'SUB_(00[0-9A-F]{6})', n)
        if m:
            return int(m.group(1), 16)
        m = re.match(r'(\w+)\$_\$(\w+)_\$__\$\$_([A-Z0-9_]+?)(?:\$|$)', n)
        if m:
            return known.get((m.group(1), m.group(2) + '.' + m.group(3)))
        m = re.match(r'(\w+?)_\$\$_([A-Z0-9_]+?)(?:\$|$)', n)
        return known.get((m.group(1), m.group(2))) if m else None

    def debug_near(self, a):
        """the place (start, length) with debug information in front of a"""
        i = bisect.bisect_right(self.place_starts, a) - 1
        return (self.place_starts[i], self.places[self.place_starts[i]]) if i >= 0 else (0, 0)

    def find(self, a):
        """the start of the routine around a"""
        i = bisect.bisect_right(self.starts, a) - 1
        return self.starts[i] if i >= 0 and self.code[0] <= a < self.code[1] else None

    def text(self, start):
        n, va = self.items[start]
        if self.port:
            n = re.sub(r'\$_\$(\w+?)_\$__(?:\$\$_|\.)', r'.\1.', n).replace('_$$_', '.').replace('WRPR_$', 'WRPR ')
            n = re.sub(r'_?\$_\$?', '.', n)
            n = re.sub(r'\$.*', '', n)
        return n


# ------------------------------------------------------------------------------------------ the game copy

class Game(bench.Game):
    def __init__(self, exe, names, port, ini=(), sampling=True):
        super().__init__(exe, False)
        bench.SAVE = SAVE
        self.names, self.port, self.ini, self.sampling = names, port, ini, sampling

    def prepare(self):
        for sub in ('log', 'mods'):
            (FOLDER / sub).mkdir(parents=True, exist_ok=True)
        for f in list(GAME.glob('*.dll')) + [GAME / 'cossacks.ini']:
            if f.exists() and not f.name.lower().startswith('steam'):
                shutil.copy2(f, FOLDER / f.name)
        for f in (GAME / 'mods').glob('*.ini'):
            shutil.copy2(f, FOLDER / 'mods' / f.name)
        for sub in ('data', 'dlcs'):
            net.link(FOLDER / sub, BASE / sub)
        ini = run.game_ini(GAME)
        ini = re.sub(r'(?m)^(\s*GameSaveDirectoryPath\s*=).*$', r'\1' + SAVE.name, ini, count=1)
        ini = re.sub(r'(?m)^\s*Diagnostics\.\w+\s*=.*\n?', '', ini)
        for kv in self.ini:
            ini = re.sub(r'(?m)^(\s*)(GameSaveDirectoryPath\s*=.*)$', lambda m: '%s%s\n%s%s' % (
                m.group(1), m.group(2), m.group(1), kv.replace('=', ' = ', 1)), ini, count=1)
        (FOLDER / (NAME + '.ini')).write_text(ini, encoding='latin-1')
        if not SAVE.exists():
            src = next(p for p in (net.DOCS / bench.PROFILE, net.DOCS / run.QUIET_PROFILE) if p.exists())
            shutil.copytree(src, SAVE, ignore=shutil.ignore_patterns('bench', 'bot.script', 'logs', '*.dmp', '*.sav'))
        for cfg in SAVE.glob('profiles/*/profile.cfg'):
            t = cfg.read_text(encoding='latin-1')
            for k, v in bench.SETTINGS.items():
                t = run.set_key(t, k, v)
            cfg.write_text(t, encoding='latin-1')
        for dat in SAVE.glob('profiles/*/profile.dat'):
            t = dat.read_text(encoding='latin-1')
            for k, v in (('mousescrollspeed', '0'), ('bfreezoom', '-1'), ('sndmute', '1')):
                t = run.set_key(t, k, v)
            dat.write_text(t, encoding='latin-1')
        res = SAVE / 'resource.lib'
        if res.exists():
            t = run.set_key(res.read_text(encoding='latin-1'), 'DisplayMode', 'dmWindow')
            res.write_text(t, encoding='latin-1')
        (SAVE / 'bench').mkdir(exist_ok=True)
        for f in list((SAVE / 'bench').glob('*')) + [SAVE / 'bot.script'] + list(FOLDER.glob('log/*')):
            f.unlink(missing_ok=True)

    def start(self):
        self.prepare()
        target = FOLDER / (NAME + '.exe')
        data, n = net.share_reading(Path(self.exe).read_bytes())
        if not n:
            raise SystemExit('%s: no table of share modes' % self.exe)
        for _ in range(50):
            try:
                target.write_bytes(data)
                break
            except PermissionError:
                time.sleep(0.1)
        run.DESKTOP = run.open_hidden_desktop()
        self.p = run.DesktopProcess([target, '-restart'], FOLDER, run.HIDDEN_DESKTOP)
        self.started = time.time()
        nm = self.names
        self.s = Sampler(self.p.pid, self.port, nm.symbols[sc.HOST_SYMBOL] if self.port else sc.SCRIPT_HOST,
                         self.sampling)
        self.s.off = (0x4C, 0x58) if self.port else (0x4C, 0x54)
        self.s.code, self.s.returns = nm.code, nm.returns
        say('started', Path(self.exe).name, 'pid', self.p.pid)


def load_of_pc(seconds=2):
    import psutil
    return psutil.cpu_percent(seconds)


def measure(exe, label, steps, ini, sampling, seconds=8):
    OUT.mkdir(parents=True, exist_ok=True)
    port = 'cossacks_gog' not in Path(exe).name
    names = Names(exe, port)
    others = [n for _, _, n in run.processes() if re.match(r'(?i)oc3|cossacks(bench|test)', n) and n != NAME + '.exe']
    res = {'exe': str(Path(exe).resolve()), 'port': port, 'label': label, 'ini': list(ini), 'steps': {},
           'others': others, 'cpu': load_of_pc()}
    say(label, 'other games:', others or 'none', 'cpu %.0f %%' % res['cpu'])
    g = Game(exe, names, port, ini, sampling)

    def take(name, action=None):
        g.s.begin()
        r = action() if action else time.sleep(seconds)
        d = g.s.end()
        if action:
            d['seconds'] = r
            if name != 'start':                          # the answer comes later than the end of the step
                d['samples'] = [x for x in d['samples'] if x[0] <= g.t_ready + 0.05]
        res['steps'][name] = d
        w = d['t1'] - d['t0']
        say('%-12s %s fps %.1f, main thread %.2f Mcycles/frame, %d samples' % (
            name, 'time %.2f s,' % r if action else '', d['frames'] / w,
            (d['c1'] - d['c0']) / 1e6 / max(1, d['frames']), len(d['samples'])))

    def transition(action, cond, what):
        def f():
            t = g.transition(action, cond, what, timeout=600)
            g.t_ready = time.time() if t is None else g.last_ready
            return t['seconds']
        return f

    # the moment a transition was over, in the clock of this program
    wait = g.wait_file

    def wait_file(name, timeout, what):
        r = wait(name, timeout, what)
        if 'ready' in r:
            t = bench.game_time(r['ready'])
            g.last_ready = t + round((time.time() - t) / 900) * 900
        return r
    g.wait_file = wait_file
    g.start()
    try:
        def starting():
            m = g.wait_for(lambda r: r['mode'] == '0', what='main menu', timeout=180)
            return m['gt'] - g.started
        take('start', starting)
        g.sized()
        time.sleep(3)
        if 'menu' in steps:
            take('menu')
        enter, leave = "_gui_SendTagToState('EventMainMenu', 107);", "_gui_SendTagToState('EventMenu', 106);"
        if {'editor', 'h1000', 'h5000', 'exit_hussars'} & set(steps):
            g.transition(enter, 'gInterface.gamemode=2', 'editor')
            time.sleep(2)
            g.command(bench.camera('units'))
            g.sized()
            time.sleep(2)
            if 'editor' in steps:
                take('editor')
            if {'h1000', 'h5000', 'exit_hussars'} & set(steps):
                for part, name in ((1, 'h1000'), (2, 'h5000')):
                    if name == 'h5000' and not {'h5000', 'exit_hussars'} & set(steps):
                        break
                    a = g.command(bench.hussars(bench.HUSSAR_STEP, part), timeout=300)
                    if int(a['objects']) < (1000, 5000)[part - 1]:
                        raise RuntimeError('only %s hussars' % a['objects'])
                    g.command(bench.camera('units'))
                    time.sleep(2)
                    if name in steps:
                        take(name)
            if 'exit_hussars' in steps:
                take('exit_hussars', transition(leave, 'gInterface.gamemode=0', 'menu'))
            else:
                g.transition(leave, 'gInterface.gamemode=0', 'menu')
            time.sleep(2)
        if {'houses', 'exit_houses'} & set(steps):
            g.transition(enter, 'gInterface.gamemode=2', 'editor')
            time.sleep(2)
            g.command(bench.camera('buildings'))
            g.command(bench.HOUSES, timeout=300)
            g.command(bench.camera('buildings'))
            g.sized()
            time.sleep(2)
            if 'houses' in steps:
                take('houses')
            if 'exit_houses' in steps:
                take('exit_houses', transition(leave, 'gInterface.gamemode=0', 'menu'))
            else:
                g.transition(leave, 'gInterface.gamemode=0', 'menu')
            time.sleep(2)
        if {'game_start', 'game'} & set(steps):
            g.command("_gui_SendTagToState('EventMainMenu', 102);")
            time.sleep(2)
            g.command(bench.SKIRMISH)
            time.sleep(1)
            take('game_start', transition("_gui_SendTagToState('EventCustomGame', 103);", 'gMap.gamestage=2', 'game'))
            time.sleep(4)
            if 'game' in steps:
                take('game')
        res['view'] = g.view_size()
        res['modules'] = modules(g.p.pid)
        res['cpu_after'] = load_of_pc(1)
    finally:
        g.kill()
        with open(OUT / (label + '.pkl'), 'wb') as f:
            pickle.dump(res, f)
    return res


# ------------------------------------------------------------------------------------------ the analysis

@functools.lru_cache(None)
def names_of(exe, port):
    return Names(exe, port)


class Profile:
    def __init__(self, label):
        with open(OUT / (label + '.pkl'), 'rb') as f:
            self.r = pickle.load(f)
        self.port = self.r['port']
        self.n = names_of(self.r['exe'], self.port)
        self.mods = self.r.get('modules', [])
        self.exports = {}

    def place(self, a):
        """(module or 'exe' or 'script', the start of the routine)"""
        s = self.n.find(a)
        if s is not None:
            return 'exe', s
        for b, size, f in self.mods:
            if b <= a < b + size:
                return Path(f).name.lower(), a
        return 'script', a

    def stack(self, x):
        """the routines of a sample, innermost first: starts of routines of the exe; the word on the stack that is
        the next return address is the first one whose call goes to the routine reached so far"""
        _, _, _, eip, esp, ebp, words = x
        kind, s = self.place(eip)
        out = [s] if kind == 'exe' else []
        cur, know, th = s if kind == 'exe' else None, self.n.returns, self.n.thunk
        for _, v in words:
            to = know[v]
            if cur is not None and to and to != cur and th.get(to) != cur:
                continue
            if cur is None and to and to not in th:      # from a DLL: the call went through an import
                continue
            f = self.n.find(v - 1)
            if f is None or th.get(f) is not None:
                continue
            out.append(f)
            cur = f
        return kind, out

    def step(self, name):
        d = self.r['steps'][name]
        w, f = d['t1'] - d['t0'], d['frames']
        cy = sum(x[1] for x in d['samples']) or 1
        return d, w, f, cy


_tsc = []


def tsc():
    """cycles per millisecond of the counter behind QueryThreadCycleTime, measured on this thread: the highest of
    20 short loops, as a loop in which Windows ran another thread counts too few cycles"""
    if not _tsc:
        me = k32.GetCurrentThread
        me.restype = wt.HANDLE
        best = 0
        for _ in range(20):
            c0, c1, t = ctypes.c_uint64(), ctypes.c_uint64(), time.perf_counter()
            k32.QueryThreadCycleTime(me(), ctypes.byref(c0))
            while time.perf_counter() - t < 0.02:
                pass
            k32.QueryThreadCycleTime(me(), ctypes.byref(c1))
            best = max(best, (c1.value - c0.value) / 1000 / (time.perf_counter() - t))
        _tsc.append(best)
    return _tsc[0]


def numbers(labels):
    rs = [pickle.load(open(OUT / (x + '.pkl'), 'rb')) for x in labels]
    k = tsc()
    print('%-14s' % '', *('%24s' % x[:24] for x in labels))
    for s in STEPS:
        row = []
        for r in rs:
            d = r['steps'].get(s)
            if not d:
                row.append('%24s' % '')
                continue
            w, c = d['t1'] - d['t0'], (d['c1'] - d['c0']) / k
            if 'seconds' in d:
                row.append('%8.2f s cpu %6.2f s   ' % (d['seconds'], c / 1000))
            else:
                n = max(1, d['frames'])
                row.append('%7.1f/s %6.2f cpu %6.2f' % (d['frames'] / w, w * 1000 / n, c / n))
        print('%-14s' % s, *row)
    print('%-14s' % 'pc cpu %', *('%24s' % ('%.0f, others %d' % (r['cpu'], len(r['others']))) for r in rs))


def medians(prefixes):
    """the medians of the runs PREFIX-1, PREFIX-2, ... and their spread, (max - min) / median: the processor time of the
    main thread in ms a frame, for a change of screen the processor seconds and the seconds on the clock"""
    k = tsc()
    print('| | ' + ' | '.join(prefixes) + ' |\n|---|' + '---:|' * len(prefixes))
    runs = []
    for x in prefixes:
        runs.append([])
        for f in sorted(OUT.glob(x + '-*.pkl')):
            with open(f, 'rb') as h:
                r = pickle.load(h)
            runs[-1].append({s: ((d['c1'] - d['c0']) / k / (1000 if 'seconds' in d else max(1, d['frames'])),
                                 d['seconds'] if 'seconds' in d else d['frames'] / (d['t1'] - d['t0']))
                             for s, d in r['steps'].items()})

    def cell(v):
        m = statistics.median(v)
        return ('%.2f' if m < 100 else '%.0f') % m + ' (%.0f%%)' % (100 * (max(v) - min(v)) / m)
    for s in STEPS:
        if any(s in r for rs in runs for r in rs):
            for i, what in enumerate(('processor', 'clock')):
                print('| %s, %s | ' % (s, what) + ' | '.join(
                    cell([r[s][i] for r in rs if s in r]) if any(s in r for r in rs) else '' for rs in runs) + ' |')
    print('| runs | ' + ' | '.join(str(len(r)) for r in runs) + ' |')


CLASSES = (('heap', r'(?i)system_?\.@?(sys)?(getmem|freemem|reallocmem|allocmem|memsize|tryrealloc|getheapstatus\+|'
                    r'getmem\+|freemem\+|internal)|_Unit6\.|(fpc_)?(getmem|freemem)$'),
           ('threadvars', r'(?i)threadvar|tls'),
           ('strings and arrays', r'(?i)^(fpc_|system_?\.).*(ansistr|unicodestr|widestr|shortstr|lstr|wstr|dynarr|'
                                  r'finalize|initialize|addref|decr_?ref|copyarray|pansichar|val_|str_|uniquestring)'),
           ('objects, exceptions', r'(?i)^(fpc_|system_?\.).*(except|raise|help|do_is|do_as|class|object|instance|'
                                   r'check|inheritsfrom|interface|intf|pushexcept|popaddr)|CLASSES\.TCOMPONENT\._'),
           ('Move, FillChar', r'(?i)system_?\.@?(fillchar|move|comparebyte|index)'),
           ('RTL and LCL', r'(?i)^(fpc_|system_?\.|sysutils|classes|math\.|graphics\.|controls\.|forms\.|win32|'
                           r'lcl|lmess|intfgraphics|graphtype|fpimage|fpread|interfacebase|jpeg|zlib|stdctrls|avl|'
                           r'laz)'))


def cause(p, kind, start):
    if kind == 'script':
        return 'script code'
    if kind != 'exe':
        return 'driver and OpenGL' if re.match(r'nv|ig|ati|amd|opengl|glu', kind) else 'Windows'
    n = p.n.text(start)
    if p.port and re.match(r'(?i)OC3DIAG|DSDEBUGGER|DSPROGRAM\.(DEBUGGER|SUB_0051D[01])|.*FRMDWSDEBUGGER', n):
        return 'diagnostics'
    for c, rx in CLASSES:
        if re.search(rx, n):
            return c
    return 'game code'


def top(label, step, count=40):
    p = Profile(label)
    d, w, f, cy = p.step(step)
    k, own, cls = tsc(), collections.Counter(), collections.Counter()
    for x in d['samples']:
        kind, s = p.place(x[3])
        c = cause(p, kind, s)
        cls[c] += x[1]
        own[(p.n.text(s) if kind == 'exe' else kind, p.n.items[s][1] if kind == 'exe' else None, c)] += x[1]
    unit = max(1, f) if 'seconds' not in d else 1000
    print('%s %s: %d samples, %.3f %s of processor time' % (label, step, len(d['samples']), cy / k / unit,
                                                             'ms a frame' if unit != 1000 else 's'))
    for c, v in cls.most_common():
        print('  %-22s %8.3f  %5.1f %%' % (c, v / k / unit, 100 * v / cy))
    for (n, va, c), v in own.most_common(count):
        print('  %8.3f %5.1f %%  %-8s %-70s %s' % (v / k / unit, 100 * v / cy, '%06X' % va if va else '', n[:70], c))


def inclusive(p, step):
    """{address of the original's routine: [time with everything called, own time, name]}"""
    d, w, f, cy = p.step(step)
    k = tsc() * (max(1, f) if 'seconds' not in d else 1000)
    out = {}
    for x in d['samples']:
        kind, st = p.stack(x)
        seen = set()
        for i, s in enumerate(st):
            n, va = p.n.items[s]
            key = va or p.n.text(s)
            e = out.setdefault(key, [0, 0, p.n.text(s)])
            if key not in seen:
                e[0] += x[1] / k
                seen.add(key)
            if i == 0 and kind == 'exe':
                e[1] += x[1] / k
    return out, cy / k


def own(a, b, step, count=40):
    """the time inside the routines themselves, by the largest difference; what the original does in a routine of its
    runtime library and the port in another one stands on two lines"""
    pa, pb, r = Profile(a), Profile(b), []
    for p in (pa, pb):
        d, w, f, cy = p.step(step)
        k, c = tsc() * (max(1, f) if 'seconds' not in d else 1000), collections.defaultdict(lambda: [0, ''])
        for x in d['samples']:
            kind, s = p.place(x[3])
            t = p.n.text(s) if kind == 'exe' else kind
            e = c[(p.n.items[s][1] or t) if kind == 'exe' else kind]
            e[0] += x[1] / k
            e[1] = t
        r.append(c)
    x, y = r
    print('%s, own time: original %.3f, port %.3f' % ((step,) + tuple(sum(v[0] for v in c.values()) for c in r)))
    for key in sorted(set(x) | set(y), key=lambda q: -abs(y[q][0] - x[q][0]))[:count]:
        print('%-7s %8.3f %8.3f %+8.3f  %s' % ('%06X' % key if isinstance(key, int) else '', x[key][0], y[key][0],
                                               y[key][0] - x[key][0], (y[key][1] or x[key][1])[:90]))


def pair(a, b, step, count=70):
    pa, pb = Profile(a), Profile(b)
    (ia, ta), (ib, tb) = inclusive(pa, step), inclusive(pb, step)
    print('%s: original %.3f, port %.3f (%s of the main thread); with everything called, and its own' % (
        step, ta, tb, 's' if 'seconds' in pa.r['steps'][step] else 'ms a frame'))
    keys = sorted(set(ia) | set(ib), key=lambda x: -max(ia.get(x, [0])[0], ib.get(x, [0])[0]))
    for x in keys[:count]:
        o, q = ia.get(x), ib.get(x)
        z = [0, 0, '']
        print('%-7s %8.3f %8.3f %+8.3f | %7.3f %7.3f  %s' % (
            '%06X' % x if isinstance(x, int) else '', (o or z)[0], (q or z)[0], (q or z)[0] - (o or z)[0],
            (o or z)[1], (q or z)[1], (q or o)[2][:80]))


def callers(label, step, name):
    p = Profile(label)
    d, w, f, cy = p.step(step)
    k = tsc() * (max(1, f) if 'seconds' not in d else 1000)
    up, down, tot, own = collections.Counter(), collections.Counter(), 0, 0
    for x in d['samples']:
        kind, st = p.stack(x)
        for i, s in enumerate(st):
            n, va = p.n.items[s]
            if name.upper() in p.n.text(s).upper() or va and name.upper() == '%06X' % va:
                tot += x[1]
                up[p.n.text(st[i + 1]) if i + 1 < len(st) else '?'] += x[1]
                if i:
                    down[p.n.text(st[i - 1])] += x[1]
                elif kind == 'exe':
                    down['(itself)'] += x[1]
                else:
                    down[kind] += x[1]
                break
    print('%s %s %s: %.3f' % (label, step, name, tot / k))
    for t, c in (('called by', up), ('calls', down)):
        print(' ', t)
        for n, v in c.most_common(25):
            print('    %8.3f %5.1f %%  %s' % (v / k, 100 * v / max(1, tot), n))


def main():
    a = sys.argv[1:]

    def option(name, default):
        if name in a:
            i = a.index(name)
            v = a[i + 1]
            del a[i:i + 2]
            return v
        return default
    if not a:
        raise SystemExit(__doc__)
    n = int(option('--n', 40))
    steps = option('--steps', ','.join(STEPS)).split(',')
    ini = []
    while '--ini' in a:
        ini.append(option('--ini', ''))
    plain = '--plain' in a
    a = [x for x in a if x != '--plain']
    if a[0] == 'run':
        measure(EXES.get(a[1], Path(a[1])), a[2], steps, ini, not plain)
    elif a[0] == 'numbers':
        numbers(a[1:])
    elif a[0] == 'median':
        medians(a[1:])
    elif a[0] == 'top':
        top(a[1], a[2], n)
    elif a[0] == 'pair':
        pair(a[1], a[2], a[3], n)
    elif a[0] == 'own':
        own(a[1], a[2], a[3], n)
    elif a[0] == 'callers':
        callers(a[1], a[2], a[3])
    else:
        raise SystemExit(__doc__)


if __name__ == '__main__':
    main()
