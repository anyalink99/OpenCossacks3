"""Preserve the failed second build and repair its integer-counter edit."""
import json
from pathlib import Path

here = Path(__file__).resolve().parent
rows = json.loads((here/'round2-submissions.json').read_text())
row = next(r for r in rows if r['name'] == 'sub_004DAB28')
old = 'Row:=PData(Integer(Row)+4)'
assert row['source'].count(old) == 1
row['source'] = row['source'].replace(old, 'Inc(Row)')
path = here/'round2-fixed-submissions.json'
if path.exists():
    raise SystemExit('Never overwrite recorded submissions')
path.write_text(json.dumps(rows, indent=2)+'\n', encoding='utf-8')
