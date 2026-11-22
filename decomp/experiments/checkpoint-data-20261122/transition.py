"""Bound the data-producer migration without changing the Pascal or ledger contract."""
import hashlib
import json
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[3]
BASE = 'ee66d3d54e927a5486c01121a4756c451877d74e'
BEFORE = '680b402a9fb43028d2665956ecda055e1b1d2664ed472a4702b23889739b3144'
AFTER = '6167e30692d72089bd8bcda3f53fbaf440609f611e0dfd04d0a214a2d441b53b'


def digest(rows):
    return hashlib.sha256(json.dumps(rows, sort_keys=True, separators=(',', ':')).encode()).hexdigest()


def verify_chunks(before, after):
    if digest(before) != BEFORE or digest(after) != AFTER:
        raise ValueError('Unreviewed data producer transition')
    physical = {(r['file_offset'], r['size'], r['baseline_sha256']): r for r in after}
    if len(physical) != len(after):
        raise ValueError('Duplicate data range')
    for old in before:
        key = old['file_offset'], old['size'], old['baseline_sha256']
        new = physical.get(key)
        if new is None:
            raise ValueError('Missing original data range')
        for field in old.keys() - {'source', 'source_sha256', 'source_strings'}:
            if old[field] != new[field]:
                raise ValueError('Changed original placement or code accounting: ' + field)
        if any(item not in new.get('source_strings', []) for item in old.get('source_strings', [])):
            raise ValueError('Dropped original source string')


def extend_metadata(original):
    def metadata(old_project, project, old_ledger, ledger):
        if old_project.get('chunks') != project.get('chunks'):
            verify_chunks(old_project['chunks'], project['chunks'])
            old_project = dict(old_project, chunks=project['chunks'])
        return original(old_project, project, old_ledger, ledger)
    return metadata


def challenge():
    sys.path.insert(0, str(ROOT/'tools'))
    from project_manifest import load, load_git
    from recovery_opaque_audit import dependencies

    old = load_git(ROOT, BASE)
    project = load(ROOT/'decomp/recovered')
    verify_chunks(old['chunks'], project['chunks'])
    native = (ROOT/'decomp/game/cossacks.exe').read_bytes()
    if hashlib.sha256(native).hexdigest() != old['original_sha256']:
        raise ValueError('Original image differs')
    # Hold Pascal/SetDown fixed so a later Pascal installation cannot mask a lost
    # data producer. Each NASM file is actually assembled with a poisoned template.
    before, _ = dependencies(old, native, 2, True)
    after, _ = dependencies(dict(old, chunks=project['chunks']), native, 2, True)
    if any(left == 0 and right != 0 for left, right in zip(before, after)):
        raise ValueError('Source-owned byte reverted to the original image')
    print('Data migration: old and new poison challenges passed,',
          sum(before)-sum(after), 'additional bytes independent of the template')
