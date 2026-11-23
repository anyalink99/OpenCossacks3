"""VAs that a new lift must skip: accepted experiments, earlier template selections and active claims."""
import json, subprocess, sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]


def accepted_vas():
    vas = set()
    for p in json.loads((ROOT / 'recovery/accepted.json').read_bytes())['experiments']:
        try:
            d = json.loads((ROOT / p).read_bytes())
        except Exception:
            continue
        for f in d.get('functions', []) if isinstance(d, dict) else []:
            if isinstance(f, dict) and 'va' in f:
                vas.add(int(f['va']))
    for sel in ROOT.glob('decomp/experiments/game-template-bodies-*/selection.json'):
        vas |= {int(x['va']) for x in json.loads(sel.read_bytes())}
    return vas


def taken_ranges(sync=True):
    """Accepted ledger ranges plus ranges under active shared claims (needs `recovery.py sync`)."""
    taken = [tuple(r) for f in json.loads((ROOT / 'recovery/accepted.json').read_bytes())['functions'] for r in f['ranges']]
    if sync:
        s = json.loads(subprocess.run([sys.executable, str(ROOT / 'tools/recovery.py'), 'sync'], capture_output=True, text=True, cwd=ROOT).stdout)
        for c in s['claims']:
            if c.get('status') == 'active':
                for t in c.get('targets', []):
                    taken += [tuple(r) for r in t.get('ranges', [])]
    return sorted(taken)
