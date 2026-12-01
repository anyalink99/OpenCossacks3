"""Unit tests of placement rule v1 on copies of the game image (no compile): python tests.py

1. identity: a 'compiled' image equal to the native one yields no row (every sub-table is at the same distance and
   belongs to compiled-typeinfo-tails);
2. moved ClassName: the compiled ClassName is rewritten elsewhere and its header pointer redirected; the rule places
   exactly one class_name row at the native ClassName address with the compiled value;
3. native header pointer decides the place: redirecting the native vmtClassName cell (to a copy of the string)
   moves the placed row with it;
4. shape check: a moved InitTable whose field count differs from the native one is refused, not placed;
5. no rule for other sub-tables: a moved FieldTable yields no row.
"""
from pathlib import Path
import struct
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(HERE.parent / 'compiled-typeinfo-tails-20261130'))
sys.path.insert(0, str(HERE))
import describe as dsc  # noqa: E402
import placement  # noqa: E402

DATA = (ROOT / 'decomp/game/cossacks.exe').read_bytes()
NATIVE = dsc.Image(DATA)


def put(data, img, va, raw):
    off = img.off(va, len(raw))
    data[off:off + len(raw)] = raw


def find_vmt(want_init=False, want_fields=False):
    lo, hi = dsc.code_range(NATIVE)
    for (kind, name), cells in sorted(dsc.named_cells(NATIVE, lo, hi).items()):
        if kind != 'VMT' or len(cells) != 1:
            continue
        v = next(iter(cells))
        if want_init and not NATIVE.u(v - 64):
            continue
        if want_fields and not NATIVE.u(v - 56):
            continue
        return v, NATIVE.short(NATIVE.u(v - 44))
    raise AssertionError('no VMT')


def run(compiled, native, v):
    resolve = lambda ref: 'ref@%08x' % ref
    return placement.model(compiled, v, native, v, resolve, 'VMT:x')


def free_spot(img, v, size):
    """An address inside the image's CODE section far from the VMT (content irrelevant for the test copy)."""
    return v + 0x10000 if img.u(v + 0x10000) is not None else v - 0x10000


def test_identity():
    v, _ = find_vmt()
    kind, name, rows, refused = run(NATIVE, NATIVE, v)
    assert rows == [] and refused == [], (rows, refused)


def test_moved_class_name():
    v, name = find_vmt()
    data = bytearray(DATA)
    img = dsc.Image(bytes(data))
    spot = free_spot(img, v, 64)
    put(data, img, spot, bytes([len(name)]) + name.encode())
    put(data, img, v - 44, struct.pack('<I', spot))
    compiled = dsc.Image(bytes(data))
    kind, _, rows, refused = run(compiled, NATIVE, v)
    assert refused == [], refused
    assert rows == [('class_name', NATIVE.u(v - 44), 1 + len(name), ['ss', name])], rows


def test_native_pointer_decides():
    v, name = find_vmt()
    cdata, ndata = bytearray(DATA), bytearray(DATA)
    img = dsc.Image(DATA)
    cspot, nspot = free_spot(img, v, 64), free_spot(img, v, 64) + 0x100
    put(cdata, img, cspot, bytes([len(name)]) + name.encode())
    put(cdata, img, v - 44, struct.pack('<I', cspot))
    put(ndata, img, nspot, bytes([len(name)]) + name.encode())
    put(ndata, img, v - 44, struct.pack('<I', nspot))
    _, _, rows, _ = run(dsc.Image(bytes(cdata)), dsc.Image(bytes(ndata)), v)
    assert [r[1] for r in rows] == [nspot], rows


def test_init_shape_refused():
    v, _ = find_vmt(want_init=True)
    init = NATIVE.u(v - 64)
    count = NATIVE.u(init + 6)
    data = bytearray(DATA)
    img = dsc.Image(DATA)
    spot = free_spot(img, v, 64)
    table = NATIVE.bytes(init, 10 + 8 * count)
    moved = table[:6] + struct.pack('<I', count + 1) + table[10:] + table[-8:]
    put(data, img, spot, moved)
    put(data, img, v - 64, struct.pack('<I', spot))
    _, _, rows, refused = run(dsc.Image(bytes(data)), NATIVE, v)
    assert not [r for r in rows if r[0].startswith('init_')], rows
    assert refused and all(why == 'sub-table shape' for _, why in refused), refused


def test_field_table_not_placed():
    v, _ = find_vmt(want_fields=True)
    table = NATIVE.u(v - 56)
    data = bytearray(DATA)
    img = dsc.Image(DATA)
    spot = free_spot(img, v, 512)
    size = 6
    count = NATIVE.u(table, 2)
    p = table + 6
    for i in range(count):
        n = NATIVE.bytes(p + 6, 1)[0]
        size += 7 + n
        p += 7 + n
    put(data, img, spot, NATIVE.bytes(table, size))
    put(data, img, v - 56, struct.pack('<I', spot))
    _, _, rows, refused = run(dsc.Image(bytes(data)), NATIVE, v)
    assert not [r for r in rows if r[0].startswith('field_')], rows


if __name__ == '__main__':
    tests = [f for n, f in sorted(globals().items()) if n.startswith('test_')]
    for t in tests:
        t()
        print('ok', t.__name__)
    print('%d tests passed' % len(tests))
