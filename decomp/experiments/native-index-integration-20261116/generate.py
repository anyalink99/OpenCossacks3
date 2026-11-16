"""Overlay new accepted owners on an unchanged, pinned historical discovery audit."""
import argparse
import hashlib
import importlib.util
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
BASE = 'decomp/experiments/native-index-integration-20261116/audited-ledger.json'
PRIOR = 'decomp/experiments/native-index-expansion-20261116/generate.py'
OUTPUT = ROOT / 'decomp/reference/native_index_v2.json'
SHA = lambda data: hashlib.sha256(data).hexdigest()
READ = lambda p: json.loads(p.read_bytes())
ENC = lambda x: (json.dumps(x, ensure_ascii=False, separators=(',', ':')) + '\n').encode('utf-8')


def require(ok, message):
    if not ok:
        raise ValueError(message)


def validate_extension(base, current):
    for name in ('schema', 'binary_sha256', 'index_sha256', 'denominator', 'claim'):
        require(current[name] == base[name], 'Changed ledger premise: ' + name)
    owners = {f['va']: f for f in current['functions']}
    require(len(owners) == len(current['functions']), 'Duplicate current owner')
    for old in base['functions']:
        require(owners.get(old['va']) == old, 'Historical accepted owner changed')
    require(set(base['experiments']) <= set(current['experiments']), 'Historical report removed')
    for report, verifier in base['experiment_verifiers'].items():
        require(current['experiment_verifiers'].get(report) == verifier, 'Historical verifier changed')
    spans = sorted((a, b) for f in current['functions'] for a, b in f['ranges'])
    require(all(0 <= a < b <= 2**32 for a, b in spans), 'Invalid accepted range')
    require(all(b <= c for (a, b), (c, d) in zip(spans, spans[1:])), 'Accepted ranges overlap')
    old_owners = {q['va'] for q in base['functions']}
    return [f for f in current['functions'] if f['va'] not in old_owners]


def generate():
    provenance = READ(HERE / 'provenance.json')
    require(SHA((ROOT / BASE).read_bytes()) == provenance['ledger_sha256'], 'Audited ledger changed')
    require(SHA((ROOT / PRIOR).read_bytes()) == provenance['generator_sha256'], 'Historical generator changed')
    base = READ(ROOT / BASE)
    current = READ(ROOT / 'recovery/accepted.json')
    additions = validate_extension(base, current)
    spec = importlib.util.spec_from_file_location('_discovery_audited_base', ROOT / PRIOR)
    prior = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(prior)
    # Only the discovery generator's ledger input is routed to its exact
    # historical snapshot. All audit/checker/evidence files stay unchanged.
    prior.read = lambda name: READ(ROOT / (BASE if name == 'recovery/accepted.json' else name))
    prior.digest = lambda name: SHA((ROOT / (BASE if name == 'recovery/accepted.json' else name)).read_bytes())
    result = prior.generate()
    require(SHA(ENC(result)) == provenance['catalog_sha256'], 'Historical catalog reproduction differs')
    rows = {r['va']: r for r in result['rows']}
    for owner in additions:
        row = rows.setdefault(owner['va'], dict(va=owner['va'], ownership_status='unbounded_entry',
            ranges=[], range_evidence=[], candidate_ranges=[], names=[], evidence={}))
        if row['candidate_ranges']:
            row['evidence']['historical_candidate_ranges'] = row['candidate_ranges']
        row['candidate_ranges'] = []
        row['ownership_status'] = 'accepted_owner'
        row['range_evidence'].extend(dict(start=a, end=b, basis='accepted_proof') for a, b in owner['ranges'])
        row['evidence']['accepted'] = dict(proof_sources=owner['proof_sources'])
        merged = []
        for span in sorted(row['range_evidence'], key=lambda s: (s['start'], s['end'])):
            if merged and span['start'] <= merged[-1]['end']:
                merged[-1]['end'] = max(merged[-1]['end'], span['end'])
            else:
                merged.append(dict(start=span['start'], end=span['end']))
        row['ranges'] = merged
    result['rows'] = [rows[k] for k in sorted(rows)]
    result['input_sha256'][BASE] = result['input_sha256']['recovery/accepted.json']
    for path in ['recovery/accepted.json', PRIOR, *[p.relative_to(ROOT).as_posix() for p in
                  (HERE / 'generate.py', HERE / 'provenance.json')]]:
        result['input_sha256'][path] = SHA((ROOT / path).read_bytes())
    result['accepted_overlay'] = dict(base_commit=provenance['commit'], added_owners=len(additions),
        current_accepted_owners=len(current['functions']),
        historical_region_inventory=True, source_credit_added_by_catalog=0)
    return result


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--check', action='store_true')
    args = parser.parse_args()
    data = generate()
    if args.check:
        require(OUTPUT.read_bytes() == ENC(data), 'Current catalog differs from generated evidence')
    else:
        OUTPUT.write_bytes(ENC(data))
    print(json.dumps(dict(passed=True, rows=len(data['rows']), **data['accepted_overlay'])))


if __name__ == '__main__':
    main()
