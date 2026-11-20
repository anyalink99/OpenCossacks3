"""Enroll additional exact recipes using three authenticated producer executions."""

import argparse
import hashlib
import json
from pathlib import Path
import sys


HERE = Path(__file__).resolve().parent
ITERATION = HERE.parent / 'recovery-iteration-126'
sys.path.insert(0, str(ITERATION))
from admit import ENC, IMAGE, Store, product, task_identity


def read(path):
    return json.loads(path.read_bytes())


def matching_jobs(snapshot, store, baseline):
    report = snapshot / '.local/baseline95'
    receipt = read(report / 'current.json')
    timings = read(report / 'artifact-timings.json')
    image = (snapshot / 'decomp/recovered/build/cossacks.exe').read_bytes()
    if (receipt['request_nonce'] != timings['nonce'] or receipt['route'] != 'canonical-cache95'
            or not receipt['whole_file_byte_exact'] or len(image) != receipt['size']
            or hashlib.sha256(image).hexdigest() != IMAGE or receipt['sha256'] != IMAGE):
        raise ValueError('Unverified full-image snapshot')
    jobs = {}
    for event in timings['events']:
        if event['task'] != 'compile' or event['scoped'] or event['hit'] or not event['passed']:
            continue
        key = event['key']
        path = store.root / 'entries/compile' / key
        inputs = read(path / 'receipt.json')['payload']['inputs']
        if store.key('compile', inputs) != key:
            raise ValueError('Invalid compiler key')
        verified = store.read(path, 'compile', key, inputs)
        if verified is None or verified[0]['exit_code']:
            raise ValueError('Unauthenticated or failed compiler result')
        historical = {name: digest for name, digest in inputs['context']['implementation'].items()
                      if name.startswith('decomp/toolchain/c3/') or
                      name.startswith('decomp/experiments/validation-cache-54/') or
                      name == 'decomp/experiments/validation-catalog-122/compiler_paths.py' or
                      name.endswith('/carrier_compile.py') or
                      name.startswith(('decomp/experiments/save-replay-19/',
                                       'decomp/experiments/save-replay-38/'))}
        if hashlib.sha256(ENC(historical)).hexdigest() != baseline['producer_inventory']:
            raise ValueError('Compiler producer inventory differs')
        recipe = task_identity(inputs['compiler'], store.root / 'workspaces/edit/recovered', ENC)
        if recipe in baseline['compile'] or recipe in jobs:
            raise ValueError('Unexpected recipe in additional compiler cohort')
        jobs[recipe] = {'key': key, 'name': event['name'], 'product': product('compile', verified[1])}
    return receipt, jobs


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--cache', type=Path, required=True)
    parser.add_argument('--output', type=Path, required=True)
    parser.add_argument('snapshots', type=Path, nargs=3)
    args = parser.parse_args()
    store = Store(args.cache)
    admission = (ITERATION / 'admitted-tasks.json').read_bytes()
    baseline = json.loads(admission)
    receipts, sets = zip(*(matching_jobs(snapshot, store, baseline) for snapshot in args.snapshots))
    nonces = [receipt['request_nonce'] for receipt in receipts]
    inventories = {receipt['input_files_digest'] for receipt in receipts}
    if len(set(nonces)) != 3 or len(inventories) != 1:
        raise ValueError('Need independent executions of the same installed project')
    if not sets[0] or any(set(row) != set(sets[0]) for row in sets[1:]):
        raise ValueError('Additional compiler cohort differs across executions')
    recipes = {}
    for recipe in sorted(sets[0]):
        rows = [group[recipe] for group in sets]
        keys = [row['key'] for row in rows]
        if len(set(keys)) != 3 or len({row['product'] for row in rows}) != 1:
            raise ValueError('Missing independent matching compiler executions: ' + recipe)
        recipes[recipe] = dict(name=rows[0]['name'], product_sha256=rows[0]['product'], keys=keys)
    result = dict(schema=1, base_admission_sha256=hashlib.sha256(admission).hexdigest(),
                  producer_inventory=baseline['producer_inventory'], baseline_sha256=IMAGE,
                  project_input_digest=inventories.pop(), checkpoints=nonces, compiled=recipes)
    with args.output.open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(result, stream, sort_keys=True, indent=2)
        stream.write('\n')
    print(f'Enrolled {len(recipes)} additional Delphi recipes')


if __name__ == '__main__':
    main()
