"""Compare controlled worker trials; never add overlapping phase totals."""
import argparse
import json
from pathlib import Path


def read_trial(path):
    result = json.loads(path.read_bytes())
    spans = json.loads(Path(result['timing_file']).read_bytes())['spans']
    outer = json.loads(Path(result['bootstrap_timings']).read_bytes())['spans']
    phases = {}
    for row in spans:
        phase = phases.setdefault(row['phase'], dict(count=0, inclusive_worker_seconds=0.0))
        phase['count'] += 1
        phase['inclusive_worker_seconds'] += row['seconds']
    fresh = [row for row in result['results'] if row['freshly_executed']]
    calls = []
    for row in fresh:
        if row.get('pipeline_record'):
            calls.append(json.loads(Path(row['pipeline_record']).read_bytes())['producer_calls'])
    return dict(head=result['head'], scripts=sorted(row['script'] for row in result['results']),
                mode=result['worker_mode'], resume=result['resume'],
                benchmark_wall_seconds=next(row['seconds'] for row in outer if row['phase']=='benchmark_session'),
                snapshot_create_seconds=next(row['seconds'] for row in outer if row['phase']=='benchmark_snapshot_create'),
                fresh_executions=len(fresh), reused_certificates=len(result['results'])-len(fresh),
                actual_producer_calls=sum(calls), phases=phases, source_credit=0,
                environment=json.loads(Path(result['environment_inventory']).read_bytes()))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('reports', nargs='+', type=Path)
    parser.add_argument('--output', type=Path)
    args = parser.parse_args()
    trials = [read_trial(path) for path in args.reports]
    reference = trials[0]
    comparable = all(row['head']==reference['head'] and row['scripts']==reference['scripts'] and
                     row['environment']==reference['environment'] for row in trials)
    result = dict(schema=123, comparable_inputs=comparable, trials=trials,
                  note='Single controlled trials, not a general speedup estimate. Inclusive worker spans overlap; do not sum them as wall time.')
    data = (json.dumps(result, indent=2)+'\n').encode()
    if args.output:
        args.output.write_bytes(data)
    print(data.decode())


if __name__ == '__main__':
    main()
