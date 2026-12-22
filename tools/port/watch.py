"""Follow a running game in real time: its session log, and gdb at a hang.

The game's hang watchdog (port/diag/OC3Hang.pas) writes a HANG line to logs/session_*.log when no frame was shown
for a few seconds while the game holds the foreground. This script waits for the game (OpenCossacks3.exe or
CossacksTest.exe) to start, follows its session log and prints the watchdog's lines; at a HANG line it attaches gdb
and writes the stacks of all the threads and the game's state to logs/hang_<time>_<pid>.txt (once per HANG line,
at most every 20 s). It ends when the game ends.

    python tools/port/watch.py [--exe-name OpenCossacks3.exe] [--now]

--now: take the stacks at once (and every --every seconds with --every), without waiting for a HANG line.
"""
import argparse
import re
import subprocess
import sys
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
GAME = ROOT / '.local/port/game'
LOGS = GAME / 'logs'
GDB = ROOT / '.local/fpc64/mingw/i386-win32/bin/gdb.exe'
NOISE = re.compile(r'^\[New Thread|^warning: |^Reading symbols|^\[Inferior')


def game_pids(names):
    out = subprocess.run(['tasklist', '/FO', 'CSV', '/NH'], capture_output=True, text=True).stdout
    pids = []
    for line in out.splitlines():
        cols = [c.strip('"') for c in line.split('","')]
        if len(cols) > 1 and cols[0].lower() in names:
            pids.append(int(cols[1]))
    return pids


def alive(pid):
    out = subprocess.run(['tasklist', '/FI', f'PID eq {pid}', '/FO', 'CSV', '/NH'], capture_output=True,
                         text=True).stdout
    return str(pid) in out


def stacks(pid, why):
    """all the threads' stacks and the game's state through gdb (the game stops for a few seconds)"""
    cmds = ['set pagination off', 'set print elements 200',
            'print MAINFORM^.FACTIVATING', 'print MAINFORM^.FPORTPAUSEDBYDEACTIVATION',
            'print TXPROJECT(MAINFORM^.FPROJECT)^.FMODE',
            'print TXPROJECT(MAINFORM^.FPROJECT)^.FCADENCER^.FENABLED',
            'print HANGSWAP', 'print HANGFRAME', 'print HANGPULSE',
            'thread apply all bt 40', 'detach']
    args = [str(GDB), '-batch', '-nx', '-p', str(pid)]
    for c in cmds:
        args += ['-ex', c]
    try:
        r = subprocess.run(args, capture_output=True, text=True, timeout=120, errors='replace')
        text = '\n'.join(l for l in (r.stdout + r.stderr).splitlines() if not NOISE.match(l))
    except subprocess.TimeoutExpired:
        text = '(gdb did not finish in 120 s)'
    name = LOGS / time.strftime(f'hang_%Y%m%d_%H%M%S_{pid}.txt')
    name.write_text(f'{why}\n\n{text}\n', encoding='utf-8')
    main = re.search(r'^Thread 1 .*?(?=^Thread |\Z)', text, re.S | re.M)
    print(f'--- stacks written: {name.name}')
    if main:
        print('\n'.join(main.group(0).splitlines()[:16]))
    sys.stdout.flush()


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--exe-name', action='append', default=None)
    ap.add_argument('--now', action='store_true')
    ap.add_argument('--every', type=float, default=0)
    a = ap.parse_args()
    names = {n.lower() for n in (a.exe_name or ['OpenCossacks3.exe', 'CossacksTest.exe'])}
    print('waiting for the game...', flush=True)
    while True:
        pids = game_pids(names)
        if pids:
            break
        time.sleep(1)
    pid = pids[0]
    print(f'game pid {pid}', flush=True)
    log = None
    for _ in range(120):
        found = sorted(LOGS.glob(f'session_*_{pid}.log'))
        if found:
            log = found[-1]
            break
        if not alive(pid):
            return
        time.sleep(1)
    if log is None:
        print('no session log (Diagnostics.Enabled off?)', flush=True)
    pos = 0
    last = 0.0
    next_now = time.time() if a.now else None
    while alive(pid):
        if log is not None and log.exists():
            data = log.read_bytes()
            if len(data) > pos:
                chunk = data[pos:].decode('latin-1', 'replace')
                pos = len(data)
                for line in chunk.splitlines():
                    print(line, flush=True)
                    if 'HANG:' in line and time.time() - last >= 20:
                        last = time.time()
                        stacks(pid, line)
        if next_now is not None and time.time() >= next_now:
            stacks(pid, 'requested (--now)')
            next_now = time.time() + a.every if a.every > 0 else None
        time.sleep(0.5)
    print('the game ended', flush=True)


if __name__ == '__main__':
    main()
