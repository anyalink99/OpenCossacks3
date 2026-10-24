"""Reject incomplete, stalled, or falsely timed transition evidence."""
import copy
import math
import unittest
from native_runtime import check_samples

def fixture():
    def sample(t,ms):
        x=128*(-math.cos(t/.6*math.pi)/2+.5)
        return dict(elapsed=t,smooth_x=x,transform_x=x,moving=int(t<.6),ms=ms)
    return dict(ready=1,error=0,engine_thread=1,worker_thread=2,count_before=1,count_after=1,
                duration_ms=600,explicit_delta_ms=100,destination_x=128,natural_destination_x=128,before_x=120,
                natural_idle_control_suspended=True,idle_control_restored=True,natural_bounded=0,natural_skip_height=0,natural_progress_enabled=1,
                manual=[sample(i*.1,i*100) for i in range(7)],
                frame=[sample(i*.1,i*100) for i in range(7)],
                natural=[sample(i*.05,i*50) for i in range(13)])

class Observations(unittest.TestCase):
    def test_transition_and_later_free_camera_are_distinct(self):
        data=fixture();data['natural'].append(dict(data['natural'][-1],smooth_x=117.5,transform_x=117.5,ms=650))
        check_samples(data,'baseline')
    def test_wrong_transition_endpoint_is_not_hidden_by_later_idle(self):
        data=fixture();data['natural'][-1]['transform_x']=117.5
        with self.assertRaisesRegex(ValueError,'Transform differs'):check_samples(data,'baseline')
    def test_post_transition_wait_cannot_fake_transition_duration(self):
        data=fixture()
        for s in data['natural']:s['ms']*=.5
        data['natural'].append(dict(data['natural'][-1],ms=1000))
        with self.assertRaisesRegex(ValueError,'span transition'):check_samples(data,'baseline')
    def test_jump_without_intermediate_frames_is_not_natural_proof(self):
        data=fixture();data['natural']=[data['natural'][0],data['natural'][-1]]
        with self.assertRaisesRegex(ValueError,'Insufficient'):check_samples(data,'baseline')
    def test_stalled_transform_is_rejected(self):
        data=fixture();data['natural'][4]['transform_x']=0
        with self.assertRaisesRegex(ValueError,'Transform differs'):check_samples(data,'baseline')
    def test_non_finite_or_reversed_transition_is_rejected(self):
        for mutate in (lambda d:d['natural'][4].update(elapsed=float('nan')),
                       lambda d:d['natural'][4].update(ms=-1)):
            data=fixture();mutate(data)
            with self.assertRaises(ValueError):check_samples(data,'baseline')
    def test_incomplete_stop_is_rejected(self):
        data=fixture();data['natural'][-1].update(elapsed=.5,smooth_x=119.4256,transform_x=119.4256)
        with self.assertRaises(ValueError):check_samples(data,'baseline')

if __name__=='__main__':unittest.main()
