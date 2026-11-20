"""Index accepted operand witnesses and replay only callers relevant to a query."""

from collections import defaultdict
import json
from pathlib import Path
from statistics import median
import sys
from time import perf_counter
from types import SimpleNamespace

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent/'ranking-local-20261120'))
from screen_followup import (BASE, CREATE, WITNESS, Carrier, Evidence, ROOT, Snapshot,
                             checked_manifest_pairs, constructor_trial, initial_bindings,
                             negative_controls, read, resolve_callbacks, v, SCREEN, METRICS, blob)


class WitnessIndex:
    def __init__(self, evidence):
        self.owners = evidence.owners
        self.load = evidence.load
        self.by_target = defaultdict(list)
        for record in evidence.pairs:
            self.by_target[record[:2]].append(record)

    def verify(self, carrier, targets, *, exclude=()):
        records = [record for key in sorted(targets) for record in self.by_target.get(key, ())
                   if record[4] not in exclude]
        view = SimpleNamespace(pairs=records, owners=self.owners, load=self.load)
        return checked_manifest_pairs(carrier, view, targets)


def run():
    previous = read(HERE.parent/'ranking-local-20261120/forecast.json')
    earlier = Evidence(Snapshot(dict(previous['selection'], head=BASE)))
    snapshot = Snapshot(dict(previous['selection'], head=WITNESS, remote_main=WITNESS))
    later = Evidence(snapshot)
    home = (ROOT/'.local/roadmap15-followup-pair/carrier-1').resolve()
    receipt = v.sha((home/'producer.json').read_bytes())
    carrier = Carrier(home, receipt)
    carrier.index_bounds()
    create, = [b for f in previous['options'] for b in f['bodies'] if b['symbol'] == CREATE]
    metrics, = [b for b in json.loads(blob(WITNESS, SCREEN+'forecast.json'))['bodies'] if b['symbol'] == METRICS]
    pairs, needs = initial_bindings(carrier, {CREATE: create, METRICS: metrics}, earlier)

    clock = perf_counter()
    index = WitnessIndex(later)
    build_seconds = perf_counter()-clock
    measurements = {'scan': [], 'index': []}
    results = {}
    for i in range(6):
        strategies = ('scan', 'index') if i % 2 == 0 else ('index', 'scan')
        for strategy in strategies:
            clock = perf_counter()
            results[strategy] = (checked_manifest_pairs(carrier, later, needs) if strategy == 'scan'
                                 else index.verify(carrier, needs))
            measurements[strategy].append(perf_counter()-clock)
        assert results['scan'] == results['index'] and results['index'].keys() == needs
    found = results['index']
    added = {ca: na for ca, na in found}
    proof = constructor_trial(carrier, create, pairs[CREATE] | added)
    archived = read(HERE.parent/'ranking-local-20261120/followup-results.json')
    assert proof == archived['constructor_proof']
    absent = {(ca, na+4) for ca, na in needs}
    assert not index.verify(carrier, absent)
    assert not index.verify(carrier, needs, exclude=found.values())
    controls = negative_controls(carrier, create, pairs[CREATE], added)
    assert added == resolve_callbacks(carrier, later, needs)[0]
    sys.path.insert(0, str(HERE.parent/'last-dependency-20261119'))
    from history_clock import setdown

    expected, = read(HERE.parent/'vcl-setdown-20261118/proof.json')['functions']
    carrier.bounds['ComCtrls'] = carrier._map_index.for_unit('ComCtrls')
    control = setdown(carrier, expected)
    assert control == expected
    return dict(revision=WITNESS, carrier_receipt_sha256=receipt, source_credit=0,
                indexed_records=len(later.pairs), index_build_seconds=build_seconds,
                lookup_median_seconds={k: median(v) for k, v in measurements.items()},
                before_latest_witnesses=len(WitnessIndex(earlier).verify(carrier, needs)),
                witnesses=[dict(compiled=ca, native=na, record=found[ca, na]) for ca, na in sorted(found)],
                strict_bytes=proof['size'], proof_sha256=v.sha(v.ENC(proof)), controls=controls,
                setdown_control=dict(strict_bytes=control['size'], proof_sha256=v.sha(v.ENC(control))))
