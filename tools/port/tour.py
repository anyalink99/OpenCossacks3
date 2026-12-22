"""Run the object tour of the editor and a map in quiet test runs, one after another, and summarise them.

    python tools/port/tour.py                       # the whole tour with the debug build
    python tools/port/tour.py --exe .local/port/bin-gh-win32/OpenCossacks3.exe --segv-log
                                                    # with the heaptrc build under gdb: access violations by stack
    python tools/port/tour.py --parts map,play --exe .local/port/bin-chk-win32/OpenCossacks3.exe

Parts: b (the batches of objects logs/tour/bNNN.script, each followed by logs/tour/clear.script), v (the objects
of the environment player, vNNN.script + clearenv.script), map (logs/tour/loadmap.script and two camera moves),
play (the map, then the ten camera scripts camN.script over about four minutes). The scripts live in the game
folder (.local/port/game/logs/tour), not in the repository. Every run goes through run.py --quiet;
never two at once. The summary (one line a run, the stacks of the access violations with --segv-log) is printed
and written to .local/port/tour-<time>.txt."""
import argparse
import collections
import datetime
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
RUNS = ROOT / '.local/port/runs'
START = 'wait:26 click:579,522 wait:8 mouse:off'      # the main menu, then the editor


def scripts(game, prefix):
    return sorted(int(p.stem[1:]) for p in (Path(game) / 'logs/tour').glob(prefix + '[0-9][0-9][0-9].script'))


def segments(game):
    out = []
    b = scripts(game, 'b')
    for i in range(0, len(b), 8):
        steps = ' '.join(f'script:logs\\tour\\b{k:03d}.script wait:2 script:logs\\tour\\clear.script wait:1'
                         for k in b[i:i + 8])
        out.append(('b', f'b{b[i]:03d}', 110, f'{START} {steps}'))
    v = scripts(game, 'v')
    for i in range(0, len(v), 15):
        steps = ' '.join(f'script:logs\\tour\\v{k:03d}.script wait:2 script:logs\\tour\\clearenv.script wait:1'
                         for k in v[i:i + 15])
        out.append(('v', f'v{v[i]:03d}', 120, f'{START} {steps}'))
    out.append(('map', 'map', 130, f'{START} script:logs\\tour\\loadmap.script wait:60 '
                                   'script:logs\\tour\\cam1.script wait:5 script:logs\\tour\\cam2.script wait:5'))
    cams = ' '.join(f'script:logs\\tour\\cam{i}.script wait:18' for i in range(1, 11))
    out.append(('play', 'play', 300, f'{START} script:logs\\tour\\loadmap.script wait:50 {cams}'))
    return out


def stacks(gdb_txt):
    """The first four frames of every SIGSEGV in a gdb.txt of run.py --segv-log, counted."""
    c = collections.Counter()
    text = gdb_txt.read_text(encoding='utf-8', errors='replace') if gdb_txt.exists() else ''
    for block in text.split('received signal SIGSEGV')[1:]:
        frames = re.findall(r'^#[0-3] +(?:0x[0-9a-f]+ in )?(\w+) .*? at (\S+)$', block, re.M)[:4]
        c[' <- '.join(f'{f} {w}' for f, w in frames)] += 1
    return c


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('--game', default=str(ROOT / '.local/port/game'))
    ap.add_argument('--exe', default=str(ROOT / '.local/port/bin-win32/OpenCossacks3.exe'))
    ap.add_argument('--parts', default='b,v,map,play', help='comma list of b, v, map, play')
    ap.add_argument('--segv-log', action='store_true', help='run under gdb and count the access violations')
    a = ap.parse_args()
    parts = set(a.parts.split(','))
    segs = [s for s in segments(a.game) if s[0] in parts]
    if not segs:
        sys.exit('nothing to run (are the scripts in ' + str(Path(a.game) / 'logs/tour') + '?)')
    lines = [f'tour {datetime.datetime.now(datetime.timezone.utc):%Y-%m-%d %H:%M} UTC, exe {Path(a.exe).name}, '
             f'{len(segs)} runs{", under gdb" if a.segv_log else ""}']
    print(lines[0], flush=True)
    bad = 0
    for _, name, secs, steps in segs:
        before = set(RUNS.iterdir()) if RUNS.exists() else set()
        cmd = [sys.executable, str(ROOT / 'tools/port/run.py'), '--quiet', '--exe', a.exe,
               '--game', a.game, '--seconds', str(secs), '--steps', steps]
        cmd += ['--segv-log'] if a.segv_log else ['--no-gdb']
        p = subprocess.run(cmd, capture_output=True, text=True, encoding='utf-8', errors='replace', cwd=ROOT)
        out = p.stdout + p.stderr
        new = sorted(set(RUNS.iterdir()) - before) if RUNS.exists() else []
        run = new[-1] if new else None
        windows = out.count('class=OC3DiagWindow')
        segv = stacks(run / 'gdb.txt') if (run and a.segv_log) else collections.Counter()
        line = (f'{name:6} run={run.name if run else "?"} error windows={windows}'
                + (f' access violations={sum(segv.values())}' if a.segv_log else ''))
        bad += windows > 0 or sum(segv.values()) > 0
        lines.append(line)
        print(line, flush=True)
        for st, n in segv.most_common(6):
            lines.append(f'    {n:5} {st}')
            print(lines[-1], flush=True)
    lines.append(f'{len(segs) - bad} of {len(segs)} runs clean')
    print(lines[-1])
    report = ROOT / f'.local/port/tour-{datetime.datetime.now():%Y%m%d-%H%M%S}.txt'
    report.write_text('\n'.join(lines) + '\n', encoding='utf-8')
    return 1 if bad else 0


if __name__ == '__main__':
    sys.exit(main())
