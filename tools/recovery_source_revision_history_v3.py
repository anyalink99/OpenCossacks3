"""Source revision history v3: record v2's tool with the original proof of a retired row located through its ledger.

Record v2's tool (tools/recovery_source_revision_history_v2.py, SHA-pinned here and unchanged, as is record v1's code
it pins) derives the frozen original proof of a retired row from the retired layer's module name
(``decomp/experiments/<module>/proof.json`` whose ``module`` is that name) and compares the row's MAP symbol with the
proof function's ``symbol`` key. Both hold for the template rounds, but not for C3 layers whose module differs from
their experiment directory (save-replay-20-storage, -26-update, -33-collision, -34-lifetime: their proofs are
``decomp/experiments/save-replay-NN/proof.json``) or whose proof functions name the symbol ``map_symbol``/``name``
only (save-replay-13 and the other save-replay proofs). Owner decision Q-ANONF-3 (2026-12-03 23:40) approved a
versioned record v3 for exactly these two points; it relaxes no proof:

- ``build``: the original proof of a retired row is the recorded proof source of the retired layer: in the ledger of
  the revision's parent commit (recovery/accepted.json), the row's entry names the retired layer's label
  (``recovered/project.json:set<n>``) and its experiment proof(s) ``decomp/experiments/<dir>/proof.json``; the proof
  taken is the one among them whose ``module`` is ``<dir>`` and whose single function at the VA equals the row
  (symbol, name, size, native and compiled hashes, compiled VA: record v1's PROOF_FIELDS and LINK_FIELDS). When
  several qualify, record v2's path is taken if it is one of them, otherwise the build refuses. On every row record
  v2 could build, this is record v2's path (checked: ``build`` reproduces the stored record's existing rows).
- ``check_record``: record v2's check, except that the recorded proof path must be an experiment proof the row's
  current ledger entry names (instead of the path derived from the module), its proof's ``module`` is its directory,
  and the function's symbol is compared as ``symbol``, else ``map_symbol``, else ``name``. Every other tie (frozen
  SHA-256 of the proof, all proof and link fields, the installed interval, the ledger naming both proofs and the
  last layer of the chain, bytes counted once) is record v2's, unchanged.

The record files are record v2's (decomp/recovered/source-revisions.json pinned by route 13, continued by
decomp/recovered/source-revisions-2.json); ``load_record``, ``split``, ``compose``, the pre-revision views and the Git
replay are record v2's (= v1's) code, re-exported. A record that record v2 accepts is accepted here with the same
summary.
"""
import argparse
import hashlib
import json
from pathlib import Path
import re
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
if str(HERE) not in sys.path:
    sys.path.insert(0, str(HERE))

V2_CODE = {'tools/recovery_source_revision_history_v2.py':
           '932e5172db4ceb63cb6cc0e746806bfa5bd22035a82c3a5277d3b01085481a25'}
for _path, _digest in V2_CODE.items():
    if hashlib.sha256((ROOT / _path).read_bytes()).hexdigest() != _digest:
        raise ValueError('Pinned source revision record v2 code changed: ' + _path)
import recovery_source_revision_history_v2 as v2  # noqa: E402  (pins record v1's code itself)

v1 = v2.v1
SCHEMA = v2.SCHEMA
V1_RECORD = v2.V1_RECORD
V1_SHA256 = v2.V1_SHA256
V1_REVISIONS = v2.V1_REVISIONS
RECORD = v2.RECORD
RECORDS = v2.RECORDS
PROJECT = v2.PROJECT
CONTINUES = v2.CONTINUES
LEDGER = 'recovery/accepted.json'
PROOF_PATH = re.compile(r'decomp/experiments/([A-Za-z0-9][A-Za-z0-9._-]*)/proof\.json')

require = v2.require
sha = v2.sha
encode = v2.encode
identity = v2.identity
pre_revision_manifest = v2.pre_revision_manifest
pre_revision_files = v2.pre_revision_files
overlay = v2.overlay
replay_history = v2.replay_history
chains = v2.chains
final_layer = v2.final_layer
unchained = v2.unchained
split = v2.split
compose = v2.compose
load_record = v2.load_record


def proof_symbol(function):
    """The MAP symbol a proof function names: ``symbol``, else ``map_symbol``, else ``name``."""
    for key in ('symbol', 'map_symbol', 'name'):
        if key in function:
            return function[key]
    return None


def proof_directory(path):
    """``<dir>`` of an experiment proof path ``decomp/experiments/<dir>/proof.json``, else None."""
    match = PROOF_PATH.fullmatch(path) if isinstance(path, str) else None
    return match.group(1) if match else None


def proof_function(proof, va):
    """The single function of `proof` at `va`, else None."""
    found = [f for f in proof.get('functions', []) if f.get('va') == va]
    return found[0] if len(found) == 1 else None


def matches_row(original, row, va):
    """Record v1's tie of a recorded row to its original proof function, with the symbol read by proof_symbol."""
    link = row.get('link_proof') or {}
    return (original is not None
            and all(original.get(p) == row.get(r) for p, r in v1.PROOF_FIELDS)
            and all(original.get(p) == link.get(r) for p, r in v1.LINK_FIELDS)
            and link.get('native_va') == va and row.get('map_symbol', row['name']) == proof_symbol(original))


def check_record(read, manifest, record, ledger=None):
    """Record v2's check_record with the original proof path taken from the row's ledger proof sources and the symbol
    read as symbol|map_symbol|name (see the module docstring); every other tie is record v2's."""
    modules, duplicate = v1._layers(manifest)
    accepted = {row['va']: row for row in (ledger or json.loads(read(LEDGER)))['functions']}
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
            entry_ledger = accepted.get(va)
            directory = proof_directory(entry['proof'])
            require(directory is not None and entry_ledger is not None
                    and entry['proof'] in entry_ledger['proof_sources'], 'Unexpected original proof')
            if entry['proof'] not in proofs:
                data = read(entry['proof'])
                proofs[entry['proof']] = (sha(data), json.loads(data))
            digest, proof = proofs[entry['proof']]
            require(digest == entry['proof_sha256'] and proof.get('module') == directory,
                    'Original proof changed: ' + entry['proof'])
            require(matches_row(proof_function(proof, va), row, va),
                    f'Recorded row {va:08X} differs from its original proof')
            require(identity(installed[va]) == identity(row), f'Revision of {va:08X} changes the interval')
            require(label in entry_ledger['proof_sources']
                    and sum(b - a for a, b in entry_ledger['ranges']) == row['size']
                    and entry_ledger['ranges'][0][0] == va, f'Ledger entry of {va:08X} does not name both proofs')
            if va not in counted:
                counted.add(va)
                size += row['size']
    return dict(revisions=len(record['revisions']), rows=len(rows), bytes=size, proofs=len(proofs))


def original_proof(git, commit, parent_ledger, source, module, row):
    """(path, bytes) of the retired row's original proof as of the revision commit: the experiment proof among the
    row's parent-commit ledger proof sources (which must name the retired layer's label) that matches the row."""
    va = row['va']
    entry = parent_ledger.get(va)
    require(entry is not None and v1.revision.label(source) in entry['proof_sources'],
            f'Ledger entry of {va:08X} does not name its retired layer {module}')
    found = {}
    for path in sorted(entry['proof_sources']):
        directory = proof_directory(path)
        if directory is None:
            continue
        data = git('show', commit + ':' + path)
        proof = json.loads(data)
        if proof.get('module') == directory and matches_row(proof_function(proof, va), row, va):
            found[path] = data
    derived = f'decomp/experiments/{module}/proof.json'  # record v2's path
    if derived in found:
        return derived, found[derived]
    require(len(found) == 1, f'No single original proof of {va:08X} among its ledger proof sources')
    (path, data), = found.items()
    return path, data


def _build():
    """Record v2's _build (chained revisions) with the original proof located by original_proof."""
    import project_manifest
    git = v1._git
    index = json.loads((ROOT / 'decomp/recovered/project-manifest.json').read_bytes())
    current = project_manifest.load(ROOT / 'decomp/recovered')
    loaded, ledgers = {}, {}

    def at(commit):
        if commit not in loaded:
            loaded[commit] = project_manifest.load_git(ROOT, commit)
        return loaded[commit]

    def ledger_at(commit):
        if commit not in ledgers:
            ledgers[commit] = {row['va']: row for row in json.loads(git('show', commit + ':' + LEDGER))['functions']}
        return ledgers[commit]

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
        parent = git('rev-parse', commit + '^').decode().strip()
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
            proof, data = original_proof(git, commit, ledger_at(parent), source, item['module'], functions[spot])
            retired.append(dict(module=item['module'], va=item['va'], position=spot, proof=proof,
                                proof_sha256=sha(data), row=functions[spot]))
        require(len(revised) == len(retired), 'Round retires rows of another declaration')
        revisions.append(dict(commit=commit, parent=parent, layer=layer['module'], retired=retired,
                              subject=git('log', '-1', '--format=%s', commit).decode().strip()))
    record = dict(schema=v1.SCHEMA, rule=field, revisions=revisions,
                  meaning='Rows retired by source revisions, exactly as installed in the parent commit of each '
                          'revision round; tools/recovery_source_revision_history.py rebuilds the pre-revision view')
    v1._history(record, index, current)
    return record


def build():
    """Record v2's build (record v1 reproduced and cut off) on this _build; the rows record v2 already holds must be
    reproduced exactly (record v3 changes no row record v2 could build)."""
    whole = _build()
    first = v1.load_record(lambda path: (ROOT / path).read_bytes())
    require(sha((ROOT / V1_RECORD).read_bytes()) == V1_SHA256, 'Frozen source revision record v1 changed')
    require(whole['revisions'][:V1_REVISIONS] == first['revisions'], 'Record v1 differs from its rebuild')
    require(len(whole['revisions']) > V1_REVISIONS, 'No revision after record v1')
    stored = (ROOT / RECORD)
    if stored.exists():
        old = json.loads(stored.read_bytes())['revisions']
        require(whole['revisions'][V1_REVISIONS:V1_REVISIONS + len(old)] == old,
                'Record v3 build differs from the stored record v2 rows')
    return dict(schema=SCHEMA, rule=whole['rule'], continues=CONTINUES, revisions=whole['revisions'][V1_REVISIONS:],
                meaning='Source revisions recorded after the frozen record v1 (decomp/recovered/source-revisions.json, '
                        'pinned by publication route 13), in its row format; '
                        'tools/recovery_source_revision_history_v2.py joins both')


def main():
    parser = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    parser.add_argument('action', choices=('build', 'check', 'history'),
                        help='build: write record v2 from Git history with record v3 proof location (record v1 '
                             'unchanged); check: both records against the working tree; history: check, then compare '
                             'every pre-revision view with its parent commit (Git)')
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
                   record_sha256={path: sha(read(path)) for path in RECORDS}, record_tool='v3', passed=True)
    if args.action == 'history':
        summary['history'] = replay_history(manifest, record)
    print(json.dumps(summary, indent=1))


if __name__ == '__main__':
    main()
