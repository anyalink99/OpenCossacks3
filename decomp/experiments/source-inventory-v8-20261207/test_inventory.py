"""Tests of inventory v8 (PERF15): the encoder is byte-identical to project_manifest.encode; pins and binding.

    python decomp/experiments/source-inventory-v8-20261207/test_inventory.py [--real]

--real also compares both encoders on the materialized decomp/recovered/project.json and on every layer file of
the manifest bundle (about a minute).
"""
import hashlib
import importlib.util
import json
from pathlib import Path
import random
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(ROOT / 'tools'))
import project_manifest as storage  # noqa: E402

ORIGINAL = storage.encode
spec = importlib.util.spec_from_file_location('_fast_encode_test', HERE / 'fast_encode.py')
fast = importlib.util.module_from_spec(spec)
spec.loader.exec_module(fast)
results = []


def check(name, ok, why=''):
    results.append((name, bool(ok), why))


def refuses(name, fn):
    try:
        fn()
    except (ValueError, TypeError) as error:
        results.append((name, True, str(error)[:100]))
        return
    results.append((name, False, 'accepted'))


def rand(depth, r):
    k = r.random()
    if depth <= 0 or k < 0.3:
        return r.choice([0, -7, 1.5, 1e300, -0.0, 2 ** 70, True, False, None, '', 'a\nb', 'ä "\\', 'x' * 50])
    if k < 0.65:
        return [rand(depth - 1, r) for _ in range(r.randrange(0, 6))]
    return {r.choice(['a', 'b', 'functions', 'Z', 'é', '1', 'key\n']) + str(r.randrange(9)): rand(depth - 1, r)
            for _ in range(r.randrange(0, 6))}


def same(value):
    return fast.encode(value) == ORIGINAL(value)


old_small = fast.SMALL
fast.SMALL = 8  # compose nearly every container: exercises the composition rule itself
r = random.Random(20261207)
values = [rand(6, r) for _ in range(3000)] + [{}, [], {'a': {}}, [[]], {'a': [{}, []]}, [1, [2, [3, {'b': []}]]],
                                               {'x': 'line\nbreak'}, (1, 2), {'t': (1, [2])}]
check('random JSON values: fast == project_manifest.encode (composed path)', all(same(v) for v in values))
check('the memo was used on repeated subtrees', fast.STATS['hits'] > 0, str(fast.STATS))
fast.clear()
fast.SMALL = old_small
check('random JSON values: fast == project_manifest.encode (default threshold)', all(same(v) for v in values))
check('non-str keys fall back to json.dumps', same({1: [1, 2], 2: {'a': 1}}) and same([{3: 'x'}] * 3))
refuses('NaN refused as by json.dumps (allow_nan=False)', lambda: fast.encode({'a': [float('nan')] * 3}))
refuses('mixed key types refused as by json.dumps (sort_keys)', lambda: fast.encode({1: 1, 'a': 2}))
fast.SMALL = 8
check('equal values of different object identity share one text', fast.encode({'k': [1, 2, 3]}) == fast.encode(
    json.loads('{"k": [1, 2, 3]}')))
check('a changed value is re-encoded (no stale memo hit)', fast.encode({'k': [1, 2, 4]}) == ORIGINAL({'k': [1, 2, 4]}))
fast.SMALL = old_small
fast.clear()

# pins and the single rebinding (importing v8 executes v7 and its chain from verified bytes)
inv_spec = importlib.util.spec_from_file_location('_inventory_v8_test', HERE / 'inventory.py')
inv = importlib.util.module_from_spec(inv_spec)
inv_spec.loader.exec_module(inv)
check('v7 pinned by SHA-256', hashlib.sha256((ROOT / inv.V7).read_bytes()).hexdigest() == inv.V7_SHA256)
check('project_manifest.encode bound to the fast encoder', storage.encode is inv.fast.encode)
check('the original encoder is kept for comparison', inv.ORIGINAL_ENCODE is ORIGINAL)
refuses('a changed v7 is refused', lambda: inv.load_pinned(inv.V7, '0' * 64, '_v7_changed'))

if '--real' in sys.argv:
    raw = (ROOT / 'decomp/recovered/project.json').read_bytes()
    manifest = json.loads(raw)
    check('real project.json: fast == original == file bytes', inv.fast.encode(manifest) == ORIGINAL(manifest) == raw)
    index = storage.parse((ROOT / 'decomp/recovered/project-manifest.json').read_bytes())
    bad = []
    for ref in index['pascal_layers']:
        data = (ROOT / 'decomp/recovered' / ref['path']).read_bytes()
        value = storage.parse(data)
        if inv.fast.encode(value) != ORIGINAL(value) or ORIGINAL(value) != data:
            bad.append(ref['path'])
    check('real layer files (%d): fast == original == file bytes' % len(index['pascal_layers']), not bad, str(bad[:3]))

for name, ok, why in results:
    print('%-72s %s  %s' % (name, 'OK' if ok else 'FAIL', why))
print(json.dumps(dict(tests=len(results), passed=sum(ok for _, ok, _ in results))))
sys.exit(0 if all(ok for _, ok, _ in results) else 1)
