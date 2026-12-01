"""Negative tests of the fifth-route evidence gates (python tests.py, repository root or scratch root).

Each test mutates one input in memory and requires the gate to refuse it; the unmutated inputs must pass. One test
compiles a mutated declaration unit (one DCC32 run).
"""
import copy
import json
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(HERE))
import evidence as E  # noqa: E402
import witness as W  # noqa: E402

read = lambda p: (ROOT / p).read_bytes()
native = W.Image(read('decomp/game/cossacks.exe'))
meta = json.loads(read('decomp/reference/delphi_metadata.json'))
idr = read('derived/cossacks_idr.map').decode('latin1')
decl = json.loads(read(W.EXP + 'declarations.json'))
results = []


def refuses(name, fn):
    try:
        fn()
    except ValueError as error:
        results.append((name, True, str(error)[:120]))
        return
    results.append((name, False, 'accepted'))


def mutated(cls, change):
    d = copy.deepcopy(decl)
    change(next(c for c in d['classes'] if c['cls'] == cls))
    return lambda: E.declared_fields(read, native, d, meta, idr)


E.declared_fields(read, native, decl, meta, idr)  # baseline passes


def shift(c):
    f = next(f for f in c['fields'] if f['name'] == 'FPlayerRace')
    item = next(i for i in f['code'] if i['va'] == '00613C34')  # mov edx, [ebx+10h]
    item['va'] = '00613C3E'  # mov edx, [ebx+14h]: same routine and mnemonic, another field


def foreign_routine(c):
    c['fields'][0]['code'][0]['routine'] = '004CC92C'  # SetDeferred: not a VMT/dynamic/IDR method of the class


def wrong_width(c):
    c['fields'][0]['size'] = 4


def drop_field(c):
    c['fields'].pop()


def wrong_unit(c):
    c['unit'] = 'OSWObjects'


refuses('cited access reads another offset', mutated('TXPoolBehaviour', shift))
refuses('cited routine is not a method of the class', mutated('TOSWObjectEffect', foreign_routine))
refuses('field width differs from the access width', mutated('TOSWObjectEffect', wrong_width))
refuses('uncovered own bytes', mutated('TXPoolBehaviour', drop_field))
refuses('unit evidence differs', mutated('TXPoolBehaviour', wrong_unit))
refuses('dep_<VA> that is no accessor', lambda: E.declared_methods(
    'unit U; interface type T = class(TObject) procedure dep_0062183C(V: Boolean); end; implementation end.'))
refuses('method other than a dep_<VA> boundary', lambda: E.declared_methods(
    'unit U; interface type T = class(TObject) private F: Boolean; procedure SetF(V: Boolean); published '
    'property P: Boolean read F write SetF; end; implementation end.'))
accepted = E.ledger(read)
results.append(('bound() refuses an address outside the ledger', not E.bound(0x401001, 'T.dep_00401001', 'declared', accepted, {}),
                ''))
results.append(('bound() refuses a dep_ name of another address', not E.bound(0x62183C, 'T.dep_00621840', 'declared', accepted, {}),
                ''))


def compiled_property_gate():
    """TXTurnObjectBehaviour with its setter bound to the wrong address: the property gate refuses it."""
    spec = json.loads(read(W.EXP + 'groups.json'))
    g = spec['groups']['declarations']
    unit = W.EXP + 'declarations/XBehaviours.pas'
    text = read(unit).replace(b'dep_0062183C', b'dep_0062183D')
    reader = lambda p: text if p == unit else read(p)
    import witness
    saved = witness.check_provenance
    witness.check_provenance = lambda *a: None  # the mutated unit is (rightly) no longer pinned
    try:
        image = witness.compile_group(reader, spec, 'declarations')
    finally:
        witness.check_provenance = saved
    vmts = witness.classes_of(image)
    v = int(next(c for c in decl['classes'] if c['cls'] == 'TXTurnObjectBehaviour')['vmt'], 16)
    manifest = json.loads(read('decomp/recovered/project.json'))
    why = E.properties(native, image, v, vmts['XBehaviours.TXTurnObjectBehaviour'], 'declared', accepted,
                       E.accepted_names(manifest))
    E.require(why is None, why)


refuses('published setter bound to another address (compiled)', compiled_property_gate)
for name, ok, why in results:
    print('%-58s %s  %s' % (name, 'OK' if ok else 'FAIL', why))
print(json.dumps(dict(tests=len(results), passed=sum(ok for _, ok, _ in results))))
sys.exit(0 if all(ok for _, ok, _ in results) else 1)
