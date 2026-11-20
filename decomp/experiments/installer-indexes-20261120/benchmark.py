"""Compare the pinned installer, interval indexes, and the complete build-local cache."""
import argparse
import ast
from collections import Counter
import hashlib
import json
from pathlib import Path
import runpy
import subprocess
import sys
import time

ROOT = Path(__file__).resolve().parents[3]
BASE = '594177d50bc6b039278ba0f89aadb9116334a9e9'
BINDER = 'decomp/experiments/fixed-map-bindings-127'


def legacy_installer(install, seconds):
    raw = subprocess.check_output(['git', 'show', BASE + ':' + BINDER + '/install.py'], cwd=ROOT).decode()
    node = next(n for n in ast.parse(raw).body if getattr(n, 'name', '') == 'apply_pascal')
    source = ast.get_source_segment(raw, node)
    # Bracket the original loops in place, retaining their order, predicates
    # and access to the row. The benchmark does not edit the production module.
    for first, last, phase in [
        ('            if any(offset < b', '            # The file offset', 'pascal_range_validation'),
        ("            for chunk in manifest['chunks']:", '    result = dict', 'fallback_query'),
    ]:
        assert source.count(first) == source.count(last) == 1
        source = source.replace(first, '            tick = _bench_clock()\n' + first)
        source = source.replace(last, f'            _bench_seconds["{phase}"] += _bench_clock() - tick\n' + last)
    install._bench_clock = time.perf_counter
    install._bench_seconds = seconds
    namespace = dict(vars(install))
    exec(compile(source, '<pinned installer with loop timings>', 'exec'), namespace)
    install.apply_pascal = namespace['apply_pascal']


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('variant', choices=['original', 'ranges', 'combined'])
    parser.add_argument('--cache', type=Path, required=True)
    parser.add_argument('--nonce', required=True)
    parser.add_argument('--result', type=Path, required=True)
    args = parser.parse_args()
    if ROOT != Path.cwd().resolve():
        parser.error('Use a disposable materialized checkout as the working directory')
    sys.path[:0] = [str(ROOT/BINDER), str(ROOT/'decomp/toolchain/c3')]
    import install
    import map_binding
    legacy_seconds = Counter()
    if args.variant == 'original':
        legacy_installer(install, legacy_seconds)
    elif args.variant == 'ranges':
        def uncached(self, path, image):
            return install.MapBindings(path.read_text(encoding='utf-8'), image)
        install.MapCache.load = uncached
    identities = set()
    identify = map_binding.map_identity
    def observe_identity(raw, image):
        key = identify(raw, image)
        identities.add(key)
        return key
    map_binding.map_identity = observe_identity

    decisions = hashlib.sha256()
    resolve = install.MapBindings.resolve
    def observe_decision(self, row):
        va = resolve(self, row)
        decisions.update(json.dumps([row['va'],row['map_symbol'],va]).encode()+b'\n')
        return va
    install.MapBindings.resolve = observe_decision
    runner = ROOT/'decomp/experiments/recovery-iteration-126/profile_baseline.py'
    sys.path.insert(0,str(runner.parent))
    sys.argv = [str(runner),'--cache',str(args.cache.resolve()),'--workers','4','--nonce',args.nonce]
    runpy.run_path(str(runner),run_name='__main__')
    out = ROOT/'.local/baseline95'
    receipt, profile, artifacts = (json.loads((out/name).read_bytes()) for name in
                                    ('current.json','phase-timings.json','artifact-timings.json'))
    if not (receipt['whole_file_byte_exact'] and receipt['request_nonce'] == profile['nonce']
            == artifacts['nonce'] == args.nonce):
        raise ValueError('Inconsistent build receipt')
    events = artifacts['events']
    keys = sorted((e['task'], e['name'], e['key']) for e in events)
    phases = {k:v['seconds'] for k,v in profile['phases'].items()}
    result = dict(variant=args.variant, nonce=args.nonce, wall=profile['wall_seconds'],
                  phases=phases, original_loop_seconds=legacy_seconds, calls=profile['exact_calls'],
                  identities=len(identities), decisions=decisions.hexdigest(), sha256=receipt['sha256'],
                  size=receipt['size'], inputs=receipt['input_files_digest'],
                  coverage=json.loads((ROOT/'decomp/recovered/build/report.json').read_bytes())['coverage'],
                  artifacts=len(keys), hits=sum(e['hit'] for e in events),
                  keys=hashlib.sha256(json.dumps(keys).encode()).hexdigest())
    args.result.parent.mkdir(parents=True,exist_ok=True)
    args.result.write_text(json.dumps(result,indent=2)+'\n',encoding='utf8')
    print(f"{args.nonce}: {result['wall']:.3f}s, {result['hits']}/{len(keys)} hits",flush=True)


if __name__ == '__main__':
    main()
