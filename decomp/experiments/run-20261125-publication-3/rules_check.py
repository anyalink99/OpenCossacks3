"""Data checks of this publication's rule-derived layers against a fresh physical inventory.

Builds the inventory of the installed tree into a temporary directory, then runs the declared
neighbour check of linker-alignment-fill-3-20261125 and the relocated-field check of
pascal-operand-relocations-3-20261125 on it.
"""
from pathlib import Path
import subprocess
import sys
import tempfile

ROOT = Path(__file__).resolve().parents[3]
EXPERIMENTS = ROOT / 'decomp/experiments'

with tempfile.TemporaryDirectory(dir=ROOT / '.local') as temp:
    run = lambda *args: subprocess.run([sys.executable, *map(str, args)], cwd=ROOT, check=True)
    run(EXPERIMENTS / 'native-index-audit-20261116/physical/inventory.py', '--output', temp)
    run(EXPERIMENTS / 'linker-alignment-fill-3-20261125/verify.py', temp)
    run(EXPERIMENTS / 'pascal-operand-relocations-3-20261125/verify.py', temp)
print('rule-derived layers checked')
