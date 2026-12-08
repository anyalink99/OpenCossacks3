"""initialized-globals-revision-1-20261207 tests: the data-revision helpers of physical.py (supersession). python tests.py"""
from pathlib import Path
import sys
import unittest

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import json
from importlib.util import module_from_spec, spec_from_file_location
_spec = spec_from_file_location('_igrev1_physical', HERE / 'physical.py')
physical = module_from_spec(_spec)
_spec.loader.exec_module(physical)

SUP = json.loads((HERE / 'superseded.json').read_bytes())
ROW = SUP['rows'][0]
OWNER = SUP['owners'][0]


def reader(proof):
    def read(path):
        if path.endswith('proof.json'):
            return json.dumps(proof).encode()
        return (HERE.parents[2] / path).read_bytes()
    return read


def other(i):
    return dict(ROW, source='x/%d.asm' % i, va=i, file_offset=i)


def owner_record(**kw):
    o = dict(kind='source_owned_data', va=OWNER['va'], size=OWNER['size'], symbol=OWNER['symbol'],
             evidence=OWNER['evidence'], file_offset=0, source='s', route='mixed build')
    o.update(kw)
    return o


class SupersessionTests(unittest.TestCase):
    def test_without_removes_the_row_and_gives_its_index(self):
        m = dict(chunks=[other(1), ROW, other(2)])
        view, idx = physical.without_superseded(reader({}), m)
        self.assertEqual((view['chunks'], idx), ([other(1), other(2)], [1]))

    def test_without_refuses_missing_or_changed_row(self):
        with self.assertRaises(ValueError):
            physical.without_superseded(reader({}), dict(chunks=[other(1), dict(ROW, size=5)]))

    def test_without_refuses_duplicate_row(self):
        with self.assertRaises(ValueError):
            physical.without_superseded(reader({}), dict(chunks=[ROW, ROW]))

    def test_prior_puts_the_row_back_at_its_index(self):
        mine = dict(ROW, source=physical.PREFIX + 'a.asm')
        proof = dict(intervals=[mine], superseded_indices=[1])
        m = dict(chunks=[other(1), other(2), mine])
        self.assertEqual(physical.prior_manifest(reader(proof), m)['chunks'], [other(1), ROW, other(2)])

    def test_prior_refuses_row_still_installed(self):
        mine = dict(ROW, source=physical.PREFIX + 'a.asm')
        proof = dict(intervals=[mine], superseded_indices=[1])
        with self.assertRaises(ValueError):
            physical.prior_manifest(reader(proof), dict(chunks=[other(1), ROW, mine]))

    def test_retain_drops_exactly_the_superseded_owner(self):
        keep = owner_record(va=OWNER['va'] - 4, size=4, symbol='InitializedGlobals.G008FA71E')
        got = physical.retain(reader({}), OWNER['experiment'], [keep, owner_record()])
        self.assertEqual(got, [keep])

    def test_retain_refuses_when_owner_missing(self):
        with self.assertRaises(ValueError):
            physical.retain(reader({}), OWNER['experiment'], [owner_record(size=5)])

    def test_retain_leaves_other_experiments(self):
        items = [owner_record()]
        self.assertEqual(physical.retain(reader({}), 'another-experiment', items), items)

    def test_scope_covers_the_superseded_owner(self):
        lo, hi = SUP['scope']
        self.assertTrue(lo <= OWNER['va'] and OWNER['va'] + OWNER['size'] <= hi)


class NegativeLowBoundTests(unittest.TestCase):
    """Data revision 1 (extension of IG22): the source check of plan.negative_low_bound on a temporary layer."""

    def setUp(self):
        import tempfile
        import plan
        self.plan = plan
        self.tmp = tempfile.TemporaryDirectory()
        root = Path(self.tmp.name)
        self.saved = plan.HERE, plan.ROOT
        plan.ROOT = root
        plan.HERE = root / 'decomp/experiments/initialized-globals-revision-1-20261207'
        self.exp = root / 'decomp/experiments/game-template-bodies-X-1'
        self.exp.mkdir(parents=True)
        (self.exp / 'proof.json').write_text(json.dumps(dict(module='game-template-bodies-X-1')))
        (root / 'decomp/recovered/pascal-game-template-bodies-X-1').mkdir(parents=True)
        self.src = root / 'decomp/recovered/pascal-game-template-bodies-X-1/GB1.pas'
        self.key = 'pascal-game-template-bodies-X-1#00'

    def tearDown(self):
        self.plan.HERE, self.plan.ROOT = self.saved
        self.tmp.cleanup()

    def bound(self, decl, qualified='GB1.SignIndices'):
        self.src.write_text('unit GB1;\ninterface\nconst\n  ' + decl + '\nimplementation\nend.\n')
        return self.plan.negative_low_bound(self.key, qualified)

    def test_byte_array(self):
        self.assertEqual(self.bound('SignIndices: array[-2..2] of Byte = (0, 1, 2, 3, 4);'), (-2, 1))

    def test_integer_array(self):
        self.assertEqual(self.bound('SignIndices: array[-1..1] of Integer = (0, 1, 2);'), (-1, 4))

    def test_refuses_zero_low_bound(self):
        self.assertIsNone(self.bound('SignIndices: array[0..4] of Byte = (0, 1, 2, 3, 4);'))

    def test_refuses_record_element(self):
        self.assertIsNone(self.bound('SignIndices: array[-2..2] of TPoint = ();'))

    def test_refuses_two_declarations(self):
        self.assertIsNone(self.bound('SignIndices: array[-2..2] of Byte = (0,1,2,3,4); SignIndices: array[-1..1] of Byte = (0,1,2);'))

    def test_refuses_other_module_in_proof(self):
        (self.exp / 'proof.json').write_text(json.dumps(dict(module='other')))
        self.assertIsNone(self.bound('SignIndices: array[-2..2] of Byte = (0, 1, 2, 3, 4);'))

    def test_refuses_non_revision_layer(self):
        self.src.write_text('unit GB1;\ninterface\nconst SignIndices: array[-2..2] of Byte = (0,1,2,3,4);\nimplementation\nend.\n')
        self.assertIsNone(self.plan.negative_low_bound('terrain#00', 'GB1.SignIndices'))

    def test_revision_targets(self):
        (self.exp / 'targets.json').write_text(json.dumps(dict(targets={'GB1.SignIndices': 0x8FA720})))
        self.assertEqual(self.plan.revision_targets(self.key), {'GB1.SignIndices': 0x8FA720})
        (self.exp / 'proof.json').write_text(json.dumps(dict(module='other')))
        self.assertEqual(self.plan.revision_targets(self.key), {})


if __name__ == '__main__':
    unittest.main()
