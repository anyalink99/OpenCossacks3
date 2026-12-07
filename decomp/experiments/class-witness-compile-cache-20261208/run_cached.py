"""Class-witness route scripts with two result-preserving speedups (PERF15, wave 14).

    python decomp/experiments/class-witness-compile-cache-20261208/run_cached.py ROUTE SCRIPT [arguments]
    e.g. ... run_cached.py decomp/experiments/class-metadata-witness-45-20261207 discover.py --inventory INV --check
         ... run_cached.py decomp/experiments/class-metadata-witness-45-20261207 tests.py

ROUTE's own SCRIPT (discover.py, tests.py or verify.py) runs unchanged as __main__ with its own arguments, after three
bindings in the route's witness and evidence modules (imported once, before the script, which reuses them):

1. witness.Image.typeinfo_cells is memoised by content. It is a pure function of the image's bytes and relocation
   set; evidence.detached_class_units calls it once per checked item when the caller did not set
   typeinfo_cells_cache (tests.py and verify.py do not): one declared_fields pass of route 45 called it 1,784 times,
   164 of its 169 s, and tests.py runs declared_fields once per negative test. The memo key is the image's bytes and
   relocation set (both compared in full on a hit, not by identity); every call returns a fresh copy of the dict and
   its lists, so a caller that mutates its result cannot affect another.
2. evidence's re.findall over large texts (at least LARGE_TEXT characters: the IDR map) is memoised. One
   declared_fields pass scans the same 20 MB IDR map with the same few patterns 2,470 times (34 of its 46 s with
   item 1). re.findall is a pure function of (pattern, flags, text); the memo key holds the text itself and a hit
   requires the same pattern, flags and an equal text (identity, else full comparison); each call returns a new list
   (of str or tuples of str, which are immutable). Every other `re` use of evidence is the module's own.
3. DCC32 calls (witness.compile_group -> subprocess.run) go through `cached_run`, a content-addressed compile cache.
   A discover compiles one witness per accepted Pascal layer (383 compiles for route 45, 81 of its 197 s) although
   almost all of them are unchanged between two runs; only compiles whose complete input set is new are run.

Cache key (SHA-256 of a canonical JSON) = every input the compile can see:
  * the bytes of every file of the compiler's directory (DCC32.EXE, its DLLs and any DCC32.CFG) and of every
    directory named by -U/-I/-R outside the temporary witness directory (the Delphi library), hashed once per process;
  * the command line with the temporary directory replaced by a fixed token (flags, search order);
  * the name and bytes of every file in the working directory and in every temporary unit directory.
Value (successful compiles only): DCC32's return code, stdout and stderr, and the bytes of build/ClassWitness.dll and
build/ClassWitness.map (the only outputs compile_group reads), stored with their SHA-256. A failing compile is never
stored (its message names the temporary directory and drives discover's retry), so it always runs fresh.
Measured equivalence (test_cache.py): equal inputs give identical DLL bytes, and the MAP and stdout differ only in the
random temporary file names of the MAP's "Bound resource files" section and DCC32's timing figure; witness.Image
reads neither (it parses the PE image and the MAP's 0001: publics and module lines). A hit re-checks those digests and the entry's own
key; an entry that fails either check is refused and the compile runs fresh (and replaces it). A changed input is a
different key, so it is never served from the cache. Entries live in .local/class-witness-compile-cache/ (machine
local, never committed); C3_WITNESS_CACHE=read-only uses entries without storing, =off disables the cache.
Paths in the key are written relative to fixed tokens (the temporary directory, the repository root), so clones with
the same file contents share entries; contents are always hashed.
"""
import hashlib
import json
import os
import re
from pathlib import Path
import runpy
import shutil
import subprocess
import sys
import tempfile
import threading
import types

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
CACHE = ROOT / '.local/class-witness-compile-cache'
OUTPUTS = ('ClassWitness.dll', 'ClassWitness.map')
TOKEN = '<WITNESS-TMP>'
STATS = dict(hits=0, misses=0, refused=0, stored=0, bypass=0, cells_computed=0, cells_reused=0, scans_computed=0, scans_reused=0)
_dirs = {}
_lock = threading.Lock()
_real_run = subprocess.run


def sha(data):
    return hashlib.sha256(data).hexdigest()


def tree(path):
    """[name, sha256] of every file under `path` (sorted relative POSIX names)."""
    path = Path(path)
    return [[f.relative_to(path).as_posix(), sha(f.read_bytes())] for f in sorted(path.rglob('*')) if f.is_file()]


def fixed_tree(path):
    """tree() of a directory outside the witness directory, once per process."""
    key = os.path.normcase(os.path.abspath(path))
    with _lock:
        if key not in _dirs:
            _dirs[key] = tree(path)
        return _dirs[key]


def search_dirs(args):
    out = []
    for a in args:
        if a[:2] in ('-U', '-I', '-R'):
            out += [d for d in a[2:].split(';') if d]
    return out


def compile_key(args, cwd):
    tmp = os.path.normcase(os.path.abspath(Path(cwd).parent))
    norm = lambda s: s.replace(str(Path(cwd).parent), TOKEN).replace(str(ROOT), '<ROOT>')
    fixed, local = {}, {}
    compiler = Path(args[0])
    fixed[norm(str(compiler.parent))] = fixed_tree(compiler.parent)
    for d in search_dirs(args[1:]):
        if os.path.normcase(os.path.abspath(d)).startswith(tmp):
            local[norm(d)] = tree(d)
        else:
            fixed[norm(d)] = fixed_tree(d)
    work = [[f.name, sha(f.read_bytes())] for f in sorted(Path(cwd).iterdir()) if f.is_file()]
    require(all(not any(p.iterdir()) for p in Path(cwd).iterdir() if p.is_dir()), 'Unexpected witness work directory')
    body = dict(schema=1, args=[norm(a) for a in args], compiler=compiler.name, fixed=fixed, local=local, work=work,
                subdirs=sorted(p.name for p in Path(cwd).iterdir() if p.is_dir()))
    return sha(json.dumps(body, sort_keys=True).encode())


def require(ok, why):
    if not ok:
        raise ValueError(why)


def load(key):
    d = CACHE / key[:2] / key
    try:
        meta = json.loads((d / 'meta.json').read_bytes())
        require(meta['key'] == key, 'key')
        files = {}
        for name, digest in meta['outputs'].items():
            data = (d / name).read_bytes()
            require(sha(data) == digest, 'digest')
            files[name] = data
        return meta, files
    except FileNotFoundError:
        return None
    except (ValueError, KeyError, json.JSONDecodeError):
        with _lock:
            STATS['refused'] += 1
        return None


def store(key, run, build):
    files = {n: (build / n).read_bytes() for n in OUTPUTS if (build / n).is_file()}
    meta = dict(key=key, returncode=run.returncode, stdout=run.stdout, stderr=run.stderr,
                outputs={n: sha(b) for n, b in files.items()})
    final = CACHE / key[:2] / key
    final.parent.mkdir(parents=True, exist_ok=True)
    staging = Path(tempfile.mkdtemp(prefix='.new-', dir=final.parent))
    for n, b in files.items():
        (staging / n).write_bytes(b)
    (staging / 'meta.json').write_text(json.dumps(meta), encoding='utf-8')
    if final.exists():
        shutil.rmtree(final, ignore_errors=True)
    try:
        os.replace(staging, final)
        with _lock:
            STATS['stored'] += 1
    except OSError:  # another process stored the same key first
        shutil.rmtree(staging, ignore_errors=True)


def cached_run(args, *a, cwd=None, **k):
    if os.environ.get('C3_WITNESS_CACHE') == 'off' or a or cwd is None or Path(args[0]).name.upper() != 'DCC32.EXE' \
            or k.get('text') is not True or not k.get('capture_output'):
        with _lock:
            STATS['bypass'] += 1
        return _real_run(args, *a, cwd=cwd, **k)
    key = compile_key(args, cwd)
    build = Path(cwd) / 'build'
    hit = load(key)
    if hit is not None:
        meta, files = hit
        for n, b in files.items():
            (build / n).write_bytes(b)
        with _lock:
            STATS['hits'] += 1
        return subprocess.CompletedProcess(args, meta['returncode'], meta['stdout'], meta['stderr'])
    run = _real_run(args, cwd=cwd, **k)
    with _lock:
        STATS['misses'] += 1
    if run.returncode == 0 and os.environ.get('C3_WITNESS_CACHE') != 'read-only':
        store(key, run, build)
    return run


LARGE_TEXT = 1 << 20
_scans = {}  # (pattern, flags) -> [(text, result)]


class _MemoRe:
    """The `re` module for evidence.py, with findall memoised for large texts."""

    def __getattr__(self, name):
        return getattr(re, name)

    @staticmethod
    def findall(pattern, string, flags=0):
        if not isinstance(string, str) or len(string) < LARGE_TEXT or not isinstance(pattern, (str, re.Pattern)):
            return re.findall(pattern, string, flags)
        key = (pattern, flags)
        with _lock:
            entries = _scans.setdefault(key, [])
            hit = next((r for s, r in entries if s is string or s == string), None)
        if hit is None:
            hit = re.findall(pattern, string, flags)
            with _lock:
                entries.append((string, hit))
                del entries[:-2]
                STATS['scans_computed'] += 1
        else:
            with _lock:
                STATS['scans_reused'] += 1
        return list(hit)


_cells = []  # [(data, frozenset(reloc), result)], newest last; a handful of images per process


def memo_typeinfo_cells(original):
    def typeinfo_cells(self):
        data, reloc = self.data, frozenset(self.reloc)
        with _lock:
            hit = next((r for d, rl, r in _cells if d == data and rl == reloc), None)
        if hit is None:
            hit = original(self)
            with _lock:
                _cells.append((data, reloc, {k: list(v) for k, v in hit.items()}))
                del _cells[:-8]
                STATS['cells_computed'] += 1
        else:
            with _lock:
                STATS['cells_reused'] += 1
        return {k: list(v) for k, v in hit.items()}
    typeinfo_cells.__doc__ = original.__doc__
    return typeinfo_cells


def main():
    route, script = ROOT / sys.argv[1], sys.argv[2]
    require(script in ('discover.py', 'tests.py', 'verify.py'), 'Unsupported route script: ' + script)
    require((route / script).is_file() and (route / 'witness.py').is_file(), 'Not a class-witness route: ' + sys.argv[1])
    sys.path.insert(0, str(route))
    import witness  # the route's own module, imported once; the script's `import witness` reuses it
    require(Path(witness.__file__).resolve().parent == route.resolve(), 'Another witness module is imported')
    witness.subprocess = types.SimpleNamespace(run=cached_run, CompletedProcess=subprocess.CompletedProcess)
    witness.Image.typeinfo_cells = memo_typeinfo_cells(witness.Image.typeinfo_cells)
    import evidence  # likewise the route's own module
    require(Path(evidence.__file__).resolve().parent == route.resolve(), 'Another evidence module is imported')
    evidence.re = _MemoRe()
    sys.argv = [str(route / script), *sys.argv[3:]]
    try:
        runpy.run_path(str(route / script), run_name='__main__')
    finally:
        print(json.dumps(dict(compile_cache=STATS)), file=sys.stderr, flush=True)


if __name__ == '__main__':
    main()
