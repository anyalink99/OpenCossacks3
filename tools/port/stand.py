"""The visual test stand: one visible test copy of the game (CossacksTest.exe, the test profile), driven by
commands without fixed waits, and the frames that reach the SCREEN counted.

The game's own counters count the frames it hands to SwapBuffers and its own screenshots read the back buffer:
neither sees a screen that stopped changing. The stand starts the game with OC3_FRAME_MARKER=1: each frame
then carries its number in an 8x8 square in the top left corner of the window (port/diag/OC3FrameMarker.pas),
and the stand reads that square from the screen as often as the screen allows (once per refresh).

Every measurement first brings the game to the front and checks that the points it reads are the game's own
window; otherwise it says so and counts nothing (another window over the game, or the game in the background,
where it pauses as the original does).

  stand.py start [Key=Value ...]   start (or restart) the test copy; profile.cfg keys, default 1024x768 (the
                                   game may maximize it); returns when the main menu is drawn
  stand.py editor                  open the editor from the main menu; returns when the editor is drawn
  stand.py fps [seconds]           frames per second on the screen
  stand.py measure [exe ...]       for each build (default the current one): start, fps of the main menu,
                                   editor, fps of the editor, close; one line each
  stand.py build <commit> ...      build commits of the port in the worktree ../oc3-bisect, with the frame
                                   marker put in, as .local/port/bisect/<commit>.exe
  stand.py check [name]            the screen of the window against the game's own frame (PNGs of both in
                                   .local/port/stand/)
  stand.py size [W H]              the drawing area to W x H (a window, not maximized); no size: maximized
  stand.py shot [name]             the game's own frame as .local/port/stand/<name>.png
  stand.py cmd <line>              a raw logs/diagtest.txt command (click:x,y, key:esc, script:..., ...)
  stand.py quit                    close the test copy

STAND_EXE=<path> makes start run another build (its copy as CossacksTest.exe)."""
import ctypes
import ctypes.wintypes as wt
import os
import shutil
import struct
import subprocess
import sys
import time
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
import run  # noqa: E402

ROOT = Path(__file__).resolve().parents[2]
GAME = ROOT / '.local' / 'port' / 'game'
OUT = ROOT / '.local' / 'port' / 'stand'
BISECT = ROOT / '.local' / 'port' / 'bisect'
WORKTREE = ROOT.parent / 'oc3-bisect'
EXE = run.QUIET_NAME + '.exe'
u32 = ctypes.windll.user32
g32 = ctypes.windll.gdi32
k32 = ctypes.windll.kernel32
u32.SetProcessDPIAware()
u32.WindowFromPoint.argtypes = [wt.POINT]
u32.WindowFromPoint.restype = wt.HWND
u32.GetAncestor.restype = wt.HWND
u32.GetForegroundWindow.restype = wt.HWND
T0 = time.time()


def say(*a):
    print('%5.1fs' % (time.time() - T0), *a, flush=True)


# ---------------------------------------------------------------------------------------------- the game

def pid_of():
    out = subprocess.run(['tasklist', '/FO', 'CSV', '/NH'], capture_output=True, text=True).stdout
    p = [int(line.split('","')[1]) for line in out.splitlines() if line.lower().startswith('"%s"' % EXE.lower())]
    return p[0] if p else 0


def windows(pid):
    """(main window, drawing window) of the game"""
    cb_t = ctypes.WINFUNCTYPE(ctypes.c_bool, wt.HWND, wt.LPARAM)
    tops, views = [], []

    def child(h, _):
        c = ctypes.create_unicode_buffer(64)
        u32.GetClassNameW(h, c, 64)
        r = wt.RECT()
        u32.GetClientRect(h, ctypes.byref(r))
        # the drawing window: its class (OSWSceneViewer; earlier builds registered another name) or the largest
        views.append((c.value == 'OSWSceneViewer', r.right * r.bottom, h))
        return True

    def top(h, _):
        q = wt.DWORD()
        u32.GetWindowThreadProcessId(h, ctypes.byref(q))
        r = wt.RECT()
        u32.GetWindowRect(h, ctypes.byref(r))
        if q.value == pid and u32.IsWindowVisible(h) and r.right - r.left > 300:
            tops.append(h)
        return True
    u32.EnumWindows(cb_t(top), 0)
    for t in tops:
        views.clear()
        u32.EnumChildWindows(t, cb_t(child), 0)
        if views:
            return t, max(views)[2]
    return (tops[0] if tops else 0), 0


def command(line, timeout=10):
    """a diagtest.txt command; True once the game has taken it"""
    return run.game_command(GAME, line, timeout)


def session_log(pid):
    f = sorted((GAME / 'logs').glob('session_*_%d.log' % pid))
    return f[-1] if f else None


# ---------------------------------------------------------------------------------------------- pictures

class Image:
    def __init__(self, w, h, bgra):
        self.w, self.h, self.d = w, h, bgra

    def px(self, x, y):
        i = (y * self.w + x) * 4
        return self.d[i + 2], self.d[i + 1], self.d[i]

    def grid(self, n=24):
        return [self.px(int(self.w * (i + .5) / n), int(self.h * (j + .5) / n)) for j in range(n) for i in range(n)]

    def save(self, path):
        run.png(path, self.w, self.h, self.d)


def screen_image(view):
    """the screen inside the drawing window's client area"""
    r = wt.RECT()
    u32.GetClientRect(view, ctypes.byref(r))
    p = wt.POINT(0, 0)
    u32.ClientToScreen(view, ctypes.byref(p))
    w, h = r.right, r.bottom
    sdc = u32.GetDC(0)
    mdc = g32.CreateCompatibleDC(sdc)
    bmp = g32.CreateCompatibleBitmap(sdc, w, h)
    g32.SelectObject(mdc, bmp)
    g32.BitBlt(mdc, 0, 0, w, h, sdc, p.x, p.y, 0x00CC0020)
    bi = run.BITMAPINFOHEADER(ctypes.sizeof(run.BITMAPINFOHEADER), w, -h, 1, 32, 0, 0, 0, 0, 0, 0)
    buf = (ctypes.c_ubyte * (w * h * 4))()
    g32.GetDIBits(mdc, bmp, 0, h, buf, ctypes.byref(bi), 0)
    g32.DeleteObject(bmp)
    g32.DeleteDC(mdc)
    u32.ReleaseDC(0, sdc)
    return Image(w, h, bytes(buf))


def read_bmp(path):
    d = path.read_bytes()
    off, = struct.unpack_from('<I', d, 10)
    w, h, _, bpp = struct.unpack_from('<iiHH', d, 18)
    step = bpp // 8
    stride = (w * step + 3) & ~3
    out = bytearray(w * abs(h) * 4)
    for y in range(abs(h)):
        src = off + (abs(h) - 1 - y if h > 0 else y) * stride
        row = d[src:src + w * step]
        o = y * w * 4
        if step == 4:
            out[o:o + w * 4] = row
        else:
            out[o:o + w * 4:4] = row[0::3]
            out[o + 1:o + w * 4:4] = row[1::3]
            out[o + 2:o + w * 4:4] = row[2::3]
    return Image(w, abs(h), bytes(out))


def game_image(name='frame'):
    """the game's own frame (OpenGL read-back), None if the game does not answer"""
    bmp = GAME / 'logs' / ('stand-%s.bmp' % name)
    bmp.unlink(missing_ok=True)
    if not command('shot:logs\\stand-%s.bmp' % name):
        return None
    t = time.time()
    while time.time() - t < 5:
        if bmp.exists() and bmp.stat().st_size > 54:
            try:
                return read_bmp(bmp)
            except (OSError, struct.error):
                pass
        time.sleep(0.05)
    return None


def difference(a, b):
    ga, gb = a.grid(), b.grid()
    return sum(abs(x[0] - y[0]) + abs(x[1] - y[1]) + abs(x[2] - y[2]) for x, y in zip(ga, gb)) / len(ga)


def brightness(img):
    g = img.grid()
    return sum(sum(c) for c in g) / len(g)


def green(img):
    """share of the picture that is the grass of an empty editor map"""
    g = img.grid()
    return sum(1 for r, gg, b in g if gg > r and gg > b + 15) / len(g)


# ---------------------------------------------------------------------------------------------- the screen

def bring_front(top):
    """the game's window to the front (Windows lets a background program do so only through the input of the
    thread that has the foreground)"""
    if u32.GetForegroundWindow() == top:
        return True
    fg = u32.GetForegroundWindow()
    me = k32.GetCurrentThreadId()
    other = u32.GetWindowThreadProcessId(fg, None) if fg else 0
    if other and other != me:
        u32.AttachThreadInput(me, other, True)
    u32.ShowWindow(top, 9 if u32.IsIconic(top) else 5)
    u32.BringWindowToTop(top)
    u32.SetForegroundWindow(top)
    if other and other != me:
        u32.AttachThreadInput(me, other, False)
    t = time.time()
    while time.time() - t < 1 and u32.GetForegroundWindow() != top:
        time.sleep(0.05)
    return u32.GetForegroundWindow() == top


def obstruction(top, points):
    """'' if the game has the foreground and each screen point shows its window, otherwise what is wrong"""
    if u32.GetForegroundWindow() != top:
        return 'the game is not in front'
    for p in points:
        h = u32.WindowFromPoint(p)
        if not h or u32.GetAncestor(h, 2) != top:      # GA_ROOT
            c = ctypes.create_unicode_buffer(64)
            u32.GetClassNameW(u32.GetAncestor(h, 2) if h else 0, c, 64)
            return 'another window over the game at %d,%d (%s)' % (p.x, p.y, c.value or '?')
    return ''


def refresh_rate():
    dc = u32.GetDC(0)
    hz = g32.GetDeviceCaps(dc, 116)                    # VREFRESH
    u32.ReleaseDC(0, dc)
    return hz


def screen_fps(seconds=2.0):
    """(frames per second on the screen, problem): the different frame numbers the marker shows on the screen;
    None and the problem if the measurement cannot be trusted"""
    pid = pid_of()
    top, view = windows(pid) if pid else (0, 0)
    if not view:
        return None, 'no game window'
    bring_front(top)
    time.sleep(0.3)                                    # the frames after a return to the front
    p = wt.POINT(3, 3)
    u32.ClientToScreen(view, ctypes.byref(p))
    r = wt.RECT()
    u32.GetClientRect(view, ctypes.byref(r))
    c = wt.POINT(r.right // 2, r.bottom // 2)
    u32.ClientToScreen(view, ctypes.byref(c))
    why = obstruction(top, [p, c])
    if why:
        return None, why
    sdc = u32.GetDC(0)
    seen, samples, other = set(), 0, 0
    end = time.perf_counter() + seconds
    while time.perf_counter() < end:
        v = g32.GetPixel(sdc, p.x, p.y)               # 0x00BBGGRR
        samples += 1
        if (v >> 16) & 0xFF == 0xFF:
            seen.add(v & 0xFFFF)
        else:
            other += 1
    u32.ReleaseDC(0, sdc)
    why = obstruction(top, [p, c])
    if why:
        return None, why + ' (during the measurement)'
    if other == samples:
        return 0.0, 'no marker on the screen at all (a build without it, or nothing shown since the start)'
    return len(seen) / seconds, ''


def fps_text(seconds):
    f, why = screen_fps(seconds)
    hz = refresh_rate()
    if f is None:
        return 'NOT MEASURED: ' + why
    return '%3.0f frames/s on the screen (refresh %d Hz)%s' % (f, hz, '; ' + why if why else '')


# ---------------------------------------------------------------------------------------------- commands

def quit_game():
    pid = pid_of()
    if not pid:
        return
    command('quit', 5)
    t = time.time()
    while pid_of() == pid and time.time() - t < 15:
        time.sleep(0.2)
    if pid_of() == pid:                                # our own test copy only, by its pid
        subprocess.run(['taskkill', '/PID', str(pid), '/F'], capture_output=True)
        while pid_of() == pid:
            time.sleep(0.1)
    say('closed', pid)


def start(keys, exe=None):
    quit_game()
    run.prepare_quiet(GAME, True, False, 0, True)
    over = {'Width': '1024', 'Height': '768'}
    over.update(dict(k.split('=', 1) for k in keys))
    prof = Path(os.environ['USERPROFILE']) / 'Documents' / run.QUIET_PROFILE
    for cfg in prof.glob('profiles/*/profile.cfg'):
        t = cfg.read_text(encoding='latin-1')
        for k, v in over.items():
            t = run.set_key(t, k, v)
        cfg.write_text(t, encoding='latin-1')
    (GAME / 'logs' / 'diagtest.txt').unlink(missing_ok=True)
    for _ in range(50):                                # the exe of a closed copy stays locked for a moment
        try:
            (GAME / EXE).unlink(missing_ok=True)
            break
        except PermissionError:
            time.sleep(0.1)
    shutil.copy2(exe or os.environ.get('STAND_EXE') or GAME / (run.GAME_NAME + '.exe'), GAME / EXE)
    env = dict(os.environ, OC3_FRAME_MARKER='1')
    # its own process group, away from this command's job: the game outlives the command that started it
    p = subprocess.Popen([str(GAME / EXE)], cwd=str(GAME), env=env, creationflags=0x00000200 | 0x01000000)
    say('started', p.pid, ' '.join('%s=%s' % kv for kv in over.items()))
    while True:                                        # the command poll starts at the end of the start-up
        if p.poll() is not None:
            say('the game ended, code', p.returncode)
            return False
        log = session_log(p.pid)
        if log and 'test errors on Ctrl+Shift' in log.read_text(encoding='latin-1', errors='replace'):
            break
        time.sleep(0.1)
    say('start-up done')
    t = time.time()
    while time.time() - t < 60:                        # the main menu: a frame that is not black any more
        img = game_image('start')
        if img is not None and brightness(img) > 25:
            say('main menu drawn')
            return True
        time.sleep(0.2)
    say('no main menu after 60 s')
    return False


def editor():
    if not pid_of():
        say('no test copy running')
        return False
    script = GAME / 'logs' / 'stand-editor.script'
    script.write_text("_gui_SendTagToState('EventMainMenu', 107);\n", encoding='latin-1')
    command('script:logs\\stand-editor.script')
    t = time.time()
    while time.time() - t < 60:
        img = game_image('editor')
        if img is not None and green(img) > 0.5:
            say('editor drawn')
            return True
        time.sleep(0.3)
    say('no editor after 60 s')
    return False


def wait_view(pid, timeout=5):
    """the client rectangle of the drawing window once it has a size (the game makes a new drawing window when
    its window changes size)"""
    t = time.time()
    r = wt.RECT()
    while time.time() - t < timeout:
        time.sleep(0.2)
        _, view = windows(pid)
        if view and u32.GetClientRect(view, ctypes.byref(r)) and r.right and r.bottom:
            break
    return r


def size(w=0, h=0):
    """the drawing area to w x h pixels (the window restored and sized to fit it); 0: the window maximized"""
    pid = pid_of()
    top, view = windows(pid) if pid else (0, 0)
    if not view:
        say('no game window')
        return False
    if not w:
        u32.ShowWindow(top, 3)                         # SW_MAXIMIZE
    else:
        u32.ShowWindow(top, 9)                         # SW_RESTORE
        for _ in range(4):                             # the frame around the drawing area: size, look, size again
            vr = wait_view(pid)
            wr = wt.RECT()
            u32.GetWindowRect(top, ctypes.byref(wr))
            dw, dh = w - vr.right, h - vr.bottom
            if not dw and not dh:
                break
            u32.SetWindowPos(top, 0, 20, 20, wr.right - wr.left + dw, wr.bottom - wr.top + dh, 0x0014)
    bring_front(top)
    wait_view(pid)
    _, view = windows(pid)
    r = wt.RECT()
    u32.GetClientRect(view, ctypes.byref(r))
    say('drawing area %dx%d' % (r.right, r.bottom))
    return True


def shot(name='shot'):
    img = game_image(name)
    if img is None:
        say('the game does not answer')
        return None
    OUT.mkdir(parents=True, exist_ok=True)
    img.save(OUT / (name + '.png'))
    say('saved', OUT / (name + '.png'), '%dx%d' % (img.w, img.h))
    return img


def check(name='check'):
    pid = pid_of()
    _, view = windows(pid) if pid else (0, 0)
    if not view:
        say('no game window')
        return None
    game = game_image(name)
    scr = screen_image(view)
    if game is None:
        say('the game does not answer (no frame in 5 s)')
        return None
    d = difference(scr, game)
    OUT.mkdir(parents=True, exist_ok=True)
    scr.save(OUT / (name + '-screen.png'))
    game.save(OUT / (name + '-game.png'))
    say('screen vs game frame: %.0f (%s); screen %dx%d, frame %dx%d' % (
        d, 'same' if d < 40 else 'DIFFERENT', scr.w, scr.h, game.w, game.h))
    return d


def measure(exe=None, label=''):
    t = time.time()
    if not start([], exe):
        print(label, 'did not start', flush=True)
        return
    menu = fps_text(2)
    ed = fps_text(3) if editor() else 'no editor'
    quit_game()
    print('%-12s menu: %s | editor: %s  [%.0f s]' % (label, menu, ed, time.time() - t), flush=True)


def build(commits):
    """port commits built in the worktree with the frame marker put in (older builds have no marker)"""
    if not WORKTREE.exists():
        subprocess.run(['git', 'worktree', 'add', '--detach', str(WORKTREE), 'HEAD'], cwd=ROOT, check=True)
    fpc = WORKTREE / '.local' / 'fpc64'
    if not fpc.exists():
        fpc.parent.mkdir(parents=True, exist_ok=True)
        subprocess.run(['cmd', '/c', 'mklink', '/J', str(fpc), str(ROOT / '.local' / 'fpc64')], check=True,
                       capture_output=True)
    BISECT.mkdir(parents=True, exist_ok=True)
    for c in commits:
        git = lambda *a: subprocess.run(['git', *a], cwd=WORKTREE, capture_output=True, text=True)  # noqa: E731
        git('checkout', '--', '.')
        git('clean', '-fq', 'port')
        if git('checkout', '-q', '--detach', c).returncode:
            say(c, 'no such commit')
            continue
        h = git('rev-parse', '--short=9', 'HEAD').stdout.strip()
        unit = WORKTREE / 'port' / 'diag' / 'OC3FrameMarker.pas'
        if not unit.exists():
            shutil.copy2(ROOT / 'port' / 'diag' / 'OC3FrameMarker.pas', unit)
        ctx = WORKTREE / 'port' / 'game' / 'OSWWin32Context.pas'
        t = ctx.read_text(encoding='latin-1')
        if 'FrameMarkerPaint' not in t:
            t = t.replace('uses OSWOpenGL, OC3Diag', 'uses OSWOpenGL, OC3FrameMarker, OC3Diag', 1)
            t = t.replace('    Windows.SwapBuffers(FDC);',
                          '    OC3FrameMarker.FrameMarkerPaint(FDC);\n    Windows.SwapBuffers(FDC);', 1)
            ctx.write_text(t, encoding='latin-1')
        for d in ('dbg-win32', 'gen', 'bin-win32'):
            shutil.rmtree(WORKTREE / '.local' / 'port' / d, ignore_errors=True)
        prog = 'OpenCossacks3' if (WORKTREE / 'port' / 'OpenCossacks3.lpr').exists() else 'Cossacks'   # older commits
        r = subprocess.run([sys.executable, 'tools/port/build.py', '--program', prog + '.lpr', '--target', 'win32',
                            '--out', 'dbg', '--debug'], cwd=WORKTREE, capture_output=True, text=True)
        last = (r.stdout.strip().splitlines() or [''])[-1]
        exe = WORKTREE / '.local' / 'port' / 'bin-win32' / (prog + '.exe')
        if 'errors: 0' in last and last.startswith('exit 0') and exe.exists():
            shutil.copy2(exe, BISECT / (h + '.exe'))
            say(h, 'built', 'with the marker' if 'FrameMarkerPaint' in ctx.read_text(encoding='latin-1') else
                'WITHOUT the marker (its SwapBuffers looks different)')
        else:
            say(h, 'FAILED:', last)
        git('checkout', '--', '.')
        git('clean', '-fq', 'port')


def main():
    a = sys.argv[1:] or ['fps']
    if a[0] == 'start':
        start(a[1:])
    elif a[0] == 'editor':
        editor()
    elif a[0] == 'fps':
        say(fps_text(float(a[1]) if len(a) > 1 else 2.0))
    elif a[0] == 'measure':
        if len(a) == 1:
            measure(None, 'current')
        for e in a[1:]:
            p = Path(e) if Path(e).suffix == '.exe' else BISECT / (e + '.exe')
            measure(p, p.stem)
    elif a[0] == 'build':
        build(a[1:])
    elif a[0] == 'check':
        check(a[1] if len(a) > 1 else 'check')
    elif a[0] == 'size':
        size(*(int(x) for x in a[1:3]))
    elif a[0] == 'shot':
        shot(a[1] if len(a) > 1 else 'shot')
    elif a[0] == 'cmd':
        say('taken' if command(' '.join(a[1:])) else 'not taken')
    elif a[0] == 'quit':
        quit_game()
    else:
        print(__doc__)


if __name__ == '__main__':
    main()
