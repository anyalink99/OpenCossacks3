import sys
from pathlib import Path
import unittest

sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'recovery-iteration-126'))
from profile_baseline import partition


class PhaseTests(unittest.TestCase):
    def test_artifact_union_precedes_samples_and_long_gaps_remain_unknown(self):
        samples = [(10+i/100,'tree_copy') for i in range(11)] + [(10.5,'tree_copy')]
        timing = dict(wall_seconds=1,events=[dict(start_seconds=.01,seconds=.03),
                                             dict(start_seconds=.02,seconds=.05)])
        phases = partition(samples,10,timing)
        self.assertAlmostEqual(phases['artifact_lookup_or_production']['seconds'], .06)
        self.assertAlmostEqual(phases['tree_copy']['seconds'], .04)
        self.assertAlmostEqual(phases['unattributed']['seconds'], .90)
        self.assertAlmostEqual(sum(s['percent'] for s in phases.values()),100)

    def test_phase_transition_is_unattributed(self):
        phases=partition([(5,'body_replay'),(5.05,'tree_copy')],5,dict(wall_seconds=.1,events=[]))
        self.assertEqual(phases['unattributed']['percent'],100)


if __name__=='__main__':
    unittest.main()
