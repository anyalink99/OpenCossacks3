"""A whole match on the network stand, played by scripts and measured from outside (desync.py match).

  desync.py match --exe port,original,original --teams 1x1 --units 2000 --seconds 180 --seed 7 --line lan --out NAME

  --exe      one per copy, the first is the host: original, port or a file (a port needs its debug information)
  --teams    1x1, 2x2, 2x1 ... 4x4; copies beyond the players are spectators. From five players on the map is the normal
             one (320), below the tiny one (256)
  --units    of each player at the start; --reserve 0.2 of them come anew five times, and barracks, stable, diplomatic
             centre and castle produce all the time
  --seconds  of battle (at normal speed 1.4 game seconds each), then everybody walks home and --calm 30 seconds pass
  --seed     the same seed: the same armies, places, orders and game times of the orders
  --nations  pol,rus,fra,aus,tur,swe: one per player
  --line     lan, bad, awful, worst, open, slow, cut (LINES) or the values of relay.py in quotes; for the last copy or for
             --behind 0 (the host), 1,2 or clients or all. Several, joined by a comma: one for each copy (lan,lan,bad,awful).
             bad@200: the same with 200 kB/s
  --sleep    the pause after each frame in ms, one for all or one per copy (default: about 60 frames per second;
             original and port wait differently then: to compare their frame times give -1, no pause)
             A pause of more than 30 ms begins with the battle, so that the set-up does not take long
  --weak 1:40:2  copy 1 gets 40 % of the time of one processor on 2 processors, from the battle on (weak.py); several: 1:40,2:60
  --squadlook S  every S seconds each copy lists its formations: members, officer, drummer, search radius (formation.py)
  --camera crowd,away,away  where each copy looks (camera.py): at the largest crowd that fights, or into an empty corner
  --loose 1  no formations: all men of a side go to one point of its own, then nobody gets an order any more
  --gates 1  crowds through gates and gaps of palisades that open, shut, fall and stand again (gates.py; --teams 2x1)
  --edge 300 pieces of palisade of player 1 two cells from the edge of the map; -300: the same wall 14 cells from it
  --loadstall 1:12  the program of copy 1 stands still for 12 s while the match loads
  --pace     larger: fewer orders      --boxwait  seconds until Ignore is pressed in a message box
  --sync     protections of a port host, Sync lines of its ini: SkipBadClientOrder,RepeatDeaths,ReportSeconds=20 or all; without
             it (none) the same exe runs with all of them off   --syncall 1  for the ports among the clients too
  --av 1     (default) avlog.py writes down every exception of the originals (av<i>.txt in the raw folder); a match
             with an exception in a log ends with exit code 3 and keeps its raw looks
  --verify 1 at the end the game is paused and the sampler compared with the list of the game's own script
  --keep 1   the raw looks stay (10 MB a minute for each copy)     --hold 1  the copies stay: match.py do | stop
  --ways 1   tracer.lpr writes down the way of every unit every 0.1 s (way<i>.bin, 90 MB a minute for each copy): ways.py
  --without  causes of other places to switch off in the scripts of all copies, joined by +: foreignplace (the attack script
             writes the enemy's place over that of a stopped unit), coarsesteps (units out of view step as at war everywhere)
  --mod      a trial mod for all copies: all, or names of syncmod.py joined by + (--without is the same, for one cause)
  --gamemod <folder>  a mod of the players for all copies (originals), from .local/port/stand/mods: gamemod.py. Copies and save
             folders of their own (.local/port/stand/net-gm-*, Documents/oc3gm<i>), the shipped data stays as it is
  --room A+B options of the mod's room dialog that are switched on: keepunits, rescostfix, hidefowsounds, pauseatstart (off
             without this, as in a new room)
  --gamemod none  the same folders without a mod: the other half of a pair
  --economy N  N peasants for each player, who gather, build, mine, enter mines, draw walls and buy upgrades (economy.py)
  --siege 1  two rings with gates around every base and orders for them (siege.py), usually with --economy 100
  --surrender 1  at the end the second team gives up, then every copy says how the match ended
  --stall 40:4  the host's program stands still at game time 40 for 4 s; 40:4:1 copy 1; several joined by a comma
  --replay 1 at the end every copy saves its replay (rec<i>.rep in the raw folder): playback.py NAME plays them
  --thread 0 the planner of ways without its worker thread: a round in every frame, so nobody waits for a way
The match waits for the lock of the stand and gives it back. Summary: tools/port/desync-results/NAME.json; the course of
the match, one line for each second: .local/port/net/desync/m-NAME/series.json. Several side by side: matchdata.py table.

Its copies are its own (OC3Std<i>.exe in .local/port/stand/net/c<i>, save folders Documents/oc3std<i>), apart from
those of net.py. It never touches a copy it did not start."""
import json
import os
import pickle
import random
import re
import shutil
import subprocess
import sys
import threading
import time
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(HERE), str(HERE.parent)]
import camera   # noqa: E402
import formation  # noqa: E402
import desync   # noqa: E402
import economy  # noqa: E402
import gamemod  # noqa: E402
import gates    # noqa: E402
import layout   # noqa: E402
import mass     # noqa: E402
import net      # noqa: E402
import playback  # noqa: E402
import relay    # noqa: E402
import run      # noqa: E402
import scripts as S  # noqa: E402
import siege    # noqa: E402
import syncmod  # noqa: E402
import weak     # noqa: E402

ROOT = HERE.parents[2]
WORK = ROOT / '.local/port/stand'
LOCK = Path(__file__).with_name('lock.py')
RAW = ROOT / '.local/port/net/desync'
RESULTS = HERE.parent / 'desync-results'
SAMPLER, TRACER = WORK / 'sampler.exe', WORK / 'tracer.exe'
FPC = ROOT / '.local/fpc64/fpc/3.2.2/bin/x86_64-win64/fpc.exe'
# the ping is between twice the delay and twice delay + jitter; open: a relay that only waits for a silence (.hush);
# told: every guest hears of every other one (relay.py tell=1)
LINES = {'lan': None, 'slow': 'delay=60 jitter=40 rate=250', 'bad': 'delay=120 jitter=120 rate=120 stall=3:40',
         'awful': 'delay=250 jitter=250 rate=120 stall=6:30', 'worst': 'delay=400 jitter=600 rate=120 stall=10:40',
         'open': 'delay=0', 'told': 'tell=1', 'cut': 'delay=40 jitter=20 cut=60'}
NATIONS = ('pol', 'rus', 'fra', 'aus', 'tur', 'swe')
FAST, FULL = 200, 5                       # ms between two looks, every how many of them all units are kept
say = net.say


# ------------------------------------------------------------------------------------------------- the copies

class Copy(net.Copy):
    def __init__(self, index, exe, relay=0):
        super().__init__(index, exe)
        self.name = 'OC3Std%d' % index
        self.save = net.DOCS / ('oc3std%d' % index)
        self.game = WORK / 'net' / ('c%d%s' % (index, 'r' if relay else ''))
        self.relay = relay
        self.sync = []

    def prepare(self):
        if self.relay:
            self.own_data()
        super().prepare()
        if self.sync:                                      # the protections of the port (port/DIFFERENCES.md)
            ini = self.game / (self.name + '.ini')
            t = ini.read_text(encoding='latin-1')
            new = re.sub(r'(?m)^(\s*GameSaveDirectoryPath\s*=.*)$', lambda m: m.group(1) + ''.join(
                '\n   Sync.%s' % x for x in self.sync), t, count=1)
            if new == t:
                raise RuntimeError('no place for the Sync lines in ' + ini.name)
            ini.write_text(new, encoding='latin-1')

    def own_data(self):
        """a data folder of links with its own resources: servers.dat names the relay"""
        data = self.game / 'data'
        net.base_folder()
        data.mkdir(parents=True, exist_ok=True)
        for f in (net.BASE / 'data').iterdir():
            if f.name == 'resources':
                (data / f.name).mkdir(exist_ok=True)
                for g in f.iterdir():
                    shutil.copy2(g, data / f.name / g.name)
            elif f.is_dir():
                net.link(data / f.name, f)
            else:
                shutil.copy2(f, data / f.name)
        s = data / 'resources' / 'servers.dat'
        s.write_text(re.sub(r'(?m)^(\s*\*\s*=\s*)127\.\S+', r'\g<1>127.0.0.1:%d' % self.relay,
                            s.read_text(encoding='latin-1')), encoding='latin-1')


_folder = net.copy_folder


def copy_folder(folder):
    """as net.copy_folder; a data folder of its own (behind the relay) stays"""
    if (folder / 'data').exists() and not net.is_link(folder / 'data'):
        old = net.link
        net.link = lambda path, target: None if path.name == 'data' else old(path, target)
        try:
            _folder(folder)
        finally:
            net.link = old
    else:
        _folder(folder)


net.copy_folder = copy_folder


def without(names):
    """the copies of this match get a data folder with changed scripts; the folder of the other matches stays as it is"""
    work, old = WORK / ('net-' + ('mod' if len(names) > 2 else '-'.join(names))), Copy.__init__
    net.BASE = work / 'base'

    def base():
        if 'base' in net._ready:
            return
        data = net.BASE / 'data'
        data.mkdir(parents=True, exist_ok=True)
        for f in (net.GAME / 'data').iterdir():
            if f.name == 'scripts':
                shutil.copytree(f, data / f.name, dirs_exist_ok=True)
            elif f.is_dir():
                net.link(data / f.name, f.resolve())
            else:
                shutil.copy2(f, data / f.name)
        net.link(net.BASE / 'dlcs', (net.GAME / 'dlcs').resolve())
        syncmod.write(net.GAME / 'data/scripts', data / 'scripts', names)
        net._ready['base'] = True

    def init(self, index, exe, relay=0):
        old(self, index, exe, relay)
        self.game = work / self.game.name
    net.base_folder, Copy.__init__ = base, init


def with_gamemod(name, replay=False):
    """the copies of this match in folders of their own, with a mod of the players (gamemod.py) or, for 'none', without"""
    folder = None if name == 'none' else gamemod.prepare(name)
    plain = gamemod.plain() if replay and not folder else None
    work, old, prepare = WORK / ('net-gm-' + (folder.name if folder else 'none')), Copy.__init__, Copy.prepare

    def init(self, index, exe, relay=0):
        old(self, index, exe, relay)
        self.game = work / self.game.name
        self.save = net.DOCS / ('oc3gm%d%s' % (index, 'm' if gamemod.is_mod(name) else ''))    # a mod writes settings of its own

    def with_mod(self):
        prepare(self)
        if plain:
            gamemod.install(self.game, plain, net.link)
        elif not folder:
            (self.game / 'mods/mods.ini').unlink(missing_ok=True)      # of an earlier match with --replay
        if folder:
            gamemod.install(self.game, gamemod.behind(folder, self.relay) if self.relay and gamemod.is_mod(name) else folder, net.link)
    Copy.__init__, Copy.prepare = init, with_mod
    return folder


class Memory(threading.Thread):
    """what each copy and the computer have, every 5 s: [clock, MB free, MB the system can still promise, [working set,
    private MB] of each copy]. A match in which memory ran out proves nothing; below LEAST the copies are stopped"""
    LEAST = 1500, 2500
    MOST = 3000                                            # of one copy: a program of 32 bits ends somewhere above

    def __init__(self, copies):
        super().__init__(daemon=True)
        self.copies, self.rows, self.stop, self.low = copies, [], False, None

    def run(self):
        import psutil

        class State(run.ctypes.Structure):
            _fields_ = [('size', run.wt.DWORD), ('load', run.wt.DWORD)] + [
                (k, run.ctypes.c_uint64) for k in ('phys', 'avail', 'commit', 'promise', 'virt', 'freevirt', 'ext')]
        while not self.stop:
            s = State(run.ctypes.sizeof(State))
            run.ctypes.windll.kernel32.GlobalMemoryStatusEx(run.ctypes.byref(s))
            row = [round(time.time(), 1), s.avail >> 20, s.promise >> 20, []]
            for c in list(self.copies):
                try:
                    m = psutil.Process(c.pid).memory_info()
                    row[3].append([m.rss >> 20, m.private >> 20])
                except psutil.Error:
                    row[3].append(None)
            self.rows.append(row)
            if not self.low and (row[1] < self.LEAST[0] or row[2] < self.LEAST[1] or max([x[1] for x in row[3] if x] + [0]) > self.MOST):
                self.low = row
                say('   MEMORY IS SHORT:', row[1], 'MB free,', row[2], 'MB to promise, the copies have', row[3], ': they are stopped')
                for c in list(self.copies):
                    if c.alive():
                        c.p.kill()
            time.sleep(5)


def lock(what, minutes=15):
    """the lock of the stand: only one match runs on this computer. OC3_TURN: the caller holds it for several matches"""
    if os.environ.get('OC3_TURN'):
        return 'taken' if what == 'take' else 'held by the caller'
    a = [sys.executable, str(LOCK), what, 'stand'] + ([str(minutes)] if what == 'take' else [])
    for _ in range(6 if what == 'take' else 1):            # one try waits 9 minutes
        r = subprocess.run(a, capture_output=True, text=True).stdout.strip()
        if 'BUSY' not in r:
            break
    return r


FOREIGN = re.compile(r'(?i)(cossacks(?!-gameserver)|oc3demo|oc3hand).*\.exe$')      # not the server of the stand; the visible copy


def games():
    """the names of the game's programs that run now and are not copies of the stand: somebody plays at this computer"""
    import psutil
    return sorted(n for n in (x.info['name'] or '' for x in psutil.process_iter(['name'])) if FOREIGN.match(n))


def wait_for_players(every=10):
    """no match beside a game of somebody's own: it would disturb both"""
    told = False
    while games():
        if not told:
            say('somebody plays', games(), '- waiting until that has ended')
        told = True
        time.sleep(every)


class Load:
    """the load of the whole computer as the Task Manager shows it; psutil.cpu_percent and the processor time of a process
    show only a fraction of it on a computer that puts its cores to sleep"""

    def __init__(self):
        self.pdh, self.q, self.c = run.ctypes.WinDLL('pdh'), run.ctypes.c_void_p(), run.ctypes.c_void_p()
        self.pdh.PdhOpenQueryW(None, None, run.ctypes.byref(self.q))
        self.pdh.PdhAddEnglishCounterW(self.q, r'\Processor Information(_Total)\% Processor Utility', None, run.ctypes.byref(self.c))
        self.pdh.PdhCollectQueryData(self.q)

    def now(self):
        """% since the last call; None when it cannot be read"""
        class Value(run.ctypes.Structure):
            _fields_ = [('status', run.wt.DWORD), ('value', run.ctypes.c_double)]
        v = Value()
        self.pdh.PdhCollectQueryData(self.q)
        bad = self.pdh.PdhGetFormattedCounterValue(self.c, 0x200, None, run.ctypes.byref(v))
        return None if bad else round(v.value, 1)


class Probe:
    """the game time and the game packages of a copy, read from its memory"""

    def __init__(self, copy):
        self.m = desync.Memory(copy.pid)
        self.o = layout.layout(copy.exe)
        self.time_at = self.m.u32(self.m.u32(self.m.u32(self.o['dms']) + self.o['prj']) + self.o['rec']) + self.o['rectime']

    def time(self):
        d = self.m.read(self.time_at, 8)
        return desync.struct.unpack('<d', d)[0] / 10 if len(d) == 8 else 0.0

    def packages(self, last):
        """(their number, the last ones): the packages this copy has sent and carried out, as it keeps them for the replay"""
        lst = self.m.u32(self.time_at - self.o['rectime'] + self.o['replay'])
        items, n = self.m.u32(lst + self.o['lptr']), self.m.u32(lst + self.o['lcnt'])
        out = []
        for i in range(max(0, n - last), n):
            buf = self.m.u32(self.m.u32(items + 4 * i) + self.o['buf'])
            out.append(self.m.read(buf, 14 + min(self.m.u32(buf), 1 << 20)))
        return n, out


def lines(line, behind, n):
    """the line of each of the N copies, None: none"""
    if ',' in line:
        names = line.split(',')
        if len(names) != n:
            raise SystemExit('--line names %d lines for %d copies' % (len(names), n))
    else:
        who = {'': [n - 1], 'clients': range(1, n), 'all': range(n)}.get(behind) or [int(x) for x in behind.split(',')]
        names = [line if i in who else 'lan' for i in range(n)]
    out = []
    for x in names:
        x, _, rate = x.partition('@')
        t = LINES.get(x, x)
        out.append(re.sub(r'rate=\S+', 'rate=' + rate, t) if rate else t)
    return out


class Clock(threading.Thread):
    """the game time of every copy, read from outside 20 times a second: [clock, game time of each copy]"""

    def __init__(self, copies):
        super().__init__(daemon=True)
        self.probes, self.rows, self.stop = [Probe(c) for c in copies], [], False

    def run(self):
        while not self.stop:
            self.rows.append([round(time.time(), 3)] + [round(p.time(), 3) for p in self.probes])
            time.sleep(.05)


ALL = ('SkipBadClientOrder,SplitRiskyActions,FixOrderSize,SingleSendQueue,SendExactResources,SendTimeOften,RepeatDeaths,'
       'SendUnitHealth,SendBuildingHealth,WalkToHostPlace,StopEndlessRay,FillAfterDeaths,SkipUnknownSquads,'
       'FollowHostWay,SkipDeadTarget')


def sync_lines(text):
    """'A,B=20' -> ['A = true', 'B = 20'], 'all': every protection, 'none': also those off that are on by default"""
    if text == 'none':
        return ['SkipBadClientOrder = false']
    text = text.replace('all', ALL)
    if text and 'ReportSeconds' not in text:               # the log tells every 20 s what they did
        text += ',ReportSeconds=20'
    return [' = '.join(x.strip() for x in (k if '=' in k else k + '=true').split('=', 1)) for k in text.split(',') if k]


# ------------------------------------------------------------------------------------------------- message boxes

class Region(run.ctypes.Structure):
    _fields_ = [('base', run.ctypes.c_uint64), ('alloc', run.ctypes.c_uint64), ('aprot', run.wt.DWORD), ('part', run.wt.DWORD),
                ('size', run.ctypes.c_uint64), ('state', run.wt.DWORD), ('prot', run.wt.DWORD), ('type', run.wt.DWORD),
                ('pad', run.wt.DWORD)]


def keep_memory(pid, path, still=False):
    """the private memory and the images of a crashed copy, packed: address and size (8 bytes each), then the bytes.
    matchdata.Dump reads it. still: the copy is held still meanwhile (about 4 s), else a copy that works in a loop goes on
    and its memory is not of one moment"""
    import gzip
    k, m = run.ctypes.WinDLL('kernel32', use_last_error=True), desync.Memory(pid)
    k.OpenProcess.restype = run.ctypes.c_void_p
    k.VirtualQueryEx.argtypes = [run.ctypes.c_void_p, run.ctypes.c_void_p, run.ctypes.c_void_p, run.ctypes.c_size_t]
    k.VirtualQueryEx.restype = run.ctypes.c_size_t
    k.CloseHandle.argtypes = [run.ctypes.c_void_p]
    h, a, r, total = k.OpenProcess(0x410, False, pid), 0x10000, Region(), 0
    nt = run.ctypes.WinDLL('ntdll')
    nt.NtSuspendProcess.argtypes = nt.NtResumeProcess.argtypes = [run.ctypes.c_void_p]
    held = k.OpenProcess(0x800, False, pid) if still else None
    try:
        if held:
            nt.NtSuspendProcess(held)
        with gzip.open(path, 'wb', compresslevel=1) as f:
            while a < 1 << 32 and k.VirtualQueryEx(h, a, run.ctypes.byref(r), run.ctypes.sizeof(r)):
                if r.state == 0x1000 and r.type in (0x20000, 0x1000000) and not r.prot & 0x101:   # no guard, no closed pages
                    for p in range(r.base, r.base + r.size, 1 << 20):
                        n = min(1 << 20, r.base + r.size - p)
                        d = m.read(p, n)
                        if len(d) == n:
                            f.write(desync.struct.pack('<QQ', p, n) + d)
                            total += n
                a = r.base + r.size
    finally:
        if held:
            nt.NtResumeProcess(held)
            k.CloseHandle(held)
        k.CloseHandle(h)
    return total


def all_windows(pids):
    out = []

    def cb(h, _):
        p = run.wt.DWORD()
        run.user32.GetWindowThreadProcessId(h, run.ctypes.byref(p))
        if p.value in pids:
            out.append(h)
        return True
    run.user32.EnumDesktopWindows(run.DESKTOP, run.WNDENUMPROC(cb), 0)
    return out


ASK_PAUSE = ("res := 'pause='+BoolToStr(GetProgressingPauseMode)+'|key='+BoolToStr(gbool_gui_pausestate)+'|again='+"
             "BoolToStr(gLanRecreate.brecreatestarted)+'|clients='+IntToStr(LanGetClientsCount);\n")
ASK_SAVE = "res := res+'|save='+IntToStr(gOnlineSaveStage);\n"


class Boxes(threading.Thread):
    """notes the message boxes of the copies and presses Ignore after WAIT seconds, as a player would some time"""

    def __init__(self, copies, wait, raw, mod=False):
        super().__init__(daemon=True)
        self.raw, self.probes, self.mod = raw, [Probe(c) for c in copies], mod
        self.copies, self.wait, self.found, self.stop = copies, wait, [], False
        run.user32.SetThreadDesktop.argtypes = [run.ctypes.c_void_p]
        run.user32.PostMessageW.argtypes = [run.wt.HWND, run.wt.UINT, run.wt.WPARAM, run.wt.LPARAM]

    def ask_pause(self, c, note):
        """the pause flags of a copy that stands: a pause answers, a copy that hangs in a loop does not"""
        try:
            note['asked'] = commands(c, ASK_PAUSE + (ASK_SAVE if self.mod else ''), timeout=12)
        except (TimeoutError, RuntimeError) as e:
            note['asked'] = 'no answer: ' + repr(e)[:80]
        say('      pause flags of', c.name, note['asked'])

    def evidence(self, i):
        """the host's last packages and those the copy has carried out: the next one of the host is the one it had in
        hand (kept in box<n>.pkl: the copy, then for every copy the number and the last packages)"""
        try:
            got = [p.packages(400 if k == 0 else 80) for k, p in enumerate(self.probes)]
            (self.raw / ('box%d.pkl' % len(self.found))).write_bytes(pickle.dumps((i, got)))
        except Exception as e:                             # a copy that ends at this moment
            say('   no packages', repr(e))

    def run(self):
        run.user32.SetThreadDesktop(run.DESKTOP)
        seen, stood = {}, {}
        while not self.stop:
            try:
                self.standing(stood)
                self.look(seen)
            except Exception as e:                         # a copy that ends at this moment
                say('   the watcher of the boxes:', repr(e))
            time.sleep(0.4)

    def standing(self, stood):
        """a copy whose game time does not move for 10 s: all its windows, also the hidden ones, its packages and memory"""
        for i, (c, p) in enumerate(zip(self.copies, self.probes)):
            t, old = p.time(), stood.get(i, (None, 0, True))
            if t != old[0]:
                stood[i] = (t, time.time(), False)
            elif time.time() - old[1] > 10 and not old[2]:
                stood[i] = (t, old[1], True)
                win = [(run.cls(h), run.text(h), [run.text(k) for k in run.children(h) if run.text(k)][:12])
                       for h in all_windows({c.pid})]
                self.found.append({'t': time.time(), 'copy': i, 'text': 'the game time stands at %.2f' % t, 'class': 'STANDS',
                                   'windows': win})
                say('   STANDS: copy', i, 'at', round(t, 2), win)
                threading.Thread(target=self.ask_pause, args=(c, self.found[-1]), daemon=True).start()
                self.evidence(i)
                if not list(self.raw.glob('memory*')):
                    say('   its memory:', keep_memory(c.pid, self.raw / ('memory%d.gz' % i), True) >> 20, 'MB')

    def buttons(self, h):
        """the buttons of a message box, that for Ignore (else OK, Cancel) first; [] when H is no box"""
        ks = run.children(h)
        b = [k for k in ks if run.text(k).replace('&', '') in ('Ignore', 'OK', 'Cancel')]
        if b and run.cls(h) != 'TApplication':
            return sorted(b, key=lambda k: run.text(k).replace('&', '') != 'Ignore')
        # the box of a port: LCL draws it, its buttons carry no text; from the left Yes, Cancel, Ignore
        if run.cls(h) == 'Window' and 0 < len(ks) < 5 and all(run.cls(k) == 'Button' and not run.text(k) for k in ks):
            return sorted(ks, key=lambda k: -run.rect(k)[0])
        return []

    def look(self, seen):
        for i, c in enumerate(self.copies):
            for h in run.windows_of({c.pid}):
                b = self.buttons(h)
                if not b:
                    continue
                if h not in seen:
                    seen[h] = time.time()
                    t = ' '.join(x for x in [run.text(h)] + [run.text(k) for k in run.children(h)] if x)
                    self.found.append({'t': time.time(), 'copy': i, 'text': t[:200], 'class': run.cls(h)})
                    say('   BOX on copy', i, t[:120])
                    if run.cls(h) == 'Window':             # its text is only drawn
                        run.SCREEN_FALLBACK = False
                        run.shot(h, self.raw / ('box%d.png' % len(self.found)))
                    self.evidence(i)
                    if 'ccess violation' in t and not list(self.raw.glob('memory*')):   # one copy is enough
                        try:
                            say('   its memory:', keep_memory(c.pid, self.raw / ('memory%d.gz' % i)) >> 20, 'MB')
                        except Exception as e:
                            say('   its memory is not kept:', repr(e))
                        seen[h] = time.time()
                elif time.time() - seen[h] > self.wait and run.user32.IsWindowEnabled(h):
                    if any(run.cls(k) == 'DirectUIHWND' for k in run.children(h)):       # a task dialog: ids of LCL
                        name = run.text(b[0]).replace('&', '')
                        run.user32.PostMessageW(h, 0x466, {'Ignore': 9, 'OK': 1, 'Cancel': 2}[name], 0)
                    elif run.cls(h) == '#32770':
                        run.user32.PostMessageW(h, 0x111, run.user32.GetDlgCtrlID(b[0]), b[0])
                    else:
                        run.user32.PostMessageW(b[0], 0xF5, 0, 0)
                    seen[h] = time.time()


# ------------------------------------------------------------------------------------------------- the plan

def plan(o, players, teams, sites):
    """all orders of the match: [(game time, copy, kind, script)], the same for the same seed"""
    rnd = random.Random(o['seed'])
    T, out = o['seconds'] * 1.4, []
    if o['gates']:
        return gates.plan(o, players, T)
    if o['loose']:                                         # each side to a point of its own, then no order any more
        return [(2 + p, p, 'one point', S.click(0, 1, sites[p]['x'] * .4, sites[p]['z'] * .4, False)) for p in range(players)] + \
            [(21 * t, c, 'facts', S.FACTS) for t in range(int(T / 21) + 1) for c in range(o['copies'])]
    groups = 6
    for p in range(players):
        nation = o['nations'][p]
        cid, pike, shot, officer, drummer, horse = S.NATIONS[nation]
        foes = [q for q in range(players) if teams[q] != teams[p]]
        me, k = sites[p], rnd.randrange(groups)
        t = 1 + rnd.random() * 2
        if o['siege']:                                     # siege.plan has the orders to the armies
            t = T
        out.append((0.5, p, 'produce', S.produce(p, (nation + 'bar', nation + 'sta', nation + 'dip', nation + 'cen'),
                                                 (pike, horse[0], 'grenadierdip', me['pea']))))
        storm = rnd.uniform(.25, .45) * T
        while t < T:
            k = (k + 1) % groups
            foe = sites[rnd.choice(foes)]
            r = rnd.random()
            if t > storm and k < 2:                        # two of the six groups go for the castle and stay there
                out.append((t, p, 'storm', S.storm(p, k, groups, foe['castle'])))
            elif r < .15:
                out.append((t, p, 'retreat', S.click(k, groups, me['x'] * .7 + rnd.uniform(-8, 8),
                                                     me['z'] * .7 + rnd.uniform(-8, 8), False)))
            elif r < .3:                                   # through the gate of the enemy or one's own
                g = rnd.choice((me, foe))
                out.append((t, p, 'gateway', S.click(k, groups, g['gx'] + g['dx'] * 7, g['gz'] + g['dz'] * 7, False)))
            else:
                out.append((t, p, 'move', S.click(k, groups, rnd.uniform(-18, 18) + foe['x'] * .3,
                                                  rnd.uniform(-18, 18) + foe['z'] * .3, r < .8)))
            t += rnd.uniform(2, 4) * o['pace']
        t = 6 + rnd.random() * 4
        while t < T:
            w = rnd.choices(('make', 'fill', 'form', 'disband'), (3, 5, 2, 1))[0]
            out.append((t, p, w, S.make_squads(p, pike, shot, officer, 1) if w == 'make' else
                        S.squad_button(p, w, rnd.randrange(1000))))
            t += rnd.uniform(3, 7) * o['pace']
        t, state = T if o['siege'] else 5 + rnd.random() * 5, True
        while t < T:
            state = not state
            out.append((t, p, 'open' if state else 'shut', S.gate(p, state)))
            t += rnd.uniform(6, 12)
        for part in (.15, .3, .45, .6, .75):               # fresh men behind the front, so that the fight stays large
            out.append((part * T + p, 0, 'reserve', S.spawn(p, nation, place(sites[p], S.army(nation, int(o['units'] * o['reserve'])), 44))))
    for c in range(o['copies']):
        for t in range(int(T / 21) + 1):
            out.append((t * 21, c, 'facts', S.FACTS))
    for p in range(players):                               # everybody goes home, then nothing more
        out.append((T + .5, p, 'home', S.click(0, 1, sites[p]['x'], sites[p]['z'], False)))
    if o['siege']:
        out = [x for x in out if x[2] != 'produce'] + siege.plan(o, players, teams, sites, T)
    if o['economy']:
        out += economy.plan(o['seed'], players, sites, o['nations'], [S.NATIONS[x][0] for x in o['nations'][:players]], T)
    if o['mass']:
        out = mass.plan(o, players, sites, T, out)
    out.sort(key=lambda x: x[0])
    return out


def place(site, army, dist):
    """the places of an army's groups: rows across the way to the middle, DIST from the middle and more"""
    out, across, n = [], site.get('across', 9), 0
    ux, uz = site['ux'], site['uz']
    for units in army:
        r, c = divmod(n, across)
        a, b = dist + r * 5.2, (c - (across - 1) / 2) * 6.4 + site['side']
        out.append((ux * a - uz * b - 2, uz * a + ux * b - 1.5, units[1]))
        n += 1
    return out


# ------------------------------------------------------------------------------------------------- the match

def compile_sampler():
    for exe in (SAMPLER, TRACER):
        src = HERE / (exe.stem + '.lpr')
        if not exe.exists() or exe.stat().st_mtime < src.stat().st_mtime:
            r = subprocess.run([str(FPC), '-Twin64', '-O2', '-FU%s' % WORK, '-FE%s' % WORK, str(src)], capture_output=True, text=True)
            if r.returncode:
                raise SystemExit(r.stdout[-1500:])


def commands(copy, body, timeout=40):
    with copy.__dict__.setdefault('turn', threading.Lock()):   # one command at a time, also when a camera asks as well
        a = copy.command(body, timeout=timeout)
    for k in ('mode', 'stage', 'state', 'lanmode', 'shell'):
        a.pop(k, None)
    return a


def room(copies, ids):
    """the room of net.room, but every client must have joined that of its own host: another match may run beside"""
    say(copies[0].name, copies[0].command(net.CREATE))
    time.sleep(3)
    for c in copies[1:]:
        a = c.command(net.JOIN % {'host': ids[0]})
        say(c.name, 'joins the room of', a.get('host'), 'of', a.get('sessions'))
        if a.get('host') != str(ids[0]):
            raise RuntimeError('%s is not in the room of its host %d: %s' % (c.name, ids[0], a))
        time.sleep(3)
    for c in copies[1:]:
        c.command(net.READY)


def start_game(copies, o, players, teams):
    """the room and the start; returns the player number of every copy"""
    for c in copies:
        c.login('stand%d' % c.i)
    time.sleep(5)
    ids = [int(c.command('')['myid']) for c in copies]
    room(copies, ids)
    time.sleep(3)
    s = ['gMap.players[i].cid := gc_spectator_countryid; gMap.players[i].team := 0;']
    for k in range(players):
        s.append('if gMap.players[i].lanid=%d then begin gMap.players[i].cid := %d; gMap.players[i].team := %d; end;' % (
            ids[k], S.NATIONS[o['nations'][k]][0], teams[k]))
    if gamemod.is_mod(o['gamemod']):                   # as the button of the mod does; it throws out whom it does not know
        s.append("if (gMap.players[i].lanid>0) and (not gMap.players[i].bai) then gMap.players[i].bknown := True;")
    elif o['room']:
        raise SystemExit('--room needs --gamemod: the game has no such options')
    old = net.START
    if players > 4 or o['mass']:
        assert old.count('gen.mapsize := 3;') == 1
        net.START = old.replace('gen.mapsize := 3;', 'gen.mapsize := 0;')
    net.START = net.START.replace('gc_mapsettings_peacetime_15', 'gc_mapsettings_peacetime_default').replace(
        'gMap.players[i].cid := 6;', '\n'.join(s)).replace('gMap.players[i].team := 0;\n      gMap.players[i].color',
                                                           'gMap.players[i].color')
    assert net.START.count('gMap.players[i].team := 0') == 1
    for x in filter(None, o['room'].split('+')):
        net.START = net.START.replace("if _net_IsServer then", 'gMap.settings.additional.%s := True;\nif _net_IsServer then' % x, 1)
    try:
        code = net.START % {'ai': 0}
    finally:
        net.START = old
    copies[0].command(code)
    if o['loadstall']:                                     # a slow disk: this copy is ready later than the others
        import psutil
        i, seconds = o['loadstall'].split(':')
        time.sleep(4)
        x = psutil.Process(copies[int(i)].pid)
        x.suspend()
        time.sleep(float(seconds))
        x.resume()
        say('   copy', i, 'stood still for', seconds, 's while it loaded')
    for c in copies:                                       # mode 1: a player, 3: a spectator
        c.wait_for(lambda a: a.get('mode') in ('1', '3') and a.get('stage') == '2', timeout=240, poll=2)
        say(c.name, 'in the game')
    if not (net.no_lost_files(copies) and net.same_map(copies)):
        raise RuntimeError('the maps differ')
    return ids


def play(o):
    """one match; everything measured goes to the raw folder"""
    sizes = [int(x) for x in o['teams'].split('x')]
    players = sum(sizes)
    teams = [i + 1 for i, n in enumerate(sizes) for _ in range(n)]
    o['copies'] = n = len(o['exe'])
    if n < players:
        raise SystemExit('%d copies for %d players' % (n, players))
    raw = RAW / ('m-' + o['out'])
    raw.mkdir(parents=True, exist_ok=True)
    for f in raw.iterdir():
        f.unlink()
    compile_sampler()
    meta = {'orders version': S.ORDERS, 'o': o, 'teams': teams, 'players': players, 'marks': {}, 'cost': {}}
    mark = lambda k: meta['marks'].__setitem__(k, time.time())   # noqa: E731
    copies, helpers = [], []
    run.DESKTOP = run.open_hidden_desktop()
    stop = raw / 'stop'
    line = lines(o['line'], o['behind'], n)
    boxes = clock = None
    memory = Memory(copies)
    try:
        mark('start')
        memory.start()
        host, port = net.server()
        own = []
        for i, x in enumerate(line):                       # each with a jitter of its own
            if x:
                own.append(subprocess.Popen([sys.executable, str(HERE / 'relay.py'), str(o['port'] + i), '%s:%d' % (host, port),
                                                 str(raw / ('relay%d.jsonl' % i)), 'seed=%d' % (10 * o['seed'] + i)] + x.split(),
                                                stderr=open(raw / 'relay.err', 'a')))
        helpers += own
        if own:
            time.sleep(1.5)
        if any(p.poll() is not None for p in own):
            raise RuntimeError('a relay did not start, is its port taken by one of another match? ' + (raw / 'relay.err').read_text()[-300:])
        for i, e in enumerate(o['exe']):
            c = Copy(i, net.EXES.get(e, e), o['port'] + i if line[i] else 0)
            if not layout.is_original(c.exe):              # a port client without --syncall: everything off
                c.sync = sync_lines(o['sync'] if i < 1 or o['syncall'] else 'none')
            c.start()
            copies.append(c)
            if o['gamemod']:                               # .local/port/netwatch.py stops these if they leave the computer
                (net.STATE / 'pids.txt').write_text(' '.join('%d:%d' % (x.i, x.pid) for x in copies))
        for c in copies:
            c.wait_for(lambda a: a.get('state') not in (None, ''), timeout=240)
            c.settings_kept()
        mark('menu')
        ids = start_game(copies, o, players, teams)
        mark('game')
        boxes = Boxes(copies, o['boxwait'], raw, gamemod.is_mod(o['gamemod']))
        boxes.start()
        logs = [desync.Logs(c) for c in copies]
        me = [commands(c, S.STARTS) for c in copies]
        starts = {int(x.split(',')[3]): x.split(',') for x in me[0]['starts'].split(';') if x}
        if [int(starts[i][0]) for i in ids[:players]] != list(range(players)):
            raise RuntimeError('the copies are not the players in order: %s' % me[0])
        if o['room']:                                      # what each copy has in its room now
            meta['room'] = [commands(c, "res := '%s;" % '+'.join(
                "%s='+BoolToStr(gMap.settings.additional.%s)+'|'" % (x, x) for x in o['room'].split('+')).replace("'|'+", "'|"))
                            for c in copies]
            say('   room', meta['room'])
        first = int(copies[0].command(net.MAP)['lastenv']) + 1
        record = gamemod.unit_record(gamemod.MODS / o['gamemod'] if gamemod.is_mod(o['gamemod']) else None)
        for i, c in enumerate(copies):
            f = raw / ('layout%d.txt' % i)
            t = dict(layout.layout(c.exe), first=first, fast=FAST, full=FULL, trace=100, **record)
            f.write_text('\n'.join('%s=%d' % x for x in t.items()))
            helpers.append(subprocess.Popen([str(SAMPLER), str(c.pid), str(f), str(raw / ('look%d.bin' % i)), str(stop)]))
        for i, c in enumerate(copies):
            if o['av'] and layout.is_original(c.exe):
                helpers.append(subprocess.Popen([sys.executable, str(HERE / 'avlog.py'), str(c.pid), str(raw / ('av%d.txt' % i)), str(stop),
                                                 str(Probe(c).time_at)]))
        # the pause after a frame, so that a frame is as with 60 Hz. The port's Sleep ends at a tick of 15.6 ms (measured:
        # with 11 its frames were 15.6 or 31.2 ms), the original's after the time asked for
        sleep = o['sleep'].split(',') if o['sleep'] else ['11' if layout.is_original(c.exe) else '1' for c in copies]
        sleep = [sleep[min(i, len(sleep) - 1)] for i in range(n)]
        for i, c in enumerate(copies):                     # a copy that is to be slow is so from the battle on
            commands(c, S.RICH + 'SetCadencerSleepLength(%s);' % ('11' if int(sleep[i]) > 30 else sleep[i]))
        sites = build(copies, o, players, teams, starts, ids, meta)
        if o['edge']:
            n_, cid, z = abs(o['edge']), S.NATIONS[o['nations'][1]][0], (125 if o['edge'] > 0 else 113) + (32 if players > 4 else 0)
            meta['edge'] = [commands(copies[0], S.palisade(1, cid, -100, min(-100 + n_ - 200 * k, 100) - 1, z - k)).get('wall')
                            for k in range((n_ + 199) // 200)] + [commands(copies[0], S.finish_walls(1)).get('n')]
            meta['fog'] = [commands(c, "res := 'fog='+BoolToStr(GetFOWEnable);").get('fog') for c in copies]
            say('   walls near the edge', meta['edge'], 'fog of war', meta['fog'])
        if o['gates']:
            meta['boxes of palisade'] = gates.build(commands, copies[0], players, o['nations'], say)
        mark('built')
        dry = no_line(raw, line)
        if dry:
            raise RuntimeError('nothing went through the relay of copy %s, it would have a clean line' % dry)
        crowd(copies, o, players, sites, meta)
        mark('spawned')
        for i, x in enumerate(line):
            if x:
                (raw / ('relay%d.jsonl.arm' % i)).write_text('')
        clock = Clock(copies)
        clock.start()
        meta['types'] = commands(copies[0], S.TYPES)['types']
        views = None
        if o['camera']:
            half = 160 if players > 4 or o['mass'] else 128
            views = camera.Camera(copies, raw / 'look0.bin', camera.parse(o['camera'], n), teams, siege.types(meta['types'])[2],
                                  (-(half - 14.), half - 14.), lambda c, code: commands(c, code, timeout=8))
            views.start()
        squads = None
        if o['squadlook']:
            squads = formation.Squads(copies, commands, gamemod.is_mod(o['gamemod']), o['squadlook'], bool(o['mass']), '-search' in o['gamemod'])
            squads.start()
            probe = Probe(copies[0])
            counted = [probe.packages(0)[0]]
        if o['ways']:
            for i, c in enumerate(copies):
                helpers.append(subprocess.Popen([str(TRACER), str(c.pid), str(raw / ('layout%d.txt' % i)), str(raw / ('way%d.bin' % i)), str(stop)]))
            time.sleep(4)
            got = [(raw / ('way%d.bin' % i)).stat().st_size for i in range(n)]
            if min(got) < 100 * o['units']:                # a look at 1000 units has 16 KB
                raise RuntimeError('tracer.lpr sees no units: %s bytes' % got)
        for i, c in enumerate(copies):
            if int(sleep[i]) > 30:
                commands(c, 'SetCadencerSleepLength(%s);' % sleep[i])
        jobs = [weak.limit(copies[i].pid, percent, k) for i, percent, k in weak.parse(o['weak'])]
        meta['weak'] = [len(jobs), sleep]
        meta['view'] = [commands(c, camera.QUAD).get('q') for c in copies]     # what each copy sees: corners on the ground
        battle(copies, o, plan(o, players, teams, sites), meta, mark)
        if squads:
            counted.append(probe.packages(0)[0])
        time.sleep(o['calm'])
        mark('end')
        if squads:
            squads.stop = True
            squads.join(30)
            squads.ask()
            (raw / 'squads.json').write_text(json.dumps(squads.rows))
            now, got = probe.packages(probe.packages(0)[0] - counted[0])      # the packages of the host since the battle began
            k = len(got) - (now - counted[1])
            (raw / 'sent.json').write_text(json.dumps({'battle': formation.sent([x[14:] for x in got[:k]]),
                                                       'after': formation.sent([x[14:] for x in got[k:]])}))
        if views:
            views.stop = True
            views.join(12)
            (raw / 'camera.json').write_text(json.dumps({'names': views.names, 'rows': views.rows, 'rhythm': views.rhythm}))
        meta['view_end'] = [commands(c, camera.QUAD).get('q') for c in copies]
        meta['facts_end'], meta['players_end'] = facts(copies), facts(copies, S.ENDING)
        if o['surrender']:                                 # the second team gives up, one after the other
            for p in range(players):
                if teams[p] == 2:
                    commands(copies[p], economy.SURRENDER)
                    time.sleep(2)
            time.sleep(10)
            meta['players_over'] = facts(copies, S.ENDING)
        if o['replay']:                                    # the pause for it is longer than a halt that is noted
            boxes.stop = True
        if o['verify'] or o['replay']:                     # the script's list of the paused game, for matchdata.verify
            got, _, _ = net.objects(copies, resume=False)
            time.sleep(2.5)
            (raw / 'verify.json').write_text(json.dumps([[p, gt, objs] for p, gt, objs, _ in got]))
        if o['replay']:                                    # of the paused game, for playback.py
            meta['replay saved in, s'] = [playback.save(c, commands, raw / ('rec%d.rep' % i)) for i, c in enumerate(copies)]
            say('   replays saved in', meta['replay saved in, s'], 's')
        meta['types'] += commands(copies[0], S.TYPES)['types']
        for l_ in logs:
            while l_.update():
                pass
        meta['logs'] = [dict(l_.count, size=l_.size()) for l_ in logs]
        for i, l_ in enumerate(logs):                      # the next match writes new ones
            shutil.copy2(l_.path, raw / ('log%d.txt' % i))
        with open(logs[0].path, 'rb') as f:                # what the protections of a port host did
            meta['guard'] = [x[-300:] for x in f.read().decode('latin-1').splitlines() if "SyncGuard" in x][-17:]
        meta['log_first'] = [{k: [t for _, t in v[:3]] for k, v in l_.first.items()} for l_ in logs]
    except Exception as e:
        import traceback
        meta['failed'] = repr(e)
        traceback.print_exc()
    finally:
        meta['alive'] = [c.alive() for c in copies]
        meta['stands'] = standing(copies) if 'game' in meta['marks'] else None
        stop.write_text('')
        if boxes:
            boxes.stop = True
            meta['boxes'] = boxes.found
        if clock:
            clock.stop = True
            (raw / 'clock.json').write_text(json.dumps(clock.rows))
        memory.stop = True
        meta['memory'], meta['memory short'] = memory.rows, memory.low
        meta['checksums'] = [checksums(c) for c in copies]
        time.sleep(1.5)
        (WORK / 'held.json').write_text(json.dumps([[c.i, str(c.exe), c.relay, c.pid, o['gamemod'], o['out']] for c in copies]) if o['hold'] else '[]')
        for c in copies:
            if c.alive() and not o['hold']:
                c.p.kill()
        for i in range(0 if o['hold'] else n):             # held copies keep their lines
            (raw / ('relay%d.jsonl.stop' % i)).write_text('')
        for h in helpers[sum(map(bool, line)) if o['hold'] else 0:]:
            try:
                h.wait(6)
            except subprocess.TimeoutExpired:
                h.kill()
        (raw / 'meta.json').write_text(json.dumps(meta))
    return raw


def checksums(copy):
    """what the copy told the server of its data (one line of its log for each game), and the first line that names a mod"""
    log = desync.Logs(copy).path
    t = log.read_bytes().decode('latin-1') if log else ''
    return sorted(set(re.findall(r'PublicSrvSendChecksum\((\w+)\)', t))) + re.findall(r'MapStart: build=\S+ version=\d+ checksum=\S+', t)[:1]


def standing(copies):
    """the copies whose game time does not move any more"""
    ps = [Probe(c) if c.alive() else None for c in copies]
    a = [p and p.time() for p in ps]
    time.sleep(1.5)
    return [i for i, p in enumerate(ps) if not p or p.time() == a[i]]


def facts(copies, code=S.FACTS):
    out = [None] * len(copies)

    def one(i):
        try:
            out[i] = commands(copies[i], code)
        except (TimeoutError, RuntimeError) as e:
            say('   copy', i, 'gives no answer:', e)
    th = [threading.Thread(target=one, args=(i,)) for i in range(len(copies))]
    [t.start() for t in th]
    [t.join() for t in th]
    return out


PEASANT = {'pol': 'peapol', 'rus': 'pearus', 'fra': 'peaeng', 'aus': 'peaaus', 'tur': 'peatur', 'swe': 'peaeng'}


def build(copies, o, players, teams, starts, ids, meta):
    """a base for every player, 50 from the middle: castle, barracks, stable, houses, towers, palisade with a gate"""
    host, sites = copies[0], []
    for p in range(players):
        side = -1 if teams[p] == 1 else 1
        mates = [q for q in range(players) if teams[q] == teams[p]]
        s = {'ux': float(side), 'uz': 0.0, 'side': (mates.index(p) - (len(mates) - 1) / 2) * 62 * side}
        s['x'], s['z'] = (siege.FROM_MIDDLE if o['siege'] else 56.0) * side, s['side'] * side
        nation = o['nations'][p]
        cid = S.NATIONS[nation][0]
        com = {'rus': 'rus', 'tur': 'tur'}.get(nation, 'eur')
        if o['mass']:                                      # every player for himself, in a triangle
            s['side'] = mass.side(p) * side
            s['z'] = s['side'] * side
        s['pea'], s['bui'] = PEASANT[nation], {}
        for kind, dx, dz, r in (('cen', 4, 0, 5), ('bar', 6, 14, 4), ('sta', 6, -14, 4), ('dip', 16, 8, 4),
                                ('hou', 14, -6, 3), ('hou', 18, -12, 3), ('tow', -4, 9, 2), ('tow', -4, -9, 2)):
            a = commands(host, S.building(p, cid, (com if kind == 'tow' else nation) + kind, s['x'] + dx * side, s['z'] + dz, r))
            if 'uid' in a:
                s['bui'].setdefault(kind, []).append((int(a['uid']), float(a['x']), float(a['z'])))
            else:
                say('   no place for', nation + kind)
        if 'cen' not in s['bui']:
            raise RuntimeError('no castle for player %d' % p)
        s['castle'] = s['bui']['cen'][0][0]
        if o['mass']:
            mass.build(commands, host, p, nation, s, say)
        if o['siege']:                                     # drawn on the player's own copy
            s['across'] = 9 if len(mates) > 1 else 18
            s['gx'], s['gz'], s['dx'], s['dz'] = s['x'] + (siege.RINGS[1][0] - 3) * side, s['z'], 0.0, 1.0
            s['wall'] = [commands(copies[p], siege.ring(p, cid, s, r), 90).get('n') for r in siege.RINGS]
            sites.append(s)
            say('   base', p, nation, 'castle', s['bui']['cen'][0], {k: len(v) for k, v in s['bui'].items()}, 'rings', s['wall'])
            continue
        # the palisade stands across the way of the armies: it is built along x, so the gate is passed along z
        s['gx'], s['gz'], s['dx'], s['dz'] = s['x'] - 20 * side + .5, s['z'] + .5, 0.0, 1.0
        x0 = int(s['gx']) - 9
        a = commands(host, S.palisade(p, cid, x0, x0 + 7, int(s['z'])))
        b = commands(host, S.palisade(p, cid, x0 + 11, x0 + 18, int(s['z'])))
        g = commands(host, S.palisade(p, cid, int(s['gx']), int(s['gx']), int(s['z']), 14))
        f = commands(host, S.finish_walls(p))
        s['wall'] = [a.get('wall'), b.get('wall'), g.get('wall'), f.get('n')]
        sites.append(s)
        say('   base', p, nation, 'castle', s['bui']['cen'][0], {k: len(v) for k, v in s['bui'].items()}, 'wall', s['wall'])
    meta['sites'] = sites
    if o['siege']:
        time.sleep(4)
        done = [commands(host, S.finish_walls(p)).get('n') for p in range(players)]
        time.sleep(3)
        got = [[commands(copies[p], siege.make_gates(p, [siege.at(s, *g) for g in r[4]])).get('n') for r in siege.RINGS]
               for p, s in enumerate(sites)]
        time.sleep(15)                                     # the time of the upgrade
        meta['rings'] = {'pieces': done, 'gates asked for': got, 'gates finished': [
            commands(host, S.finish_walls(p)).get('n') for p in range(players)]}
        say('   rings', meta['rings'])
    return sites


def no_line(raw, line):
    """the copies that should have a relay and moved no byte through it"""
    return [i for i, x in enumerate(line) if x and not relay.moved(raw / ('relay%d.jsonl' % i))]


def crowd(copies, o, players, sites, meta):
    """the armies, some 200 men in one call; then the squads, each player with the button of its own copy"""
    if o['mass']:
        return mass.crowd(commands, copies, o, players, sites, meta, say)
    host, cost = copies[0], []
    if o['gates']:
        gates.crowd(commands, copies, o, players, meta, say)
    for p in range(0 if o['gates'] else players):
        army, dist, left = S.army(o['nations'][p], o['units']), 10 if o['siege'] else 14, o['units']
        while left > 20 and dist < (siege.FROM_MIDDLE - 23 if o['siege'] else 60):
            spots = place(sites[p], army, dist)
            for k in range(0, len(spots), 5):
                t = time.time()
                a = commands(host, S.spawn(p, o['nations'][p], spots[k:k + 5]))
                left -= int(a['made'])
                cost.append((int(a['made']), round(time.time() - t, 3)))
                if left <= 0:
                    break
            dist += 5.2 * (len(spots) // sites[p].get('across', 9) + 1)
            army = S.army(o['nations'][p], max(left, 40))
        say('   player', p, 'has', o['units'] - left, 'units')
    for p in range(players if o['economy'] else 0):        # 15 in a block, between the castle and the barracks
        s, n = sites[p], int(o['economy'])
        a = [commands(host, S.spawn(p, o['nations'][p], [(s['x'] - 6 * s['ux'] + 3 * (k % 2), s['z'] - 8 + 4 * (k // 2),
                                                          [(s['pea'], min(15, n - 15 * k), 5, .5)])])) for k in range((n + 14) // 15)]
        say('   player', p, 'has', sum(int(x['made']) for x in a), 'peasants')
    meta['cost']['spawn'] = cost
    time.sleep(3)
    if o['loose']:
        return

    def squads(p):
        cid, pike, shot, officer, drummer, horse = S.NATIONS[o['nations'][p]]
        for _ in range(12):
            a = commands(copies[p], S.make_squads(p, pike, shot, officer, 6))
            made.append((p, int(a['made'])))
            if a['made'] == '0':
                break
            time.sleep(.3)
    made = []
    th = [threading.Thread(target=squads, args=(p,)) for p in range(players)]
    [t.start() for t in th]
    [t.join() for t in th]
    meta['squads'] = [sum(n for q, n in made if q == p) for p in range(players)]
    say('   squads', meta['squads'])
    time.sleep(2)


def battle(copies, o, orders, meta, mark):
    """gives the orders at their game times; one thread per copy, so a slow copy does not hold up the others"""
    probe = Probe(copies[0])
    g0 = probe.time()
    mark('battle')
    meta['g0'] = g0
    done, lines, limit = [], threading.Lock(), time.time() + 3 * o['seconds'] + 60
    T = o['seconds'] * 1.4

    def hand_many(i):
        """the same for many orders: what is due goes over in one command"""
        mine = [x for x in orders if x[1] == i]
        while mine:
            while probe.time() - g0 < mine[0][0]:
                if time.time() > limit or not copies[i].alive():
                    return
                time.sleep(.02)
            g, now = probe.time() - g0, [mine.pop(0)]
            while mine and mine[0][0] <= g and len(now) < 8 and 'facts' not in (mine[0][2], now[0][2]):
                now.append(mine.pop(0))
            a = time.time()
            try:
                r = commands(copies[i], now[0][3] if now[0][2] == 'facts' else siege.batch([x[3] for x in now]), timeout=45)
            except (TimeoutError, RuntimeError) as e:
                r = {'error': repr(e)}
            r.pop('t', None)
            got = [r] if now[0][2] == 'facts' else [dict(x.split('=', 1) for x in y.split(',') if '=' in x)
                                                    for y in r.get('all', '').split('#')[:len(now)]]
            if len(got) < len(now):                        # an exception in one of them, or no answer
                got = [dict(r)] * len(now)
            with lines:
                done.extend({'plan': round(x[0], 2), 'copy': i, 'kind': x[2], 'a': a, 'b': time.time(), 'r': y}
                            for x, y in zip(now, got))

    def hand(i):
        for t, c, kind, code in orders:
            if c != i:
                continue
            while probe.time() - g0 < t:
                if time.time() > limit or not copies[i].alive():
                    return
                time.sleep(.02)
            a, r = time.time(), None
            try:
                r = commands(copies[i], code, timeout=45)
            except (TimeoutError, RuntimeError) as e:
                r = {'error': repr(e)}
            r.pop('t', None)
            with lines:
                done.append({'plan': round(t, 2), 'copy': i, 'kind': kind, 'a': a, 'b': time.time(), 'r': r})
    def stall(at, seconds, i=0):
        """the program of copy I stands still for a while, as in a long load or behind another window"""
        while probe.time() - g0 < at and time.time() < limit:
            time.sleep(.02)
        x = psutil.Process(copies[i].pid)
        x.suspend()
        time.sleep(seconds)
        x.resume()
        with lines:
            meta.setdefault('stalls', []).append([i, at, seconds])
        say('   copy', i, 'stood still for', seconds, 's at game time', at)
    import psutil
    for a in filter(None, o['stall'].split(',')):
        threading.Thread(target=stall, args=[float(x) for x in a.split(':')[:2]] + [int(x) for x in a.split(':')[2:]], daemon=True).start()
    th = [threading.Thread(target=hand_many if o['siege'] or o['gates'] else hand, args=(i,), daemon=True) for i in range(len(copies))]
    [t.start() for t in th]
    load = Load()
    moved = [0, time.time()]
    cpu, last, own, meta['other copies'] = [], 0, {c.pid for c in copies}, []
    while time.time() < limit and any(t.is_alive() for t in th):
        time.sleep(1)
        g = probe.time() - g0
        if g != moved[0]:
            moved = [g, time.time()]
        elif time.time() - moved[1] > 40:                  # the box or the stop is noted by then
            limit = 0
            meta['orders'], meta['cpu'], meta['planned'] = done, cpu, len(orders)
            mark('calm')
            raise RuntimeError('the host stands at %.1f of %.0f' % (g, T))
        if g >= T and 'calm' not in meta['marks']:
            mark('calm')
        try:
            cpu.append(load.now())
        except psutil.Error:
            break
        if time.time() - last > 20:
            last = time.time()
            meta['other copies'].append(sum(x.info['name'].startswith('OC3') and x.pid not in own
                                            for x in psutil.process_iter(['name'])))
            if games():                                    # the match goes on, but its times are worth less
                meta.setdefault('somebody played, game time', []).append(round(g))
            say('   game time %.0f of %.0f, processor %.0f %%, orders given %d' % (g, T, cpu[-1] or 0, len(done)))
    if 'calm' not in meta['marks']:
        mark('calm')
    meta['orders'], meta['cpu'], meta['planned'] = done, cpu, len(orders)


def options(a):
    o = {'exe': 'original,original', 'teams': '1x1', 'units': 2000, 'seconds': 120, 'seed': 1, 'line': 'lan', 'out': 'test',
         'nations': '', 'pace': 1.0, 'calm': 30, 'boxwait': 3.0, 'behind': '', 'port': 31777, 'verify': 0, 'hold': 0, 'economy': 0, 'surrender': 0, 'siege': 0, 'room': '', 'weak': '', 'camera': '', 'loose': 0, 'edge': 0, 'squadlook': 0, 'mass': 0, 'gates': 0, 'loadstall': '', 'replay': 0, 'stall': '', 'sleep': '', 'keep': 0, 'av': 1, 'sync': 'none', 'syncall': 0, 'reserve': 0.2,
         'ways': 0, 'without': '', 'mod': '', 'gamemod': '', 'thread': 1}
    if len(a) % 2:
        raise SystemExit('options are pairs: --name value')
    for k, v in zip(a[::2], a[1::2]):
        k = k.lstrip('-')
        if k not in o:
            raise SystemExit('unknown option --%s, there are: %s' % (k, ', '.join('--' + x for x in o)))
        o[k] = type(o[k])(v)
    o['exe'] = o['exe'].split(',')
    o['without'] = syncmod.names(o['without'] or o['mod'])
    if o['mass'] and not (o['siege'] and mass.alone([i for i, x in enumerate(o['teams'].split('x')) for _ in range(int(x))])):
        raise SystemExit('--mass needs --siege 1 and --teams 1x1x1')
    o['nations'] = (o['nations'].split(',') if o['nations'] else []) + 2 * list(NATIONS)
    return o


def held(a):
    """--hold 1 leaves the copies running for trying script code: match.py do I <file>, match.py stop"""
    cs, rows = [], json.loads((WORK / 'held.json').read_text())
    if rows and rows[0][4:] and rows[0][4]:
        with_gamemod(rows[0][4])
    for i, exe, relay, pid, *_ in rows:
        c = Copy(i, exe, relay)
        c.pid = pid
        cs.append(c)
    if a[0] == 'stop':
        for c in cs:
            if c.alive():
                subprocess.run(['taskkill', '/PID', str(c.pid), '/F'], capture_output=True)
        for c in cs:
            if c.relay:
                (RAW / ('m-' + rows[0][5]) / ('relay%d.jsonl.stop' % c.i)).write_text('')
        (WORK / 'held.json').write_text('[]')
        say('lock:', lock('free'))
        return 0
    say(cs[int(a[1])].command(Path(a[2]).read_text(), timeout=15))
    return 0


def main(a):
    if a[:1] in (['do'], ['stop']):
        return held(a)
    o = options(a)
    if o['without']:
        without(o['without'])
    if o['gamemod']:
        with_gamemod(o['gamemod'], bool(o['replay'] or o['hold']))
    net.SETTINGS = tuple((k, str(bool(o['thread'])) if k == 'UseMultithreadedMode' else v) for k, v in net.SETTINGS)
    wait_for_players()
    got = lock('take', 6 + int(o['seconds'] / 20))
    say('lock:', got)
    if got != 'taken':
        return 1
    try:
        raw = play(o)
    finally:
        if not o['hold']:
            say('lock:', lock('free'))
    import matchdata
    r = matchdata.summary(raw)
    RESULTS.mkdir(exist_ok=True)
    (RESULTS / (o['out'] + '.json')).write_text(json.dumps(r, indent=1) + '\n')
    matchdata.show(r)
    if any(x.get('exception') for x in r.get('logs') or []):
        say('EXCEPTION in the log of a copy: everything stays in', raw.name)
        return 3
    if not o['keep']:                                      # 10 MB a minute for each copy; the series stays
        for f in raw.glob('look*.bin'):
            f.unlink()
    return 0


if __name__ == '__main__':
    sys.exit(main(sys.argv[1:]))
