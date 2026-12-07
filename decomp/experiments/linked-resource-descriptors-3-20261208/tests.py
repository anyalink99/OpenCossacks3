"""Tests of linked-resource-descriptors-3 (names.py): block selection, both probe forms and their refusals.

python tests.py   (no compile: the probes and the version-2 binding are replaced by fixtures)
"""
import json
from pathlib import Path
import sys
from unittest import mock

sys.path.insert(0, str(Path(__file__).resolve().parent))
import names as N  # noqa: E402

results = []
V1 = {0x1000, 0x1008, 0x2000}
ROWS = [(0x1000, 1, 'OK', 'Consts', 'SOK', 'c.pas'), (0x1008, 2, 'OK', 'Consts', 'SMsgOK', 'c.pas'),
        (0x1010, 3, 'Help', 'Consts', 'SHelp', 'c.pas'),
        (0x2000, 9, 'Default', 'ExtCtrls', 'clNameDefault', 'e.pas'), (0x2008, 10, 'Gray', 'ExtCtrls', 'clNameGray', 'e.pas'),
        (0x3000, 11, 'X', 'Other', 'SX', 'o.pas')]


def check(name, ok, why=''):
    results.append((name, bool(ok), why))


def run(probe, unit_probe, rows=ROWS):
    v1 = dict(module=N.w.GAME_MODULE, records=[[0, s, 0, {}] for s in sorted(V1)])
    real_read = N.p.read
    with mock.patch.object(N.w, 'bind', lambda read, image: (rows, {})), \
            mock.patch.object(N.w.delphi, 'DelphiImage', lambda data: None), \
            mock.patch.object(N.p, 'read', lambda path: json.dumps(v1).encode() if path == N.V1_SELECTION
                              else b'' if path.endswith('cossacks.exe') else real_read(path)):
        return N.derive(probe, unit_probe)


def names_ok(block, paths):
    unit = block[0][3]
    return {unit: [[b[2] for b in block]]}


def names_fail(block, paths):
    raise ValueError('Undeclared identifier')


d = run(names_ok, lambda u, p: [])
check('names probe: v1-owned rows of matching blocks named', [r['site'] for r in d['records']] == [0x1000, 0x1008, 0x2000]
      and {r['probe'] for r in d['records']} == {'names'})
check('NEG row not owned by version 1 never named (0x1010, 0x2008, 0x3000)',
      not {0x1010, 0x2008, 0x3000} & {r['site'] for r in d['records']})
check('NEG block without a version-1 row is not probed', all(b[1] != 'Other' for b in d['left_out_blocks']))
d = run(lambda b, p: {b[0][3]: [[x[2] for x in reversed(b)]]}, lambda u, p: [])
check('NEG names probe in another order: blocks left out', d['records'] == [] and len(d['left_out_blocks']) == 2)
d = run(lambda b, p: {b[0][3]: [[x[2] for x in b][:-1]]}, lambda u, p: [])
check('NEG names probe with a partial run: left out', d['records'] == [])
d = run(names_fail, lambda u, p: [['Default', 'Gray'], ['OK', 'OK', 'Help']])
check('unit probe when the names probe does not compile', {r['site'] for r in d['records']} == {0x1000, 0x1008, 0x2000}
      and {r['probe'] for r in d['records']} == {'unit'})
d = run(names_fail, lambda u, p: [['Default', 'Gray', 'Extra']])
check('NEG unit probe run longer than the native block: left out', d['records'] == [])
d = run(names_fail, lambda u, p: [['Default'], ['Gray']])
check('NEG unit probe split runs: left out', d['records'] == [])
d = run(lambda b, p: {b[0][3]: []}, lambda u, p: [['Default', 'Gray'], ['OK', 'OK', 'Help']])
check('NEG names probe compiles but differs: no fallback to the unit probe', d['records'] == [])


def unit_fail(u, p):
    raise ValueError('compile error')


d = run(names_fail, unit_fail)
check('NEG neither probe compiles: left out', d['records'] == [] and len(d['left_out_blocks']) == 2)
blocks = N.blocks_of([(0x10, 1, 'a', 'U', 'A', 'u'), (0x18, 2, 'b', 'V', 'B', 'v'), (0x28, 3, 'c', 'V', 'C', 'v')])
check('blocks split at a unit change and at a gap', [len(b) for b in blocks] == [1, 1, 1])
names = json.loads((N.HERE / 'names.json').read_bytes())
hit = [r for r in names['records'] if r['site'] == 0x445D58]
check('names.json names 0x445D58 ExtCtrls.clNameDefault (unit probe)', len(hit) == 1 and hit[0]['unit'] == 'ExtCtrls'
      and hit[0]['name'] == 'clNameDefault' and hit[0]['identifier'] == 65259 and hit[0]['probe'] == 'unit')
for name, ok, why in results:
    print('%-4s %s %s' % ('ok' if ok else 'FAIL', name, why))
bad = [n for n, ok, _ in results if not ok]
print('%d failed: %r' % (len(bad), bad) if bad else 'all passed (%d)' % len(results))
sys.exit(1 if bad else 0)
