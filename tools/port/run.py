"""Test run of the port (OpenCossacks3.exe) with automatic data collection (Windows only).

    python tools/port/run.py [--seconds 90] [--game DIR] [--exe PATH] [--no-gdb] [--auto-ok] [--keep]

Copies the exe into the game folder (default .local/port/game, a local asset copy without Steam libraries),
starts it under gdb (i386 gdb from .local/fpc64/mingw), and every --interval seconds records the windows of the
game process: title, class, size, and for dialogs their static text and buttons (error boxes are printed at once).
Each new or changed window is saved as a PNG. At the end (exit, crash or timeout) it prints a summary: gdb's
signal and backtrace, the new lines of the game's log, the dialogs seen and the screenshots. Everything goes to
.local/port/runs/<time>/ (summary.txt, gdb.txt, *.png).
--auto-ok presses the default button of dialogs (to get past message boxes); --keep leaves the game running at the
end instead of terminating it.
--quiet runs a test copy on a hidden desktop of its own: no window of the game ever appears on the user's screen,
nothing takes the focus, no sound. --steps drives it there (see STEPS_HELP); screenshots of the game come from the
game itself (OpenGL read back), since a hidden desktop has no screen picture of its windows."""
import argparse
import ctypes
import ctypes.wintypes as wt
import os
import re
import shutil
import struct
import subprocess
import sys
import time
import zlib
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
GDB = ROOT / '.local/fpc64/mingw/i386-win32/bin/gdb.exe'

user32 = ctypes.WinDLL('user32', use_last_error=True)
gdi32 = ctypes.WinDLL('gdi32')
kernel32 = ctypes.WinDLL('kernel32', use_last_error=True)
user32.SetProcessDPIAware()

WNDENUMPROC = ctypes.WINFUNCTYPE(wt.BOOL, wt.HWND, wt.LPARAM)


class PROCESSENTRY32W(ctypes.Structure):
    _fields_ = [('dwSize', wt.DWORD), ('cntUsage', wt.DWORD), ('th32ProcessID', wt.DWORD),
                ('th32DefaultHeapID', ctypes.c_size_t), ('th32ModuleID', wt.DWORD), ('cntThreads', wt.DWORD),
                ('th32ParentProcessID', wt.DWORD), ('pcPriClassBase', ctypes.c_long), ('dwFlags', wt.DWORD),
                ('szExeFile', ctypes.c_wchar * 260)]


def processes():
    snap = kernel32.CreateToolhelp32Snapshot(2, 0)
    e = PROCESSENTRY32W()
    e.dwSize = ctypes.sizeof(e)
    out = []
    ok = kernel32.Process32FirstW(snap, ctypes.byref(e))
    while ok:
        out.append((e.th32ProcessID, e.th32ParentProcessID, e.szExeFile))
        ok = kernel32.Process32NextW(snap, ctypes.byref(e))
    kernel32.CloseHandle(snap)
    return out


def descendants(pid, name):
    procs = processes()
    found, todo = [], [pid]
    while todo:
        p = todo.pop()
        for c, parent, exe in procs:
            if parent == p:
                todo.append(c)
                if exe.lower() == name.lower():
                    found.append(c)
    return found


def text(hwnd):
    n = user32.GetWindowTextLengthW(hwnd)
    b = ctypes.create_unicode_buffer(n + 1)
    user32.GetWindowTextW(hwnd, b, n + 1)
    return b.value


def cls(hwnd):
    b = ctypes.create_unicode_buffer(256)
    user32.GetClassNameW(hwnd, b, 256)
    return b.value


def rect(hwnd):
    r = wt.RECT()
    user32.GetWindowRect(hwnd, ctypes.byref(r))
    return r.left, r.top, r.right, r.bottom


DESKTOP = None                       # --quiet: the hidden desktop the game runs on


def windows_of(pids, any_class=True):
    res = []

    def cb(h, _):
        p = wt.DWORD()
        user32.GetWindowThreadProcessId(h, ctypes.byref(p))
        if p.value in pids and user32.IsWindowVisible(h):
            res.append(h)
        return True
    if DESKTOP:
        user32.EnumDesktopWindows(DESKTOP, WNDENUMPROC(cb), 0)
    else:
        user32.EnumWindows(WNDENUMPROC(cb), 0)
    return res


# --- hidden desktop (--quiet) ---------------------------------------------------------------------------------

class STARTUPINFOW(ctypes.Structure):
    _fields_ = [('cb', wt.DWORD), ('lpReserved', wt.LPWSTR), ('lpDesktop', wt.LPWSTR), ('lpTitle', wt.LPWSTR),
                ('dwX', wt.DWORD), ('dwY', wt.DWORD), ('dwXSize', wt.DWORD), ('dwYSize', wt.DWORD),
                ('dwXCountChars', wt.DWORD), ('dwYCountChars', wt.DWORD), ('dwFillAttribute', wt.DWORD),
                ('dwFlags', wt.DWORD), ('wShowWindow', wt.WORD), ('cbReserved2', wt.WORD),
                ('lpReserved2', ctypes.c_void_p), ('hStdInput', wt.HANDLE), ('hStdOutput', wt.HANDLE),
                ('hStdError', wt.HANDLE)]


class PROCESS_INFORMATION(ctypes.Structure):
    _fields_ = [('hProcess', wt.HANDLE), ('hThread', wt.HANDLE), ('dwProcessId', wt.DWORD),
                ('dwThreadId', wt.DWORD)]


user32.CreateDesktopW.restype = wt.HANDLE
user32.CreateDesktopW.argtypes = [wt.LPCWSTR, wt.LPCWSTR, ctypes.c_void_p, wt.DWORD, wt.DWORD, ctypes.c_void_p]
user32.CloseDesktop.argtypes = [wt.HANDLE]
user32.EnumDesktopWindows.argtypes = [wt.HANDLE, WNDENUMPROC, wt.LPARAM]
kernel32.CreateProcessW.argtypes = [wt.LPCWSTR, wt.LPWSTR, ctypes.c_void_p, ctypes.c_void_p, wt.BOOL, wt.DWORD,
                                    ctypes.c_void_p, wt.LPCWSTR, ctypes.POINTER(STARTUPINFOW),
                                    ctypes.POINTER(PROCESS_INFORMATION)]
kernel32.WaitForSingleObject.argtypes = [wt.HANDLE, wt.DWORD]
kernel32.GetExitCodeProcess.argtypes = [wt.HANDLE, ctypes.POINTER(wt.DWORD)]
kernel32.TerminateProcess.argtypes = [wt.HANDLE, wt.UINT]
kernel32.CloseHandle.argtypes = [wt.HANDLE]
HIDDEN_DESKTOP = 'OC3QuietRuns'


class DesktopProcess:
    """A process started on a desktop of its own: the part of subprocess.Popen that main() uses."""

    def __init__(self, args, cwd, desktop, stdout=None):
        si = STARTUPINFOW()
        si.cb = ctypes.sizeof(si)
        si.lpDesktop = 'WinSta0\\' + desktop
        inherit = False
        if stdout is not None:
            import msvcrt
            h = msvcrt.get_osfhandle(stdout.fileno())
            os.set_handle_inheritable(h, True)
            si.dwFlags |= 0x100                                   # STARTF_USESTDHANDLES
            si.hStdOutput = si.hStdError = h
            inherit = True
        pi = PROCESS_INFORMATION()
        cmd = ctypes.create_unicode_buffer(subprocess.list2cmdline([str(x) for x in args]))
        if not kernel32.CreateProcessW(None, cmd, None, None, inherit, 0x08000000, None, str(cwd), ctypes.byref(si),
                                       ctypes.byref(pi)):                # CREATE_NO_WINDOW: no console either
            raise OSError(ctypes.get_last_error(), 'CreateProcessW failed')
        kernel32.CloseHandle(pi.hThread)
        self._h, self.pid, self.returncode = pi.hProcess, pi.dwProcessId, None

    def poll(self):
        if self.returncode is None and kernel32.WaitForSingleObject(self._h, 0) == 0:
            c = wt.DWORD()
            kernel32.GetExitCodeProcess(self._h, ctypes.byref(c))
            self.returncode = c.value
        return self.returncode

    def wait(self, timeout=None):
        kernel32.WaitForSingleObject(self._h, 0xFFFFFFFF if timeout is None else int(timeout * 1000))
        if self.poll() is None:
            raise subprocess.TimeoutExpired('game', timeout)
        return self.returncode

    def kill(self):
        kernel32.TerminateProcess(self._h, 143)


def open_hidden_desktop():
    """The hidden desktop of the quiet runs (made once, shared by later runs while one holds it open)."""
    h = user32.CreateDesktopW(HIDDEN_DESKTOP, None, None, 0, 0x10000000, None)   # GENERIC_ALL
    if not h:
        raise OSError(ctypes.get_last_error(), 'CreateDesktopW failed')
    return h


def children(hwnd):
    res = []

    def cb(h, _):
        res.append(h)
        return True
    user32.EnumChildWindows(hwnd, WNDENUMPROC(cb), 0)
    return res


def describe(h):
    l, t, r, b = rect(h)
    d = {'hwnd': h, 'title': text(h), 'class': cls(h), 'size': (r - l, b - t), 'pos': (l, t), 'texts': [],
         'buttons': []}
    for c in children(h):
        k = cls(c).lower()
        s = text(c).strip()
        if not s or not user32.IsWindowVisible(c):
            continue
        if 'button' in k:
            d['buttons'].append(s)
        elif 'static' in k or 'edit' in k or 'label' in k or 'tnt' in k:
            d['texts'].append(s)
    return d


def png(path, w, h, bgra):
    raw = b''.join(b'\0' + bytes(bgra[y * w * 4:(y + 1) * w * 4]) for y in range(h))
    # BGRA -> RGBA per row (cheap swap via slicing on a bytearray)
    a = bytearray(raw)
    for y in range(h):
        o = y * (w * 4 + 1) + 1
        row = a[o:o + w * 4]
        row[0::4], row[2::4] = row[2::4], row[0::4]
        row[3::4] = b'\xff' * w
        a[o:o + w * 4] = row

    def chunk(t, d):
        return struct.pack('>I', len(d)) + t + d + struct.pack('>I', zlib.crc32(t + d) & 0xffffffff)
    path.write_bytes(b'\x89PNG\r\n\x1a\n' + chunk(b'IHDR', struct.pack('>IIBBBBB', w, h, 8, 6, 0, 0, 0)) +
                     chunk(b'IDAT', zlib.compress(bytes(a), 6)) + chunk(b'IEND', b''))


class BITMAPINFOHEADER(ctypes.Structure):
    _fields_ = [('biSize', wt.DWORD), ('biWidth', ctypes.c_long), ('biHeight', ctypes.c_long),
                ('biPlanes', wt.WORD), ('biBitCount', wt.WORD), ('biCompression', wt.DWORD),
                ('biSizeImage', wt.DWORD), ('biXPelsPerMeter', ctypes.c_long), ('biYPelsPerMeter', ctypes.c_long),
                ('biClrUsed', wt.DWORD), ('biClrImportant', wt.DWORD)]


SCREEN_FALLBACK = True


def shot(h, path):
    """PrintWindow (works for covered windows); if it gives a black image (OpenGL), copy from the screen
    (not in --quiet runs: the screen there shows the user's own windows)."""
    l, t, r, b = rect(h)
    w, hh = r - l, b - t
    if w <= 0 or hh <= 0 or w * hh > 40_000_000:
        return False
    sdc = user32.GetDC(0)
    mdc = gdi32.CreateCompatibleDC(sdc)
    bmp = gdi32.CreateCompatibleBitmap(sdc, w, hh)
    gdi32.SelectObject(mdc, bmp)
    bi = BITMAPINFOHEADER(ctypes.sizeof(BITMAPINFOHEADER), w, -hh, 1, 32, 0, 0, 0, 0, 0, 0)
    buf = (ctypes.c_ubyte * (w * hh * 4))()

    def grab():
        gdi32.GetDIBits(mdc, bmp, 0, hh, buf, ctypes.byref(bi), 0)
        return bytes(buf)
    user32.PrintWindow(h, mdc, 2)
    data = grab()
    if SCREEN_FALLBACK and not any(data[i] for i in range(0, len(data), 997)):
        gdi32.BitBlt(mdc, 0, 0, w, hh, sdc, l, t, 0x00CC0020)
        data = grab()
    gdi32.DeleteObject(bmp)
    gdi32.DeleteDC(mdc)
    user32.ReleaseDC(0, sdc)
    png(path, w, hh, data)
    return True


QUIET_NAME = 'CossacksTest'          # the game reads <exe name>.ini: its own ini and its own profile folder
QUIET_PROFILE = 'oc3test'
GAME_NAME = 'OpenCossacks3'          # the port's exe and its ini (OpenCossacks3.ini) in the game folder
# the ini the port writes when it has none (OC3Diag.DiagDefaultSettingsText without the comments)
DEFAULT_INI = ('section.begin\n   GameSaveDirectoryPath=cossacks\n   LogFileEnabled = true\n   LogFileRoot = true\n'
               '   LogFileName = cos\n   HideHelloScreen = true\n   AllowSecondCopy = false\nsection.end\n')


def game_ini(game):
    """the text of the port's ini in the game folder (OpenCossacks3.ini), or the default one; the base of the inis of
    the test copies (cossacks.ini is not read)"""
    f = Path(game) / (GAME_NAME + '.ini')
    return f.read_text(encoding='latin-1') if f.exists() else DEFAULT_INI


def user_profile(game):
    """the save folder of the port's ini: the profile the test profiles are made from"""
    m = re.search(r'(?m)^\s*GameSaveDirectoryPath\s*=\s*(\S+)', game_ini(game))
    return m.group(1) if m else 'cossacks'


def set_key(text, key, value):
    """key = value lines of the game's text formats (the first one)."""
    return re.sub(r'(?m)^(\s*' + re.escape(key) + r'\s*=\s*).*$', lambda m: m.group(1) + value, text, count=1)


def prepare_quiet(game, gl_check=False, reserve_low=0, user_graphics=False):
    """A test copy that keeps out of the user's way: CossacksTest.exe reads CossacksTest.ini, whose save folder
    is Documents/oc3test: a window of 800x600 in the corner, no sound, the lowest graphics. The user's
    OpenCossacks3.ini and profile are not touched; the test profile is made once from the user's one."""
    ini = game_ini(game)
    ini = re.sub(r'(?m)^(\s*GameSaveDirectoryPath\s*=).*$', r'\1' + QUIET_PROFILE, ini, count=1)
    ini = re.sub(r'(?m)^\s*Diagnostics\.GLArrayCheck\s*=.*\n?', '', ini)
    ini = re.sub(r'(?m)^\s*Diagnostics\.ReserveLowMB\s*=.*\n?', '', ini)
    if reserve_low:                                   # --reserve-low MB: address space below 2 GB taken at the start
        ini = re.sub(r'(?m)^(\s*)(GameSaveDirectoryPath\s*=.*)$', r'\1\2\n\1Diagnostics.ReserveLowMB = %d' % reserve_low,
                     ini, count=1)
    if gl_check:                                      # --gl-check: arrays left enabled at the end of a frame
        ini = re.sub(r'(?m)^(\s*)(GameSaveDirectoryPath\s*=.*)$', r'\1\2\n\1Diagnostics.GLArrayCheck = true', ini,
                     count=1)
    (game / (QUIET_NAME + '.ini')).write_text(ini, encoding='latin-1')
    docs = Path(os.environ.get('USERPROFILE', '')) / 'Documents'
    src = docs / user_profile(game)
    dst = docs / QUIET_PROFILE
    if not dst.exists() and src.exists():
        shutil.copytree(src, dst)
    res = dst / 'resource.lib'
    if res.exists():
        t = res.read_text(encoding='latin-1')
        res.write_text(set_key(t, 'DisplayMode', 'dmWindow'), encoding='latin-1')
    for cfg in dst.glob('profiles/*/profile.cfg'):
        t = cfg.read_text(encoding='latin-1')
        if user_graphics:                             # --user-graphics: the graphics of the user's own profile
            src_cfg = src / 'profiles' / cfg.parent.name / 'profile.cfg'
            if src_cfg.exists():
                t = src_cfg.read_text(encoding='latin-1')
        for k, v in (('Width', '800'), ('Height', '600'), ('svgMusic', '0'), ('svgAmbient', '0'), ('svgSFX', '0'),
                     ('svgVoice', '0'), ('svgInterface', '0'), ('Master', '0')) if user_graphics else (('Width', '800'), ('Height', '600'), ('HDRType', 'htNone'), ('DOFEnable', 'False'),
                     ('SSAOEnable', 'False'), ('FXAAEnable', 'False'), ('AntiAliasing', 'aaNone'),
                     ('WaterReflection', 'wrmLow'), ('ShadowMapEnabled', 'False'),
                     ('PFX', 'False'), ('svgMusic', '0'), ('svgAmbient', '0'), ('svgSFX', '0'), ('svgVoice', '0'),
                     ('svgInterface', '0'), ('Master', '0')):
            t = set_key(t, k, v)
        cfg.write_text(t, encoding='latin-1')


def start_quiet_guard(pid, alive):
    """--quiet: the game maximizes its window; on the hidden desktop it goes back to 800x600, so that the game
    draws less and its screenshots stay small."""
    import threading

    def loop():
        while alive():
            for h in windows_of({pid}):
                l, t, r, b = rect(h)
                if r - l > 900 or b - t > 700:
                    user32.ShowWindow(h, 4)                           # SW_SHOWNOACTIVATE: not maximized
                    user32.SetWindowPos(h, 1, 0, 0, 800, 600, 0x0010) # HWND_BOTTOM, SWP_NOACTIVATE
            time.sleep(0.1)
    t = threading.Thread(target=loop, daemon=True)
    t.start()
    return t


STEPS_HELP = """steps of --steps, in order, separated by spaces (a run of the game on the hidden desktop):
  wait:N           wait N seconds (the first step should wait for the main menu: about 18 s)
  shot:NAME        the game saves its picture; NAME.png goes into the run folder
  script:FILE      a script file of the game run as -startscript runs one (relative to the game folder)
  click:X,Y        a left click at the client point X,Y of the game window (the game's cursor moves there)
  move:X,Y, mouse:off, key:esc|enter|space|<code>
  <kind or 1..9>   a test error of OC3Diag (av, handled, script, ...)
  button:TEXT      presses the button TEXT of the error window (Ignore_all: '_' stands for a space)"""


def game_command(game, line, timeout=10):
    """A command for the game: logs\\diagtest.txt, read ten times a second by development builds, which delete it."""
    f = game / 'logs' / 'diagtest.txt'
    f.parent.mkdir(exist_ok=True)
    t0 = time.time()
    while f.exists() and time.time() - t0 < timeout:
        time.sleep(0.1)
    f.write_text(line, encoding='latin-1')
    while f.exists() and time.time() - t0 < timeout:
        time.sleep(0.1)
    return not f.exists()


def bmp_to_png(src, dst, max_width=1280):
    """The game's 24/32-bit BMP as a PNG, scaled down by a whole step to at most max_width."""
    d = src.read_bytes()
    off = struct.unpack_from('<I', d, 10)[0]
    w, h = struct.unpack_from('<ii', d, 18)
    bp = struct.unpack_from('<H', d, 28)[0] // 8
    bottom_up, h = h > 0, abs(h)
    stride = (w * bp + 3) & ~3
    step = max(1, -(-w // max_width))
    rows = []
    for y in range(0, h, step):
        sy = h - 1 - y if bottom_up else y
        r = d[off + sy * stride: off + sy * stride + w * bp]
        px = bytearray()
        for x in range(0, w, step):
            px += bytes((r[x * bp + 2], r[x * bp + 1], r[x * bp]))
        rows.append(b'\0' + bytes(px))
    ow, oh = len(range(0, w, step)), len(rows)

    def chunk(t, c):
        return struct.pack('>I', len(c)) + t + c + struct.pack('>I', zlib.crc32(t + c) & 0xffffffff)
    dst.write_bytes(b'\x89PNG\r\n\x1a\n' + chunk(b'IHDR', struct.pack('>IIBBBBB', ow, oh, 8, 2, 0, 0, 0)) +
                    chunk(b'IDAT', zlib.compress(b''.join(rows), 6)) + chunk(b'IEND', b''))


def run_steps(steps, game, out, pid, log):
    """--steps, run in a thread while main() watches the game."""
    for step in steps:
        kind, _, arg = step.partition(':')
        if kind == 'wait':
            time.sleep(float(arg))
            continue
        if kind == 'shot':
            bmp = game / 'logs' / f'shot-{arg}.bmp'
            if bmp.exists():
                bmp.unlink()
            ok = game_command(game, 'shot:' + str(bmp.relative_to(game)))
            t0 = time.time()
            while not bmp.exists() and time.time() - t0 < 10:
                time.sleep(0.2)
            time.sleep(0.5)                                   # the file is written in one go; let it finish
            if bmp.exists():
                png_path = out / f'{arg}.png'
                bmp_to_png(bmp, png_path)
                bmp.unlink()
                log(f'step {step}: {png_path}')
            else:
                log(f'step {step}: no picture (command taken: {ok})')
            continue
        if kind == 'button':
            text_ = arg.replace('_', ' ')
            sent = False
            for h in windows_of({pid}):
                if cls(h) == 'OC3DiagWindow':
                    for c in children(h):
                        if text(c).replace('&', '') == text_:
                            user32.PostMessageW(h, 0x0111, user32.GetDlgCtrlID(c), c)   # WM_COMMAND
                            sent = True
            log(f'step {step}: {"sent" if sent else "no such button"}')
            time.sleep(1)
            continue
        ok = game_command(game, step)
        log(f'step {step}: {"taken" if ok else "not taken by the game"}')
        time.sleep(0.5)


def address_space(pid):
    """', address space used N MB, largest free block M MB' of the 32-bit game (VirtualQueryEx over 4 GB)"""
    import ctypes
    from ctypes import wintypes

    class MBI(ctypes.Structure):
        _fields_ = [('BaseAddress', ctypes.c_void_p), ('AllocationBase', ctypes.c_void_p),
                    ('AllocationProtect', wintypes.DWORD), ('PartitionId', wintypes.WORD),
                    ('RegionSize', ctypes.c_size_t), ('State', wintypes.DWORD), ('Protect', wintypes.DWORD),
                    ('Type', wintypes.DWORD)]
    k = ctypes.WinDLL('kernel32', use_last_error=True)
    k.OpenProcess.restype = wintypes.HANDLE
    k.VirtualQueryEx.argtypes = [wintypes.HANDLE, ctypes.c_void_p, ctypes.POINTER(MBI), ctypes.c_size_t]
    k.VirtualQueryEx.restype = ctypes.c_size_t
    h = k.OpenProcess(0x0400 | 0x0010, False, pid)
    if not h:
        return ''
    try:
        addr, used, largest, low_free, low_largest, m = 0x10000, 0, 0, 0, 0, MBI()
        while addr < 0x100000000 and k.VirtualQueryEx(h, addr, ctypes.byref(m), ctypes.sizeof(m)):
            if m.State == 0x10000:                      # MEM_FREE
                largest = max(largest, m.RegionSize)
                if (m.BaseAddress or 0) < 0x80000000:
                    size = min(m.RegionSize, 0x80000000 - (m.BaseAddress or 0))
                    low_free += size
                    low_largest = max(low_largest, size)
            else:
                used += m.RegionSize
            addr = (m.BaseAddress or 0) + m.RegionSize
        return (f', address space used {used >> 20} MB, largest free block {largest >> 20} MB, below 2 GB free '
                f'{low_free >> 20} MB (largest {low_largest >> 20} MB)')
    finally:
        k.CloseHandle(h)


def gui_objects(pid):
    """The GDI and USER objects of the game (GetGuiResources): a leak of them stops the drawing long before memory."""
    import ctypes
    k32, u32 = ctypes.windll.kernel32, ctypes.windll.user32
    h = k32.OpenProcess(0x1000, False, pid)                  # PROCESS_QUERY_LIMITED_INFORMATION
    if not h:
        return 'gdi ?, user ?'
    try:
        return f'gdi {u32.GetGuiResources(h, 0)}, user {u32.GetGuiResources(h, 1)}'
    finally:
        k32.CloseHandle(h)


def newest_log(game):
    logs = sorted((game / 'log').glob('*.log'), key=lambda p: p.stat().st_mtime) if (game / 'log').exists() else []
    return logs[-1] if logs else None


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--game', default=str(ROOT / '.local/port/game'))
    ap.add_argument('--exe', default=str(ROOT / '.local/port/bin-win32/OpenCossacks3.exe'))
    ap.add_argument('--seconds', type=float, default=90)
    ap.add_argument('--interval', type=float, default=2)
    ap.add_argument('--no-gdb', action='store_true')
    ap.add_argument('--pass', dest='pass_', action='store_true',
                    help='gdb passes access violations to the program (handled ones are normal in the game) and '
                         'stops at the exit instead, to show who ends the process')
    ap.add_argument('--segv-log', action='store_true',
                    help='gdb prints a short backtrace at every access violation (handled ones too) and continues; '
                         'the last ones before an error box or the exit are the interesting ones')
    ap.add_argument('--auto-ok', action='store_true')
    ap.add_argument('--keep', action='store_true')
    ap.add_argument('--quiet', action='store_true',
                    help='keep out of the user\'s way: a copy CossacksTest.exe with its own ini and profile '
                         '(Documents/oc3test) runs on a hidden desktop: no window on the user\'s screen, no '
                         'focus taken, no sound, an 800x600 window, the lowest graphics')
    ap.add_argument('--user-graphics', action='store_true',
                    help='with --quiet: keep the graphics settings of the user\'s profile (HDR, DOF, PFX...), '
                         'only the window size and the sound are changed')
    ap.add_argument('--reserve-low', type=int, default=0, help='experiment: MB of address space below 2 GB taken at the start')
    ap.add_argument('--gl-check', action='store_true',
                    help='with --quiet: the session log gets the OpenGL arrays left enabled at the end of a frame')
    ap.add_argument('--steps', default='', help=STEPS_HELP)
    ap.add_argument('args', nargs='*', help='command line of the game')
    a = ap.parse_args()
    # development runs show the error window of OC3Diag (off by default for players) unless told otherwise
    if not any(x.lower() in ('-errordialog', '-noerrordialog') for x in a.args):
        a.args = ['-errordialog'] + a.args
    game, exe = Path(a.game), Path(a.exe)
    out = ROOT / '.local/port/runs' / time.strftime('%Y%m%d-%H%M%S')
    out.mkdir(parents=True, exist_ok=True)
    target = game / ((QUIET_NAME if a.quiet else GAME_NAME) + '.exe')
    if a.quiet:
        global SCREEN_FALLBACK, DESKTOP
        SCREEN_FALLBACK = False
        prepare_quiet(game, a.gl_check, a.reserve_low, a.user_graphics)
        DESKTOP = open_hidden_desktop()
    elif a.steps:
        sys.exit('--steps needs --quiet')
    for name in ('steam_api.dll', 'steamwrap.dll'):
        if (game / name).exists():
            print(f'warning: {name} is in the game folder (Steam would attach)')
    try:
        if not target.exists() or target.stat().st_size != exe.stat().st_size or \
                target.stat().st_mtime < exe.stat().st_mtime:
            try:
                shutil.copy2(exe, target)
            except PermissionError:
                # a finished run can keep the image mapped; a mapped exe can still be renamed
                stale = target.with_name(f'{target.stem}.stale-{int(time.time())}.exe')
                target.rename(stale)
                print(f'note: {target.name} was in use, renamed to {stale.name}')
                shutil.copy2(exe, target)
    except PermissionError:
        sys.exit(f'cannot replace {target}: it is in use (a previous run still holds it)')
    # a release build keeps its debug information in OpenCossacks3.dbg (-Xg): the error reports read it from there
    dbg, target_dbg = exe.with_suffix('.dbg'), target.with_suffix('.dbg')
    if dbg.exists() and dbg.stat().st_mtime >= exe.stat().st_mtime - 60:
        shutil.copy2(dbg, target_dbg)
    elif target_dbg.exists():
        target_dbg.unlink()
    for old in list(game.glob(GAME_NAME + '.stale-*.exe')) + list(game.glob(QUIET_NAME + '.stale-*.exe')):
        try:
            old.unlink()
        except OSError:
            pass
    old_log = newest_log(game)
    diag_dir = game / 'logs'
    old_diag = set(diag_dir.glob('*')) if diag_dir.exists() else set()
    old_lines = old_log.read_text(errors='replace').splitlines() if old_log else []
    if a.no_gdb:
        if a.quiet:
            proc = DesktopProcess([target] + a.args, game, HIDDEN_DESKTOP)
        else:
            proc = subprocess.Popen([str(target)] + a.args, cwd=game)
        gdb_txt = None
    else:
        cmds = out / 'gdb-cmds.txt'
        if a.segv_log:
            body = ('handle SIGSEGV stop print\nrun\nwhile 1\n  bt 16\n  x/3i $pc\n  continue\nend\n')
        else:
            sig = ('handle SIGSEGV nostop noprint pass\nset breakpoint pending on\nbreak fpc_do_exit\n'
                   'break SYSTEM_$$_HALT$LONGINT\nbreak ExitProcess\nbreak TerminateProcess\n' if a.pass_
                   else 'handle SIGSEGV stop print\n')
            body = (sig + 'run\nprint $_siginfo\nbt 40\ninfo registers\n'
                    'x/6i $pc\nthread apply all bt 8\nkill\nquit\n')
        cmds.write_text('set pagination off\nset confirm off\nset print thread-events off\n' + body)
        gdb_txt = out / 'gdb.txt'
        gdb_args = [str(GDB), '-batch', '-x', str(cmds), '--args', str(target)] + a.args
        if a.quiet:                                       # gdb starts the game on its own desktop: the hidden one
            proc = DesktopProcess(gdb_args, game, HIDDEN_DESKTOP, stdout=open(gdb_txt, 'w'))
        else:
            proc = subprocess.Popen(gdb_args, cwd=game, stdout=open(gdb_txt, 'w'), stderr=subprocess.STDOUT)
    seen, dialogs, shots_taken, events = {}, [], [], []
    quiet_guard = []
    t0 = time.time()
    game_pid = None
    print(f'run: {out}')
    mem_t = [0.0]
    while time.time() - t0 < a.seconds and proc.poll() is None:
        if game_pid is None:
            pids = [proc.pid] if a.no_gdb else descendants(proc.pid, target.name)
            game_pid = pids[0] if pids else None
        if game_pid:
            if a.quiet and not quiet_guard:
                quiet_guard.append(start_quiet_guard(game_pid, lambda: proc.poll() is None))
                if a.steps:
                    import threading

                    def log_step(line, _t0=t0):
                        line = f'[{time.time() - _t0:5.1f}s] {line}'
                        print(line, flush=True)
                        events.append(line)
                    threading.Thread(target=run_steps, args=(a.steps.split(), game, out, game_pid, log_step),
                                     daemon=True).start()
            try:
                import psutil
                if time.time() - mem_t[0] >= 5:
                    mem_t[0] = time.time()
                    mi = psutil.Process(game_pid).memory_info()
                    line = (f'[{time.time() - t0:5.1f}s] memory: private {mi.private >> 20} MB, working set '
                            f'{mi.rss >> 20} MB, handles {psutil.Process(game_pid).num_handles()}, {gui_objects(game_pid)}'
                            f'{address_space(game_pid)}')
                    print(line, flush=True)
                    events.append(line)
            except Exception:
                pass
            for h in windows_of({game_pid}):
                d = describe(h)
                key = (d['title'], d['class'], d['size'], tuple(d['texts']))
                if seen.get(h) != key:
                    seen[h] = key
                    stamp = time.time() - t0
                    line = f'[{stamp:5.1f}s] window "{d["title"]}" class={d["class"]} size={d["size"][0]}x{d["size"][1]}'
                    if d['texts'] or d['buttons']:
                        line += f' text={d["texts"]} buttons={d["buttons"]}'
                    print(line, flush=True)
                    events.append(line)
                    p = out / f'{stamp:06.1f}s-{h:x}.png'
                    if shot(h, p):
                        shots_taken.append(p)
                    if d['class'] == '#32770':
                        dialogs.append(d)
                        if a.auto_ok:
                            user32.PostMessageW(h, 0x0111, 1, 0)  # WM_COMMAND IDOK
        time.sleep(a.interval)
    status = 'exited' if proc.poll() is not None else 'timeout'
    if game_pid and proc.poll() is None and not a.keep:
        hp = kernel32.OpenProcess(0x0001, False, game_pid)
        if hp:
            kernel32.TerminateProcess(hp, 143)
            kernel32.CloseHandle(hp)
    if not a.keep:
        try:
            proc.wait(30)
        except subprocess.TimeoutExpired:
            proc.kill()
    summary = [f'status: {status} after {time.time() - t0:.0f}s' +
               (f', exit code {proc.returncode}' if a.no_gdb and proc.returncode is not None else ''), '']
    if gdb_txt and gdb_txt.exists():
        g = [l for l in gdb_txt.read_text(errors='replace').splitlines()
             if 'New Thread' not in l and 'exited with code 0' not in l and 'onecore' not in l
             and not l.startswith('[Thread')]
        summary += ['--- gdb'] + (g[-90:] if a.segv_log else g[:120]) + ['']
    log = newest_log(game)
    if log:
        lines = log.read_text(errors='replace').splitlines()
        if log == old_log:
            lines = lines[len(old_lines):]
        errs = [l for l in lines if l.startswith('ERROR')]
        summary += [f'--- log {log.name}: {len(lines)} lines, {len(errs)} ERROR'] + lines[:15]
        if len(lines) > 15:
            summary += ['...'] + lines[-25:]
        summary.append('')
    # error reports of the game (OC3Diag): logs\crash_*.txt, crash_*.dmp, session_*.log
    new_diag = sorted(set(diag_dir.glob('*')) - old_diag) if diag_dir.exists() else []
    if new_diag:
        summary.append(f'--- error reports ({len(new_diag)} new files in {diag_dir})')
        for f in new_diag:
            summary.append(f'{f.name} ({f.stat().st_size} bytes)')
            if f.suffix in ('.txt', '.log'):
                t = f.read_text(errors='replace').splitlines()
                summary += ['    ' + l for l in t[:60]] + (['    ...'] if len(t) > 60 else [])
        summary.append('')
    if DESKTOP:
        user32.CloseDesktop(DESKTOP)
    summary += ['--- windows and steps'] + events + ['', '--- screenshots'] + [str(p) for p in shots_taken] + \
        [str(p) for p in sorted(out.glob('*.png')) if p not in shots_taken]
    (out / 'summary.txt').write_text('\n'.join(summary), encoding='utf-8')
    print('\n'.join(summary))


if __name__ == '__main__':
    main()
