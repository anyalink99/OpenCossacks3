"""Coverage map build with batched Git blob reads: the unchanged semantic-coverage-map/build.py.

    python decomp/experiments/checkpoint-speed-20261124/map_speed.py OUTPUT [build.py arguments ...]

The daily history (docs/recovery-progress-history/collect.py) reads every manifest part at every
snapshot with `git show REV:PATH`, one process each: about 1,900 processes and 75 s of a 94 s map
build. This wrapper answers `git show REV:PATH` from one `git cat-file --batch` process when the object
is a blob: the same bytes `git show` prints for a blob, since no textconv applies without --textconv.
Anything else (trees, missing objects, other commands) runs the original subprocess, so output and
errors are unchanged.
"""
import runpy
import subprocess
import sys
import threading
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
BUILD = ROOT / 'decomp/experiments/semantic-coverage-map/build.py'
STATS = dict(batched=0, fallback=0)


class CatFile:
    def __init__(self, cwd):
        self.proc = subprocess.Popen(['git', 'cat-file', '--batch'], cwd=cwd, stdin=subprocess.PIPE,
                                     stdout=subprocess.PIPE)
        self.lock = threading.Lock()

    def blob(self, spec):
        if '\n' in spec:
            return None
        with self.lock:
            self.proc.stdin.write(spec.encode('utf-8') + b'\n')
            self.proc.stdin.flush()
            header = self.proc.stdout.readline().rstrip(b'\n').split(b' ')
            if len(header) != 3:  # "<spec> missing" or ambiguous
                return None
            _, kind, size = header
            data = self.proc.stdout.read(int(size))
            self.proc.stdout.read(1)  # trailing LF
        return data if kind == b'blob' else None


_original = subprocess.check_output
_readers = {}


def check_output(args, *a, **k):
    if (isinstance(args, (list, tuple)) and len(args) == 3 and args[0] == 'git' and args[1] == 'show'
            and ':' in str(args[2]) and not a and set(k) <= {'cwd'}):
        cwd = str(Path(k.get('cwd') or '.').resolve())
        reader = _readers.get(cwd) or _readers.setdefault(cwd, CatFile(cwd))
        data = reader.blob(str(args[2]))
        if data is not None:
            STATS['batched'] += 1
            return data
    STATS['fallback'] += 1
    return _original(args, *a, **k)


def main():
    subprocess.check_output = check_output
    sys.argv = [str(BUILD), *sys.argv[1:]]
    sys.path.insert(0, str(BUILD.parent))  # as when Python runs build.py directly
    try:
        runpy.run_path(str(BUILD), run_name='__main__')
    finally:
        for reader in _readers.values():
            reader.proc.stdin.close()
            reader.proc.wait()
        print('map_speed', STATS, flush=True)


if __name__ == '__main__':
    main()
