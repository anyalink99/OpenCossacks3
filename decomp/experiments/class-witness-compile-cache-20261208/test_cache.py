"""Tests of the class-witness compile cache (PERF15). Runs a few real DCC32 compiles of a tiny witness library.

    python decomp/experiments/class-witness-compile-cache-20261208/test_cache.py
"""
import importlib.util
import json
import re
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
spec = importlib.util.spec_from_file_location('_witness_cache_test', HERE / 'run_cached.py')
C = importlib.util.module_from_spec(spec)
spec.loader.exec_module(C)
COMPILER = ROOT / 'decomp/recovered/tools/Delphi7/bin/DCC32.EXE'
LIBRARY = ROOT / 'decomp/recovered/tools/Delphi7/lib'
FLAGS = ['-B', '-Q', '-GD', '-Ebuild', '-Nbuild', '-$O+', '-$R-', '-$Q-', '-$B-']  # witness.FLAGS
DPR = b'library ClassWitness;\r\nuses WitnessUnit;\r\nbegin\r\n  TW.Create.Free;\r\nend.\r\n'
UNIT = b'unit WitnessUnit;\r\ninterface\r\ntype\r\n  TW = class(TObject)\r\n    FA: Integer;\r\n  end;\r\nimplementation\r\nend.\r\n'
results = []


def check(name, ok, why=''):
    results.append((name, bool(ok), why))


def compile_once(unit=UNIT, dpr=DPR, run=None):
    """compile_group's layout: TMP/w (dpr, files, build/), TMP/u0 (unit directory); returns rc, stdout, dll, map."""
    with tempfile.TemporaryDirectory(prefix='cw30-') as tmp:
        work, u0 = Path(tmp) / 'w', Path(tmp) / 'u0'
        work.mkdir()
        u0.mkdir()
        (u0 / 'WitnessUnit.pas').write_bytes(unit)
        (work / 'ClassWitness.dpr').write_bytes(dpr)
        (work / 'build').mkdir()
        flags = FLAGS + ['-U' + ';'.join([str(LIBRARY), str(u0)]), '-I' + str(u0), '-R' + str(u0)]
        r = (run or C.cached_run)([str(COMPILER), *flags, 'ClassWitness.dpr'], cwd=work, capture_output=True,
                                  text=True, errors='replace', creationflags=0x08000000)
        out = [(work / 'build' / n).read_bytes() if (work / 'build' / n).exists() else None for n in C.OUTPUTS]
        return r.returncode, r.stdout, out[0], out[1]


def normal(result):
    """A compile result without its two run-specific details: DCC32's timing figure in stdout and the random
    temporary file names of the MAP's "Bound resource files" section (neither is read by witness.Image or by discover:
    Image parses only 0001: publics and module lines, and a failure is recorded by group name)."""
    rc, out, dll, map_ = result
    out = re.sub(r'\d+\.\d+ seconds', 'N seconds', out)
    if map_:
        map_ = re.sub(rb'(Bound resource files\r\n\r\n)(?:[^\r\n]+\r\n)+', rb'\1<resources>\r\n', map_)
    return rc, out, dll, map_


def parsed(result):
    sys.path.insert(0, str(ROOT / 'decomp/experiments/class-metadata-witness-45-20261207'))
    import witness
    image = witness.Image(result[2], result[3].decode('latin1'))
    return image.data, image.publics, image.modules, sorted(image.reloc)


def stats():
    return dict(C.STATS)


with tempfile.TemporaryDirectory() as cache:
    C.CACHE = Path(cache)
    fresh_a = compile_once(run=subprocess.run)
    fresh_b = compile_once(run=subprocess.run)
    check('baseline: the tiny witness compiles', fresh_a[0] == 0 and fresh_a[2] and fresh_a[3], fresh_a[1][-200:])
    check('DCC32 output for equal inputs in another temporary directory: identical dll bytes',
          fresh_a[2] == fresh_b[2])
    check('... identical map and stdout up to the bound-resource temp names and the timing figure',
          normal(fresh_a) == normal(fresh_b))
    check('... identical witness.Image (data, publics, modules, relocations)', parsed(fresh_a) == parsed(fresh_b))
    s0 = stats()
    before = set(Path(cache).glob('*/*'))
    miss = compile_once()
    key_dir, = set(Path(cache).glob('*/*')) - before
    hit = compile_once()
    s1 = stats()
    check('first compile is a miss and is stored', s1['misses'] - s0['misses'] == 1 and s1['stored'] - s0['stored'] == 1)
    check('second compile of the same inputs is served from the cache', s1['hits'] - s0['hits'] == 1, str(s1))
    check('a hit returns the fresh compile result (rc, stdout, dll, map bytes)', hit == miss and normal(hit) == normal(fresh_a) and parsed(hit) == parsed(fresh_a))
    other = UNIT.replace(b'FA: Integer', b'FA: Int64')
    changed = compile_once(unit=other)
    s2 = stats()
    check('a changed input file is not served from the cache (negative)', s2['misses'] - s1['misses'] == 1
          and s2['hits'] == s1['hits'] and normal(changed) == normal(compile_once(unit=other, run=subprocess.run)), str(s2))
    changed_dpr = compile_once(dpr=DPR.replace(b'begin', b'{x}\r\nbegin'))
    s3 = stats()
    check('a changed dpr is not served from the cache (negative)', s3['misses'] - s2['misses'] == 1)
    (key_dir / 'ClassWitness.map').write_bytes(b'tampered')
    again = compile_once()
    s4 = stats()
    check('a tampered cached output is refused and compiled afresh (negative)', s4['refused'] - s3['refused'] == 1
          and normal(again) == normal(fresh_a), str(s4))
    meta = json.loads((key_dir / 'meta.json').read_bytes())
    meta['key'] = '0' * 64
    (key_dir / 'meta.json').write_text(json.dumps(meta), encoding='utf-8')
    again = compile_once()
    s5 = stats()
    check('an entry stored under another key is refused (negative)', s5['refused'] - s4['refused'] == 1 and normal(again) == normal(fresh_a))
    bad = UNIT.replace(b'FA: Integer;', b'FA: NoSuchType;')
    s6 = stats()
    f1, f2 = compile_once(unit=bad), compile_once(unit=bad)
    s7 = stats()
    check('a failing compile is never stored: both runs compile afresh with the same error (negative)',
          f1[0] != 0 and f2[0] == f1[0] and s7['misses'] - s6['misses'] == 2 and s7['hits'] == s6['hits']
          and s7['stored'] == s6['stored'] and "Undeclared identifier: 'NoSuchType'" in f2[1], str(s7))
    import os
    os.environ['C3_WITNESS_CACHE'] = 'off'
    before = stats()
    compile_once()
    check('C3_WITNESS_CACHE=off bypasses the cache', stats()['bypass'] - before['bypass'] == 1
          and stats()['hits'] == before['hits'])
    del os.environ['C3_WITNESS_CACHE']

sys.path.insert(0, str(ROOT / 'decomp/experiments/class-metadata-witness-45-20261207'))
import witness  # noqa: E402
original = witness.Image.typeinfo_cells
memo = C.memo_typeinfo_cells(original)
game = (ROOT / 'decomp/game/cossacks.exe').read_bytes()
img = witness.Image(game)
plain = original(img)
s = stats()
first, second = memo(img), memo(img)
check('memoised typeinfo_cells equals the original (same keys, lists and order)',
      first == second == plain and list(first) == list(plain), str(len(plain)))
check('the second call is reused, not recomputed', stats()['cells_reused'] - s['cells_reused'] == 1
      and stats()['cells_computed'] - s['cells_computed'] == 1)
first[next(iter(first))].append(-1)
first['new'] = []
check('a caller mutating its result does not change the next result', memo(img) == plain)
other = witness.Image(game)
check('an equal image (another object) shares the entry', memo(other) == plain
      and stats()['cells_computed'] - s['cells_computed'] == 1)
k = next(iter(plain))
cell = plain[k][0] - 4
patched = bytearray(game)
o = img.off(cell)
patched[o:o + 4] = (0).to_bytes(4, 'little')
changed = witness.Image(bytes(patched))
before = stats()['cells_computed']
check('a changed image is recomputed, not served from the memo (negative)', memo(changed) == original(changed)
      and memo(changed) != plain and stats()['cells_computed'] - before == 1)
changed.reloc.discard(next(iter(changed.reloc)))
before = stats()['cells_computed']
memo(changed)
check('a changed relocation set is recomputed (negative)', stats()['cells_computed'] - before == 1)

idr = (ROOT / 'derived/cossacks_idr.map').read_bytes().decode('latin1')
M = C._MemoRe()
pat = r'^\s*0001:([0-9A-Fa-f]{8})\s+(\w+)\.(\w+)_([0-9A-F]{8})\s*$'
s = stats()
a, b = M.findall(pat, idr, re.M), M.findall(pat, idr, re.M)
check('memoised findall equals re.findall on the IDR map', a == b == re.findall(pat, idr, re.M) and len(a) > 1000, str(len(a)))
check('the repeated scan is reused', stats()['scans_reused'] - s['scans_reused'] == 1
      and stats()['scans_computed'] - s['scans_computed'] == 1)
a.append('x')
check('a caller mutating its list does not change the next result', M.findall(pat, idr, re.M) == re.findall(pat, idr, re.M))
i = re.search(pat, idr, re.M).start(1) - 5  # the '0001:' of the first matching line
edited = idr[:i] + '0002:' + idr[i + 5:]
before = stats()['scans_computed']
check('an edited text of the same length is rescanned, not served from the memo (negative)',
      M.findall(pat, edited, re.M) == re.findall(pat, edited, re.M) != re.findall(pat, idr, re.M)
      and stats()['scans_computed'] - before == 1)
check('other flags are another key', M.findall(pat, idr) == re.findall(pat, idr))
check('small texts bypass the memo', M.findall(r'\w+', 'a b') == ['a', 'b'] and M.match is re.match)

src = (HERE / 'run_cached.py').read_text(encoding='utf-8')
check('the key covers the compiler directory, search directories, command line and every work/unit file',
      all(s in src for s in ('fixed_tree(compiler.parent)', 'search_dirs(args[1:])', "args=[norm(a) for a in args]",
                             'work=work', 'local=local')))
for name, ok, why in results:
    print('%-100s %s  %s' % (name, 'OK' if ok else 'FAIL', why))
print(json.dumps(dict(tests=len(results), passed=sum(ok for _, ok, _ in results))))
sys.exit(0 if all(ok for _, ok, _ in results) else 1)
