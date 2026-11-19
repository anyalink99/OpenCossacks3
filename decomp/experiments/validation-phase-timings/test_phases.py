import sys
from pathlib import Path
import unittest

sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'recovery-iteration-126'))
from profile_baseline import OperationTimers, partition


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

    def test_nested_and_overlapping_observations_count_wall_time_once(self):
        exact=[(10,11,'outer'),(11,14,'inner'),(14,15,'outer')]
        timing=dict(wall_seconds=6,events=[dict(start_seconds=2,seconds=1)])
        phases=partition([(13.0,'body_replay'),(13.05,'body_replay')],10,timing,exact)
        self.assertEqual(phases['outer']['seconds'],2)
        self.assertEqual(phases['inner']['seconds'],2)
        self.assertEqual(phases['artifact_lookup_or_production']['seconds'],1)
        self.assertEqual(phases['unattributed']['seconds'],1)
        self.assertAlmostEqual(sum(x['percent'] for x in phases.values()),100)

    def test_timer_preserves_exception_return_value_and_restores_originals(self):
        now=[0]
        class Fixture:
            def outer(self):
                now[0]+=1
                self.inner()
            def inner(self):
                now[0]+=2
                raise ValueError('probe')
            def success(self): return 7
        orig=Fixture.inner
        timers=OperationTimers(lambda:now[0])
        with timers.wrap(Fixture,'outer','outer'), timers.wrap(Fixture,'inner','inner'), timers.wrap(Fixture,'success','success'):
            with self.assertRaisesRegex(ValueError,'probe'): Fixture().outer()
            self.assertEqual(Fixture().success(),7)
        self.assertIs(Fixture.inner,orig)
        self.assertEqual(timers.intervals,[(0,1,'outer'),(1,3,'inner')])
        self.assertEqual(timers.calls,{'outer':1,'inner':1,'success':1})


if __name__=='__main__':
    unittest.main()
