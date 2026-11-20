"""Compare size and dependency queue order on fresh isolated VCL carriers."""

import argparse
import hashlib
import json
from pathlib import Path
from statistics import median
import sys
from time import perf_counter

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
RANKING = HERE.parent / 'precompile-ranking-20261118'
sys.path.insert(0, str(ROOT / 'tools'))
sys.path.insert(0, str(RANKING))

from dependency_rank import rank_dependencies, source_route
from dependencies import Evidence
from snapshot import Snapshot, decision
from recovery_prebind import Carrier, forms, read, require, v
from recovery_yield import estimates, ordered
from trial import prepare


def save(path, value):
    raw = (json.dumps(value, indent=2) + '\n').encode('utf8')
    with path.open('xb') as output:
        output.write(raw)
    return hashlib.sha256(raw).hexdigest()


def freeze():
    started = perf_counter()
    snapshot = Snapshot(decision('current'))
    families, inputs = rank_dependencies(snapshot, snapshot.ranking())
    options = []
    for family in families:
        bodies = family['bodies']
        known = {(p['compiled'], p['native']) for b in bodies for p in b['bindings']
                 if p['statuses'] == ['recorded_pair']}
        options.append(dict(rank=family['plan']['previous_rank'], storage=family['storage_va'],
                            bodies=bodies, score=estimates(bodies, known, 1)))
    policy_orders = {s: [f['storage'] for f in ordered(options, s)] for s in ('size', 'ready', 'rate')}
    policy_orders['selector'] = [f['storage'] for f in sorted(options, key=lambda f: f['rank'])]
    return dict(selection=snapshot.selection, input_sha256=inputs, options=options, orders=policy_orders,
                freeze_seconds=perf_counter() - started)


def checked_manifest_pairs(carrier, evidence, needs):
    """Use a committed pair only after a matching accepted carrier body replays."""
    found = {}
    for compiled, native, width, _, pointer in evidence.pairs:
        path, _, anchor = pointer.partition('#/functions/')
        if (compiled, native) not in needs or not anchor or width != 1 or (compiled, native) in found:
            continue
        function_index, _, patch_index = anchor.partition('/link_proof/patches/')
        layer = json.loads(evidence.load(path))
        body = layer['functions'][int(function_index)]
        proof = body['link_proof']
        patch = proof['patches'][int(patch_index)]
        owner = evidence.owners[body['va']]
        size = body['size']
        require(owner['ranges'] == [[body['va'], body['va'] + size]] and proof['native_va'] == body['va']
                and proof['size'] == size and (patch['compiled_target'], patch['native_target']) == (compiled, native),
                'Installed binding witness is outside its recorded ownership')
        if patch['evidence'] != 'pinned_symbol_binding':
            continue
        compiled_at = proof['compiled_va']
        if carrier.mapped[1, body['map_symbol'].casefold()] != {compiled_at}:
            continue
        left, right = carrier.images
        code = v.image_bytes(left, compiled_at, size)
        if v.sha(code) != proof['compiled_sha256']:
            continue
        baseline = v.image_bytes(right, body['va'], size)
        require(v.sha(baseline) == body['baseline_sha256'] == proof['native_sha256']
                and v.replay_link(code, compiled_at, left, body['va'], proof) == baseline,
                'Installed binding witness did not replay')
        found[compiled, native] = pointer
    return found


def constructor_trial(carrier, body, pairs):
    """Exercise the existing named Delphi constructor profile on both images."""
    name, va, size = body['symbol'], body['va'], body['size']
    require(carrier.idr[name.casefold()] == {va}, 'Missing unique native IDR name')
    require(carrier.index['ranges'][str(va)]['chunks'] == [dict(start=va, end=va + size)]
            and not any(p['start'] < va + size and va < p['end'] for key, row in carrier.index['ranges'].items()
                        if int(key) != va for p in row['chunks']), 'Constructor owner differs')
    left, right = carrier.images
    at, = carrier.mapped[1, name.casefold()]
    bound = carrier._map_index.for_unit(name.partition('.')[0])[at]['upper_bound']
    helpers = v.ctor.runtime_pairs(carrier.map_text, left, right, v.D)
    compiled_helpers, native_helpers = zip(*(helpers[key] for key in ('System.@ClassCreate', 'System.@AfterConstruction')))
    code, graph = v.ctor.constructor_body(left, at, bound, compiled_helpers)
    baseline, native_graph = v.ctor.constructor_body(right, va, va + size, native_helpers)
    require(len(code) == len(baseline) == size, 'Constructor extent differs')
    patches = v.prove_body(code, at, left, baseline, va, right, pairs, finally_handlers=(0x404d1c,))
    proof = dict(va=va, compiled_va=at, size=size, compiled_sha256=v.sha(code), native_sha256=v.sha(baseline),
                 instruction_sizes=[i.size for i in v.decode(code, at)], patches=patches,
                 compiled_finally_handlers=[], graph=graph, native_graph=native_graph,
                 profile='constructor', status='full_pascal_exact')
    require(v.replay_link(code, at, left, va, v.proof(proof)) == baseline, 'Constructor replay differs')
    return proof


def evaluate(carrier, evidence, order, options, start_seconds, routes):
    from recovery_family_evidence import FamilyEvidence

    begin = perf_counter()
    observations = []
    providers = FamilyEvidence(carrier)
    for storage in order:
        bodies = options[storage]['bodies']
        for body in bodies:
            name = body['symbol']
            route = routes.get(name, 'ordinary')
            if route not in ('ordinary', 'constructor_profile'):
                observations.append(dict(symbol=name, va=body['va'], forecast_bytes=body['size'], strict_bytes=0,
                    verdict=route, proof_sha256=None, attempts=0, seconds=start_seconds + perf_counter() - begin))
                continue
            base, prepared, plan = carrier.plan([body], providers)
            missing = {(p['compiled'], p['native']) for p in plan['bindings'] if p['basis'] is None}
            found = checked_manifest_pairs(carrier, evidence, missing)
            pairs = {**base, **{ca: at for ca, (at, _) in prepared.items()},
                     **{ca: at for ca, at in found}}
            proof = None
            try:
                if route == 'constructor_profile':
                    proof = constructor_trial(carrier, body, pairs)
                else:
                    proof = carrier.prove(body, pairs)
            except (ValueError, KeyError, AssertionError) as error:
                verdict = str(error) or type(error).__name__
            else:
                verdict = proof['status']
            observations.append(dict(symbol=body['symbol'], va=body['va'], forecast_bytes=body['size'],
                strict_bytes=proof['size'] if proof else 0, verdict=verdict,
                proof_sha256=v.sha(v.ENC(proof)) if proof else None,
                attempts=1, seconds=start_seconds + perf_counter() - begin,
                remaining=[list(p) for p in sorted(missing - found.keys())],
                witnesses=[dict(compiled=p[0], native=p[1], evidence=ref) for p, ref in found.items()]))
    return observations


def measure(plan, work):
    snapshot = Snapshot(plan['selection'])
    evidence = Evidence(snapshot)
    for name, expected in plan['input_sha256'].items():
        actual = snapshot.local['binary_sha256'] if name == 'decomp/game/cossacks.exe' else v.sha(evidence.load(name))
        require(actual == expected, 'Ranking input changed: ' + name)
    options = {f['storage']: f for f in plan['options']}
    require(len(options) == 2 and all(len(f['bodies']) == 1 for f in options.values()),
            'Expected the registered pair of one-body VCL families')
    require(plan['orders']['size'] != plan['orders']['ready']
            and plan['orders']['size'] == plan['orders']['selector']
            and plan['orders']['ready'] == plan['orders']['rate'], 'Expected two distinct queue orders')
    _, _, manifest, _ = v.s.base.p.inputs()
    frozen = read(forms.FROZEN)
    started = perf_counter()
    routes = {body['symbol']: source_route(evidence.source(body['symbol'])[1])
              for f in options.values() for body in f['bodies']}
    routing_seconds = perf_counter() - started
    samples = []
    for rep, policies in enumerate((('size', 'ready'), ('ready', 'size')), 1):
        home = work / f'carrier-{rep}'
        begin = perf_counter()
        prepare(home, manifest, frozen['sources'], fresh=True)
        receipt = v.sha((home / 'producer.json').read_bytes())
        carrier = Carrier(home, receipt)
        carrier.index_bounds()
        setup = perf_counter() - begin
        variants = [(policy, plan['orders'][policy], {}) for policy in policies]
        screening = ('screened', plan['orders']['ready'], routes)
        variants.insert(0 if rep == 2 else len(variants), screening)
        for policy, order, effective_routes in variants:
            overhead = routing_seconds if effective_routes else 0
            trials = evaluate(carrier, evidence, order, options, setup + overhead, effective_routes)
            first = next((r for r in trials if r['strict_bytes']), None)
            wall = trials[-1]['seconds']
            size = sum(r['strict_bytes'] for r in trials)
            sample = dict(rep=rep, policy=policy, producer_receipt_sha256=receipt,
                          setup_seconds=setup, fresh_compile_seconds=read(home/'producer.json')['compile_seconds'],
                          first_attempt_bytes=trials[0]['strict_bytes'], first_accepted_seconds=first['seconds'] if first else None,
                          attempts_to_first=sum(r['attempts'] for r in trials if r['seconds'] <= first['seconds']) if first else None,
                          attempts=sum(r['attempts'] for r in trials),
                          strict_bytes=size, seconds=wall, bytes_per_hour=3600 * size / wall, observations=trials)
            samples.append(sample)
            print(rep, policy, [(r['symbol'], r['verdict']) for r in trials], flush=True)
    def signature(sample):
        return sorted((r['va'], r['verdict'], r['proof_sha256']) for r in sample['observations'])

    original = [s for s in samples if s['policy'] != 'screened']
    screened = [s for s in samples if s['policy'] == 'screened']
    require(all(signature(s) == signature(original[0]) for s in original), 'Strict results varied with order')
    require(signature(screened[0]) == signature(screened[1]), 'Preflight results varied across fresh DLLs')
    metrics = ('first_attempt_bytes', 'first_accepted_seconds', 'attempts_to_first', 'strict_bytes',
              'seconds', 'bytes_per_hour', 'setup_seconds', 'fresh_compile_seconds', 'attempts')
    medians = {}
    for policy in ('size', 'ready', 'screened'):
        medians[policy] = {}
        for key in metrics:
            values = [s[key] for s in samples if s['policy'] == policy and s[key] is not None]
            medians[policy][key] = median(values) if values else None
    return dict(samples=samples, median=medians, preflight_routes=routes,
                source_preflight_seconds=routing_seconds, new_ledger_bytes=0)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('mode', choices=('freeze', 'measure'))
    parser.add_argument('plan', type=Path)
    parser.add_argument('--plan-sha256')
    parser.add_argument('--work', type=Path)
    args = parser.parse_args()
    if args.mode == 'freeze':
        print(save(args.plan, freeze()), flush=True)
        return
    raw = args.plan.read_bytes()
    require(v.sha(raw) == args.plan_sha256, 'Forecast hash differs')
    work = args.work.resolve()
    require(work.is_relative_to(ROOT / '.local') and work != ROOT / '.local', 'Use an isolated .local directory')
    work.mkdir(parents=True)
    result = measure(json.loads(raw), work)
    save(work / 'results.json', dict(forecast_sha256=args.plan_sha256, **result))


if __name__ == '__main__':
    main()
