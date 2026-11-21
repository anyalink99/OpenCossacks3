"""Compare the same Delphi carriers and full selection records for serial and streaming scans."""
import argparse
import json
from pathlib import Path
import subprocess
import sys
from time import monotonic

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / 'tools'))
import project_manifest
import recovery_scan as scan
import recovery_scan_engine as engine
import recovery_scan_inputs as inputs


class RepeatedSearch(engine.SignatureSearch):
    """Reference cost: perform a new PE search for every request, with the same mask."""
    def find(self, signature):
        self.hits.clear()
        yield from super().find(signature)


def serial(args):
    start = monotonic()
    project = project_manifest.load(inputs.PROJECT)
    native = engine.load_image()
    selection = project_manifest.load_git(ROOT, args.replay_selection)
    blocked, _ = inputs.native_inputs(native, selection, args.coordination, args.replay_selection)
    names, owners, spans, starts = inputs.names_and_bounds()
    carriers, _ = inputs.carrier_inventory(project, [args.carrier_root], set())
    search = RepeatedSearch(native)
    # Deliberately retain the old discovery barrier for the comparison.
    jobs = [(item, engine.discover(item, names, blocked, search, args.min_size, True)[0])
            for item in carriers]
    engine.init_worker(dict(names=names, owners=owners, spans=spans, starts=starts, blocked=blocked))
    records = []
    first_ready = None
    for item, candidates in jobs:
        result = engine.run_carrier(item, candidates, args.min_size)
        if first_ready is None and any(r['status'] == 'ready' for r in result):
            first_ready = monotonic() - start
        records.extend(result)
    records.sort(key=lambda r: (r['va'], r['carrier'], r['compiled'], r['symbol']))
    return dict(results=records, queue=scan.rank(records), metrics=dict(
        elapsed_s=round(monotonic()-start, 3), first_ready_s=round(first_ready, 3) if first_ready else None,
        signature_requests=search.requests, unique_signature_searches=None, actual_searches=search.requests))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for arg in ('carrier-root', 'coordination', 'out'):
        parser.add_argument('--'+arg, type=Path, required=True)
    parser.add_argument('--min-size', type=int, default=48)
    parser.add_argument('--replay-selection', required=True)
    args = parser.parse_args()
    args.out.mkdir(parents=True, exist_ok=True)
    reference = serial(args)
    expected = {k: inputs.fingerprint(reference[k]) for k in ('results', 'queue')}
    summary = dict(reference=reference['metrics'], historical_selection=args.replay_selection,
                   min_size=args.min_size, hashes=expected, cases={})
    print('Serial reference', reference['metrics'], flush=True)
    def run_scan(label, workers, retry, coordination, extra=()):
        path = args.out / (label+'.json')
        command = [sys.executable, '-B', 'tools/recovery.py', 'scan', '--carrier-root', args.carrier_root,
                   '--coordination', coordination, '--out', path, '--workers', str(workers),
                   '--live-queue', args.out/(label+'-live.json'),
                   '--cache', args.out/'cache', '--min-size', str(args.min_size),
                   '--replay-selection', args.replay_selection]
        command.extend(extra)
        if retry:
            command.append('--retry')
        with (args.out/(label+'.log')).open('w') as log:
            subprocess.run(command, cwd=ROOT, stdout=log, stderr=subprocess.STDOUT, check=True)
        doc = inputs.read(path)
        live = inputs.read(args.out/(label+'-live.json'))
        if not live['complete'] or live['ready'] != doc['queue']['ready'] or live['inputs'] != doc['inputs']:
            raise ValueError('Final live queue differs: '+label)
        return doc

    for label, workers, retry in [('one', 1, True), ('two', 2, True), ('four', 4, True), ('warm-two', 2, False)]:
        doc = run_scan(label, workers, retry, args.coordination)
        for k, checksum in expected.items():
            if inputs.fingerprint(doc[k]) != checksum:
                raise ValueError(f'{label}: {k} differs from serial reference')
        queue = doc['queue']
        metrics = dict(doc['metrics'], carriers=len(doc['carriers']), ready=len(queue['ready']),
                       ready_unique_bytes=queue['ready_unique_bytes'], dependencies=len(queue['last_dependency']))
        print(label, metrics, flush=True)
        summary['cases'][label] = metrics
        scan.atomic_json(args.out/'comparison.json', summary)
    if not summary['cases']['warm-two']['cached_refusals']:
        raise ValueError('Expected repeated refusals to be skipped')
    # Local synthetic change to selection only. Nothing is claimed on the service.
    ready = doc['queue']['ready']
    if not ready:
        raise ValueError('Use a reference selection with at least one positive control')
    target = ready[0]
    state = inputs.read(args.coordination)
    state['claims'].append(dict(status='active',targets=[dict(ranges=[[target['va'], target['va']+target['size']]])]))
    modified = args.out/'overlapping-claim.json'
    scan.atomic_json(modified, state)
    blocked = run_scan('new-claim-warm', 2, False, modified)
    cold = run_scan('new-claim-cold', 2, True, modified)
    if (blocked['results'] != cold['results'] or blocked['queue'] != cold['queue'] or
            not blocked['metrics']['cached_refusals'] or any(r['va'] == target['va'] for r in blocked['results'])):
        raise ValueError('Adding one local occupied interval must suppress it and preserve unrelated results')
    reopened = run_scan('released-claim', 2, False, args.coordination)
    if any(inputs.fingerprint(reopened[k]) != checksum for k,checksum in expected.items()):
        raise ValueError('Released interval did not reappear')
    summary['selection_control'] = dict(va=target['va'], suppressed_bytes=target['size'],
                                        warm_cached_refusals=blocked['metrics']['cached_refusals'],
                                        equals_cold=True, recovered_after_release=True)
    # Independent retrospective check against the later accepted native proofs.
    owners = {f['va']:f for f in inputs.read(inputs.LEDGER)['functions']}
    confirmed = []
    for row in ready:
        for path in owners.get(row['va'], {}).get('proof_sources', []):
            if not path.startswith('decomp/experiments/') or not path.endswith('.json'):
                continue
            if any((f['va'],f.get('size'),f.get('native_sha256')) ==
                   (row['va'],row['size'],row['proof']['native_sha256'])
                   for f in inputs.read(ROOT/path).get('functions',[])):
                confirmed.append(dict(symbol=row['symbol'],va=row['va'],size=row['size'],archive=path))
                break
    summary['later_confirmed_ready'] = confirmed
    without = run_scan('without-imports',2,True,args.coordination,['--no-import-bindings'])
    previous = {r['va'] for r in without['queue']['ready']}
    additional = [dict(symbol=row['symbol'],va=row['va'],size=row['size'],witnesses=row.get('operand_witnesses',[]))
                  for row in ready if row['va'] not in previous]
    if any(not row['witnesses'] for row in additional):
        raise ValueError('Missing independent PE evidence in an additional result')
    summary['import_control'] = dict(before_ready=len(previous),after_ready=len(ready),additional=additional,
        additional_unique_bytes=doc['queue']['ready_unique_bytes']-without['queue']['ready_unique_bytes'])
    scan.atomic_json(args.out/'comparison.json', summary)


if __name__ == '__main__':
    main()
