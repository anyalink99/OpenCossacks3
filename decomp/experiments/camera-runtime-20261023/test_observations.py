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


if __name__=='__main__':unittest.main()
