"""Source revision history v2: the revision record continued in a second file, the first one frozen.

Publication route 13 pinned ``decomp/recovered/source-revisions.json`` (record v1, seven revisions) in its
inputs-sha256.json, and the combined-53 audit keeps every historical pin frozen, so a later source revision cannot be
appended to that file. Record v1 stays byte for byte as route 13 pinned it (SHA-256 ``V1_SHA256``) and later
revisions continue it in ``decomp/recovered/source-revisions-2.json``:

    {"schema": 1, "rule": "source_revision", "meaning": ...,
     "continues": {"record": "decomp/recovered/source-revisions.json", "sha256": V1_SHA256, "revisions": 7},
     "revisions": [the revisions recorded after record v1, oldest first, in record v1's row format]}

``load_record`` reads both files through the caller's reader (so both are hashed by readers that pin their inputs),
refuses a changed record v1 or a continuation that names another record, and returns the single record v1's code
works on: record v1's fields with ``revisions`` = v1 revisions + v2 revisions. That list is validated by
tools/recovery_source_revision_history.py's own ``load_record`` (unique layers across both files, row format), and
every other function (pre-revision views, stored-file views, the ties to the frozen proofs and the ledger, the Git
replay) is v1's code, unchanged, re-exported here. The composition of the two files equals the single record v1's
``build`` writes for the same tree; ``build`` here runs that v1 build and keeps its first revisions only if they are
exactly record v1's.

Chained revisions (owner decision 2026-12-03, with tools/recovery_source_revision_v2.py): a later revision may retire a
row from an earlier revision layer. Record v1's code (SHA-pinned here, unchanged) already undoes such a chain newest
first; two of its checks assumed a revision layer never changes after its round, and only those two are versioned here:
- ``build`` (``_build``) is v1's build except that a revision layer may differ from the file its round added by exactly
  the rows later revision layers of the tree declare to retire from it (each such later layer is itself a recorded
  revision, the retired row's file is checked by v1's ``_history``: it changed only at recorded revision commits, and
  the retired row equals the row the earlier layer installed);
- ``check_record`` is v1's check except that a recorded row that a later recorded revision took on is checked against
  the row of the last layer of its chain (its interval) and against that layer's ledger label; its revised bytes are
  counted once. Without chains both return exactly v1's result.
"""
import argparse
import hashlib
import json
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
if str(HERE) not in sys.path:
    sys.path.insert(0, str(HERE))
import recovery_source_revision_history as v1  # noqa: E402

V1_CODE = {'tools/recovery_source_revision.py': '4dbfba31b830c821ed8f374feb04ae1644be013884e7d0b501108b9d17c65496',
           'tools/recovery_source_revision_history.py': '0af496d64a4b3b2df2d7e471c5a1c034a6d3871b6ec9952df571eca30ba1ff10'}
for _path, _digest in V1_CODE.items():
    if hashlib.sha256((ROOT / _path).read_bytes()).hexdigest() != _digest:
        raise ValueError('Pinned source revision v1 code changed: ' + _path)

SCHEMA = 1
V1_RECORD = v1.RECORD
V1_SHA256 = 'df4419d01692599e7042a9cf429057632d226e3e9fdc500d27e5e124e08f6212'  # route 13 inputs-sha256.json
V1_REVISIONS = 7
RECORD = 'decomp/recovered/source-revisions-2.json'
RECORDS = (V1_RECORD, RECORD)
PROJECT = v1.PROJECT
CONTINUES = dict(record=V1_RECORD, sha256=V1_SHA256, revisions=V1_REVISIONS)

require = v1.require
sha = v1.sha
encode = v1.encode
identity = v1.identity
pre_revision_manifest = v1.pre_revision_manifest
pre_revision_files = v1.pre_revision_files
overlay = v1.overlay
replay_history = v1.replay_history


def chains(record):
    """{(module, va): the recorded revision layer that retired va from module}."""
    return {(entry['module'], entry['va']): item['layer'] for item in record['revisions'] for entry in item['retired']}


def final_layer(later, layer, va):
    """The last layer of va's chain that starts at the revision layer `layer`."""
    seen = {layer}
    while (layer, va) in later:
        layer = later[(layer, va)]
        require(layer not in seen, f'Cyclic revision chain at {va:08X}')
        seen.add(layer)
    return layer


def check_record(read, manifest, record, ledger=None):
    """v1's check_record (each recorded row tied to its frozen original proof, to the row now installed and to the
    ledger), with a chained row checked at the last layer of its chain and its bytes counted once."""
    modules, duplicate = v1._layers(manifest)
    accepted = {row['va']: row for row in (ledger or json.loads(read('recovery/accepted.json')))['functions']}
    later = chains(record)
    proofs, rows, counted, size = {}, set(), set(), 0
    for item in record['revisions']:
        require(item['layer'] in modules and item['layer'] not in duplicate, 'Missing revision layer ' + item['layer'])
        for entry in item['retired']:
            row, va = entry['row'], entry['va']
            holder = final_layer(later, item['layer'], va)
            require(holder in modules and holder not in duplicate, 'Missing revision layer ' + holder)
            label = v1.revision.label(modules[holder])
            installed = {r['va']: r for r in manifest['pascal_layers'][modules[holder]]['functions']}
            require(va in installed, f'{va:08X} is not installed by the last layer of its revision chain')
            require((entry['module'], va) not in rows, f'{va:08X} recorded twice')
            rows.add((entry['module'], va))
            require(entry['proof'] == f'decomp/experiments/{entry["module"]}/proof.json', 'Unexpected original proof')
            if entry['proof'] not in proofs:
                data = read(entry['proof'])
                proofs[entry['proof']] = (sha(data), json.loads(data))
            digest, proof = proofs[entry['proof']]
            require(digest == entry['proof_sha256'] and proof.get('module') == entry['module'],
                    'Original proof changed: ' + entry['proof'])
            original, = [f for f in proof['functions'] if f.get('va') == va]
            link = row.get('link_proof') or {}
            require(all(original.get(p) == row.get(r) for p, r in v1.PROOF_FIELDS)
                    and all(original.get(p) == link.get(r) for p, r in v1.LINK_FIELDS)
                    and link.get('native_va') == va and row.get('map_symbol', row['name']) == original['symbol'],
                    f'Recorded row {va:08X} differs from its original proof')
            require(identity(installed[va]) == identity(row), f'Revision of {va:08X} changes the interval')
            entry_ledger = accepted.get(va)
            require(entry_ledger is not None and entry['proof'] in entry_ledger['proof_sources']
                    and label in entry_ledger['proof_sources']
                    and sum(b - a for a, b in entry_ledger['ranges']) == row['size']
                    and entry_ledger['ranges'][0][0] == va, f'Ledger entry of {va:08X} does not name both proofs')
            if va not in counted:
                counted.add(va)
                size += row['size']
    return dict(revisions=len(record['revisions']), rows=len(rows), bytes=size, proofs=len(proofs))


def unchained(added, current, gone):
    """True when `current` equals the revision layer `added` (as its round added it) minus exactly the rows `gone`."""
    present = {row['va'] for row in added.get('functions', [])}
    return gone <= present and current == dict(added, functions=[r for r in added['functions'] if r['va'] not in gone])


def _build():
    """v1's build (tools/recovery_source_revision_history.py) with chained revisions: a revision layer may differ from
    the file its round added by exactly the rows later revision layers of the tree retire from it."""
    import project_manifest
    index = json.loads((ROOT / 'decomp/recovered/project-manifest.json').read_bytes())
    current = project_manifest.load(ROOT / 'decomp/recovered')
    loaded = {}

    def at(commit):
        if commit not in loaded:
            loaded[commit] = project_manifest.load_git(ROOT, commit)
        return loaded[commit]

    field = v1.revision.FIELD
    positions = {layer.get('module'): n for n, layer in enumerate(current['pascal_layers'])}
    gone = {}
    for position, layer in enumerate(current['pascal_layers']):
        for item in (layer.get(field) or {}).get('retires', []):
            source = positions.get(item['module'])
            if source is not None and source < position and field in current['pascal_layers'][source]:
                gone.setdefault(item['module'], set()).add(item['va'])
    revisions = []
    for position, layer in enumerate(current['pascal_layers']):
        if field not in layer:
            continue
        path = 'decomp/recovered/' + index['pascal_layers'][position]['path']
        commit, _ = v1._first_parent(path)
        parent = v1._git('rev-parse', commit + '^').decode().strip()
        before, after = at(parent), at(commit)
        revised = v1.revision.retirements(before, after)
        require(unchained(after['pascal_layers'][position], layer, gone.get(layer['module'], set())),
                'Revision layer changed after its round: ' + path)
        retired = []
        for item in layer[field]['retires']:
            source, target = revised[item['va']]
            require(target == position and before['pascal_layers'][source].get('module') == item['module'],
                    f'Revision of {item["va"]:08X} not in its declared layers')
            functions = before['pascal_layers'][source]['functions']
            spot, = [n for n, row in enumerate(functions) if row['va'] == item['va']]
            proof = f'decomp/experiments/{item["module"]}/proof.json'
            retired.append(dict(module=item['module'], va=item['va'], position=spot, proof=proof,
                                proof_sha256=sha(v1._git('show', commit + ':' + proof)), row=functions[spot]))
        require(len(revised) == len(retired), 'Round retires rows of another declaration')
        revisions.append(dict(commit=commit, parent=parent, layer=layer['module'], retired=retired,
                              subject=v1._git('log', '-1', '--format=%s', commit).decode().strip()))
    record = dict(schema=v1.SCHEMA, rule=field, revisions=revisions,
                  meaning='Rows retired by source revisions, exactly as installed in the parent commit of each '
                          'revision round; tools/recovery_source_revision_history.py rebuilds the pre-revision view')
    v1._history(record, index, current)
    return record


def split(read):
    """(record v1 as loaded by v1, the continuation file as parsed), both read through `read`."""
    data = read(V1_RECORD)
    require(sha(data) == V1_SHA256, 'Frozen source revision record v1 changed: ' + V1_RECORD)
    first = v1.load_record(lambda path: data if path == V1_RECORD else read(path))
    require(len(first['revisions']) == V1_REVISIONS, 'Record v1 does not hold its pinned revisions')
    second = json.loads(read(RECORD))
    require(isinstance(second, dict) and set(second) == {'schema', 'rule', 'meaning', 'continues', 'revisions'}
            and second['schema'] == SCHEMA and second['rule'] == first['rule'] and second['continues'] == CONTINUES
            and isinstance(second['revisions'], list) and second['revisions'], 'Invalid source revision record v2')
    return first, second


def compose(first, second):
    """The single record (record v1's form) of both files; v1's load_record validates the joined list."""
    joined = dict(first, revisions=first['revisions'] + second['revisions'])
    data = encode(joined)
    return v1.load_record(lambda path: data)


def load_record(read):
    return compose(*split(read))


def build():
    """Record v1's build for the current tree, cut after record v1's revisions (which it must reproduce exactly)."""
    whole = _build()
    first = v1.load_record(lambda path: (ROOT / path).read_bytes())
    require(sha((ROOT / V1_RECORD).read_bytes()) == V1_SHA256, 'Frozen source revision record v1 changed')
    require(whole['revisions'][:V1_REVISIONS] == first['revisions'], 'Record v1 differs from its rebuild')
    require(len(whole['revisions']) > V1_REVISIONS, 'No revision after record v1')
    return dict(schema=SCHEMA, rule=whole['rule'], continues=CONTINUES, revisions=whole['revisions'][V1_REVISIONS:],
                meaning='Source revisions recorded after the frozen record v1 (decomp/recovered/source-revisions.json, '
                        'pinned by publication route 13), in its row format; '
                        'tools/recovery_source_revision_history_v2.py joins both')


def main():
    parser = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    parser.add_argument('action', choices=('build', 'check', 'history'),
                        help='build: write record v2 from Git history (record v1 unchanged); check: both records '
                             'against the working tree; history: check, then compare every pre-revision view with '
                             'its parent commit (Git)')
    args = parser.parse_args()

    def read(path):
        return (ROOT / path).read_bytes()

    if args.action == 'build':
        (ROOT / RECORD).write_bytes(encode(build()))
    first, second = split(read)
    record = compose(first, second)
    manifest = json.loads(read(PROJECT))
    summary = check_record(read, manifest, record)
    view = pre_revision_manifest(manifest, record)
    summary.update(layers_before=len(manifest['pascal_layers']), layers_after=len(view['pascal_layers']),
                   record_v1_revisions=len(first['revisions']), record_v2_revisions=len(second['revisions']),
                   record_sha256={path: sha(read(path)) for path in RECORDS}, passed=True)
    if args.action == 'history':
        summary['history'] = replay_history(manifest, record)
    print(json.dumps(summary, indent=1))


if __name__ == '__main__':
    main()
