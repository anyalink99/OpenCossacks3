"""Compare one ordinary CLI queue with original and indexed MAP bounds on the same receipts."""
import hashlib
import json
from pathlib import Path
from statistics import median
import subprocess
import sys
from tempfile import TemporaryDirectory
from time import perf_counter

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
PREVIOUS = HERE.parent / 'last-dependency-20261119'
FORECAST = HERE.parent / 'heldout-carriers-20261119/prediction.json'
RECEIPT = '853241ed969c3040c5854b113708e3845cd7fd8947a9445a19860055cf9d5458'
sys.path.insert(0, str(ROOT / 'tools'))


def compare_bounds():
    from recovery_prebind import Carrier, v
    c = Carrier(ROOT / '.local/paired19/12', RECEIPT)
    c.index_bounds()
    units = {row['symbol'].split('.')[0] for row in c.entries if row['segment'] == 1}
    count = 0
    ambiguous = []
    from address_link import LinkFailure
    for unit in sorted(units):
        try:
            expected = v.code_symbols(c.map_text, c.images[0], unit, allow_methods=True)
        except LinkFailure as exc:
            try:
                c.bound_index.for_unit(unit)
            except LinkFailure as indexed_error:
                assert str(indexed_error) == str(exc)
                ambiguous.append(unit)
                continue
            raise AssertionError('Indexed MAP accepted ambiguous unit ' + unit)
        assert c.bound_index.for_unit(unit) == expected, unit
        count += len(expected)
    return dict(units=len(units), method_bounds=count, ambiguous=ambiguous)


def sample(mode, forecast, flags=('--last-dependency',), expected_code=0):
    args = ['prepare-bindings', '--forecast', str(forecast), '--carrier', '.local/paired19/12',
            '--receipt', RECEIPT, *flags]
    # Reference process restores the pre-optimization bounds path; both processes use the same CLI and queue.
    start = perf_counter()
    result = subprocess.run([sys.executable, str(__file__), 'worker', mode, *args],
                            cwd=ROOT, capture_output=True, text=True)
    wall = perf_counter() - start
    if result.returncode != expected_code:
        raise RuntimeError(f'Unexpected exit {result.returncode}: {result.stderr} {result.stdout[-500:]}')
    return wall, json.loads(result.stdout)


def run():
    expected = json.loads((PREVIOUS/'queue-results.json').read_bytes())['proofs']
    families = json.loads(FORECAST.read_bytes())['families']
    trimmed = [dict(rank=f['rank'], bodies=[b for b in f['bodies'] if b['symbol'] in expected]) for f in families]
    samples = []
    with TemporaryDirectory(dir=ROOT/'.local') as tmp:
        path = Path(tmp)/'forecast.json'
        path.write_text(json.dumps(dict(families=[f for f in trimmed if f['bodies']])))
        for i in range(5):
            for mode in (('reference', 'indexed') if i % 2 == 0 else ('indexed', 'reference')):
                wall, report = sample(mode, path)
                attempts = report['queue']['attempts']
                assert len(attempts) == len(expected) == 11 and not report['queue']['remaining']
                assert {a['symbol']:a['proof_sha256'] for a in attempts} == {n:r['core'] for n,r in expected.items()}
                assert all(s == 'full_pascal_exact' for s in report['verdicts'].values())
                samples.append(dict(mode=mode, wall=wall, timings=report['timings'],
                                    queue=report['queue']['seconds'], attempts=len(attempts)))
        _, mixed = sample('indexed', FORECAST, expected_code=2)
        _, exhaustive = sample('indexed', FORECAST, flags=('--verify','--family-evidence'), expected_code=2)
        before = {name for name,status in exhaustive['verdicts'].items() if status == 'full_pascal_exact'}
        after = {name for name,status in mixed['verdicts'].items() if status == 'full_pascal_exact'}
        assert before <= after and expected.keys() <= after
        assert len(set(mixed['verdicts'])) == 49
        assert mixed['source_credit'] == 0
        damaged = json.loads(path.read_bytes())
        name = 'Dialogs.TFindDialog.MessageHook'
        target, = [b for f in damaged['families'] for b in f['bodies'] if b['symbol'] == name]
        operand, = [p for p in target['bindings'] if p['compiled'] == 0x4c48f0]
        operand['native'] += 4
        path.write_text(json.dumps(damaged))
        _, negative = sample('indexed', path, expected_code=2)
        assert negative['queue']['remaining'][name] == [[operand['compiled'],operand['native']]]
        siblings = {a['symbol']:a['proof_sha256'] for a in negative['queue']['attempts']}
        assert siblings == {n:r['core'] for n,r in expected.items() if n != name}
    return dict(receipt=RECEIPT, forecast_sha256=hashlib.sha256(FORECAST.read_bytes()).hexdigest(),
                map_check=compare_bounds(), samples=samples,
                median_wall={m:median(s['wall'] for s in samples if s['mode']==m) for m in ('reference','indexed')},
                mixed=dict(total=49, initially_exact=len(before), queue_exact=len(after),
                           attempts=len(mixed['queue']['attempts']), waiting=len(mixed['queue']['remaining']),
                           ineligible=len(mixed['ineligible'])),
                negative=dict(symbol=name, held_pair=negative['queue']['remaining'][name],
                              unchanged_siblings=len(siblings), exit_code=2))


if __name__ == '__main__':
    if sys.argv[1:2] == ['worker']:
        from recovery_prebind import Carrier
        from recovery import main
        if sys.argv[2] == 'reference':
            Carrier.index_bounds = lambda self: self.bounds.clear()
        sys.exit(main(sys.argv[3:]))
    (HERE/'results.json').write_text(json.dumps(run(), indent=2) + '\n', encoding='utf-8')
