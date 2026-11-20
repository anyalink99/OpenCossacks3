"""One local A/B whole-image run. Use the same disposable checkout and cache for both."""
import argparse
from collections import Counter
import hashlib
import json
from pathlib import Path
import runpy
import sys

import compiler_inventory


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('variant', choices=('legacy', 'indexed'))
    parser.add_argument('--nonce', required=True)
    parser.add_argument('--cache', required=True, type=Path)
    parser.add_argument('--result', required=True, type=Path)
    args = parser.parse_args()
    root = Path(__file__).resolve().parents[3]
    if Path.cwd().resolve() != root:
        parser.error('Run in the disposable checkout root')
    sys.path.insert(0, str(root/'decomp/toolchain/c3'))
    from fixed_image_cached import backend
    old = backend.inputs.compiler
    new = compiler_inventory.compiler
    counts = Counter()
    jobs = set()
    # Keep references to the scopes so Python cannot recycle their identities.
    scopes = {}
    if args.variant == 'legacy':
        def inventory(inputs, project, settings, scan):
            return old(project, settings, scan)
    else:
        inventory = new

    def measured(inputs, project, settings, scan):
        counts['calls'] += 1
        jobs.add((settings.get('source_directory'), settings.get('entry_point')))
        counts['declared_pins'] += len(settings.get('libraries', [])) + len(settings.get('compiler_support', []))
        if scan is not None:
            scopes[id(scan)] = scan
        return inventory(inputs, project, settings, scan)

    # Both variants use the same versioned production policy and timing hooks.
    # This test-only substitution changes no production option or cache key.
    compiler_inventory.compiler = measured
    runner = root/'decomp/experiments/recovery-iteration-126/profile_baseline.py'
    sys.path.insert(0, str(runner.parent))
    sys.argv = [str(runner), '--cache', str(args.cache.resolve()), '--workers', '4', '--nonce', args.nonce]
    try:
        runpy.run_path(str(runner), run_name='__main__')
    finally:
        compiler_inventory.compiler = new
    out = root/'.local/baseline95'
    receipt, timing, artifacts = (json.loads((out/name).read_bytes()) for name in
                                  ('current.json', 'phase-timings.json', 'artifact-timings.json'))
    if not (receipt['whole_file_byte_exact'] and args.nonce == receipt['request_nonce']
            == timing['nonce'] == artifacts['nonce'] and counts['calls'] == timing['exact_calls']['compiler_inventory']):
        raise ValueError('Inconsistent run receipt')
    events = artifacts['events']
    keys = sorted((e['task'], e['name'], e['key']) for e in events)
    counts.update(selectors=len(jobs), scans=len(scopes),
                  location_entries=sum(len(v) for s in scopes.values() for k,v in s.items()
                                       if isinstance(k,tuple) and k[0]=='pin-locations'))
    result = dict(variant=args.variant, nonce=args.nonce, sha256=receipt['sha256'], bytes=receipt['size'],
                  input_digest=receipt['input_files_digest'], wall_seconds=timing['wall_seconds'],
                  compiler_seconds=timing['phases']['compiler_inventory']['seconds'], counts=counts,
                  artifact_events=len(keys), hits=sum(e['hit'] for e in events),
                  key_set_sha256=hashlib.sha256(json.dumps(keys).encode()).hexdigest())
    args.result.parent.mkdir(parents=True, exist_ok=True)
    args.result.write_text(json.dumps(result,indent=2)+'\n',encoding='utf8')
    print(json.dumps(result),flush=True)


if __name__ == '__main__':
    main()
