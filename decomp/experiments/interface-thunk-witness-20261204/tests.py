"""Unit tests of the interface thunk witness gate (no compile): python tests.py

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
"""
from pathlib import Path
import struct
import sys

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import witness as wt  # noqa: E402

GUID = bytes(range(16))
NBASE, WBASE = 0x500000, 0x900000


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


if __name__ == '__main__':
    tests = [f for n, f in sorted(globals().items()) if n.startswith('test_')]
    for t in tests:
        t()
        print('ok', t.__name__)
    print('%d tests passed' % len(tests))
