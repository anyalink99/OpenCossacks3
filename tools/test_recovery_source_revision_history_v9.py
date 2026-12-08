"""Tests of source revision record v9's per-revision cache (PERF15). python tools/test_recovery_source_revision_history_v9.py

Light tests (no Git manifest is loaded): the cache key, refusals of bad entries and the shape of v9's _build against
record v3's. The full equivalence is the build proof (README of the PERF15 status, a cold and a warm build reproduce
the record v7 build byte for byte).
"""
import difflib
import json
import os
from pathlib import Path
import sys
import tempfile

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import recovery_source_revision_history_v9 as r9  # noqa: E402
results = []


def check(name, ok, why=''):
    results.append((name, bool(ok), why))


FIELD = 'source_revision'
layer = {'module': 'game-template-bodies-X-20261207', FIELD: {'schema': 1, 'retires': [{'module': 'm', 'va': 1}]}}
facts = {'revised': [[1, 3, 9]], 'after_layer': {'module': 'x', 'functions': [{'va': 1, 'size': 2.5}]},
         'rows': {'1': {'source_module': 'm', 'spots': [0], 'row': {'va': 1}, 'proof': 'p', 'proof_sha256': 'f' * 64}}}

with tempfile.TemporaryDirectory() as tmp:
    r9.CACHE = Path(tmp)
    key = r9.cache_key('c' * 40, 'p' * 40, 9, layer, FIELD)
    check('the key is stable for equal inputs', key == r9.cache_key('c' * 40, 'p' * 40, 9, layer, FIELD))
    others = [r9.cache_key('d' * 40, 'p' * 40, 9, layer, FIELD), r9.cache_key('c' * 40, 'q' * 40, 9, layer, FIELD),
              r9.cache_key('c' * 40, 'p' * 40, 8, layer, FIELD),
              r9.cache_key('c' * 40, 'p' * 40, 9, dict(layer, module='y'), FIELD),
              r9.cache_key('c' * 40, 'p' * 40, 9, dict(layer, **{FIELD: {'schema': 1, 'retires': []}}), FIELD)]
    check('commit, parent, position, module and declared retirements are in the key', len({key, *others}) == 6)
    saved = dict(r9.TOOLS)
    r9.TOOLS[next(iter(r9.TOOLS))] = '0' * 64
    check('a changed tool SHA gives another key: the cache misses (negative)',
          r9.cache_key('c' * 40, 'p' * 40, 9, layer, FIELD) != key)
    r9.TOOLS.clear()
    r9.TOOLS.update(saved)
    version = sys.version
    r9.sys.version = version + ' other'
    check('another Python version gives another key (negative)', r9.cache_key('c' * 40, 'p' * 40, 9, layer, FIELD) != key)
    r9.sys.version = version
    check('the key covers every record tool, project_manifest.py and v9 itself',
          {'tools/recovery_source_revision_history_v7.py', 'tools/recovery_source_revision_history_v3.py',
           'tools/recovery_source_revision_v3.py', 'tools/project_manifest.py',
           'tools/recovery_source_revision_history_v9.py'} <= set(r9.TOOLS), str(len(r9.TOOLS)))
    check('a missing entry is a miss', r9.cache_load(key) is None)
    r9.cache_store(key, facts)
    check('a stored entry is returned with equal values', r9.cache_load(key) == json.loads(json.dumps(facts)))
    path = r9.CACHE / key[:2] / (key + '.json')
    good = path.read_bytes()
    before = r9.STATS['refused']
    path.write_bytes(good[:len(good) // 2])
    check('a truncated entry is refused (negative)', r9.cache_load(key) is None and r9.STATS['refused'] == before + 1)
    entry = json.loads(good)
    entry['facts']['rows']['1']['spots'] = [1]
    path.write_text(json.dumps(entry), encoding='utf-8')
    check('a tampered entry (facts changed, digest kept) is refused (negative)',
          r9.cache_load(key) is None and r9.STATS['refused'] == before + 2)
    entry = json.loads(good)
    other = r9.cache_key('d' * 40, 'p' * 40, 9, layer, FIELD)
    (r9.CACHE / other[:2]).mkdir(exist_ok=True)
    (r9.CACHE / other[:2] / (other + '.json')).write_bytes(good)
    check('an entry stored under another key is refused (negative)',
          r9.cache_load(other) is None and r9.STATS['refused'] == before + 3)
    path.write_bytes(good)
    os.environ['C3_RECORD_CACHE'] = 'off'
    check('C3_RECORD_CACHE=off disables the cache', r9.cache_load(key) is None)
    del os.environ['C3_RECORD_CACHE']

# v9's _build is record v3's with only the Git-derived facts replaced
v3_text = (HERE / 'recovery_source_revision_history_v3.py').read_text(encoding='utf-8')
start = v3_text.index('def _build():')
end = v3_text.index('\ndef build():')
v3_lines = v3_text[start:end].rstrip().split('\n')
v9_lines = r9._BUILD.strip().split('\n')
changed = [line for line in difflib.unified_diff(v3_lines, v9_lines, lineterm='', n=0)
           if line[:1] in '+-' and not line.startswith(('+++', '---'))]
removed = {l[1:].strip() for l in changed if l.startswith('-')}
expected_removed = {
    '"""Record v2\'s _build (chained revisions) with the original proof located by original_proof."""',
    'before, after = at(parent), at(commit)', 'revised = v1.revision.retirements(before, after)',
    "require(unchained(after['pascal_layers'][position], layer, gone.get(layer['module'], set())),",
    "require(target == position and before['pascal_layers'][source].get('module') == item['module'],",
    "functions = before['pascal_layers'][source]['functions']",
    "spot, = [n for n, row in enumerate(functions) if row['va'] == item['va']]",
    "proof, data = original_proof(git, commit, ledger_at(parent), source, item['module'], functions[spot])",
    "retired.append(dict(module=item['module'], va=item['va'], position=spot, proof=proof,",
    'proof_sha256=sha(data), row=functions[spot]))'}
check("v9's _build differs from record v3's only in the Git-derived facts (no check removed)",
      removed == expected_removed, str(sorted(removed ^ expected_removed))[:300])
check('v9 binds record v3 _build and builds through record v7', r9.v3._build.__code__.co_filename.endswith(':_BUILD')
      and r9.build is r9.v7.build)
for name, ok, why in results:
    print('%-100s %s  %s' % (name, 'OK' if ok else 'FAIL', why))
print(json.dumps(dict(tests=len(results), passed=sum(ok for _, ok, _ in results))))
sys.exit(0 if all(ok for _, ok, _ in results) else 1)
