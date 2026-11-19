"""Record diagnostics for the four claimed families before compiling them."""
import json
from pathlib import Path
import subprocess
import sys
from time import perf_counter

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(HERE.parent / 'precompile-ranking-20261118'))
sys.path.insert(0, str(HERE.parent / 'recovery-iteration-126'))
from lookup_refusal import lookup
from proof_queue import plan


if __name__ == '__main__':
    started = perf_counter()
    forecast = json.loads((HERE / 'forecast.json').read_bytes())
    rows = []
    for family in forecast['families']:
        for body in family['bodies']:
            t = perf_counter()
            diagnostic = lookup('current', body['symbol'], instructions=True)
            rows.append(dict(symbol=body['symbol'], probe=diagnostic['instruction_trial'],
                             previous_refusal=diagnostic['error'], seconds=perf_counter()-t))
    ledger = json.loads((ROOT / 'recovery/accepted.json').read_bytes())
    tracked = set(subprocess.check_output(['git','ls-files'], cwd=ROOT, text=True).splitlines())
    seed = 'decomp/experiments/official-vcl-142/proof.json'
    queue = plan(ROOT, [ledger['experiment_verifiers'][seed]], 1, ledger, tracked)
    report = dict(rows=rows, carrier_queue=queue, seconds=perf_counter()-started)
    (HERE / 'preflight.json').write_text(json.dumps(report,indent=2)+'\n',encoding='utf8')
