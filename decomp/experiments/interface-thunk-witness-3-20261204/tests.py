"""Unit tests of the interface thunk witness 3 gates (no compile): python tests.py

The gates are those of interface-thunk-witness-2-20261204 (unchanged; their 12 tests are kept), plus the pins of the
stock layout witness: a stock unit copy that differs from its decomp/reference/delphi7 file, or a reference that
differs from stock.json, is refused before any compile.


A synthetic native class (one interface, IMT of 4 slots, one virtual-dispatch body and three static thunks, lead int3)
and a matching witness image are built in memory; the gate must bind the three operands and the lead byte, and refuse:
1. a witness target that is no dep_ boundary (a real method name), or a dep_ of another class;
2. a dep_<VA> that is not the native jump target;
3. a native target that is no accepted ledger entry;
4. another head (IOffset in the add), another dispatch body (VMT slot), another thunk order (IMT slot mapping);
5. another GUID or IOffset in the IntfTable;
6. two MAP publics at the witness target;
7. a missing lead int3.
The CC run after the last thunk may differ (measured unit-context padding); the bound rows do not change.
Layout witness (layout_rows, the real unit's compile at another base): an identical class yields every interface role
(IntfTable, IMT slots, heads, bodies, int3 tail) with native values; another int3 run refuses the tail and every role
that moves with it; another dispatch body or GUID is refused by value; jmp operands are never layout rows.
A class without V1 witness (layout_gate complete) yields its rows and the lead int3 only when the layout witness
reproduces every interface role; another int3 run or a missing int3 before the first thunk is refused.
"""
from pathlib import Path
import struct
import sys

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import witness as wt  # noqa: E402

GUID = bytes(range(16))
NBASE, WBASE, LBASE = 0x500000, 0x900000, 0xA00000


class Img:
    """Flat little-endian image at `base` with the describe.Image methods vmt_layout uses."""

    def __init__(self, base, size=0x400):
        self.base = base
        self.buf = bytearray(b'\x90' * size)
        self.sections = [(base, size, 0, 'CODE')]

    @property
    def data(self):
        return bytes(self.buf)

    def off(self, va, size=1):
        assert self.base <= va and va + size <= self.base + len(self.buf), hex(va)
        return va - self.base

    def bytes(self, va, size):
        return bytes(self.buf[self.off(va, size):self.off(va, size) + size])

    def u(self, va, width=4, signed=False):
        return int.from_bytes(self.bytes(va, width), 'little', signed=signed)

    def short(self, va):
        n = self.buf[self.off(va)]
        return self.bytes(va + 1, n).decode('latin1')

    def put(self, va, data):
        self.buf[self.off(va, len(data)):self.off(va, len(data)) + len(data)] = data


def build(base, targets, ioffset=8, guid=GUID, tail=2, order=(0, 1, 2, 3), slot=0x0C, lead=b'\xcc', name='TFoo'):
    """A class `name` with one interface whose IMT slots map to thunks by `order`; returns (img, vmt, operands)."""
    img = Img(base)
    at = base + 0x20
    img.put(at, lead)
    at += 1
    thunks, operands = [], []
    adj = (-ioffset) & 0xFF
    thunks.append(at)  # virtual dispatch body first (as TInterfacedPersistent's QueryInterface)
    img.put(at, b'\x83\x44\x24\x04' + bytes([adj]) + b'\x8b\x44\x24\x04\x8b\x00\xff\x60' + bytes([slot]))
    at += 14
    for k in range(3):  # static thunks: add [esp+4], -IOffset; jmp target
        thunks.append(at)
        img.put(at, b'\x83\x44\x24\x04' + bytes([adj]) + b'\xe9')
        operands.append(at + 6)
        img.put(at + 6, struct.pack('<i', targets[k] - (at + 10)))
        at += 10
    img.put(at, b'\xcc' * tail)
    at += tail
    imt = at
    for k in range(4):
        img.put(at, struct.pack('<I', thunks[order[k]]))
        at += 4
    table = at
    img.put(at, struct.pack('<I', 1) + guid + struct.pack('<III', imt, ioffset, 0))
    at += 32
    at = (at + 3) & ~3
    vmt = at + 76
    img.put(vmt - 76, struct.pack('<I', vmt))
    img.put(vmt - 72, struct.pack('<I', table))
    for slot_ in (-64, -56, -48, -36):
        img.put(vmt + slot_, b'\0\0\0\0')
    img.put(vmt - 40, struct.pack('<I', 12))
    img.put(vmt + 0x40, bytes([len(name)]) + name.encode())
    img.put(vmt - 44, struct.pack('<I', vmt + 0x40))
    return img, vmt, operands


class W:
    def __init__(self, img, publics):
        self.image = img
        self.publics = publics


NT = [NBASE + 0x300, NBASE + 0x310, NBASE + 0x320]
WT = [WBASE + 0x300, WBASE + 0x310, WBASE + 0x320]
ACCEPTED = set(NT)


def witness(names=None, **kw):
    img, vmt, _ = build(WBASE, WT, **kw)
    names = names or ['TFoo.dep_%08X' % t for t in NT]
    return W(img, {t: {n} for t, n in zip(WT, names)}), vmt


def native(**kw):
    return build(NBASE, NT, **kw)


def refused(why, nkw={}, wkw={}, names=None, accepted=ACCEPTED, publics=None):
    nimg, nvmt, _ = native(**nkw)
    w, wvmt = witness(names, **wkw)
    if publics:
        w.publics.update(publics)
    try:
        wt.gate(nimg, nvmt, w, wvmt, accepted)
    except ValueError as error:
        assert why in str(error), (why, str(error))
        return
    raise AssertionError('accepted: ' + why)


def test_bound():
    nimg, nvmt, ops = native()
    w, wvmt = witness(tail=1)  # another CC run after the last thunk (unit context) changes nothing bound
    rows = wt.gate(nimg, nvmt, w, wvmt, ACCEPTED)
    assert [r[0] for r in rows] == ['thunk_1_target', 'thunk_2_target', 'thunk_3_target', 'thunk_lead'], rows
    for (role, va, width, m), op, t in zip(rows, ops, NT):
        assert va == op and width == 4 and m == ['branch', 'addr@%08x' % t, 'VMT:TFoo', op - nvmt + 4], m
        place = {'addr@%08x' % t: t, 'VMT:TFoo': nvmt}
        assert wt.dsc.encode(m, place, 4)[0] == nimg.bytes(op, 4)
    assert rows[3][1:] == (ops[0] - 6 - 14 - 1, 1, ['raw', 'cc'])


def test_not_dep():
    refused('is no dep_ boundary', names=['TFoo.QueryInterface', 'TFoo.dep_%08X' % NT[1], 'TFoo.dep_%08X' % NT[2]])
    refused('is no dep_ boundary', names=['TBar.dep_%08X' % NT[0], 'TFoo.dep_%08X' % NT[1], 'TFoo.dep_%08X' % NT[2]])


def test_wrong_va():
    refused('is not the native target', names=['TFoo.dep_%08X' % NT[1], 'TFoo.dep_%08X' % NT[1], 'TFoo.dep_%08X' % NT[2]])


def test_not_accepted():
    refused('no accepted ledger entry', accepted=set(NT[:2]))


def test_head_body_order():
    refused('IntfTable entries differ', wkw=dict(ioffset=12))
    refused('body', wkw=dict(slot=0x10))
    refused('IMT slots differ', wkw=dict(order=(1, 0, 2, 3)))
    nimg, nvmt, _ = native()
    w, wvmt = witness()
    first = min(t for t in w.publics) - 0x300 + 0x20 + 1 + 14  # the witness's first static thunk
    w.image.put(first + 4, bytes([0xF4]))
    try:
        wt.gate(nimg, nvmt, w, wvmt, ACCEPTED)
    except ValueError as error:
        assert 'head' in str(error), str(error)
    else:
        raise AssertionError('accepted another head')


def test_guid():
    refused('IntfTable entries differ', wkw=dict(guid=bytes(16)))


def test_two_publics():
    refused('no unique MAP public', publics={WT[0]: {'TFoo.dep_%08X' % NT[0], 'TFoo.Other'}})


def test_lead():
    refused('Lead int3', nkw=dict(lead=b'\x90'))
    refused('Lead int3', wkw=dict(lead=b'\x90'))


def layout(**kw):
    img, vmt, _ = build(LBASE, [LBASE + 0x300, LBASE + 0x310, LBASE + 0x320], **kw)
    return img, vmt


def test_layout_exact():
    nimg, nvmt, _ = native()
    limg, lvmt = layout()
    rows, refused = wt.layout_rows(nimg, nvmt, limg, lvmt, 'TFoo')
    assert refused == [], refused
    roles = {r[0] for r in rows}
    want = {r[0] for r in wt.dsc.vmt_layout(nimg, nvmt)[2] if wt.IFACE.match(r[0])}
    assert roles == want and not any(r.endswith('_target') for r in roles), roles ^ want
    assert {'thunk_3_tail', 'imt_0_slot_3', 'interface_0_vtable', 'thunk_0_body'} <= roles
    for role, va, width, m in rows:
        assert wt.dsc.encode(m, {'VMT:TFoo': nvmt}, width)[0] == nimg.bytes(va, width), role


def test_layout_tail():
    nimg, nvmt, _ = native()
    limg, lvmt = layout(tail=1)
    rows, refused = wt.layout_rows(nimg, nvmt, limg, lvmt, 'TFoo')
    assert ('thunk_3_tail', 'layout') in refused, refused
    for role, va, width, m in rows:
        assert wt.dsc.encode(m, {'VMT:TFoo': nvmt}, width)[0] == nimg.bytes(va, width), role


def test_layout_value():
    nimg, nvmt, _ = native()
    rows, refused = wt.layout_rows(nimg, nvmt, *layout(slot=0x10), 'TFoo')
    assert ('thunk_0_body', 'value') in refused and 'thunk_0_body' not in {r[0] for r in rows}, refused
    rows, refused = wt.layout_rows(nimg, nvmt, *layout(guid=bytes(16)), 'TFoo')
    assert ('interface_0_guid', 'value') in refused and 'interface_0_guid' not in {r[0] for r in rows}, refused
    rows, refused = wt.layout_rows(nimg, nvmt, *layout(order=(1, 0, 2, 3)), 'TFoo')
    assert {('imt_0_slot_0', 'value'), ('imt_0_slot_1', 'value')} <= set(refused), refused
    try:
        wt.layout_rows(nimg, nvmt, *layout(name='TBar'), 'TFoo')
    except ValueError:
        pass
    else:
        raise AssertionError('accepted another class name')


def test_layout_only():
    nimg, nvmt, ops = native()
    limg, lvmt = layout()
    rows, why = wt.layout_gate(nimg, nvmt, limg, lvmt, 'TFoo', complete=True)
    assert why == [] and rows[-1] == ('thunk_lead', ops[0] - 6 - 14 - 1, 1, ['raw', 'cc']), rows[-1]
    rows, why = wt.layout_gate(nimg, nvmt, limg, lvmt, 'TFoo', complete=False)
    assert 'thunk_lead' not in {r[0] for r in rows}
    for kw, why in ((dict(tail=1), 'does not reproduce the block'), (dict(lead=bytes([0x90])), 'Lead int3 of the layout')):
        try:
            wt.layout_gate(nimg, nvmt, *layout(**kw), 'TFoo', complete=True)
        except ValueError as error:
            assert why in str(error), str(error)
        else:
            raise AssertionError('accepted: ' + why)
    nimg, nvmt, _ = native(lead=bytes([0x90]))
    try:
        wt.layout_gate(nimg, nvmt, limg, lvmt, 'TFoo', complete=True)
    except ValueError as error:
        assert 'Lead int3: TFoo' in str(error), str(error)
    else:
        raise AssertionError('accepted a native lead without int3')


def test_stock_pins():
    real = (HERE.parents[2] / (wt.EXP + 'stock.json')).read_bytes()
    pinned = wt.json.loads(real)['Variants']
    source = (HERE / 'witness' / 'stock' / 'Variants.pas').read_bytes()
    for name, edit in (('copy', lambda path, data: data + b' ' if path.endswith('witness/stock/Variants.pas') else data),
                       ('reference', lambda path, data: data[:-1] if path == pinned['reference'] else data)):
        def read(path, edit=edit):
            data = real if path.endswith('stock.json') else source if path.endswith('.pas') else b''
            return edit(path, data)
        try:
            wt.compile_stock('Variants', read, ['TCustomVariantType'])
        except ValueError as error:
            assert 'Stock unit differs' in str(error), str(error)
        else:
            raise AssertionError('accepted a changed stock ' + name)


if __name__ == '__main__':
    tests = [f for n, f in sorted(globals().items()) if n.startswith('test_')]
    for t in tests:
        t()
        print('ok', t.__name__)
    print('%d tests passed' % len(tests))
