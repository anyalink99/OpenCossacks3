"""Replay the bounded refusal archive and reject overstated runtime claims."""
import hashlib
import json
from pathlib import Path
import subprocess
import sys

ROOT=Path(__file__).resolve().parent


def main():
    archive=json.loads((ROOT/'archive.json').read_text())
    for name,pin in archive['files'].items():
        path=(ROOT/name).resolve();path.relative_to(ROOT)
        assert hashlib.sha256(path.read_bytes()).hexdigest()==pin,name
    report=json.loads((ROOT/archive['report']).read_text())
    assert report['status']=='failed' and report['error']=='Native skirmish start rejected'
    assert set(report['runs'])=={'baseline'}
    run=report['runs']['baseline']
    assert run['owned_process_stopped']
    assert all(not run[key] for key in ('map_loaded','explicit_callback_verified','natural_frames_verified','rendered_output_verified'))
    assert all(event['observation']['process_id']==run['pid']for event in run['native_events'])
    refusal=run['native_events'][-1]['observation']
    assert refusal['error_code']==3 and refusal['message']=='c3agent controls single-player matches only'
    assert hashlib.sha256((ROOT/'native_probe.cpp').read_bytes()).hexdigest()==report['probe_source_sha256']
    audit=json.loads((ROOT/'installed-config-audit.json').read_text())
    assert audit['mods_ini_unchanged_during_owned_run'] and audit['cossacks_ini_unchanged_during_owned_run']
    assert all(row['unchanged_since_owned_snapshot']for row in audit['folders'].values())
    subprocess.run([sys.executable,str(ROOT/'test_observations.py')],check=True)
    print('Archived owned refusal, installed configuration audit and four observation controls verified; no new native run or natural-frame success claimed.')


if __name__=='__main__':main()
