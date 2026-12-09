"""Dry run of route 19 check_data for the 3 inventory_at_freeze layers only (PUB19, Q-PUB-6): the inventory step is
skipped (existing inventory of the same owners), every other layer's checks are skipped; views and peels as in check_data."""
import importlib.util, json, subprocess, sys, os
from pathlib import Path
ROOT = Path('C:/cossacks-deep')
INV = Path(sys.argv[1])
spec = importlib.util.spec_from_file_location('cd19', ROOT / 'decomp/experiments/run-20261209-publication-19/check_data.py')
cd = importlib.util.module_from_spec(spec); spec.loader.exec_module(cd)
batch = json.loads((ROOT / 'decomp/experiments/run-20261209-publication-19/batch.json').read_bytes())
want = set(batch['inventory_at_freeze'])
res = []
def run(path, *args, ledger=None):
    path = Path(path)
    if path.name == 'inventory.py' or path.parent.name not in want:
        return
    env = None if ledger is None else dict(os.environ, C3_LEDGER=str(ledger))
    p = subprocess.run([sys.executable, str(path), *map(str, args)], cwd=ROOT, env=env, capture_output=True, text=True)
    row = dict(layer=path.parent.name, script=path.name, args=[str(a) for a in args], rc=p.returncode, tail=(p.stdout + p.stderr).strip()[-300:])
    res.append(row); print(json.dumps(row), flush=True)
cd.route17.run = run
try:
    cd.main(ROOT / 'decomp/experiments/run-20261209-publication-19/batch.json', INV)
finally:
    print('RESULT', json.dumps([(r['layer'], r['script'], r['args'][:1], r['rc']) for r in res]), flush=True)
