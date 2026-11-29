"""Storage of string expressions consumed by accepted Delphi routines."""
import importlib.util
import json
from hashlib import sha256
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
PREFIX = HERE.relative_to(ROOT).as_posix() + '/'
TAG = 'compiled_pascal_string_storage_29a'
KEY = 'source_strings'
PREVIOUS = HERE.parent / 'installed-ansi-literals-20261124' / 'physical.py'
spec = importlib.util.spec_from_file_location('frozen_installed_ansi_fields', PREVIOUS)
legacy = importlib.util.module_from_spec(spec)
spec.loader.exec_module(legacy)
require = legacy.require


def row_hash(row):
    return sha256(json.dumps(row, sort_keys=True, separators=(',', ':')).encode()).hexdigest()


def evidence(read, manifest, native):
    cases = json.loads(read(PREFIX + 'cases.json'))
    fields, objects = legacy.fields(read, manifest, native, cases)
    for obj in objects:
        obj['evidence'] = PREFIX + 'proof.json'
    return fields, objects


def compose(manifest, fields):
    rows, changes = [], []
    for row in manifest['chunks']:
        new = fields.get(row['source'])
        if new:
            require(TAG not in row, 'Repeated literal migration')
            all_fields = sorted([*row.get(KEY, ()), *new], key=lambda f: f['offset'])
            require(all(a['offset'] + a['size'] <= b['offset'] for a,b in zip(all_fields, all_fields[1:])),
                    'Source string overlaps an existing field')
            after = dict(row, **{KEY: all_fields, TAG: HERE.name})
            changes.append(dict(source=row['source'], before=row_hash(row), after=row_hash(after),
                                had_key=KEY in row, added=[f['offset'] for f in new]))
            row = after
        rows.append(row)
    require(len(changes) == len(fields), 'Missing target chunk')
    return dict(manifest, chunks=rows), changes


def prior_manifest(read, manifest):
    report = json.loads(read(PREFIX + 'proof.json'))
    records = {c['source']: c for c in report['chunks']}
    prior = []
    for row in manifest['chunks']:
        if row.get(TAG) == HERE.name:
            item = records.pop(row['source'])
            require(row_hash(row) == item['after'], 'Changed successor chunk')
            offsets = set(item['added'])
            kept = [f for f in row[KEY] if f['offset'] not in offsets]
            require(len(kept) + len(offsets) == len(row[KEY]), 'Missing installed literals')
            row = {k:v for k,v in row.items() if k not in (KEY, TAG)}
            if item['had_key']:
                row[KEY] = kept
            else:
                require(not kept, 'Unexpected predecessor strings')
            require(row_hash(row) == item['before'], 'Changed predecessor chunk')
        prior.append(row)
    require(not records, 'Incomplete migration')
    return dict(manifest, chunks=prior)


def owners(read, manifest, native):
    report = json.loads(read(PREFIX + 'proof.json'))
    require(sha256(native).hexdigest() == report['native_sha256'], 'Wrong native image')
    for key, digest in report['inputs'].items():
        require(sha256(read(key)).hexdigest() == digest, 'Changed literal proof input ' + key)
    prior = prior_manifest(read, manifest)
    fields, objects = evidence(read, prior, native)
    rebuilt, changes = compose(prior, fields)
    require(changes == report['chunks'] and rebuilt['chunks'] == manifest['chunks'], 'Different installed fields')
    require(len(objects) == report['fields'] and sum(o['size'] for o in objects) == report['physical_bytes'],
            'Different physical coverage')
    return objects
