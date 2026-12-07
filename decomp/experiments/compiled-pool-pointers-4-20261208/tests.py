"""Tests of compiled-pool-pointers-4-20261208: batch 3's rule (joined opaque reads, storage pieces) and batch 4's naming
of version-1 descriptors by linked-resource-descriptors-3 (discover.named, discover.repeated_pair), positive and negative.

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
_spec = spec_from_file_location('_cpp4_physical_test', HERE / 'physical.py')
physical = module_from_spec(_spec)
_spec.loader.exec_module(physical)
# batch 4: the storage tests use batch 3's Dialogs row shape (84 B at file offset 0x40400) as a fixture selection
ROW = [[0x40400, 'pool@00441000.Initialization', 'literal', 84, ['raw', (bytes(range(84))).hex()], 'layer', 'Initialization', 0]]
_real_read = physical.producer.read
FIXTURE = lambda path: json.dumps(ROW).encode() if path.endswith('selection.json') else _real_read(path)  # noqa: E731
ROWS = [dict(file_offset=0x30402, size=0x10000), dict(file_offset=0x40402, size=0x10000)]
physical.CHUNKS.append(ROWS)
try:
    got = physical.fields(FIXTURE)
finally:
    physical.CHUNKS.pop()
check('Dialogs row stored as two pieces at the 0x40402 boundary', [(o, len(d)) for o, _, _, d, _ in got],
      [(0x40400, 2), (0x40402, 82)])
check('pieces restore the selected row', b''.join(d for *_, d, _ in got).hex(),
      ROW[0][4][1])
for name, rows in [('NEG gap between chunk rows', [dict(file_offset=0x30402, size=0x10000), dict(file_offset=0x40403, size=0x10000)]),
                   ('NEG row outside every chunk row', [dict(file_offset=0x50000, size=0x10)])]:
    physical.CHUNKS.append(rows)
    try:
        physical.fields(FIXTURE)
        check(name, 'accepted', 'refused')
    except ValueError:
        check(name, 'refused', 'refused')
    finally:
        physical.CHUNKS.pop()

# batch 4: naming of repeated-text descriptors (discover.named / repeated_pair)
class NS:
    def __init__(self, records, texts):
        self.records, self.by_text = records, texts


class Map:
    def __init__(self, modules):
        self.modules = modules

    def module(self, a):
        return self.modules.get(a)


L1, L2 = discover.LRD1_PROOF, discover.LRD2_PROOF
saved = dict(discover.lrd3_names())
discover._LRD3.clear()
discover._LRD3.update({0x445D58: (65259, 'ExtCtrls', 'clNameDefault'), 0x500000: (7, 'Consts', 'SDefault'), None: None})
ns = NS({0x445D58: 65259, 0x500000: 7, 0x600000: 8}, {'Default': {0x445D58}})
check('named: version-1 owner + LRD3 name', discover.named(('Resource 65259 module', 0x445D58, 4, L1), 0x445D58, ns), 'ExtCtrls')
check('named: LRD2 owner (batch 2, unchanged)',
      discover.named(('Resource 8 Consts.SX module', 0x600000, 4, L2), 0x600000, ns), 'Consts')
check('NEG named: version-1 owner without an LRD3 name', discover.named(('Resource 8 module', 0x600000, 4, L1), 0x600000, ns), None)
check('NEG named: LRD3 identifier differs from the descriptor',
      discover.named(('Resource 7 module', 0x500000, 4, L1), 0x500000, NS({0x500000: 9}, {})), None)
check('NEG named: owner symbol identifier differs', discover.named(('Resource 65258 module', 0x445D58, 4, L1), 0x445D58, ns), None)
check('NEG named: version-1 symbol with another proof', discover.named(('Resource 65259 module', 0x445D58, 4, L2), 0x445D58, ns), None)
check('NEG named: owner does not start at the descriptor', discover.named(('Resource 65259 module', 0x445D50, 12, L1), 0x445D58, ns), None)
check('NEG named: LRD2-shaped symbol with the version-1 proof',
      discover.named(('Resource 65259 ExtCtrls.clNameDefault module', 0x445D58, 4, L1), 0x445D58, ns), None)
owner = {0x445D58: ('Resource 65259 module', 0x445D58, 4, L1)}.get
cs = NS({0x10: 65259, 0x20: 1}, {'Default': {0x10, 0x20}})
check('repeated_pair: compiled descriptor in the named module, same rank',
      discover.repeated_pair(cs, ns, 0x10, 0x445D58, owner, Map({0x10: 'ExtCtrls', 0x20: 'Consts'}), 'Default')[1], None)
check('NEG repeated_pair: compiled descriptor in another module',
      discover.repeated_pair(cs, ns, 0x20, 0x445D58, owner, Map({0x10: 'ExtCtrls', 0x20: 'Consts'}), 'Default')[0], None)
check('NEG repeated_pair: two compiled descriptors of the text in the module (count differs)',
      discover.repeated_pair(cs, ns, 0x10, 0x445D58, owner, Map({0x10: 'ExtCtrls', 0x20: 'ExtCtrls'}), 'Default')[0], None)
ns2 = NS({0x445D58: 65259, 0x445E00: 65300}, {'Default': {0x445D58, 0x445E00}})
check('NEG repeated_pair: another native descriptor of the text is not named',
      discover.repeated_pair(cs, ns2, 0x10, 0x445D58, owner, Map({0x10: 'ExtCtrls'}), 'Default')[0], None)
discover._LRD3.clear()
discover._LRD3.update(saved)
real = discover.lrd3_names().get(0x445D58)
check('pinned names.json of LRD3 names 0x445D58', real, (65259, 'ExtCtrls', 'clNameDefault'))

if FAILS:
    raise SystemExit('%d failed: %s' % (len(FAILS), FAILS))
print('all passed')
