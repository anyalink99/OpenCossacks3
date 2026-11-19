"""Fresh-process replay on the saved carrier, with frozen per-symbol proof digests."""
import hashlib
import json
from pathlib import Path
import runpy
from statistics import median
import subprocess
import sys
from tempfile import TemporaryDirectory
from time import perf_counter

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
BASE = '7561edac'
prep = runpy.run_path(str(HERE.parent / 'carrier-preparation-20261119/measure.py'))
shared = prep['shared']
INDEX = ROOT / 'decomp/reference/native_ranges.json'
SCENARIOS = {'one': (26,), 'two': (26, 39), 'queue': ()}


def references():
    rows = prep['inputs']()
    expected = {r['symbol']: r['pooled_proof'] for r in rows if r['pooled_proof']}
    extra = shared.read(HERE.parent / 'last-dependency-20261119/queue-results.json')['proofs']
    expected.update({name: row['core'] for name, row in extra.items()})
    assert len(expected) == 38 and len(rows) == 49
    return rows, expected


def sample(path, ranks, clock, rows, expected):
    args = [sys.executable, str(prep['HERE'] / 'measure.py'), 'worker', str(path),
            'time', str(clock), *shared.command(ranks)]
    started = perf_counter()
    proc = subprocess.run(args, cwd=ROOT, capture_output=True)
    elapsed = perf_counter() - started
    assert proc.returncode == (0 if ranks else 2), (proc.stderr, proc.stdout[-1000:])
    report = json.loads(proc.stdout)
    selected = [r for r in rows if not ranks or r['rank'] in ranks]
    wanted = {r['symbol']: expected[r['symbol']] for r in selected if r['symbol'] in expected}
    attempts = report['queue']['attempts']
    stamps = shared.read(clock)
    assert len(wanted) == len(attempts) == len(stamps)
    assert {a['symbol']: a['proof_sha256'] for a in attempts} == wanted
    assert len(report['queue']['remaining']) == (0 if ranks else 9)
    assert len(report['ineligible']) == (0 if ranks else 2)
    assert report['source_credit'] == 0 and report['manifest_mode'] == 'verified_hit'
    size = sum(r['size'] for r in selected if r['symbol'] in wanted)
    times = report['timings']
    verdicts = hashlib.sha256(json.dumps(report['verdicts'],sort_keys=True).encode()).hexdigest()
    return dict(wall=elapsed, first=min(stamps)-started, last=max(stamps)-started,
                attempts=len(attempts), size=size, bytes_hour=3600*size/elapsed,
                ledger_and_forecast=times['ledger_and_forecast'], initial_plan=times['initial_plan'],
                native_owner_index=times.get('native_owner_index',0), verdicts_sha256=verdicts,
                carrier=sum(times['carrier'].values()), lookup=report.get('native_owner_lookup','scan'),
                ready=len(report['ready']['symbols']))


def benchmark():
    rows, expected = references()
    samples = []
    with TemporaryDirectory(dir=ROOT / '.local') as directory:
        tmp = Path(directory)
        baseline = tmp / 'before.py'
        baseline.write_bytes(subprocess.check_output(['git','show',BASE+':tools/recovery_prebind.py'],cwd=ROOT))
        paths = dict(before=baseline, after=ROOT / 'tools/recovery_prebind.py')
        for rep in range(7):
            names = list(SCENARIOS)
            for scenario in names[rep%3:] + names[:rep%3]:
                for mode in (list(paths) if rep%2 == 0 else list(reversed(paths))):
                    row = sample(paths[mode], SCENARIOS[scenario], tmp/'clock', rows, expected)
                    samples.append(dict(round=rep+1, scenario=scenario, mode=mode, **row))
            print('round',rep+1,flush=True)
    summary = {}
    for scenario in SCENARIOS:
        summary[scenario] = {}
        for mode in paths:
            group = [s for s in samples if (s['scenario'], s['mode']) == (scenario, mode)]
            summary[scenario][mode] = {k: median(s[k] for s in group) for k in
                ('wall','first','last','attempts','size','bytes_hour','carrier','initial_plan',
                 'native_owner_index','ledger_and_forecast')}
            summary[scenario][mode]['lookup'] = group[0]['lookup']
        group = [s for s in samples if s['scenario'] == scenario]
        assert len({s['verdicts_sha256'] for s in group}) == 1
        wanted_mode = 'indexed' if scenario=='queue' else 'scan'
        assert {s['lookup'] for s in group if s['mode']=='after'} == {wanted_mode}
        summary[scenario]['faster_pairs'] = sum(
            next(s['wall'] for s in group if s['round']==i and s['mode']=='after') <
            next(s['wall'] for s in group if s['round']==i and s['mode']=='before') for i in range(1,8))
    return dict(base=BASE, receipt=shared.RECEIPT, forecast_sha256=shared.sha(shared.ARCHIVE),
                index_sha256=shared.sha(INDEX), proof_sha256=expected, samples=samples, summary=summary)


if __name__ == '__main__':
    (HERE/'results.json').write_text(json.dumps(benchmark(),indent=2)+'\n',encoding='utf-8')
