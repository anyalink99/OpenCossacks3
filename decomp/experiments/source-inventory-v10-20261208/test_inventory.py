"""Tests of inventory v10's chronological views (PERF15). python decomp/experiments/source-inventory-v10-20261208/test_inventory.py

A synthetic history of one earlier layer L151: rows a, b, c, d (original); an absorption (layer A355) takes row b back
out of L151 (a, c, d); then a revision (layer R) retires row c of the absorbed layer (a, d). The original file is
rebuilt only by undoing the revision first (c returns to its position in a, c, d) and the absorption second.
The tests run v10's own plan()/apply() with the record's and v5-absorption's functions on a packed bundle.
"""
import copy
import hashlib
import importlib.util
import json
from pathlib import Path
import sys
import tempfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(ROOT / 'tools'))
import project_manifest as storage  # noqa: E402
import recovery_source_revision as revision  # noqa: E402
import recovery_source_revision_history as history  # noqa: E402
results = []


def check(name, ok, why=''):
    results.append((name, bool(ok), why))


def refuses(name, fn):
    try:
        fn()
    except ValueError as error:
        results.append((name, True, str(error)[:110]))
        return
    results.append((name, False, 'accepted'))


def load(path, name):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    sys.modules[name] = module
    spec.loader.exec_module(module)
    return module


v5a = load(ROOT / 'decomp/experiments/source-absorption-views-20261204/inventory.py', '_v5a_for_v10_test')
src = (HERE / 'inventory.py').read_text(encoding='utf-8')
head = src[:src.index('v9 = load_pinned(')]  # plan/apply/install without loading the inventory chain
v10 = types = None
namespace = {'__file__': str(HERE / 'inventory.py'), '__name__': '_v10_test'}
exec(compile(head, str(HERE / 'inventory.py'), 'exec'), namespace)
plan, apply, check_chronology = namespace['plan'], namespace['apply'], namespace['check_chronology']

# ---- plan(): the order ------------------------------------------------------------------------------------------
check('no absorption undone: the revision view alone (v6 path)', plan(7, 128, 3, [35, 35, 35]) is None)
check('no revision undone: the absorption view alone (v6 path)', plan(128, 128, 2, [35, 35, 35]) is None)
check('every undone absorption newer than every undone revision: v6 order kept', plan(7, 35, 2, [35, 35, 35]) is None)
check('a revision newer than an undone absorption: newer revisions, the absorption, then the older revisions',
      plan(7, 128, 2, [35, 35, 35]) == [('revision', 35, 128), ('absorption', 2, 3), ('revision', 7, 35)],
      str(plan(7, 128, 2, [35, 35, 35])))
check('several absorptions between revisions keep their manifest order',
      plan(0, 6, 0, [2, 2, 4]) == [('revision', 4, 6), ('absorption', 2, 3), ('revision', 2, 4),
                                   ('absorption', 0, 2), ('revision', 0, 2)], str(plan(0, 6, 0, [2, 2, 4])))
refuses('absorptions out of their recorded order are refused (negative)', lambda: plan(0, 6, 0, [4, 2]))
refuses('a chronology beyond the record is refused (negative)', lambda: plan(0, 6, 0, [7]))
refuses('an invalid chronology.json is refused (negative)', lambda: check_chronology(
    {'schema': 1, 'meaning': '', 'absorptions': [{'layer': 'x', 'commit': 'c', 'recorded_revisions_before': -1}]}))
chron = check_chronology(json.loads((HERE / 'chronology.json').read_bytes()))
check('chronology.json: the three absorbing layers of rounds 353-355, after 35 recorded revisions',
      chron == {'game-template-bodies-%d-20261123' % n: 35 for n in (353, 354, 355)}, str(chron))


# ---- apply(): a synthetic history -------------------------------------------------------------------------------
def row(va, size=16, module=None):
    return {'va': va, 'size': size, 'symbol': 'f_%X' % va, 'map_symbol': 'f_%X' % va,
            'link_proof': {'native_va': va, 'size': size, 'native_sha256': '%064x' % va}}


A, B, C, D = 0x1000, 0x1100, 0x1200, 0x1300
L151 = dict(module='L151', origin='recovered_pascal', source_directory='l151', functions=[row(A), row(B), row(C), row(D)])
original_l151 = copy.deepcopy(L151)
host = dict(row(B - 8, 64))  # the absorbing row contains b
A355 = dict(module='A355', origin='recovered_pascal', source_directory='a355', functions=[host])
A355[v5a.FIELD] = {'absorbs': [{'module': 'L151', 'va': B, 'position': 1, 'row': row(B)}]}
after_absorption = dict(L151, functions=[row(A), row(C), row(D)])
new_c = row(C)
R = dict(module='R', origin='recovered_pascal', source_directory='r', functions=[new_c])
R[revision.FIELD] = {'schema': 1, 'retires': [{'module': 'L151', 'va': C}]}
current_l151 = dict(L151, functions=[row(A), row(D)])
record = {'revisions': [{'layer': 'R', 'retired': [{'module': 'L151', 'va': C, 'position': 1, 'row': row(C)}],
                         'commit': '0' * 40, 'parent': '0' * 40, 'subject': 'synthetic'}]}
base_pascal = dict(module='base', origin='recovered_pascal', source_directory='pascal', functions=[])
manifest = {'format_note': 'synthetic', 'pascal': base_pascal, 'pascal_layers': [current_l151, A355, R]}


def bundle(value):
    """{repository path: bytes} of `value` packed exactly as tools/project_manifest.py packs project.json."""
    with tempfile.TemporaryDirectory() as tmp:
        (Path(tmp) / storage.LEGACY).write_bytes(storage.encode(value))
        storage.pack(tmp)
        return {'decomp/recovered/' + p.relative_to(tmp).as_posix(): p.read_bytes()
                for p in Path(tmp).rglob('*') if p.is_file()}


files = bundle(manifest)
read = lambda path: files[path]
layer_path = next(p for p in files if p.endswith('0000-l151.json'))
pinned = storage.encode(original_l151)  # the layer file an adapter frozen before both would pin
pin = hashlib.sha256(pinned).hexdigest()


def l151(steps, rec=record, m=manifest):
    view, chain = apply(steps, read, m, rec, v5a)
    reader = read
    for kind, f in chain:
        reader = (history if kind == 'revision' else v5a).overlay(reader, f)
    return view, reader(layer_path)


steps = plan(0, 1, 0, [0])
check('synthetic plan: revision first, absorption second', steps == [('revision', 0, 1), ('absorption', 0, 1)], str(steps))
view, data = l151(steps)
check('revision undo then absorption undo rebuilds the original layer file exactly (pinned hash)',
      hashlib.sha256(data).hexdigest() == pin and view['pascal_layers'][0]['functions'] == original_l151['functions'],
      hashlib.sha256(data).hexdigest()[:8])
check('the view drops the undone layers (R, A355 emptied)', [q['module'] for q in view['pascal_layers']] == ['L151'])


def wrong_order():
    view, data = l151([('absorption', 0, 1), ('revision', 0, 1)])
    require_pin(data)


def require_pin(data):
    if hashlib.sha256(data).hexdigest() != pin:
        raise ValueError('Changed input (the adapter pin check): ' + hashlib.sha256(data).hexdigest()[:8])


refuses('wrong order (absorption undo first, v6) does not reproduce the pinned file (negative)', wrong_order)
bad = copy.deepcopy(record)
bad['revisions'][0]['retired'][0]['position'] = 2
refuses('a hash mismatch: a revision record with another row position fails the pin (negative)',
        lambda: require_pin(l151(steps, rec=bad)[1]))
class Stub:
    """The views interface install() extends: one revision, one absorbing layer, both undone for every adapter."""

    def __init__(self):
        self.record, self.absorbing, self.applied, self.absorption_applied = record, ['A355'], {}, {}

    def load(self, reader, manifest):
        pass

    def absorption_load(self, reader, manifest):
        pass

    def first(self, name):
        return 0

    def absorption_first(self, name):
        return 0


namespace['SELF'], namespace['CHRONOLOGY'] = 'self.py', 'chronology.json'
Chrono = namespace['install'](Stub, v5a)
stub_files = dict(files, **{'self.py': b'', 'chronology.json': json.dumps(
    {'schema': 1, 'meaning': '', 'absorptions': [{'layer': 'A355', 'commit': 'c', 'recorded_revisions_before': 0}]}).encode()})
views = Chrono()
m1, r1 = views.view('one', stub_files.__getitem__, dict(manifest, chunks=[1]))
m2, r2 = views.view('two', stub_files.__getitem__, dict(manifest, chunks=[2]))
check('the cached view serves each call its own non-layer fields (the chunks composed adapters peel)',
      m1['chunks'] == [1] and m2['chunks'] == [2] and m1['pascal_layers'] is m2['pascal_layers']
      and hashlib.sha256(r2(layer_path)).hexdigest() == pin and views.chronological['two'] == steps,
      str((m1.get('chunks'), m2.get('chunks'))))

only_revision = dict(manifest, pascal_layers=[after_absorption_with_r := dict(L151, functions=[row(A), row(B), row(D)]),
                                              R])
only_rev_record = {'revisions': [{'layer': 'R', 'retired': [{'module': 'L151', 'va': C, 'position': 2, 'row': row(C)}],
                                  'commit': '0' * 40, 'parent': '0' * 40, 'subject': 'synthetic'}]}
files.clear()
files.update(bundle(only_revision))
layer_path = next(p for p in files if p.endswith('0000-l151.json'))
check('a revision without an absorption: no chronological plan (the revision view alone is used)',
      plan(0, 1, 0, []) is None)
view, data = l151([('revision', 0, 1)], rec=only_rev_record, m=only_revision)
check('... and the revision view alone rebuilds that layer (same functions as the record v1 view)',
      data == storage.encode(dict(L151, functions=[row(A), row(B), row(C), row(D)]))
      and view['pascal_layers'] == history.pre_revision_manifest(only_revision, only_rev_record)['pascal_layers'])
refuses('an absorption step without an absorbing layer is refused (negative)',
        lambda: l151([('absorption', 0, 1)], rec=only_rev_record, m=only_revision))

for path, name in ((HERE / 'inventory.py', 'v9 pinned'),):
    v9 = ROOT / 'decomp/experiments/source-inventory-v9-20261207/inventory.py'
    check(name, hashlib.sha256(v9.read_bytes()).hexdigest() in path.read_text(encoding='utf-8'))
for name, ok, why in results:
    print('%-112s %s  %s' % (name, 'OK' if ok else 'FAIL', why))
print(json.dumps(dict(tests=len(results), passed=sum(ok for _, ok, _ in results))))
sys.exit(0 if all(ok for _, ok, _ in results) else 1)
