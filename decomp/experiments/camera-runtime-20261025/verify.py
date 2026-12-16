"""Verify archived owned runtime evidence; never launches or attaches to a game."""
import hashlib
import json
import subprocess
from pathlib import Path
from native_runtime import check_samples

OUT=Path(__file__).resolve().parent
PINNED='1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040'
CUBIC='c27908ee3a8cf5a4274c04683c48467b5299305df7468f9ecf625193521a08d0'

def main():
    pins=json.loads((OUT/'archive-sha256.json').read_text())
    expected={'native_probe.cpp','run-1792883467752425500/report.json',
              'run-1792883467752425500/baseline-camera.json',
              'run-1792883467752425500/cubic-camera.json'}
    assert pins['schema']==1 and set(pins['sha256'])==expected
    repository=OUT.parents[2]
    for relative,pinned in pins['sha256'].items():
        path=OUT/relative
        assert hashlib.sha256(path.read_bytes()).hexdigest()==pinned,relative+' working bytes changed'
        committed=subprocess.check_output(['git','show','HEAD:'+path.relative_to(repository).as_posix()],cwd=repository)
        assert hashlib.sha256(committed).hexdigest()==pinned,relative+' Git blob bytes changed'
    diagnostic=json.loads((OUT/'run-1792882845455906300/report.json').read_text())
    observation=diagnostic['runs']['baseline']['guard_observation']
    assert observation['engine_thread']==0 and observation['stage']==0
    # Russian "configuration utility" window title in archived diagnostic report.
    assert '\u0443\u0442\u0438\u043b\u0438\u0442\u0430 \u043a\u043e\u043d\u0444\u0438\u0433\u0443\u0440\u0430\u0446\u0438\u0438' in observation['window_titles']
    assert diagnostic['runs']['baseline']['owned_process_stopped']
    for name in ('run-1792882634090567900','run-1792883069405900900','run-1792883260083014200'):
        report=json.loads((OUT/name/'report.json').read_text())
        assert report['status']=='failed'
        assert all(row['owned_process_stopped'] and not row['natural_frames_verified'] for row in report['runs'].values())
    report=json.loads((OUT/'run-1792883467752425500/report.json').read_text())
    assert report['probe_source_sha256']==pins['sha256']['native_probe.cpp']
    assert report['status']=='passed' and set(report['runs'])=={'baseline','cubic'}
    source_pins=set()
    for name,expected in (('baseline',PINNED),('cubic',CUBIC)):
        row=report['runs'][name]
        assert row['exe_sha256']==expected and row['map_loaded']
        assert row['explicit_callback_verified'] and row['natural_frames_verified']
        assert not row['rendered_output_verified'] and row['owned_process_stopped']
        assert row['advancing_map_state']['game_time']>.75
        assert row['map_state']['game_mode']==1 and row['map_state']['forces']['own_units']>0
        guard=row['guard_observation']
        assert guard['stage']==7 and guard['fault']==0 and guard['lan']==0
        assert guard['engine_thread']>0 and guard['engine_thread']!=guard['worker_thread']
        environment=row['deployment']['runtime_environment']
        assert environment['bulk_assets_owned'] and environment['active_mods_after']==[]
        assert environment['asset_verification']['files']==17160
        source_pins.add(row['profile_bootstrap']['sha256'])
        camera=row['camera_observation']
        assert json.loads((OUT/'run-1792883467752425500'/f'{name}-camera.json').read_text())==camera
        assert camera['pid']==row['pid']
        check_samples(camera,name)
    assert len(source_pins)==1
    print('Archived owned baseline/cubic transition verified: native timer, Bounded=0, height enabled, idle control suspended/restored; rendering excluded.')

if __name__=='__main__':main()
