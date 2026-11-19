"""Compare identical six-symbol reviews through the normal CLI."""
import json
from pathlib import Path
from statistics import median
import subprocess
import sys
from time import perf_counter

from verify import HERE, ROOT, SYMBOLS


def timed(groups):
    start = perf_counter()
    rows = []
    for group in groups:
        output = subprocess.check_output([sys.executable,str(ROOT/'tools/recovery.py'),
                                          'archive-evidence','finding',*group],cwd=ROOT)
        rows.extend(json.loads(output)['result'])
    return rows,perf_counter()-start


def compare():
    results = {'separate':[],'grouped':[]}
    expected = json.loads((HERE/'evidence.json').read_bytes())['findings']
    for i in range(3):
        for mode in (('grouped','separate') if i%2 else ('separate','grouped')):
            groups = [SYMBOLS] if mode=='grouped' else [(s,) for s in SYMBOLS]
            rows,wall = timed(groups)
            assert [r['symbol'] for r in rows]==list(SYMBOLS) and all(r==expected[r['symbol']] for r in rows)
            results[mode].append(wall)
    return dict(commands={'separate':6,'grouped':1},samples=results,
                median={s:median(v) for s,v in results.items()})


if __name__=='__main__':
    (HERE/'lookups.json').write_text(json.dumps(compare(),indent=2)+'\n')
