"""Explain authenticated compiler/assembler cache misses in two retained builds."""
import argparse
from collections import Counter
import json
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / 'decomp/experiments/validation-cache-54'))
from store import ENC, SHA, Store


def entries(cache, receipt, kind, input_name):
    baseline = json.loads(receipt.read_bytes())
    if baseline.get('route') != 'canonical-cache95' or baseline.get('whole_file_byte_exact') is not True:
        raise ValueError('Expected a successful canonical baseline receipt')
    end = receipt.stat().st_mtime
    start = end - baseline['seconds'] - 1
    result = {}
    for folder in (cache.root / 'entries' / kind).iterdir():
        stamp = (folder / 'receipt.json')
        if not stamp.is_file() or not start <= stamp.stat().st_mtime <= end:
            continue
        inputs = json.loads(stamp.read_bytes())['payload']['inputs']
        key = cache.key(kind, inputs)
        if key != folder.name or cache.read(folder, kind, key, inputs) is None:
            raise ValueError('Unauthenticated cache entry')
        identity = SHA(ENC(inputs[input_name]))
        if identity in result:
            raise ValueError('Ambiguous inputs in the selected time window')
        result[identity] = inputs['context']
    if len(result) != baseline['cache_events'][kind+':miss']['count']:
        raise ValueError('Retained entries cannot account for the reported misses')
    return result


def differences(left, right, prefix=''):
    if isinstance(left, dict) and isinstance(right, dict):
        for name in sorted(left.keys() | right.keys()):
            label = prefix + '.' + name if prefix else name
            if name not in left or name not in right:
                yield label
            else:
                yield from differences(left[name], right[name], label)
    elif left != right:
        yield prefix


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('previous', type=Path)
    parser.add_argument('current', type=Path)
    parser.add_argument('--cache', required=True, type=Path)
    args = parser.parse_args()
    for file in ('owner.json', 'secret.bin'):
        if not (args.cache / file).is_file():
            parser.error('An existing owned cache is required')
    cache = Store(args.cache)
    results = {}
    for kind, input_name in [('compile', 'compiler'), ('assembly', 'assembly')]:
        left, right = [entries(cache, receipt, kind, input_name) for receipt in (args.previous, args.current)]
        common = left.keys() & right.keys()
        changes = Counter(tuple(differences(left[key], right[key])) for key in common)
        results[kind] = dict(previous=len(left), current=len(right), identical_task_inputs=len(common),
                             context_changes=[dict(fields=fields, count=n) for fields,n in sorted(changes.items())])
    print(json.dumps(results, indent=2))


if __name__ == '__main__':
    main()
