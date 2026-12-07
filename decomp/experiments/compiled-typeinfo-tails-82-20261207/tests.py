"""Negative tests of the element witness (elements.py): python tests.py

Compiles the installed layer pascal-commctl once (fresh, as verify.py does) and derives the native set records
TCustomDrawState / TTBCustomDrawFlags / TGridDrawState and their anonymous enumerations `.9`, `.34`, `.3`.
1. positive: each anonymous enumeration is paired through its set's element type, and reproduces the native
   record whole (elements.unfaithful is empty for them);
2. name: the compiled `.9` renamed `.8` (same length) is not paired, and the set's element type stays unresolved;
3. unit rule: with ComCtrls.pas removed from the layer's source list (the unit would come from a library DCU),
   `.9` and `.34` are not paired, while Grids `.3` still is;
4. whole record: one changed letter in the compiled `.9` name list makes the record unfaithful;
5. other element: when the compiled TTBCustomDrawFlags names the compiled `.9` (the native one names `.34`), no
   element is bound through it: `.34` is not paired, and the set's element type encodes to `.9`'s cell, which
   differs from the native field (discover.py never selects it).
Version 3 (InitTable witness, Q-ANONJ-2 / Q-ANONL-1 COORDINATOR): the layer of the XCliff v2 source revision
(pascal-game-template-bodies-XCliff2-20261205, whose body constructs a TXCliffBlockSet and so links its VMT) is
compiled once more; TXCliffBlockSet's InitTable names the anonymous static arrays `.4` and `.6` (no patch, no outer
TypeInfo record names them).
6. initable: with the class VMT as witness, `.4` and `.6` are paired through `init_<k>_type` of the VMT (paired by
   its unique declared name) and reproduce the native records whole;
7. no witness: without the VMT witness (version 2's discover.py), neither is paired;
8. declared: with XCliff.pas removed from the layer's source list (TXCliffBlockSet not declared by the layer),
   neither is paired;
9. other entry: with the compiled InitTable's two entries swapped, each entry names the other record than the native
   entry of the same distance, so neither is paired;
10. second layer: the XMapCover v2 revision's layer (pascal-game-template-bodies-XMapCover2-20261205) pairs `.4` and
   `.9` through the InitTables of TXTileCoverItem and TXAngleTileZoneItem (each VMT paired by its constructor's class
   reference patch or its unique declared name) and both reproduce the native records whole.
"""
import json
from pathlib import Path
import shutil
import struct
import sys
import tempfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(HERE))
import elements  # noqa: E402

dsc, plan = elements.dsc, elements.plan
NATIVE = dsc.Image((ROOT / 'decomp/game/cossacks.exe').read_bytes())
LO, HI = dsc.code_range(NATIVE)
NNAMED = dsc.named_cells(NATIVE, LO, HI)
SETS = ('TCustomDrawState', 'TTBCustomDrawFlags', 'TGridDrawState')


def layer(module='pascal-commctl'):
    manifest = json.loads((ROOT / 'decomp/recovered/project.json').read_bytes())
    for key, (settings, functions) in plan.layers(manifest).items():
        if key.split('#')[0] == module:
            return key, settings, functions
    raise AssertionError(module + ' is not installed')


KEY, SETTINGS, FUNCTIONS = layer()
SCRATCH = Path(tempfile.mkdtemp(prefix='ctt82t', dir='C:/Temp' if Path('C:/Temp').is_dir() else None))
IMAGE = plan.compile_layer(SETTINGS, SCRATCH)
shutil.rmtree(SCRATCH, ignore_errors=True)


XKEY, XSETTINGS, XFUNCTIONS = layer('pascal-game-template-bodies-XCliff2-20261205')
XSCRATCH = Path(tempfile.mkdtemp(prefix='ctt82x', dir='C:/Temp' if Path('C:/Temp').is_dir() else None))
XIMAGE = plan.compile_layer(XSETTINGS, XSCRATCH)
shutil.rmtree(XSCRATCH, ignore_errors=True)
CLASS = 'TXCliffBlockSet'


def cell(img, kind, name):
    cells = dsc.named_cells(img, *dsc.code_range(img))[(kind, name.casefold())]
    assert len(cells) == 1, (kind, name, cells)
    return next(iter(cells))


def targets():
    return {cell(NATIVE, 'tkSet', s): ('tkSet', s) for s in SETS}


def derive(image=IMAGE, settings=SETTINGS):
    place = plan.Placements(NATIVE, NNAMED)
    out = elements.derive(NATIVE, NNAMED, place, KEY, settings, FUNCTIONS, image, targets())
    return out, place


def element_of(img, set_name):
    return img.u(cell(img, 'tkSet', set_name) + 4 + 2 + len(set_name) + 1)


def patched(edit):
    data = bytearray(IMAGE)
    img = dsc.Image(IMAGE)
    edit(data, img)
    return bytes(data)


def put(data, img, va, raw):
    off = img.off(va, len(raw))
    data[off:off + len(raw)] = raw


def test_positive():
    out, place = derive()
    anon = {c: r for c, r in out.items() if r[1].startswith('.')}
    assert sorted(r[1] for r in anon.values()) == ['.3', '.34', '.9'], sorted(r[1] for r in anon.values())
    for c, r in anon.items():
        assert r[4]['via'][0] == 'element' and NATIVE.head(c) == (r[0], r[1])
    assert not elements.unfaithful(NATIVE, out, place) & set(anon)


def test_name():
    def edit(data, img):
        put(data, img, element_of(img, 'TCustomDrawState') + 7, b'8')   # '.9' -> '.8'
    out, place = derive(patched(edit))
    assert not any(r[1] in ('.9', '.8') for r in out.values())
    rec = out[cell(NATIVE, 'tkSet', 'TCustomDrawState')]
    assert ('element_type', 'unresolved reference') in rec[3], rec[3]


def test_unit_rule():
    settings = dict(SETTINGS, sources=[s for s in SETTINGS['sources'] if not s['path'].endswith('/ComCtrls.pas')])
    out, place = derive(settings=settings)
    names = sorted(r[1] for r in out.values() if r[1].startswith('.'))
    assert names == ['.3'], names


def test_whole_record():
    def edit(data, img):
        c = element_of(img, 'TCustomDrawState')
        names = c + 4 + 1 + 3 + 1 + 4 + 4 + 4    # kind, '.9', ordinal type, min, max, base type
        put(data, img, names + 1, b'C')           # 'cdsSelected' -> 'CdsSelected'
    out, place = derive(patched(edit))
    nine = [c for c, r in out.items() if r[1] == '.9']
    assert nine and set(nine) <= elements.unfaithful(NATIVE, out, place), nine


def test_other_element():
    def edit(data, img):
        at = cell(img, 'tkSet', 'TTBCustomDrawFlags') + 4 + 2 + len('TTBCustomDrawFlags') + 1
        put(data, img, at, struct.pack('<I', element_of(img, 'TCustomDrawState')))
    out, place = derive(patched(edit))
    names = sorted(r[1] for r in out.values() if r[1].startswith('.'))
    assert names == ['.3', '.9'], names
    rec = out[cell(NATIVE, 'tkSet', 'TTBCustomDrawFlags')]
    row = [r for r in rec[2] if r[0] == 'element_type'][0]
    data = dsc.encode(row[3], place.cells, 4)[0]
    assert data != NATIVE.bytes(row[1], 4), row      # the compiled reference differs: never selected


def init_entries(img):
    """{entry index: (role, self cell named)} of the class InitTable entries that name anonymous records."""
    lay = dsc.vmt_layout(img, cell(img, 'VMT', CLASS))[2]
    out = {}
    for role, rel, enc, value, width in lay:
        if enc == 'ref' and role.startswith('init_') and value and img.head(value) and img.head(value)[1].startswith('.'):
            out[int(role.split('_')[1])] = (role, value)
    return out


def xderive(image=XIMAGE, settings=XSETTINGS, witness=True):
    vmt = cell(NATIVE, 'VMT', CLASS)
    anon = {value: NATIVE.head(value) for role, value in init_entries(NATIVE).values()}
    place = plan.Placements(NATIVE, NNAMED)
    out = elements.derive(NATIVE, NNAMED, place, XKEY, settings, XFUNCTIONS, image, anon, (vmt,) if witness else ())
    return out, place, anon


def test_initable():
    out, place, anon = xderive()
    assert sorted(h[1] for h in anon.values()) == ['.4', '.6'], anon
    for c, head in anon.items():
        assert c in out and out[c][:2] == head, (c, head)
        via = out[c][4]['via']
        assert via[0] == 'element' and via[1] == 'VMT:' + CLASS and via[2].startswith('init_'), via
    assert not elements.unfaithful(NATIVE, out, place) & set(anon)


def test_initable_no_witness():
    out, place, anon = xderive(witness=False)
    assert not set(anon) & set(out), sorted(out)


def test_initable_declared():
    settings = dict(XSETTINGS, sources=[s for s in XSETTINGS['sources'] if not s['path'].endswith('/XCliff.pas')])
    assert len(settings['sources']) == len(XSETTINGS['sources']) - 1
    out, place, anon = xderive(settings=settings)
    assert not set(anon) & set(out), sorted(out)


def test_initable_other_entry():
    def edit(data, img):
        entries = init_entries(img)
        assert len(entries) == 2, entries
        (i, (ri, vi)), (j, (rj, vj)) = sorted(entries.items())
        init = img.u(cell(img, 'VMT', CLASS) - 64)
        put(data, img, init + 10 + 8 * i, struct.pack('<I', vj))
        put(data, img, init + 10 + 8 * j, struct.pack('<I', vi))
    data = bytearray(XIMAGE)
    edit(data, dsc.Image(XIMAGE))
    out, place, anon = xderive(image=bytes(data))
    assert not set(anon) & set(out), sorted(out)



MKEY, MSETTINGS, MFUNCTIONS = layer('pascal-game-template-bodies-XMapCover2-20261205')
MSCRATCH = Path(tempfile.mkdtemp(prefix='ctt82m', dir='C:/Temp' if Path('C:/Temp').is_dir() else None))
MIMAGE = plan.compile_layer(MSETTINGS, MSCRATCH)
shutil.rmtree(MSCRATCH, ignore_errors=True)
MCLASSES = ('TXTileCoverItem', 'TXAngleTileZoneItem')


def mderive(image=MIMAGE):
    vmts = tuple(cell(NATIVE, 'VMT', c) for c in MCLASSES)
    anon = {}
    for c in MCLASSES:
        for role, rel, enc, value, width in dsc.vmt_layout(NATIVE, cell(NATIVE, 'VMT', c))[2]:
            if enc == 'ref' and role.startswith('init_') and value and NATIVE.head(value)[1].startswith('.'):
                anon[value] = NATIVE.head(value)
    place = plan.Placements(NATIVE, NNAMED)
    out = elements.derive(NATIVE, NNAMED, place, MKEY, MSETTINGS, MFUNCTIONS, image, anon, vmts)
    return out, place, anon


def test_initable_second_layer():
    out, place, anon = mderive()
    assert sorted(h[1] for h in anon.values()) == ['.4', '.9'], anon
    for c, head in anon.items():
        assert c in out and out[c][:2] == head, (c, head)
        via = out[c][4]['via']
        assert via[0] == 'element' and via[1].startswith('VMT:TX') and via[2] == 'init_0_type', via
    assert not elements.unfaithful(NATIVE, out, place) & set(anon)


if __name__ == '__main__':
    tests = [v for k, v in sorted(globals().items()) if k.startswith('test_')]
    for t in tests:
        t()
        print('ok', t.__name__)
    print(len(tests), 'tests passed')
