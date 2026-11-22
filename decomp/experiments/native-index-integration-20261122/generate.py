"""Version 2 of the accepted-owner catalog overlay: admits install-only reuse labels.

The unchanged 20261116 generator requires every audited historical ledger entry to
stay byte-identical. Installing an already accepted body (for example the October
pilot bodies) adds proof sources to such an entry without changing its VA,
ranges or indexed ranges. This version accepts exactly that, and nothing else:

* the entry is identical except ``proof_sources``;
* no audited proof source is dropped;
* each added source is an installed-layer label ``recovered/project.json:setN``
  or an experiment report that is absent from the audited snapshot and has its
  own verifier in the current ledger.

Such entries are compared as their audited version, so the historical catalog
rows, the historical generator and its frozen evidence are reused unchanged.
The per-change rule (labels only for layers a candidate appends) is enforced by
``tools/recovery_preflight.py``.

    python decomp/experiments/native-index-integration-20261122/generate.py [--check]
"""
import argparse
import importlib.util
import json
import re
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
HISTORICAL = 'decomp/experiments/native-index-integration-20261116/generate.py'
_spec = importlib.util.spec_from_file_location('_catalog_overlay_v1', ROOT / HISTORICAL)
v1 = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(v1)
ENC, READ, SHA, OUTPUT, require = v1.ENC, v1.READ, v1.SHA, v1.OUTPUT, v1.require
LAYER = re.compile(r'recovered/project\.json:set\d+')
_historical_validate = v1.validate_extension


def reuse_label(label, base, current):
    if LAYER.fullmatch(label):
        return True
    return (label in current.get('experiments', []) and label not in base['experiments']
            and label in current.get('experiment_verifiers', {}))


def normalize(base, current):
    """Return the current ledger with install-only reuse reverted to the audited entries."""
    audited = {f['va']: f for f in base['functions']}
    functions, reused = [], 0
    for f in current['functions']:
        old = audited.get(f['va'])
        if old is not None and f != old:
            same = {k: v for k, v in f.items() if k != 'proof_sources'} == \
                   {k: v for k, v in old.items() if k != 'proof_sources'}
            added = set(f.get('proof_sources', [])) - set(old['proof_sources'])
            if same and set(old['proof_sources']) <= set(f['proof_sources']) and added and \
                    all(reuse_label(a, base, current) for a in added):
                functions.append(old)
                reused += 1
                continue
        functions.append(f)
    return dict(current, functions=functions), reused


def validate_extension(base, current):
    normalized, _ = normalize(base, current)
    return _historical_validate(base, normalized)


def generate():
    v1.validate_extension = validate_extension
    try:
        result = v1.generate()
    finally:
        v1.validate_extension = _historical_validate
    base = READ(ROOT / v1.BASE)
    _, reused = normalize(base, READ(ROOT / 'recovery/accepted.json'))
    result['input_sha256'][Path(__file__).resolve().relative_to(ROOT).as_posix()] = SHA(Path(__file__).read_bytes())
    result['accepted_overlay']['reused_historical_owners'] = reused
    result['accepted_overlay']['generator_version'] = 2
    return result


GROWTH = ROOT / 'decomp/reference/native_index_recovery_overlay_v2.json'


def growth(data):
    """Delta rows over the frozen historical catalog, in the format tools/native_catalog_overlay.py reads."""
    raw = OUTPUT.read_bytes()
    base = {r['va']: r for r in json.loads(raw)['rows']}
    rows = [r for r in data['rows'] if base.get(r['va']) != r]
    require(all(r['ownership_status'] == 'accepted_owner' for r in rows), 'Catalog growth changes a non-owner row')
    return dict(schema=2, base_sha256=SHA(raw), rows=rows, input_sha256=data['input_sha256'],
                accepted_overlay=data['accepted_overlay'])


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--check', action='store_true', help='Compare the effective catalog with exact generation')
    args = parser.parse_args()
    data = generate()
    if args.check:
        import sys
        sys.path.insert(0, str(ROOT / 'tools'))
        from native_catalog_overlay import load
        require(ENC(load(ROOT)) == ENC(data), 'Effective discovery catalog differs from exact generation')
    else:
        GROWTH.write_bytes(ENC(growth(data)))
    print(json.dumps(dict(passed=True, rows=len(data['rows']), **data['accepted_overlay'])))


if __name__ == '__main__':
    main()
