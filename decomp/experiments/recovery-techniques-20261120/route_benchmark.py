"""Compare the current and indexed routes on six fixed families and fresh VCL142 DLLs."""

import argparse
import json
from pathlib import Path
from statistics import median
from tempfile import TemporaryDirectory
from time import perf_counter

from accepted_witness_index import WitnessIndex
from screen_followup import (BASE, CREATE, METRICS, SCREEN, WITNESS, Carrier, Evidence, FamilyEvidence, ROOT,
                             Snapshot, blob, checked_manifest_pairs, constructor_trial, forms, initial_bindings,
                             metric_trial, prepare, read, require, v)
from run_chain import save

HERE = Path(__file__).resolve().parent
EXPERIMENTS = HERE.parent
CONTROL_FORECAST = 'decomp/experiments/controls-paired-20261119/forecast.json'
COMPARED_HEAD = 'f9188d403812cbaca1b38cd80eaf3b5473277f3c'


def cohort(selection, output):
    control = blob(COMPARED_HEAD, CONTROL_FORECAST)
    before = read(EXPERIMENTS/'ranking-local-20261120/forecast.json')
    create, = [b for f in before['options'] for b in f['bodies'] if b['symbol'] == CREATE]
    screen = blob(WITNESS, SCREEN + 'forecast.json')
    metrics, = [b for b in json.loads(screen)['bodies'] if b['symbol'] == METRICS]
    sets = {f"Controls rank {f['rank']}": f['bodies'] for f in json.loads(control)['families']}
    sets.update({CREATE: [create], METRICS: [metrics]})
    require(len(sets) == 6, 'Expected six independently fixed VCL families')
    chosen = {b['va'] for bodies in sets.values() for b in bodies}
    require(len(chosen) == sum(map(len, sets.values())), 'Repeated body in selected families')
    plan = dict(head=COMPARED_HEAD, selection=selection, witness_revision=WITNESS,
                control_forecast_sha256=v.sha(control), screen_forecast_sha256=v.sha(screen),
                families={name: [{k: r[k] for k in ('symbol', 'va', 'size')} for r in bodies]
                          for name, bodies in sets.items()})
    save(output, 'route-plan', plan)
    return sets, chosen


def initial(carrier, label, bodies, earlier, screen_bindings, screen_needs, providers):
    if label in screen_bindings:
        return screen_bindings[label].copy(), screen_needs if label == CREATE else set()
    base, prepared, plan = carrier.plan(bodies, providers)
    pairs = {**base, **{ca: na for ca, (na, _) in prepared.items()}}
    needs = {(p['compiled'], p['native']) for p in plan['bindings'] if p['basis'] is None}
    return pairs, needs


def witness_lookup(carrier, later, index, needs, selected):
    found = index.verify(carrier, needs) if index is not None else checked_manifest_pairs(carrier, later, needs)
    for pointer in set(found.values()):
        path, anchor = pointer.split('#/functions/', 1)
        donor = json.loads(later.load(path))['functions'][int(anchor.split('/')[0])]
        require(donor['va'] not in selected, 'Candidate tried to witness its own cohort')
    return {ca: na for ca, na in found}


def trial(carrier, body, pairs):
    if body['symbol'] == CREATE:
        return constructor_trial(carrier, body, pairs)
    if body['symbol'] == METRICS:
        return metric_trial(carrier, body, pairs)
    return carrier.prove(body, pairs)


def run_arm(carrier, sets, chosen, earlier, later, setup_seconds, use_index, *, lookup=None):
    start = perf_counter()
    if lookup is None:
        index = WitnessIndex(later) if use_index else None

        def lookup(needs):
            return witness_lookup(carrier, later, index, needs, chosen)
    witness_seconds = 0.0
    clock = perf_counter()
    screen_bindings, screen_needs = initial_bindings(carrier, {k: sets[k][0] for k in (CREATE, METRICS)}, earlier)
    witness_seconds += perf_counter()-clock
    providers = FamilyEvidence(carrier)
    proofs, families, attempts = {}, {}, []
    for label, bodies in sets.items():
        begin = perf_counter()
        pairs, needs = initial(carrier, label, bodies, earlier, screen_bindings, screen_needs, providers)
        additions = {}
        searched = False
        if use_index and needs:
            additions = lookup(needs)
            pairs.update(additions)
            searched = True
        witness_seconds += perf_counter()-begin
        count = 0
        for body in bodies:
            while True:
                count += 1
                name = body['symbol']
                try:
                    proof = trial(carrier, body, pairs)
                except ValueError as error:
                    reason = str(error)
                    attempts.append(dict(symbol=name, refusal=reason, seconds=setup_seconds + perf_counter()-start))
                    require(not searched and needs and reason.startswith('unresolved_address_identity:'),
                            'Unexpected refusal: '+name+' '+reason)
                    clock = perf_counter()
                    additions = lookup(needs)
                    witness_seconds += perf_counter()-clock
                    require(bool(additions), 'No independent accepted witness for '+name)
                    searched = True
                    pairs.update(additions)
                else:
                    proofs[name] = proof
                    attempts.append(dict(symbol=name, bytes=proof['size'], seconds=setup_seconds + perf_counter()-start))
                    break
        families[label] = dict(attempts=count, witness_pairs=len(additions), seconds=perf_counter()-begin,
                               strict_bytes=sum(b['size'] for b in bodies))
    wall = setup_seconds + perf_counter()-start
    first = next(r['seconds'] for r in attempts if 'bytes' in r)
    accepted = sum(r['size'] for r in proofs.values())
    return proofs, dict(strict_attempts=len(attempts), strict_bytes=accepted, first_accepted_seconds=first,
                        seconds=wall, bytes_per_hour=3600*accepted/wall, witness_seconds=witness_seconds,
                        families=families, attempts=attempts)


def grade(proofs):
    files = [read(EXPERIMENTS/'controls-paired-20261119/proof.json'),
             json.loads(blob(WITNESS, SCREEN+'proof.json'))]
    expected = {r['symbol']: {k: x for k, x in r.items() if k != 'source'}
                for report in files for r in report['functions']}
    expected[CREATE] = read(EXPERIMENTS/'ranking-local-20261120/followup-results.json')['constructor_proof']
    for name, proof in proofs.items():
        require(proof == expected[name], 'Frozen strict proof changed: '+name)


def measure(output, selector):
    sets, chosen = cohort(selector['selection'], output)
    start = perf_counter()
    earlier = Evidence(Snapshot({**selector['selection'], 'head': BASE}))
    later = Evidence(Snapshot({**selector['selection'], 'head': WITNESS, 'remote_main': WITNESS}))
    catalog_seconds = perf_counter()-start
    _, _, manifest, _ = v.s.base.p.inputs()
    sources = read(forms.FROZEN)['sources']
    samples = []
    reference = None
    for i in range(4):
        home = output/f'fresh-{i+1}'
        begin = perf_counter()
        prepare(home, manifest, sources, fresh=True)
        receipt = v.sha((home/'producer.json').read_bytes())
        carrier = Carrier(home, receipt)
        carrier.index_bounds()
        setup_seconds = perf_counter()-begin
        for new in (False, True) if i % 2 == 0 else (True, False):
            proofs, sample = run_arm(carrier, sets, chosen, earlier, later, setup_seconds, new)
            if reference is None:
                reference = proofs
            require(proofs == reference, 'Routes or fresh carriers produced different strict proofs')
            driver = 'indexed' if new else 'current'
            samples.append(dict(run=i+1, route=driver, receipt=receipt, setup_seconds=setup_seconds, **sample))
            print(i+1, driver, sample['strict_attempts'], sample['strict_bytes'], round(sample['seconds'], 3), flush=True)
    grade(reference)
    keys = ('strict_attempts', 'strict_bytes', 'first_accepted_seconds', 'seconds', 'bytes_per_hour', 'witness_seconds')
    medians = {mode: {k: median(s[k] for s in samples if s['route']==mode) for k in keys}
               for mode in ('current', 'indexed')}
    by_rep = [{s['route']: s['seconds'] for s in samples if s['run']==i} for i in range(1,5)]
    return dict(selector=dict(total=selector['eligible'], ordinary=selector['ordinary_trial_families']),
                catalog_seconds_once=catalog_seconds, medians=medians, samples=samples,
                indexed_faster_rounds=sum(r['indexed'] < r['current'] for r in by_rep),
                strict_proof_sha256={k: v.sha(v.ENC(p)) for k, p in reference.items()}, new_ledger_bytes=0)


def abi_control(output):
    """Use the guided probe only after an actual wrong-ABI refusal in an owned fixture."""
    import subprocess
    from delphi_variants import BASE as TOOL_REV, FILES, VARIANTS, allowed, arm, compile_one

    with TemporaryDirectory(dir=output) as tmp:
        root = Path(tmp)
        for name in FILES:
            path = root/name
            path.parent.mkdir(exist_ok=True)
            path.write_bytes(subprocess.check_output(
                ['git', 'show', TOOL_REV+':decomp/recovered/tools/Delphi7/'+name], cwd=ROOT))
        target = compile_one(root, 'target', 'stdcall', '+')
        first = compile_one(root, 'wrong-abi', 'register', '-')
        require(first['code'] != target['code'] and first['stack']['return_cleanup'] != target['stack']['return_cleanup'],
                'Expected a real ABI mismatch in the control fixture')
        baseline = arm(root, 'blind-retry', target, VARIANTS[1:])
        guided = arm(root, 'guided-retry', target, allowed(target)[:2])
        require(baseline['exact'] and guided['exact'], 'Follow-up fixture still differs')
    return dict(initial_refused=True, current_cleanup=first['stack']['return_cleanup'],
                expected_cleanup=target['stack']['return_cleanup'], baseline=baseline, guided=guided)


def exact_fast_path():
    """Check only the moved-body fast path on the older, disjoint BSim pair."""
    from signature_lookup import Image, moved_controls

    pilot = read(EXPERIMENTS/'recovery-optimization-pilots-20261120/bsim.json')
    holdout = read(EXPERIMENTS/'canonical-input-audit-20261120/bsim.json')
    require(not set(pilot['archive_images']) & set(holdout['archive_images']), 'Repeated exact-index archive')
    folder = ROOT/'.local/canonical-pe-cache-242d3222/artifacts'
    inventory = (folder/'jobs.json').read_bytes()
    jobs = json.loads(inventory)
    images = []
    maps = []
    for job_no, expected in zip(pilot['archive_jobs'], pilot['archive_images'], strict=True):
        job = jobs[job_no]
        raw = (folder/(job['image']+'.pe')).read_bytes()
        mapping = (folder/(job['map']+'.map')).read_bytes()
        require(v.sha(raw) == job['image'] == expected and v.sha(mapping) == job['map'], 'Saved PE or MAP changed')
        maps.append(job['map'])
        images.append(Image(raw, mapping))
    left, right = images
    # Baseline distractors are frozen by ordinal MAP name independently of query outcomes.
    references = {name: dict(left.records[name], label=name) for name in sorted(left.records)[:60]}
    return dict(images=pilot['archive_images'], maps=maps, jobs_sha256=v.sha(inventory),
                result=moved_controls(left, right, references), bsim_for_approximate_search=True)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('selector', type=Path)
    parser.add_argument('output', type=Path)
    args = parser.parse_args()
    output = args.output.resolve()
    require(output.is_relative_to(ROOT/'.local') and output != ROOT/'.local', 'Use an isolated .local directory')
    selector = json.loads(args.selector.read_text(encoding='utf-8-sig'))
    require(selector['selection']['head']==COMPARED_HEAD, 'Selector input does not come from the fixed checkout')
    output.mkdir(parents=True)
    save(output, 'route-results', measure(output, selector))
    save(output, 'abi-control', abi_control(output))
    save(output, 'exact-fast-path', exact_fast_path())
