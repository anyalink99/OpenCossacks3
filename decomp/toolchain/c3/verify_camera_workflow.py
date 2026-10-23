"""Fresh baseline and growing camera edit regression; no game process is started.

Run through tools/recovery.py run, or pass as a validate --proof-script.
Temporary builds live below decomp/.local; only camera-workflow-verification.json
is retained. This is a build/link verification, not native runtime evidence.
"""
import json
import tempfile
from pathlib import Path

from camera_workflow import build, initialize, MOTION_SOURCE
from fixed_image import ROOT, TARGET, write_json


def main():
    local = ROOT / '.local'
    local.mkdir(exist_ok=True)
    with tempfile.TemporaryDirectory(prefix='camera-workflow-', dir=local) as folder:
        root = Path(folder)
        baseline = root / 'baseline'
        initialize(baseline)
        original = build(baseline)
        if original['sha256'] != TARGET or not original['whole_file_byte_exact'] or original['changed_bodies']:
            raise ValueError('Camera baseline regression')
        cubic = root / 'cubic'
        initialized = initialize(cubic, 'cubic')
        if initialized['changed_sources'] != [MOTION_SOURCE]:
            raise ValueError('Cubic example changed unexpected sources')
        changed = build(cubic)
        if changed['changed_bodies'] != [{'name': 'UpdateCameraMovement', 'old_size': 488, 'new_size': 538}]:
            raise ValueError('Cubic example no longer produces the reviewed growing function')
        if changed['whole_file_byte_exact'] or changed['sha256'] == TARGET:
            raise ValueError('Cubic example unexpectedly produced baseline')
        # Persist portable facts; disposable absolute paths are not evidence.
        report = {'status': 'passed', 'baseline_sha256': original['sha256'],
                  'cubic_sha256': changed['sha256'], 'changed_bodies': changed['changed_bodies'],
                  'unchanged_bodies': changed['unchanged_bodies'],
                  'runtime_tested': False,
                  'claim': 'Fresh full builds, strict body proofs, complete edited-image replay; no native runtime claim.'}
    write_json(local / 'camera-workflow-verification.json', report)
    print(json.dumps(report, indent=2))
    return report


if __name__ == '__main__':
    main()
