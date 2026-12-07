"""Tests of compiled-pool-pointers-3-20261207's batch-3 rule (joined opaque reads), positive and negative.

python tests.py   (no compile; the pure helpers discover.join_reads / discover.b1_runs and verify's row checks)
"""
import json
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import discover  # noqa: E402

FAILS = []


def check(name, got, want):
    ok = got == want
    print('ok  ' if ok else 'FAIL', name, got if not ok else '')
    if not ok:
        FAILS.append(name)


def free_map(n, owned=()):
    f = bytearray(b'\1' * n)
    for a, b in owned:
        f[a:b] = b'\0' * (b - a)
    return f


# join_reads
check('touching reads are joined', discover.join_reads([(0, 10), (10, 20)]), ([(0, 20)], {10}))
check('chain of three touching reads', discover.join_reads([(10, 20), (0, 10), (20, 30)]), ([(0, 30)], {10, 20}))
check('NEG separated reads stay apart', discover.join_reads([(0, 10), (11, 20)]), ([(0, 10), (11, 20)], set()))
check('NEG overlapping reads stay apart', discover.join_reads([(0, 10), (8, 20)]), ([(0, 10), (8, 20)], set()))
check('NEG empty read is not a join', discover.join_reads([(0, 10), (10, 10)]), ([(0, 10), (10, 10)], set()))

# b1_runs: batch 1's piece [lo0, hi0) = [0, 10); the opaque read [0, 10) touches [10, 30)
reads, points = discover.join_reads([(0, 10), (10, 30)])
free = free_map(40, owned=[(0, 8), (20, 40)])
check('run across a join point continues while unowned', list(discover.b1_runs(free, reads, points, 0, 10)), [(8, 20)])
check('NEG run stops at an owned byte before the join point',
      list(discover.b1_runs(free_map(40, owned=[(0, 6), (9, 40)]), reads, points, 0, 10)), [(6, 9)])
check('NEG no join point: run stays inside the piece (batch 2 behaviour)',
      list(discover.b1_runs(free, *discover.join_reads([(0, 10), (11, 30)]), 0, 10)), [(8, 10)])
check('NEG piece end is not a join point (inside a read): no extension',
      list(discover.b1_runs(free_map(40, owned=[(0, 4), (20, 40)]), [(0, 30)], set(), 0, 8)), [(4, 8)])
check('NEG extension stops at the joined read end',
      list(discover.b1_runs(free_map(40, owned=[(0, 8)]), reads, points, 0, 10)), [(8, 30)])
check('NEG run reaching outside every read is not taken',
      list(discover.b1_runs(free_map(40), [(5, 10)], set(), 0, 10)), [])
check('two runs inside one piece, only the last crosses',
      list(discover.b1_runs(free_map(40, owned=[(0, 2), (4, 8), (12, 40)]), reads, points, 0, 10)), [(2, 4), (8, 12)])

# the recorded piece check of verify.py (unchanged from batch 2): a row must lie inside its recorded piece
def inside(va, width, piece, ant):
    pva, psize = piece
    return pva <= va and va + width <= pva + psize and pva <= ant <= pva + psize


check('Dialogs row inside the re-formed piece', inside(0x441000, 84, [0x440F9C, 0xB8], 0x440F9C), True)
check('NEG Dialogs row outside batch 1\'s unextended piece', inside(0x441000, 84, [0x440F9C, 0x66], 0x440F9C), False)

# storage: a row across a chunk row is stored in pieces that restore it (physical.fields with given chunk rows)
from importlib.util import module_from_spec, spec_from_file_location  # noqa: E402
_spec = spec_from_file_location('_cpp3_physical_test', HERE / 'physical.py')
physical = module_from_spec(_spec)
_spec.loader.exec_module(physical)
ROWS = [dict(file_offset=0x30402, size=0x10000), dict(file_offset=0x40402, size=0x10000)]
physical.CHUNKS.append(ROWS)
try:
    got = physical.fields(physical.producer.read)
finally:
    physical.CHUNKS.pop()
check('Dialogs row stored as two pieces at the 0x40402 boundary', [(o, len(d)) for o, _, _, d, _ in got],
      [(0x40400, 2), (0x40402, 82)])
check('pieces restore the selected row', b''.join(d for *_, d, _ in got).hex(),
      json.loads(physical.producer.read(physical.EXP + 'selection.json'))[0][4][1])
for name, rows in [('NEG gap between chunk rows', [dict(file_offset=0x30402, size=0x10000), dict(file_offset=0x40403, size=0x10000)]),
                   ('NEG row outside every chunk row', [dict(file_offset=0x50000, size=0x10)])]:
    physical.CHUNKS.append(rows)
    try:
        physical.fields(physical.producer.read)
        check(name, 'accepted', 'refused')
    except ValueError:
        check(name, 'refused', 'refused')
    finally:
        physical.CHUNKS.pop()

if FAILS:
    raise SystemExit('%d failed: %s' % (len(FAILS), FAILS))
print('all passed')
