"""Compile the FPC port (x86_64-win64, mode Delphi) and summarise errors per unit.

    python tools/port/build.py              # compile port/OC3Port.lpr (all units), write .local/port/build-log.txt
    python tools/port/build.py --unit X     # compile one unit only
Only the units under port/ and the FPC RTL/FCL/LCL are on the search path."""
import argparse
import re
import subprocess
import sys
from collections import Counter, defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
FPCROOT = ROOT / '.local/fpc64'
FPC = FPCROOT / 'fpc/3.2.2/bin/x86_64-win64/fpc.exe'
PORT = ROOT / 'port'
OUT = ROOT / '.local/port'
SEARCH = ['port/compat', 'port/game', 'port/decl']
TESTS = 'port/tests'


TARGETS = {'win64': ('win64', 'x86_64', 'x86_64-win64'), 'win32': ('win32', 'i386', 'i386-win32')}
TARGET = 'win64'
DEBUG = False


def fpc_args(target, unit_out, exe_out=None):
    os_, cpu, lib = TARGETS[TARGET]
    dbg = ['-gw2', '-gl'] if DEBUG else ['-Xs']
    args = [str(FPC), f'-T{os_}', f'-P{cpu}', '-Mdelphi', '-Sh', '-Se100', '-vewn', '-l-', *dbg, '-O1',
            f'-FU{unit_out}', '-dOC3PORT',
            f'-Fu{FPCROOT / "lcl/units" / lib}', f'-Fu{FPCROOT / "lcl/units" / lib / "win32"}',
            f'-Fu{FPCROOT / "components/synedit/units" / lib / "win32"}',
            f'-Fu{FPCROOT / "components/lazedit/lib" / lib}',
            f'-Fu{FPCROOT / "components/lazutils/lib" / lib}', f'-Fi{PORT / "inc"}']
    for s in SEARCH:
        args.append(f'-Fu{ROOT / s}')
        args.append(f'-Fi{ROOT / s}')
    if exe_out:
        args.append(f'-FE{exe_out}')
    args.append(str(target))
    return args


def summarise(log):
    errs = defaultdict(list)
    rx = re.compile(r'^(.*?\.(?:pas|lpr|inc|pp))\((\d+),(\d+)\) (Error|Fatal): (.*)$', re.I)
    for line in log.splitlines():
        m = rx.match(line.strip())
        if m:
            errs[Path(m.group(1)).name].append((int(m.group(2)), m.group(5)))
    return errs


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--unit')
    ap.add_argument('--program', default='OC3Port.lpr')
    ap.add_argument('--decl-only', action='store_true', help='ignore port/game (type skeleton only)')
    ap.add_argument('--out', default=None, help='unit output directory name under .local/port')
    ap.add_argument('--target', choices=sorted(TARGETS), default='win64')
    ap.add_argument('--debug', action='store_true', help='DWARF debug info and line info (-gw2 -gl), no strip')
    ap.add_argument('--tests', action='store_true', help='build port/tests/OC3Tests.lpr for win32 and run it')
    a = ap.parse_args()
    global SEARCH, TARGET, DEBUG
    if a.tests:
        a.target, a.debug, a.program = 'win32', True, '../' + TESTS + '/OC3Tests.lpr'
        a.out = a.out or 'tests'
        SEARCH = SEARCH + [TESTS]
    TARGET = a.target
    DEBUG = a.debug
    if a.decl_only:
        SEARCH = [x for x in SEARCH if x != 'port/game']
    unit_out = OUT / (a.out or ('units-decl' if a.decl_only else 'units'))
    if TARGET != 'win64':
        unit_out = unit_out.with_name(unit_out.name + '-' + TARGET)
    unit_out.mkdir(parents=True, exist_ok=True)
    if a.unit:
        cand = [p for s in SEARCH for p in (ROOT / s).glob(a.unit + '.pas')]
        if not cand:
            sys.exit('unit not found: ' + a.unit)
        target, exe = cand[0], None
    else:
        target, exe = PORT / a.program, OUT / ('bin' if TARGET == 'win64' else 'bin-' + TARGET)
        exe.mkdir(parents=True, exist_ok=True)
    p = subprocess.run(fpc_args(target, unit_out, exe), capture_output=True, text=True, cwd=ROOT,
                       encoding='utf-8', errors='replace')
    log = p.stdout + p.stderr
    (OUT / ('build-log.txt' if not a.unit else f'unit-{a.unit}.txt')).write_text(log, encoding='utf-8')
    errs = summarise(log)
    print('exit', p.returncode, '| files with errors:', len(errs), '| errors:', sum(len(v) for v in errs.values()))
    for f, v in sorted(errs.items(), key=lambda x: -len(x[1]))[:15]:
        print(f'  {f}: {len(v)}  first: line {v[0][0]}: {v[0][1][:150]}')
    tail = [l for l in log.splitlines() if 'Fatal' in l or 'Compilation aborted' in l]
    for l in tail[:5]:
        print(' ', l[:200])
    if a.tests and p.returncode == 0:
        r = subprocess.run([str(exe / 'OC3Tests.exe'), '--all', '--format=plain'], cwd=ROOT)
        sys.exit(r.returncode)
    sys.exit(p.returncode)


if __name__ == '__main__':
    main()
