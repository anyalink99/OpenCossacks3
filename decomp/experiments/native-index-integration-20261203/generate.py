"""Version 3 of the accepted-owner catalog overlay: also admits recorded source revisions of audited entries.

GATED (owner question Q-DATA8-1, wave 13). Version 2 (native-index-integration-20261122, SHA-pinned below, unchanged)
compares an audited 2026-11-16 ledger entry as its audited version only when its proof sources were ADDED to. A
source revision (tools/recovery_source_revision.py, owner decision 2026-11-30) of such an entry drops the earlier
layer's label ``recovered/project.json:setN`` and adds the revision layer's label (plus the revision proof). No
revision before wave 13 touched an audited entry, so v2 never had to accept that. This version accepts exactly it:

* the entry is identical to the audited one except ``proof_sources`` (VA, ranges, indexed ranges);
* the VA is retired by a recorded source revision (decomp/recovered/source-revisions.json + -2.json: some
  ``retired`` entry with that VA);
* every dropped source is a layer label ``recovered/project.json:setN``; no audited experiment report is dropped;
* every added source passes v2's ``reuse_label`` (a layer label, or a new report with its own verifier).

Everything else is v2: such an entry is compared as its audited version, so the historical catalog rows, the
historical generator and the frozen evidence are reused unchanged; the growth file is written by v2's ``growth``.

    python decomp/experiments/native-index-integration-20261203/generate.py [--check]
"""
import argparse
import hashlib
import importlib.util
import json
import re
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
V2 = 'decomp/experiments/native-index-integration-20261122/generate.py'
V2_SHA256 = 'b19d7447a4c99a03376c40c56547d6ed47212368042eda4e8e46f7e4a7da5663'
RECORDS = ('decomp/recovered/source-revisions.json', 'decomp/recovered/source-revisions-2.json')
LAYER = re.compile(r'recovered/project\.json:set\d+')
if hashlib.sha256((ROOT / V2).read_bytes()).hexdigest() != V2_SHA256:
    raise ValueError('Pinned catalog generator v2 changed')
_spec = importlib.util.spec_from_file_location('_catalog_overlay_v2', ROOT / V2)
v2 = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(v2)
require, READ, SHA, ENC = v2.require, v2.READ, v2.SHA, v2.ENC
_v2_normalize = v2.normalize


def revised_vas():
    vas = set()
    for path in RECORDS:
        record = READ(ROOT / path)
        for item in record['revisions']:
            vas.update(entry['va'] for entry in item['retired'])
    return vas


def normalize(base, current):
    """v2's normalization, plus audited entries changed only by a recorded source revision's label swap."""
    normalized, reused = _v2_normalize(base, current)
    audited = {f['va']: f for f in base['functions']}
    revised = revised_vas()
    functions, swapped = [], 0
    for f in normalized['functions']:
        old = audited.get(f['va'])
        if old is not None and f != old and f['va'] in revised:
            same = {k: v for k, v in f.items() if k != 'proof_sources'} == \
                   {k: v for k, v in old.items() if k != 'proof_sources'}
            dropped = set(old['proof_sources']) - set(f['proof_sources'])
            added = set(f['proof_sources']) - set(old['proof_sources'])
            if same and dropped and all(LAYER.fullmatch(d) for d in dropped) and added and \
                    any(LAYER.fullmatch(a) for a in added) and all(v2.reuse_label(a, base, current) for a in added):
                functions.append(old)
                swapped += 1
                continue
        functions.append(f)
    return dict(normalized, functions=functions), reused + swapped


def generate():
    v2.normalize = normalize
    try:
        result = v2.generate()
    finally:
        v2.normalize = _v2_normalize
    result['input_sha256'][Path(__file__).resolve().relative_to(ROOT).as_posix()] = SHA(Path(__file__).read_bytes())
    for path in RECORDS:
        result['input_sha256'][path] = SHA((ROOT / path).read_bytes())
    result['accepted_overlay']['generator_version'] = 3
    return result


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
        v2.GROWTH.write_bytes(ENC(v2.growth(data)))
    print(json.dumps(dict(passed=True, rows=len(data['rows']), **data['accepted_overlay'])))


if __name__ == '__main__':
    main()
