"""Compare two Forms families on fresh Delphi carriers without installing either."""

import argparse
import json
from pathlib import Path
from statistics import median
from time import perf_counter

from compare import (Evidence, ROOT, Snapshot, Carrier, checked_manifest_pairs,
                     constructor_trial, forms, prepare, read, require, save, v)
from address_link import address_fields
from recovery_family_evidence import FamilyEvidence
from recovery_prebind import boundary_evidence
from snapshot import blob


BASE = '6f6497b8'
WITNESS = 'a8a21f9dbdf372990ee32becbccc1fd1680a701b'
SCREEN = 'decomp/experiments/vcl-screen-metrics-lifetime-20261120/'
CREATE = 'Forms.TScreen.Create'
METRICS = 'Forms.TScreen.GetMetricSettings'
CALLBACKS = {0x8FBE74: 'Classes.AddDataModule', 0x8FBE88: 'Classes.RemoveDataModule'}


def operands(carrier, item):
    at, = carrier.mapped[1, item['symbol'].casefold()]
    sites = []
    for image, start in zip(carrier.images, (at, item['va'])):
        code = v.image_bytes(image, start, item['size'])
        sites.append({(p.offset, p.width, p.kind): p.target for p in address_fields(v.decode(code, start), start, image)
                      if not start <= p.target < start + item['size']})
    left, right = sites
    require(left.keys() == right.keys(), 'External operand layout changed')
    return {(target, right[site]) for site, target in left.items()}


def initial_bindings(carrier, items, earlier):
    create = items[CREATE]
    base, prepared, plan = carrier.plan([create], FamilyEvidence(carrier))
    start = {CREATE: base | {ca: na for ca, (na, _) in prepared.items()}}
    missing = {(b['compiled'], b['native']) for b in plan['bindings'] if b['basis'] is None}
    require({na for _, na in missing} == CALLBACKS.keys(), 'Expected only the two callback owners to remain')
    metric = items[METRICS]
    targets = operands(carrier, metric)
    family = dict(bodies=[dict(bindings=[dict(compiled=ca, native=na) for ca, na in sorted(targets)])])
    pairs, _ = boundary_evidence(family, carrier.images, carrier.entries, carrier.mapped, carrier.idr, carrier.frozen)
    unresolved = {(ca, na) for ca, na in targets if pairs.get(ca) != na}
    replayed = checked_manifest_pairs(carrier, earlier, unresolved)
    pairs.update({ca: na for ca, na in replayed})
    require(all(pairs.get(ca) == na for ca, na in targets), 'Metrics control needs additional evidence')
    start[METRICS] = pairs
    return start, missing


def metric_trial(carrier, item, pairs):
    from recovery_family_evidence import verifier

    require(carrier.idr[item['symbol'].casefold()] == {item['va']}, 'Missing native Metrics owner')
    left, right = carrier.images
    at, = carrier.mapped[1, item['symbol'].casefold()]
    bounds = carrier._map_index.for_unit('Forms')
    # Reuse the full-extent verifier implementation pinned by its published proof inputs.
    row = verifier('tnt-unicode-registration-20261119', 'prove_owner')(
        item, left, right, at, bounds, carrier.mapped, carrier.index, pairs)
    return row


def resolve_callbacks(carrier, witness, needs):
    found = checked_manifest_pairs(carrier, witness, needs)
    require(found.keys() == needs, 'Both installed destructor witnesses must replay')
    return {a: n for a, n in found}, [dict(symbol=CALLBACKS[na], compiled=ca, native=na, proof=link)
                                     for (ca, na), link in sorted(found.items())]


def run_arm(carrier, items, initial, missing, witness, order, prepared, overhead):
    start = perf_counter()
    attempts = []
    proofs = {}
    witnesses = []
    for name in order:
        pairs = initial[name].copy()
        if name == CREATE:
            if prepared:
                added, witnesses = resolve_callbacks(carrier, witness, missing)
                pairs.update(added)
            else:
                try:
                    constructor_trial(carrier, items[name], pairs)
                except ValueError as error:
                    expected = {f'unresolved_address_identity: {ca:08x} -> {na:08x} (image_memory)' for ca, na in missing}
                    require(str(error) in expected, 'Unexpected constructor refusal: ' + str(error))
                    attempts.append(dict(symbol=name, seconds=overhead + perf_counter() - start, refusal=str(error)))
                else:
                    raise ValueError('Constructor passed without the callback witnesses')
                added, witnesses = resolve_callbacks(carrier, witness, missing)
                pairs.update(added)
            proof = constructor_trial(carrier, items[name], pairs)
        else:
            proof = metric_trial(carrier, items[name], pairs)
        proofs[name] = proof
        attempts.append(dict(symbol=name, seconds=overhead + perf_counter() - start, bytes=proof['size'],
                             proof_sha256=v.sha(v.ENC(proof))))
    first, last = next(i for i, a in enumerate(attempts) if 'bytes' in a), attempts[-1]['seconds']
    size = sum(p['size'] for p in proofs.values())
    summary = dict(attempts=attempts, strict_attempts=len(attempts), attempts_to_first=first + 1,
                   seconds_to_first=attempts[first]['seconds'], seconds_to_both=last,
                   strict_bytes=size, bytes_per_hour=3600 * size / last, witnesses=witnesses)
    return proofs, summary


def negative_controls(carrier, body, pairs, added):
    controls = []
    for ca, na in sorted(added.items()):
        try:
            constructor_trial(carrier, body, pairs | added | {ca: na + 4})
        except ValueError as error:
            require(str(error) == f'unresolved_address_identity: {ca:08x} -> {na:08x} (image_memory)',
                    'Unexpected address-control result: ' + str(error))
            controls.append(dict(symbol=CALLBACKS[na], wrong_address=na + 4, refusal=str(error)))
        else:
            raise ValueError('Changed callback address passed')
    return controls


def measure(work):
    previous = read(Path(__file__).with_name('forecast.json'))
    earlier = Evidence(Snapshot(dict(previous['selection'], head=BASE)))
    later = Evidence(Snapshot(dict(previous['selection'], head=WITNESS, remote_main=WITNESS)))
    forecast_raw = blob(WITNESS, SCREEN + 'forecast.json')
    create, = [b for f in previous['options'] for b in f['bodies'] if b['symbol'] == CREATE]
    metric, = [b for b in json.loads(forecast_raw)['bodies'] if b['symbol'] == METRICS]
    items = {CREATE: create, METRICS: metric}
    require(0 < create['size'] - metric['size'] <= 10, 'Expected size-matched Forms families')
    require(create['va'] not in later.owners and metric['va'] in later.owners, 'Cohort ownership changed')
    orders = {'size': (CREATE, METRICS), 'dependency': (METRICS, CREATE)}
    plan_hash = save(work/'followup-plan.json', dict(
        earlier=BASE, witness=WITNESS, screen_forecast_sha256=v.sha(forecast_raw),
        families={name: {k: item[k] for k in ('va', 'size')} for name, item in items.items()},
        orders=orders, decision='Metrics has reachable established bindings. Create needs two callback witnesses.'))
    _, _, manifest, _ = v.s.base.p.inputs()
    frozen = read(forms.FROZEN)
    modes = [(order, prepared) for order in orders for prepared in (False, True)]
    samples = []
    canonical = {}
    for run in range(len(modes)):
        start = perf_counter()
        home = work/f'carrier-{run + 1}'
        prepare(home, manifest, frozen['sources'], fresh=True)
        receipt = v.sha((home/'producer.json').read_bytes())
        carrier = Carrier(home, receipt)
        carrier.index_bounds()
        initial, missing = initial_bindings(carrier, items, earlier)
        overhead = perf_counter() - start
        for order, prepared in modes[run:] + modes[:run]:
            proofs, sample = run_arm(carrier, items, initial, missing, later, orders[order], prepared, overhead)
            if canonical:
                require(proofs == canonical, 'Full strict outcome varies by order or build')
            else:
                canonical = proofs
            mode = order + ('_prepared' if prepared else '_reactive')
            samples.append(dict(run=run+1, mode=mode, receipt=receipt, common_seconds=overhead, **sample))
            print(run+1, mode, sample['strict_attempts'], sample['strict_bytes'], flush=True)
        if run == 0:
            added, _ = resolve_callbacks(carrier, later, missing)
            controls = negative_controls(carrier, create, initial[CREATE], added)

    # The comparator's later accepted proof is opened only after timed trials.
    historical, = [r for r in json.loads(blob(WITNESS, SCREEN+'proof.json'))['functions'] if r['symbol'] == METRICS]
    require(canonical[METRICS] == {k: value for k, value in historical.items() if k != 'source'},
            'Metrics strict proof differs from its independent published result')
    fields = ('strict_attempts', 'attempts_to_first', 'seconds_to_first', 'seconds_to_both', 'bytes_per_hour')
    medians = {}
    for mode in dict.fromkeys(row['mode'] for row in samples):
        medians[mode] = {key: median(r[key] for r in samples if r['mode'] == mode) for key in fields}
    save(work/'followup-results.json', dict(plan_sha256=plan_hash, constructor_proof=canonical[CREATE],
         negative_controls=controls, medians=medians, samples=samples, source_credit=0))


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('work', type=Path)
    work = parser.parse_args().work.resolve()
    require(work.is_relative_to(ROOT/'.local') and work != ROOT/'.local', 'Use an isolated .local directory')
    work.mkdir(parents=True)
    measure(work)
