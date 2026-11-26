"""Physical inventory of the installed tree for this publication's coverage census.

This batch adds no data layer; the check builds the inventory the map step reads and requires its
numerator to equal the batch's source bytes.
"""
import json
from pathlib import Path
import subprocess
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]

batch = json.loads((HERE / 'batch.json').read_bytes())
inventory = ROOT / '.local/coverage26p5/physical'
subprocess.run([sys.executable, str(HERE.parent / 'native-index-audit-20261116/physical/inventory.py'),
                '--output', str(inventory)], cwd=ROOT, check=True)
total = json.loads((inventory / 'summary.json').read_bytes())['primary_metric']['numerator']
if total != batch['source_bytes']:
    raise ValueError('Installed physical ownership differs from the publication batch')
print(json.dumps({'passed': True, 'source_bytes': total}))
