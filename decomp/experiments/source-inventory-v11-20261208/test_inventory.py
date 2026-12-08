"""Tests of inventory v11's sharing (PERF15). python decomp/experiments/source-inventory-v11-20261208/test_inventory.py"""
import hashlib
import importlib.util
import json
import math
from pathlib import Path
import random
import sys
import tempfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
ORIGINAL_LOADS, ORIGINAL_READ = json.loads, Path.read_bytes
spec = importlib.util.spec_from_file_location('_shared_reads_test', HERE / 'shared_reads.py')
shared = importlib.util.module_from_spec(spec)
spec.loader.exec_module(shared)
results = []


def check(name, ok, why=''):
    results.append((name, bool(ok), why))


def refuses(name, fn):
    try:
        fn()
    except ValueError as error:
        results.append((name, True, str(error)[:100]))
        return
    results.append((name, False, 'accepted'))


def same_tree(a, b):
    """Equal values, equal types and equal dict key order, recursively (floats by bit pattern)."""
    if type(a) is not type(b):
        return False
    if isinstance(a, dict):
        return list(a) == list(b) and all(same_tree(a[k], b[k]) for k in a)
    if isinstance(a, list):
        return len(a) == len(b) and all(same_tree(x, y) for x, y in zip(a, b))
    if isinstance(a, float):
        return a.hex() == b.hex() if not math.isnan(a) else math.isnan(b)
    return a == b


def doc(r, depth=5):
    k = r.random()
    if depth == 0 or k < 0.3:
        return r.choice([0, -1, 2 ** 80, 1.25, -0.0, 1e-310, True, False, None, '', 'ä\n ', 'x' * 30])
    if k < 0.6:
        return [doc(r, depth - 1) for _ in range(r.randrange(6))]
    return {('z', 'a', 'm', 'é')[r.randrange(4)] + str(r.randrange(50)): doc(r, depth - 1) for _ in range(r.randrange(6))}


with tempfile.TemporaryDirectory() as tmp:
    tmp = Path(tmp)
    (tmp / 'out').mkdir()
    shared.LARGE = 64  # share small test documents too
    shared.install(tmp, excluded=(tmp / 'out',))
    try:
        r = random.Random(7)
        docs = [doc(r) for _ in range(300)] + [{'b': 1, 'a': [float('nan'), float('inf'), -0.0]}]
        ok = True
        for d in docs:
            text = json.dumps(d)
            if len(text) < 64:
                continue
            first, second = json.loads(text), json.loads(text)
            ok &= same_tree(first, ORIGINAL_LOADS(text)) and same_tree(second, ORIGINAL_LOADS(text))
            ok &= first is not second
            raw = text.encode()
            ok &= same_tree(json.loads(raw), ORIGINAL_LOADS(raw))
        check('shared parses equal json.loads (values, types, key order, float bits, NaN/inf)', ok)
        check('repeated parses were served from the image', shared.STATS['load_hits'] > 0, str(shared.STATS))
        text = json.dumps({'k': [1, 2, {'x': 'y' * 80}]})
        a = json.loads(text)
        a['k'].append('mutated')
        a['new'] = 1
        b = json.loads(text)
        check('a caller mutating its result does not change the next parse', b == ORIGINAL_LOADS(text) and 'new' not in b)
        other = json.dumps({'k': [1, 2, {'x': 'z' * 80}]})
        check('a changed input is parsed afresh, not served from the image of another input',
              json.loads(other) == ORIGINAL_LOADS(other) and json.loads(other) != ORIGINAL_LOADS(text))
        check('keyword arguments bypass sharing', json.loads(text, parse_int=str)['k'][0] == '1')
        f = tmp / 'in.json'
        f.write_bytes(b'{"a": 1}')
        x, y = f.read_bytes(), f.read_bytes()
        check('repeated reads of an unchanged file return the first bytes', x is y and x == b'{"a": 1}')
        o = tmp / 'out' / 'summary.json'
        o.write_bytes(b'1')
        o.read_bytes()
        o.write_bytes(b'2')
        check('the output directory is never shared (a rewrite is read back)', o.read_bytes() == b'2')
        shared.verify()
        check('verify() passes on an unchanged tree', True)
        f.write_bytes(b'{"a": 2}')
        refuses('verify() refuses a shared file that changed during the run (negative)', shared.verify)
        f.write_bytes(b'{"a": 1}')
        key = next(iter(shared._files))
        data, digest, path = shared._files[key]
        shared._files[key] = (data, hashlib.sha256(b'other').digest(), path)
        refuses('verify() refuses a shared entry whose recorded digest no longer matches the file (negative)',
                shared.verify)
    finally:
        Path.read_bytes = ORIGINAL_READ
        json.loads = ORIGINAL_LOADS

src = (HERE / 'inventory.py').read_text(encoding='utf-8')
for name, path in (('v10 inventory', 'decomp/experiments/source-inventory-v10-20261208/inventory.py'),
                   ('v9 inventory', 'decomp/experiments/source-inventory-v9-20261207/inventory.py'),
                   ('v8 inventory', 'decomp/experiments/source-inventory-v8-20261207/inventory.py'),
                   ('record v8', 'tools/recovery_source_revision_history_v8.py')):
    check(name + ' pinned', hashlib.sha256((ROOT / path).read_bytes()).hexdigest() in src)
spec = importlib.util.spec_from_file_location('_inventory_v11_test', HERE / 'inventory.py')
inv = importlib.util.module_from_spec(spec)
spec.loader.exec_module(inv)
saved = inv.V10_SHA256
inv.V10_SHA256 = '0' * 64
try:
    with tempfile.TemporaryDirectory() as tmp:
        refuses('a changed (unpinned) inventory v10 is refused before it runs (negative)', lambda: inv.run(Path(tmp)))
finally:
    inv.V10_SHA256 = saved
    Path.read_bytes = ORIGINAL_READ
    json.loads = ORIGINAL_LOADS
for name, ok, why in results:
    print('%-92s %s  %s' % (name, 'OK' if ok else 'FAIL', why))
print(json.dumps(dict(tests=len(results), passed=sum(ok for _, ok, _ in results))))
sys.exit(0 if all(ok for _, ok, _ in results) else 1)
