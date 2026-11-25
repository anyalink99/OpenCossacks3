"""Derive, install and check the branch fields composed on the current chunk rows.

    python decomp/experiments/niotid-chunk-fields-20261124/verify.py --install   (once, on the predecessor rows)
    python decomp/experiments/niotid-chunk-fields-20261124/verify.py             (check)

Inputs: the pinned branch commit (its chunk rows and the base rows it started from), the current
installed manifest and the native image. A branch field is composed only when it is new on the
branch, does not overlap a field of the current row or an installed code body, and the native
image holds exactly the payload the build emits for it.
"""
import argparse
import hashlib
import importlib.util
import json
from pathlib import Path
import subprocess
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(ROOT / 'tools'))
import project_manifest as pm  # noqa: E402

BRANCH = '6ed60e6f5d93528f027ddc6d911f47a7f14ff12b'
BASE = '0f39088ed8adc0c3dce11fadfbe6faa3f0eb8838'
spec = importlib.util.spec_from_file_location('_niotid_fields', HERE / 'physical.py')
physical = importlib.util.module_from_spec(spec)
spec.loader.exec_module(physical)
EVIDENCE_TAGS = ('source_operand_proof', 'source_typed_proof', 'source_pansichar_proof', 'source_indirect_ansi_proof',
                 'source_event_rtti_proof', 'source_enum_rtti_proof', 'source_ordinal_name_proof',
                 'source_synedit_cursor_rtti_proof', 'source_stock_vcl_literal_proof', 'source_string_proof')


def sha(data):
    return hashlib.sha256(data).hexdigest()


def git_manifest(ref):
    value = pm.load_git(ROOT, ref)
    return value[0] if isinstance(value, tuple) else value


LATER_KEYS = ('source_alignment_fill', 'source_enum_typeinfo', 'source_literal_constants')


def derive(current, native):
    branch, base = git_manifest(BRANCH), git_manifest(BASE)
    base_rows = {r['file_offset']: r for r in base['chunks']}
    branch_rows = {r['file_offset']: r for r in branch['chunks']}
    layers = [current['pascal'], *current['pascal_layers']]
    bodies = [(f['file_offset'], f['file_offset'] + f['size']) for l in layers for f in l['functions'] if 'file_offset' in f]
    entries, skipped = [], 0
    for row in current['chunks']:
        start = row['file_offset']
        if start not in base_rows or start not in branch_rows or branch_rows[start] == base_rows[start]:
            continue
        old, new = base_rows[start], branch_rows[start]
        # Bytes the row already gives to a source route: its string fields, and the rule-derived rows of
        # 2026-11-25 (alignment fill, enumeration type information, read-only literals of installed bodies).
        taken = [(start + f['offset'], start + f['offset'] + f['size'])
                 for k in (*physical.KEYS, *LATER_KEYS) for f in row.get(k, [])]
        added, kept = {}, []
        for key in physical.KEYS:
            for field in new.get(key, []):
                if field in old.get(key, []):
                    continue
                a, z = start + field['offset'], start + field['offset'] + field['size']
                data = physical.payload(field)
                if (any(x < z and a < y for x, y in taken + kept) or any(x < z and a < y for x, y in bodies)
                        or len(data) != field['size'] or native[a:z] != data):
                    skipped += field['size']
                    continue
                if key != 'source_strings' and not (row.get('source_strings') or added.get('source_strings')):
                    skipped += field['size']
                    continue
                added.setdefault(key, []).append(field)
                kept.append((a, z))
        if not added:
            continue
        evidence = sorted({new[t] for t in EVIDENCE_TAGS if new.get(t) and new.get(t) != old.get(t)})
        entries.append(dict(file_offset=start, va=row['va'], prior_row_sha256=physical.row_hash(row),
                            branch_source=new['source'], added=added,
                            evidence=', '.join(f'decomp/experiments/{e}/proof.json' for e in evidence) or physical.REPORT))
    return dict(module=physical.MODULE, branch_commit=BRANCH, base_commit=BASE, chunks=entries), skipped


def compose(manifest, additions):
    entries = {e['file_offset']: e for e in additions['chunks']}
    rows = []
    for row in manifest['chunks']:
        entry = entries.get(row['file_offset'])
        if entry:
            row = dict(row)
            for key, fields in entry['added'].items():
                row[key] = sorted([*row.get(key, []), *fields], key=lambda f: f['offset'])
            row[physical.TAG] = physical.MODULE
        rows.append(row)
    return dict(manifest, chunks=rows)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--install', action='store_true')
    args = parser.parse_args()
    project = ROOT / 'decomp/recovered'
    current = pm.load(project)
    native = (ROOT / 'decomp/game/cossacks.exe').read_bytes()
    read = lambda p: (ROOT / p).read_bytes()
    if args.install:
        assert not any(r.get(physical.TAG) for r in current['chunks'])
        additions, skipped = derive(current, native)
        text = (json.dumps(additions, indent=1, sort_keys=True) + '\n').encode()
        (HERE / 'additions.json').write_bytes(text)
        composed = compose(current, additions)
        size = sum(f['size'] for e in additions['chunks'] for fs in e['added'].values() for f in fs)
        proof = dict(module=physical.MODULE, image_sha256=sha(native), additions_sha256=sha(text),
                     branch_commit=BRANCH, base_commit=BASE, chunks=len(additions['chunks']),
                     fields=sum(len(fs) for e in additions['chunks'] for fs in e['added'].values()),
                     physical_bytes=size, skipped_bytes=skipped)
        (HERE / 'proof.json').write_bytes((json.dumps(proof, indent=1, sort_keys=True) + '\n').encode())
        (project / pm.LEGACY).write_bytes(pm.encode(composed))
        current = composed
    prior = physical.prior_manifest(read, current)
    again, _ = derive(prior, native)
    assert again == json.loads(read(physical.ADDITIONS)), 'additions are not re-derived from the predecessor rows'
    assert compose(prior, again) == current, 'composed rows differ'
    owned = physical.owners(read, current, native)
    print(json.dumps(dict(module=physical.MODULE, chunks=len(again['chunks']), fields=len(owned),
                          bytes=sum(r['size'] for r in owned), passed=True)))


if __name__ == '__main__':
    main()
