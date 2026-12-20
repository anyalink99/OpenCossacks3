"""Test run of the ported Cossacks.exe with automatic data collection (Windows only).

    python tools/port/run.py [--seconds 90] [--game DIR] [--exe PATH] [--no-gdb] [--auto-ok] [--keep]

Copies the exe into the game folder (default .local/port/game, a local asset copy without Steam libraries),
starts it under gdb (i386 gdb from .local/fpc64/mingw), and every --interval seconds records the windows of the
game process: title, class, size, and for dialogs their static text and buttons (error boxes are printed at once).
Each new or changed window is saved as a PNG. At the end (exit, crash or timeout) it prints a summary: gdb's
signal and backtrace, the new lines of the game's log, the dialogs seen and the screenshots. Everything goes to
.local/port/runs/<time>/ (summary.txt, gdb.txt, *.png).
--auto-ok presses the default button of dialogs (to get past message boxes); --keep leaves the game running at the
end instead of terminating it."""
import argparse
import ctypes
import ctypes.wintypes as wt
import os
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


def windows_of(pids):
    res = []

    def cb(h, _):
        p = wt.DWORD()
        user32.GetWindowThreadProcessId(h, ctypes.byref(p))
        if p.value in pids and user32.IsWindowVisible(h):
            res.append(h)
        return True
    user32.EnumWindows(WNDENUMPROC(cb), 0)
    return res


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


def shot(h, path):
    """PrintWindow (works for covered windows); if it gives a black image (OpenGL), copy from the screen."""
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
    if not any(data[i] for i in range(0, len(data), 997)):
        gdi32.BitBlt(mdc, 0, 0, w, hh, sdc, l, t, 0x00CC0020)
        data = grab()
    gdi32.DeleteObject(bmp)
    gdi32.DeleteDC(mdc)
    user32.ReleaseDC(0, sdc)
    png(path, w, hh, data)
    return True


def newest_log(game):
    logs = sorted((game / 'log').glob('*.log'), key=lambda p: p.stat().st_mtime) if (game / 'log').exists() else []
    return logs[-1] if logs else None


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--game', default=str(ROOT / '.local/port/game'))
    ap.add_argument('--exe', default=str(ROOT / '.local/port/bin-win32/Cossacks.exe'))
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
    ap.add_argument('args', nargs='*', help='command line of the game')
    a = ap.parse_args()
    game, exe = Path(a.game), Path(a.exe)
    out = ROOT / '.local/port/runs' / time.strftime('%Y%m%d-%H%M%S')
    out.mkdir(parents=True, exist_ok=True)
    target = game / 'Cossacks.exe'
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
                stale = target.with_name(f'Cossacks.stale-{int(time.time())}.exe')
                target.rename(stale)
                print(f'note: {target.name} was in use, renamed to {stale.name}')
                shutil.copy2(exe, target)
    except PermissionError:
        sys.exit(f'cannot replace {target}: it is in use (a previous run still holds it)')
    for old in game.glob('Cossacks.stale-*.exe'):
        try:
            old.unlink()
        except OSError:
            pass
    old_log = newest_log(game)
    old_lines = old_log.read_text(errors='replace').splitlines() if old_log else []
    if a.no_gdb:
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
        proc = subprocess.Popen([str(GDB), '-batch', '-x', str(cmds), '--args', str(target)] + a.args, cwd=game,
                                stdout=open(gdb_txt, 'w'), stderr=subprocess.STDOUT)
    seen, dialogs, shots_taken, events = {}, [], [], []
    t0 = time.time()
    game_pid = None
    print(f'run: {out}')
    while time.time() - t0 < a.seconds and proc.poll() is None:
        if game_pid is None:
            pids = [proc.pid] if a.no_gdb else descendants(proc.pid, 'Cossacks.exe')
            game_pid = pids[0] if pids else None
        if game_pid:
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
    summary += ['--- windows'] + events + ['', '--- screenshots'] + [str(p) for p in shots_taken]
    (out / 'summary.txt').write_text('\n'.join(summary), encoding='utf-8')
    print('\n'.join(summary))


if __name__ == '__main__':
    main()
