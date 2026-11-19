"""Run the same saved-carrier CLI benchmark against the metadata-only baseline."""
from pathlib import Path
import json
import runpy

HERE = Path(__file__).resolve().parent
bench = runpy.run_path(str(HERE.parent/'controls-witness-replay-20261119/measure.py'))['bench']
bench.BASE = '09da7b08'

if __name__ == '__main__':
    results = bench.benchmark()
    (HERE/'results.json').write_text(json.dumps(results,indent=2)+'\n',encoding='utf-8')
