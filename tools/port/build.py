"""Compile the FPC port (x86_64-win64, mode Delphi) and summarise errors per unit.

    python tools/port/build.py              # compile port/OC3Port.lpr (all units), write .local/port/build-log.txt
    python tools/port/build.py --unit X     # compile one unit only
    python tools/port/build.py --program OpenCossacks3.lpr --target win32 --checks
                                            # checked development build -> .local/port/bin-chk-win32/OpenCossacks3.exe
    python tools/port/build.py --tests --checks   # unit tests with the same run-time checks
    python tools/port/build.py --diff       # differential harness: original exe routines against the port
    python tools/port/build.py --program OpenCossacks3.lpr --target win32 --heaptrc
                                            # heaptrc build -> .local/port/bin-gh-win32/OpenCossacks3.exe (freed memory
                                            # is filled with $F0: run it with run.py --segv-log --exe ...)
Only the units under port/ and the FPC RTL/FCL/LCL are on the search path."""
import argparse
import os
import datetime
import re
import shutil
import subprocess
import sys
from collections import Counter, defaultdict
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
FPCROOT = ROOT / '.local/fpc64'
FPC = FPCROOT / 'fpc/3.2.2/bin/x86_64-win64/fpc.exe'
PORT = ROOT / 'port'
OUT = ROOT / '.local/port'
SEARCH = ['port/compat', 'port/diag', 'port/game', 'port/decl']
TESTS = 'port/tests'


TARGETS = {'win64': ('win64', 'x86_64', 'x86_64-win64'), 'win32': ('win32', 'i386', 'i386-win32')}
TARGET = 'win64'
DEBUG = False
CHECKS = False
# --checks: range (-Cr), overflow (-Co), stack (-Ct) checks and assertions (-Sa); OC3CHECKS is defined. Routines
# that wrap around as in the original turn them off locally ({$PUSH}{$R-}{$Q-} ... {$POP}). The object checks (-CR)
# are left out of the game: the script engine casts its objects unchecked as the original (DSTypeArray 0x517FF0
# raised EInvalidCast at the start); --object-checks adds them for the unit tests or a hunt of casts.
CHECK_ARGS = ['-Cr', '-Co', '-Ct', '-Sa', '-dOC3CHECKS']
# --heaptrc: the heap trace unit (-gh). Freed blocks are filled with $F0, so a read of a freed object fails at once
# instead of reading the old contents (the Delphi 7 heap of the original kept them: XHighlight, 4b24fdf15). Exit
# with the test step `quit` and HEAPTRC=log=<file> in the environment for the report of unfreed blocks.
HEAPTRC = False
# extra compiler options of a program (--diff: another image base, so that the original's range is free)
EXTRA = []


SYMBOLS = OUT / 'symbols'


def keep_symbols(exe):
    """Release builds: the .dbg named by the exe's .gnu_debuglink goes to the symbols folder as <name>-<crc>.dbg.

    Players get the exe without it; their error reports name it by this CRC-32, and
    OC3Symbolize <report> <symbols folder> resolves the stack with it."""
    import struct
    import zlib
    if not exe.exists():
        return
    b = exe.read_bytes()[:4096]
    pe = struct.unpack_from('<I', b, 0x3c)[0]
    nsec, symptr, nsym, optsz = struct.unpack_from('<H', b, pe + 6)[0], *struct.unpack_from('<II', b, pe + 12), \
        struct.unpack_from('<H', b, pe + 20)[0]
    so = pe + 24 + optsz
    for i in range(nsec):
        rs, rp = struct.unpack_from('<II', b, so + i * 40 + 16)
        name = b[so + i * 40:so + i * 40 + 8].rstrip(b'\0')
        if name.startswith(b'/') or name == b'.gnu_debuglink':
            with open(exe, 'rb') as f:
                f.seek(rp)
                d = f.read(rs)
            n = d.find(b'\0')
            if n <= 0 or not d[:n].endswith(b'.dbg'):
                continue
            crc = struct.unpack_from('<I', d, (n + 4) & ~3)[0]
            dbg = exe.with_name(d[:n].decode())
            if not dbg.exists() or zlib.crc32(dbg.read_bytes()) & 0xffffffff != crc:
                print(f'warning: {dbg.name} missing or not of this exe (crc {crc:08X})')
                return
            SYMBOLS.mkdir(parents=True, exist_ok=True)
            dest = SYMBOLS / f'{dbg.stem}-{crc:08X}.dbg'
            if not dest.exists():
                shutil.copy2(dbg, dest)
            print(f'symbols: {dest.relative_to(ROOT)} (keep it; players get {exe.name} only)')
            return


def fpc_args(target, unit_out, exe_out=None):
    os_, cpu, lib = TARGETS[TARGET]
    # release: line info in a separate .dbg file next to the exe (-Xg, read through .gnu_debuglink), so that
    # the error reports of OC3Diag name units and lines while the exe stays small
    dbg = ['-gw2', '-gl'] if DEBUG else ['-gw2', '-gl', '-Xg']
    # debug builds are our development builds: OC3DEVBUILD turns the error window on by default (OC3Diag)
    if DEBUG:
        dbg.append('-dOC3DEVBUILD')
    if CHECKS:
        dbg += CHECK_ARGS
    if HEAPTRC:
        dbg.append('-gh')
    args = [str(FPC), f'-T{os_}', f'-P{cpu}', '-Mdelphi', '-Sh', '-Se100', '-vewn', '-l-', *dbg, '-O1',
            f'-FU{unit_out}', '-dOC3PORT',
            f'-Fu{FPCROOT / "lcl/units" / lib}', f'-Fu{FPCROOT / "lcl/units" / lib / "win32"}',
            f'-Fu{FPCROOT / "components/synedit/units" / lib / "win32"}',
            f'-Fu{FPCROOT / "components/lazedit/lib" / lib}',
            f'-Fu{FPCROOT / "components/lazutils/lib" / lib}', f'-Fi{PORT / "inc"}', f'-Fu{GEN}']
    for s in SEARCH:
        args.append(f'-Fu{ROOT / s}')
        args.append(f'-Fi{ROOT / s}')
    args += EXTRA
    if exe_out:
        args.append(f'-FE{exe_out}')
    args.append(str(target))
    return args


GEN = OUT / 'gen'


def write_build_info():
    """OC3DiagBuild.pas: the build text of the error reports (commit, date, target). Rewritten only on change."""
    def git(*a):
        r = subprocess.run(['git', *a], capture_output=True, text=True, cwd=ROOT)
        return r.stdout.strip() if r.returncode == 0 else ''
    commit = git('rev-parse', '--short=12', 'HEAD') or 'unknown'
    dirty = ' +local changes' if git('status', '--porcelain', '--untracked-files=no') else ''
    kind = 'debug+checks' if CHECKS else 'debug+heaptrc' if HEAPTRC else 'debug' if DEBUG else 'release'
    text = (f'commit {commit}{dirty}, ' + kind + f', {TARGET}, built ' +
            datetime.datetime.now(datetime.timezone.utc).strftime('%Y-%m-%d %H:%M UTC'))
    src = ('unit OC3DiagBuild;\n{ generated by tools/port/build.py }\ninterface\n'
           f"const\n  OC3BuildText = '{text} (FPC ' + {{$I %FPCVERSION%}} + ')';\nimplementation\nend.\n")
    GEN.mkdir(parents=True, exist_ok=True)
    f = GEN / 'OC3DiagBuild.pas'
    old = f.read_text(encoding='utf-8') if f.exists() else ''
    # the time stamp alone does not force a rebuild of the unit
    if old.split('built ')[0] != src.split('built ')[0]:
        f.write_text(src, encoding='utf-8')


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
    ap.add_argument('--diff', action='store_true',
                    help='build the differential harness port/tests/OC3Diff.lpr (win32, image base $10000000) and '
                         'run it under two control words: pure routines of the original exe against the port '
                         '(skipped without the exe)')
    ap.add_argument('--inputs', type=int, default=4000, help='--diff: inputs per routine')
    ap.add_argument('--seed', default='0', help='--diff: a hex number, other inputs than those of every run')
    ap.add_argument('--parts', type=int, default=1, help='--diff: processes per control word (for many inputs)')
    ap.add_argument('--checks', action='store_true',
                    help='checked debug build (-Cr -Co -Ct -Sa, defines OC3CHECKS); implies --debug; own unit '
                         'folder (default --out chk / tests-chk), exe in .local/port/bin-chk-<target>, log '
                         'build-log-chk.txt: never overwrites the normal build')
    ap.add_argument('--object-checks', action='store_true', help='with --checks: also the object checks (-CR)')
    ap.add_argument('--heaptrc', action='store_true',
                    help='debug build with the heap trace unit (-gh); own unit folder (default --out gh), exe in '
                         '.local/port/bin-gh-<target>, log build-log-gh.txt')
    a = ap.parse_args()
    global SEARCH, TARGET, DEBUG, CHECKS, CHECK_ARGS, HEAPTRC, EXTRA
    CHECKS = a.checks
    HEAPTRC = a.heaptrc and not CHECKS
    if a.heaptrc and CHECKS:
        sys.exit('--heaptrc and --checks are separate builds')
    if a.object_checks:
        CHECK_ARGS = CHECK_ARGS + ['-CR']
    if a.tests:
        a.target, a.debug, a.program = 'win32', True, '../' + TESTS + '/OC3Tests.lpr'
        a.out = a.out or ('tests-chk' if CHECKS else 'tests')
        SEARCH = SEARCH + [TESTS]
    if a.diff:
        a.target, a.debug, a.program = 'win32', True, '../' + TESTS + '/OC3Diff.lpr'
        a.out = a.out or 'diff'
        SEARCH = SEARCH + [TESTS]
        EXTRA = ['-WB10000000']
    if CHECKS:
        a.debug = True
        a.out = a.out or 'chk'
    if HEAPTRC:
        a.debug = True
        a.out = a.out or 'gh'
    TARGET = a.target
    DEBUG = a.debug
    if a.decl_only:
        SEARCH = [x for x in SEARCH if x != 'port/game']
    write_build_info()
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
        bin_ = 'bin-chk' if CHECKS else 'bin-gh' if HEAPTRC else 'bin'
        target, exe = PORT / a.program, OUT / (bin_ if TARGET == 'win64' else bin_ + '-' + TARGET)
        exe.mkdir(parents=True, exist_ok=True)
        # a debug build keeps its line info in the exe: a .dbg left by a release build would belong to another exe
        stale_dbg = exe / (Path(a.program).stem + '.dbg')
        if DEBUG and stale_dbg.exists():
            stale_dbg.unlink()
    p = subprocess.run(fpc_args(target, unit_out, exe), capture_output=True, text=True, cwd=ROOT,
                       encoding='utf-8', errors='replace')
    log = p.stdout + p.stderr
    if p.returncode and ('Internal error 200611031' in log or 'Compilation raised exception internally' in log):
        # FPC 3.2.2 stops so (XCover, XSpacePartition) after an interface change of a unit used (stale .ppu): the unit
        # folder is emptied and the build is run once more (port/KNOWLEDGE.md)
        print('note: FPC internal error 200611031 (stale units): emptying', unit_out.name, 'and building again')
        shutil.rmtree(unit_out, ignore_errors=True)
        unit_out.mkdir(parents=True, exist_ok=True)
        p = subprocess.run(fpc_args(target, unit_out, exe), capture_output=True, text=True, cwd=ROOT,
                           encoding='utf-8', errors='replace')
        log = p.stdout + p.stderr
    chk = '-chk' if CHECKS else '-gh' if HEAPTRC else ''
    (OUT / (f'build-log{chk}.txt' if not a.unit else f'unit-{a.unit}{chk}.txt')).write_text(log, encoding='utf-8')
    errs = summarise(log)
    print('exit', p.returncode, '| files with errors:', len(errs), '| errors:', sum(len(v) for v in errs.values()))
    for f, v in sorted(errs.items(), key=lambda x: -len(x[1]))[:15]:
        print(f'  {f}: {len(v)}  first: line {v[0][0]}: {v[0][1][:150]}')
    if not a.unit and not DEBUG and p.returncode == 0 and Path(a.program).stem == 'OpenCossacks3':
        keep_symbols(exe / (Path(a.program).stem + '.exe'))
    tail = [l for l in log.splitlines() if 'Fatal' in l or 'Compilation aborted' in l]
    for l in tail[:5]:
        print(' ', l[:200])
    if a.tests and p.returncode == 0:
        env = dict(os.environ)
        game = ROOT / '.local/port/game'
        if 'OC3_GAME_DIR' not in env and (game / 'data').is_dir():
            env['OC3_GAME_DIR'] = str(game)        # the tests that read the game's own files
        checks = [subprocess.Popen([sys.executable, str(ROOT / 'tools/port' / t)], cwd=ROOT)
                  for t in ('forcounters.py', 'halfsums.py')]       # loop counters after their loop, rounded half sums
        r = subprocess.run([str(exe / 'OC3Tests.exe'), '--all', '--format=plain'], cwd=ROOT, env=env)
        sys.exit(max([c.wait() for c in checks]) or r.returncode)      # a finding of the checks: also a failure
    if a.diff and p.returncode == 0:
        # both control words at the same time: under $1372 NaN, infinity and x / 0 raise an exception; $127F (every
        # exception masked) is what the running game has, and shows what comes after them
        runs = []
        for cw in ('1372', '127F'):
            for k in range(1, a.parts + 1):
                args = ['-cw', cw, '-n', str(a.inputs), '-seed', a.seed, '-part', f'{k}/{a.parts}']
                runs.append((cw, k, subprocess.Popen([str(exe / 'OC3Diff.exe'), *args], cwd=ROOT, text=True,
                                                     encoding='utf-8', errors='replace', stdout=subprocess.PIPE)))
        for k in range(1, a.parts + 1):                         # every function of the script API, a few inputs each
            args = ['-cw', '127F', '-fnstest', '10', '-seed', a.seed, '-part', f'{k}/{a.parts}']
            runs.append(('fns', k, subprocess.Popen([str(exe / 'OC3Diff.exe'), *args], cwd=ROOT, text=True,
                                                    encoding='utf-8', errors='replace', stdout=subprocess.PIPE)))
        with ThreadPoolExecutor(len(runs)) as pool:             # the pipes are read at the same time
            texts = list(pool.map(lambda x: x[2].communicate()[0], runs))
        for cw in ('1372', '127F', 'fns'):
            log = OUT / f'diff-{cw}.txt'
            what = 'script functions' if cw == 'fns' else 'control word $' + cw
            print(f'==== {what} (the whole output: .local/port/{log.name})')
            log.write_text('\n'.join(t for (c, _, _), t in zip(runs, texts) if c == cw), encoding='utf-8')
            for (c, k, r), text in zip(runs, texts):
                if c != cw:
                    continue
                lines = text.splitlines()
                for n, line in enumerate(lines):
                    if re.search(r'-> [1-9]\d* of ', line):
                        start = max(m for m in range(n) if not lines[m].startswith(' '))
                        print('\n'.join(x[:300] for x in lines[start:n + 1]))
                if r.returncode not in (0, 1):
                    print(f'part {k}: exit code {r.returncode & 0xFFFFFFFF:X} in', *lines[-1:])
                else:
                    print(*lines[-1:])
        sys.exit(max(1 if r.returncode else 0 for _, _, r in runs))
    sys.exit(p.returncode)


if __name__ == '__main__':
    main()
