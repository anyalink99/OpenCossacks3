"""Negative tests of the sixth-route evidence gates (python tests.py, repository root or scratch root).

Sixth route (class-metadata-witness-6-20261202): the fifth route's tests are kept; new tests refuse a unit routine of
another unit, a unit routine cited as a method, a B2 type that is no ancestor of the real class, a skipped
intermediate class, a class reference load of another class, an InitTable field of another type, B1 segment evidence
for a class with TypeInfo or with an unnamed segment, and B3 names in a non-native unit, in a GLScene unit or of an
official library class.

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


# ---- sixth route ----
def item(c, fname, va=None):
    f = next(f for f in c['fields'] if f['name'] == fname)
    return f, (next(i for i in f['code'] if i['va'] == va) if va else (f.get('code') or [None])[0])


def foreign_unit_routine(c):  # OSWFireFX unit routine 0x887184 reads [ebx+0A0h] (4 bytes): not of OSWThorFX
    f, i = item(c, 'FManagerList')
    f['code'] = [dict(i, va='0088719C', routine='00887184', insn='mov esi, dword ptr [ebx + 0xa0]', routine_kind='unit routine')]
    f.pop('type_code', None)


def unit_routine_as_method(c):
    f, i = item(c, 'FAbsoluteMatrix', '004CA174')
    i.pop('routine_kind')


def not_an_ancestor(c):
    f, _ = item(c, 'FScene')
    f['type'] = 'TOSWCoordinates'


def skipped_intermediate(c):
    f, _ = item(c, 'FChildren')
    f['not_declarable'] = {'TPersistentObjectList': 'x'}


def other_class_reference(c):  # TOSWCoordinates class reference load of the constructor, not TPersistentObjectList
    f, _ = item(c, 'FChildren')
    f['type_code'] = [dict(f['type_code'][0], va='004C9736', routine='004C96F4')]


def inittable_type(c):
    f, _ = item(c, 'FResourceName')
    f['type'] = 'Integer'


def segment_with_typeinfo(c):
    c['unit_evidence'] = 'IDR unit segment'


refuses('unit routine of another unit', mutated('TOSWThorFXRenderer', foreign_unit_routine))
refuses('unit routine cited as a method of the class', mutated('TOSWBaseSceneObject', unit_routine_as_method))
refuses('B2 type is no ancestor of the real class', mutated('TOSWBaseSceneObject', not_an_ancestor))
refuses('B2 intermediate class not named', mutated('TOSWBaseSceneObject', skipped_intermediate))
refuses('B2 class reference of another class', mutated('TOSWBaseSceneObject', other_class_reference))
refuses('InitTable field of another type', mutated('TDataFile', inittable_type))
refuses('B1 segment evidence for a class with TypeInfo', mutated('TVectorFile', segment_with_typeinfo))
results.append(('B1 unnamed _UnitNNN segment is no evidence (TOSWListHandle)',
                E.segment_unit(native, 0x4BF388, idr) is None, ''))
results.append(('B1 named segment (TOSWTextureImageEditor -> OSWTexture)',
                E.segment_unit(native, next(c['vmt'] for c in meta['classes'] if c['name'] == 'TOSWTextureImageEditor'), idr)
                == 'OSWTexture', ''))


def b3():
    import discover as D
    byvmt = {c['vmt']: c for c in meta['classes'] if native.u32(c['vmt'] - 76) == c['vmt']}
    D.b3_state(native, meta, byvmt, D.native_units(meta, idr), idr)
    return [D.b3_allowed('TDataFile', 'OSWApplicationFileIO'), D.b3_allowed('TDataFile', 'OSWVectorFileObjects'),
            D.b3_allowed('TDataFile', 'ApplicationFileIO'), D.b3_allowed('TPersistentObjectList', 'OSWVectorLists'),
            D.b3_allowed('TList', 'Classes'), D.b3_allowed('EOpenGLError', 'OSWScene')]


got = b3()
results.append(('B3 accepts TDataFile in its native unit OSWApplicationFileIO', got[0], ''))
results.append(('B3 refuses a GLScene name in another game unit', not got[1], ''))
results.append(('B3 refuses a GLScene unit name (ApplicationFileIO)', not got[2], ''))
results.append(('B3 refuses TPersistentObjectList outside OSWPersistentClasses', not got[3], ''))
results.append(('B3 refuses an official library class (TList)', not got[4], ''))
results.append(('B3 refuses an ambiguous name (two game classes EOpenGLError)', not got[5], ''))
for name, ok, why in results:
    print('%-58s %s  %s' % (name, 'OK' if ok else 'FAIL', why))
print(json.dumps(dict(tests=len(results), passed=sum(ok for _, ok, _ in results))))
sys.exit(0 if all(ok for _, ok, _ in results) else 1)
