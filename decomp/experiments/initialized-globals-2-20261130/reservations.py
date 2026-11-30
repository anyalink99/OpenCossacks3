"""Write excluded-reservations.json: VA intervals of every active claim except this batch's own.

python reservations.py STATUS_JSON [--own CLAIM_ID]   (STATUS_JSON = output of `python tools/recovery.py status`)
"""
import argparse
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('status', type=Path)
    ap.add_argument('--own', action='append', default=[])
    a = ap.parse_args()
    status = json.loads(a.status.read_bytes())
    ranges = []
    for c in status['claims']:
        if c['status'] not in ('active', 'publishing') or c['id'] in a.own:
            continue
        for t in c['targets']:
            ranges.extend(t.get('ranges') or ([[t['va'], t['va'] + t.get('size', 1)]] if 'va' in t else []))
    ranges = sorted({(int(x), int(y)) for x, y in ranges})
    (HERE / 'excluded-reservations.json').write_bytes((json.dumps([list(r) for r in ranges]) + '\n').encode('ascii'))  # LF on every platform
    print(len(ranges), 'reserved intervals')


if __name__ == '__main__':
    main()
