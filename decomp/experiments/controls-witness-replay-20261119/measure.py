"""Repeat the three native-owner benchmark scenarios against the last local main."""
import importlib.util
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location('native_owner_bench',
    HERE.parent/'native-owner-search-20261119/measure.py')
bench = importlib.util.module_from_spec(spec)
spec.loader.exec_module(bench)
bench.BASE = 'a97a6e77'

if __name__ == '__main__':
    results = bench.benchmark()
    (HERE/'results.json').write_text(json.dumps(results,indent=2)+'\n',encoding='utf-8')
