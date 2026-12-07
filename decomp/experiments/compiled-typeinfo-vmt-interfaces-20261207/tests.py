"""Tests of the scoped version 1 VMT rule: python tests.py

Compiles the installed layer pascal-game-template-bodies-OSWPersistentClasses-20261207 once (fresh, as verify.py
does) and derives the native TPersistentObject VMT with version 1's plan.derive.
1. positive: the VMT is paired by its unique declared name; the IMT slots, the IntfTable entry and the last thunk's
   int3 tail are modelled at the native distances and encode to the native bytes;
2. padding: with one int3 byte of the compiled last thunk tail changed, the tail no longer encodes to the native
   bytes (discover.py never selects it);
3. distance: with the compiled IntfTable pointer moved by 4, the IntfTable rows are refused by the layout rule;
4. name: with one letter of the compiled class name changed, the VMT is not paired;
5. scope: discover.scoped_targets refuses a scoped name without a unique native VMT.
"""
import json
from pathlib import Path
import shutil
import struct
import sys
import tempfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(HERE.parent / 'compiled-typeinfo-tails-20261130'))
sys.path.insert(0, str(HERE))
import describe as dsc  # noqa: E402
import plan  # noqa: E402
import discover  # noqa: E402

LAYER = 'pascal-game-template-bodies-OSWPersistentClasses-20261207'
NATIVE = dsc.Image((ROOT / 'decomp/game/cossacks.exe').read_bytes())
LO, HI = dsc.code_range(NATIVE)
NNAMED = dsc.named_cells(NATIVE, LO, HI)
NVMT = next(iter(NNAMED[('VMT', 'tpersistentobject')]))
TARGETS = {NVMT: ('VMT', 'TPersistentObject')}


def layer():
    manifest = json.loads((ROOT / 'decomp/recovered/project.json').read_bytes())
    for key, (settings, functions) in plan.layers(manifest).items():
        if key.split('#')[0] == LAYER:
            return key, settings, functions
    raise AssertionError(LAYER + ' is not installed')


KEY, SETTINGS, FUNCTIONS = layer()
SCRATCH = Path(tempfile.mkdtemp(prefix='cvit', dir='C:/Temp' if Path('C:/Temp').is_dir() else None))
IMAGE = plan.compile_layer(SETTINGS, SCRATCH)
shutil.rmtree(SCRATCH, ignore_errors=True)
COMPILED = dsc.Image(IMAGE)
CVMT = next(iter(dsc.named_cells(COMPILED, *dsc.code_range(COMPILED))[('VMT', 'tpersistentobject')]))


def derive(image):
    place = plan.Placements(NATIVE, NNAMED)
    return plan.derive(NATIVE, NNAMED, place, KEY, SETTINGS, FUNCTIONS, image, TARGETS), place


def rows(image):
    got, place = derive(image)
    if NVMT not in got:
        return None, []
    kind, name, model, refused, pairing = got[NVMT]
    out = {}
    for role, va, width, m in model:
        out[role] = (va, width, dsc.encode(m, place.cells, width)[0] == NATIVE.bytes(va, width))
    return out, refused


def patched(va, data):
    out = bytearray(IMAGE)
    off = COMPILED.off(va, len(data))
    out[off:off + len(data)] = data
    return bytes(out)


def main():
    passed = 0
    model, refused = rows(IMAGE)
    assert model is not None, 'not paired'
    interface = {r: v for r, v in model.items() if r.startswith(('imt_', 'interface_'))}
    tails = {r: v for r, v in model.items() if r.startswith('thunk_') and r.endswith('_tail')}
    assert len([r for r in interface if r.startswith('imt_')]) == 5, sorted(interface)
    assert all(ok for va, w, ok in interface.values()), interface
    last = max(tails, key=lambda r: tails[r][0])
    assert tails[last][2] and NATIVE.bytes(tails[last][0], tails[last][1]).endswith(b'\xcc\xcc'), tails
    passed += 1
    va, width, ok = tails[last]
    cva = va - NVMT + CVMT
    model2, _ = rows(patched(cva + width - 1, b'\x90'))
    assert model2 is not None and not model2[last][2], 'padding change not detected'
    passed += 1
    table = struct.unpack_from('<I', IMAGE, COMPILED.off(CVMT - 72, 4))[0]
    model3, refused3 = rows(patched(CVMT - 72, struct.pack('<I', table + 4)))
    assert model3 is None or not any(r.startswith('interface_') and ok for r, (v, w, ok) in model3.items()), model3
    passed += 1
    name = struct.unpack_from('<I', IMAGE, COMPILED.off(CVMT - 44, 4))[0]
    model4, _ = rows(patched(name + 17, b'u'))
    assert model4 is None, 'renamed class paired'
    passed += 1
    scope = HERE / 'scope.json'
    try:
        discover.HERE = Path(tempfile.mkdtemp(prefix='cvis', dir='C:/Temp' if Path('C:/Temp').is_dir() else None))
        (discover.HERE / 'scope.json').write_text(json.dumps(dict(vmts=['TPersistentObjectX'])))
        try:
            discover.scoped_targets(NATIVE, NNAMED)
            raise AssertionError('scope without native VMT accepted')
        except ValueError:
            pass
    finally:
        shutil.rmtree(discover.HERE, ignore_errors=True)
        discover.HERE = scope.parent
    passed += 1
    print('tests passed %d/5' % passed)


if __name__ == '__main__':
    main()
