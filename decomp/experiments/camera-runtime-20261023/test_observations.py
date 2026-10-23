"""Historical explicit callbacks must never be accepted as natural-frame proof."""
import copy
import json
from pathlib import Path
import unittest
from native_runtime import check_samples


class ObservationControls(unittest.TestCase):
    def setUp(self):
        report=Path(__file__).resolve().parents[1]/'camera-module-20261016/native-runtime-report.json'
        self.data=json.loads(report.read_text())['runs']['baseline']['observation']

    def test_historical_explicit_callback_remains_valid(self):
        check_samples(self.data,'baseline',groups=('manual','frame'))

    def test_historical_explicit_callback_does_not_prove_natural_frames(self):
        with self.assertRaisesRegex(ValueError,'Insufficient camera samples: natural'):
            check_samples(self.data,'baseline')

    def test_same_instant_callback_samples_are_not_natural_time(self):
        data=copy.deepcopy(self.data);data['natural']=data['frame']
        with self.assertRaisesRegex(ValueError,'span transition'):
            check_samples(data,'baseline')

    def test_correct_smooth_values_do_not_hide_stalled_transform(self):
        data=copy.deepcopy(self.data)
        data['frame'][2]['transform_x']=0
        with self.assertRaisesRegex(ValueError,'Transform differs'):
            check_samples(data,'baseline',groups=('manual','frame'))

    def test_non_finite_native_values_never_count_as_curve_evidence(self):
        for key in ('elapsed','smooth_x','transform_x','ms','moving'):
            with self.subTest(key=key):
                data=copy.deepcopy(self.data);data['frame'][2][key]=float('nan')
                with self.assertRaisesRegex(ValueError,'Non-finite'):
                    check_samples(data,'baseline',groups=('manual','frame'))

    def test_natural_time_cannot_move_backwards(self):
        data=copy.deepcopy(self.data)
        data['natural']=[dict(s,ms=i*150)for i,s in enumerate(data['frame'])]
        data['natural'][2],data['natural'][3]=data['natural'][3],data['natural'][2]
        with self.assertRaisesRegex(ValueError,'moved backwards'):
            check_samples(data,'baseline')

    def test_moving_flag_alone_does_not_prove_transition_completion(self):
        data=copy.deepcopy(self.data)
        data['frame']=[dict(data['frame'][0])for _ in range(7)]
        data['frame'][-1]['moving']=0
        with self.assertRaisesRegex(ValueError,'endpoints'):
            check_samples(data,'baseline',groups=('manual','frame'))


if __name__=='__main__':unittest.main()
