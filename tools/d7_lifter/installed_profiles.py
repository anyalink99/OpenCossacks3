"""Link-proof profiles that the whole-image installer already replays.

The canonical builder (recovery-iteration-126 -> zlib104_source_install -> ... -> fixed-map-bindings-127) dispatches
each Pascal row on its `link_proof.cfg_profile`; a profile outside that chain stops the full EXE build late
(`nested_profile_version_changed`, round 102). A profile is installable here when an installed manifest layer
already carries it: the last exact whole-image build replayed it. A new profile needs a new installer first.

    python tools/d7_lifter/installed_profiles.py [--base REV]   (lists the profiles; --base reads them at REV)
"""
import json
from pathlib import Path
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[2]
LAYERS = 'decomp/recovered/project-manifest/layers'


def _profiles(layers):
    found = set()
    for data in layers:
        for setting in (data if isinstance(data, list) else [data]):
            for row in (setting.get('functions') or []) if isinstance(setting, dict) else []:
                profile = (row.get('link_proof') or {}).get('cfg_profile')
                if profile:
                    found.add(profile)
    return found


def installed(base=None):
    """cfg_profiles of the layers in the working tree, or at git revision `base`."""
    if base is None:
        return _profiles(json.loads(p.read_bytes()) for p in sorted((ROOT / LAYERS).glob('*.json')))
    names = subprocess.run(['git', 'ls-tree', '--name-only', base, LAYERS + '/'], cwd=ROOT, capture_output=True,
                           text=True, check=True).stdout.split()
    return _profiles(json.loads(subprocess.run(['git', 'show', f'{base}:{n}'], cwd=ROOT, capture_output=True,
                                               check=True).stdout) for n in names if n.endswith('.json'))


def new_profiles(base):
    """{profile: [layer files]} for profiles in the working tree's layers that no layer at `base` carries."""
    known, out = installed(base), {}
    for p in sorted((ROOT / LAYERS).glob('*.json')):
        for profile in _profiles([json.loads(p.read_bytes())]) - known:
            out.setdefault(profile, []).append(p.name)
    return out


if __name__ == '__main__':
    base = sys.argv[sys.argv.index('--base') + 1] if '--base' in sys.argv else None
    print('\n'.join(sorted(installed(base))))
