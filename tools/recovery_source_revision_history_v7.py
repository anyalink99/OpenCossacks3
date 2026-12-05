"""Source revision history v7: record v6's tool with three old-format ties of a retired row admitted (coordinator
decision Q-INTEG11-1 option A, 2026-12-05, under the standing rule: versioned tool on the SHA-pinned record v6).

Record v6 (tools/recovery_source_revision_history_v6.py, SHA-pinned here and executed from its verified bytes,
unchanged; it pins v5 -> v4 -> v3 -> v2 -> v1) refuses three wave-13 source revisions whose retired rows are tied to
their original proofs and layer histories in an older, but complete, format:

(a) the original proof has no ``module`` field (old proof format: decomp/experiments/object-graph-07/proof.json of
    OSWUtils SplitIndex 0x89B208). Admitted only when the proof path is one of the row's ledger proof sources (as
    before) AND it is ``decomp/experiments/<retired layer module>/proof.json`` (its directory names the retired layer's
    experiment: record v2's derived path). A proof that HAS ``module`` must still name its directory (record v3).
(b) the proof function has ``symbol`` but no ``map_symbol`` key (glscene-corona-tangent-20261122 of OSWImposter
    0x55E79C) while the row has ``map_symbol``: record v1's PROOF_FIELDS compare ``map_symbol``; here it is compared
    with the function's ``symbol`` instead, which must equal the row's ``map_symbol`` exactly. Every other proof and
    link field, and record v3's final symbol tie, are unchanged.
(c) the retired layer file changed at a commit that is neither its round nor a recorded revision (layer
    game-template-bodies-168 of OSWFileIODirs 0x4C37DC, changed by source absorption rounds 353/354). Admitted only
    when that commit is the round commit (first-parent commit adding the file) of an absorbing layer of the current
    manifest whose ``source_absorption`` declaration (the absorption record) absorbs rows of the retired layer, the
    declaration in the absorbing layer file at that commit equals the current one, and the retired layer file at the
    commit equals the file at its first parent minus exactly the declared rows at their declared positions (each
    declared row equal to the row there; nothing else of the file changes). Record v1's other history ties (round
    adds the file; retired rows equal the rows the round installed; v5's revert-pair rules) are unchanged.

Build: ``original_proof`` is record v3's first; only when record v3 finds no single proof are (a)/(b) applied, and then
exactly one ledger proof source must qualify. Rows record v3 can tie are therefore tied to the same proof (``build``
still requires the stored record rows to be reproduced). ``_history`` is record v5's with (c). Memory as record v6
(shared Git manifest layers). ``check_record`` is record v3's check with (a)/(b) in its proof tie; on every record
record v3 accepts it returns the same summary. Nothing else changes; inventory v7
(decomp/experiments/source-inventory-v7-20261205/inventory.py) binds this check_record.
"""
import argparse
import hashlib
import json
from pathlib import Path
import sys
import types

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
if str(HERE) not in sys.path:
    sys.path.insert(0, str(HERE))

V6_PATH = HERE / 'recovery_source_revision_history_v6.py'
V6_SHA256 = '18d888433e623f41baa6ccb8a6441f643ccddd73c205d224903d39d2712218cd'


def _load_v6():
    data = V6_PATH.read_bytes()
    if hashlib.sha256(data).hexdigest() != V6_SHA256:
        raise ValueError('Pinned source revision record v6 code changed: tools/recovery_source_revision_history_v6.py')
    module = types.ModuleType('_recovery_source_revision_history_v6_pinned')
    module.__file__ = str(V6_PATH)
    exec(compile(data, str(V6_PATH), 'exec'), module.__dict__)
    return module


v6 = _load_v6()
v5 = v6.v5
v4 = v5.v4
v3 = v5.v3  # the record v3 instance record v4/v5/v6 build with
_record_v1 = v5._record_v1
require = v6.require
ABSORPTION_FIELD = 'source_absorption'  # tools/recovery_source_absorption.py FIELD (the absorption record)


# --- (a) and (b): the tie of a retired row to its original proof ---------------------------------------------------

def proof_module_ok(proof, directory, module):
    """Record v3: the proof's ``module`` is its directory. (a): a proof without ``module`` qualifies only when its
    directory is the retired layer's module (``decomp/experiments/<module>/proof.json``)."""
    if 'module' in proof:
        return proof['module'] == directory
    return directory is not None and directory == module


def proof_fields_ok(original, row):
    """Record v1's PROOF_FIELDS; (b): a function without a ``map_symbol`` key is compared by its ``symbol`` with the
    row's ``map_symbol`` (both present, equal)."""
    for p, r in _record_v1.PROOF_FIELDS:
        if p == 'map_symbol' and 'map_symbol' not in original and 'map_symbol' in row:
            if not ('symbol' in original and original['symbol'] == row['map_symbol']):
                return False
        elif original.get(p) != row.get(r):
            return False
    return True


def matches_row(original, row, va):
    """record v3's matches_row with the PROOF_FIELDS tie of proof_fields_ok."""
    link = row.get('link_proof') or {}
    return (original is not None and proof_fields_ok(original, row)
            and all(original.get(p) == link.get(r) for p, r in _record_v1.LINK_FIELDS)
            and link.get('native_va') == va and row.get('map_symbol', row['name']) == v3.proof_symbol(original))


def check_record(read, manifest, record, ledger=None):
    """record v3's check_record (same code and summary) with the original proof tied by proof_module_ok and
    matches_row above."""
    modules, duplicate = _record_v1._layers(manifest)
    accepted = {row['va']: row for row in (ledger or json.loads(read(v3.LEDGER)))['functions']}
    later = v3.chains(record)
    proofs, rows, counted, size = {}, set(), set(), 0
    for item in record['revisions']:
        require(item['layer'] in modules and item['layer'] not in duplicate, 'Missing revision layer ' + item['layer'])
        for entry in item['retired']:
            row, va = entry['row'], entry['va']
            holder = v3.final_layer(later, item['layer'], va)
            require(holder in modules and holder not in duplicate, 'Missing revision layer ' + holder)
            label = _record_v1.revision.label(modules[holder])
            installed = {r['va']: r for r in manifest['pascal_layers'][modules[holder]]['functions']}
            require(va in installed, f'{va:08X} is not installed by the last layer of its revision chain')
            require((entry['module'], va) not in rows, f'{va:08X} recorded twice')
            rows.add((entry['module'], va))
            entry_ledger = accepted.get(va)
            directory = v3.proof_directory(entry['proof'])
            require(directory is not None and entry_ledger is not None
                    and entry['proof'] in entry_ledger['proof_sources'], 'Unexpected original proof')
            if entry['proof'] not in proofs:
                data = read(entry['proof'])
                proofs[entry['proof']] = (v3.sha(data), json.loads(data))
            digest, proof = proofs[entry['proof']]
            require(digest == entry['proof_sha256'] and proof_module_ok(proof, directory, entry['module']),
                    'Original proof changed: ' + entry['proof'])
            require(matches_row(v3.proof_function(proof, va), row, va),
                    f'Recorded row {va:08X} differs from its original proof')
            require(v3.identity(installed[va]) == v3.identity(row), f'Revision of {va:08X} changes the interval')
            require(label in entry_ledger['proof_sources']
                    and sum(b - a for a, b in entry_ledger['ranges']) == row['size']
                    and entry_ledger['ranges'][0][0] == va, f'Ledger entry of {va:08X} does not name both proofs')
            if va not in counted:
                counted.add(va)
                size += row['size']
    return dict(revisions=len(record['revisions']), rows=len(rows), bytes=size, proofs=len(proofs))


_v3_original_proof = v3.original_proof


def original_proof(git, commit, parent_ledger, source, module, row):
    """record v3's original_proof; only when it finds no single proof, the one ledger proof source tied by (a)/(b)."""
    try:
        return _v3_original_proof(git, commit, parent_ledger, source, module, row)
    except ValueError as error:
        if not str(error).startswith('No single original proof'):
            raise
    va = row['va']
    entry = parent_ledger[va]  # record v3 already required the entry to name the retired layer
    found = {}
    for path in sorted(entry['proof_sources']):
        directory = v3.proof_directory(path)
        if directory is None:
            continue
        data = git('show', commit + ':' + path)
        proof = json.loads(data)
        if proof_module_ok(proof, directory, module) and matches_row(v3.proof_function(proof, va), row, va):
            found[path] = data
    require(len(found) == 1, f'No single original proof of {va:08X} among its ledger proof sources (record v7)')
    (path, data), = found.items()
    return path, data


# --- (c): absorption commits in a retired layer's history ------------------------------------------------------------

def _json_at(commit, path, cwd=None):
    data = v5._blob(commit, path, cwd)
    return None if data is None else json.loads(data)


def absorption_change(commit, path, module, index, current, cwd=None):
    """True when `commit` changed the retired layer file `path` (of `module`) exactly as an absorbing layer of the
    current manifest, added by that commit, declares (see the module docstring, (c))."""
    for position, layer in enumerate(current['pascal_layers']):
        declaration = layer.get(ABSORPTION_FIELD)
        if not isinstance(declaration, dict):
            continue
        absorbed = [item for item in declaration.get('absorbs', []) if item.get('module') == module]
        if not absorbed:
            continue
        absorbing_path = 'decomp/recovered/' + index['pascal_layers'][position]['path']
        round_commit, _ = v5._first_parent(absorbing_path, cwd)
        if round_commit != commit:
            continue
        added = _json_at(commit, absorbing_path, cwd)
        if added is None or added.get(ABSORPTION_FIELD) != declaration:
            return False
        before, after = _json_at(commit + '^1', path, cwd), _json_at(commit, path, cwd)
        if before is None or after is None or before.get('module') != module:
            return False
        functions = before.get('functions', [])
        positions = set()
        for item in absorbed:
            spot = item.get('position')
            if not (isinstance(spot, int) and 0 <= spot < len(functions) and functions[spot] == item.get('row')
                    and spot not in positions):
                return False
            positions.add(spot)
        return after == dict(before, functions=[r for n, r in enumerate(functions) if n not in positions])
    return False


def _history(record, index, current, cwd=None):
    """record v5's _history (record v1's on v5's first-parent history) with (c): a commit outside the round and the
    recorded revisions is admitted only by absorption_change."""
    revised_commits = {item['commit'] for item in record['revisions']}
    wanted = {entry['module'] for item in record['revisions'] for entry in item['retired']}
    modules, duplicate = _record_v1._layers(current)
    require(wanted <= set(modules) and not wanted & duplicate, 'Retired layers are not addressable')
    for module in sorted(wanted):
        path = 'decomp/recovered/' + index['pascal_layers'][modules[module]]['path']
        added, commits = v5._first_parent(path, cwd)
        v5._no_recorded_pair(path, revised_commits)
        outside = [c for c in commits if c != added and c not in revised_commits]
        require(all(absorption_change(c, path, module, index, current, cwd) for c in outside),
                f'{path} changed outside its recorded revisions')
        data = v5._blob(added, path, cwd)
        require(data is not None, 'No history for ' + path)
        layer = json.loads(data)
        require(layer.get('module') == module, 'Layer file names another module: ' + path)
        rows = {row['va']: row for row in layer['functions']}
        for item in record['revisions']:
            for entry in item['retired']:
                if entry['module'] == module:
                    require(rows.get(entry['va']) == entry['row'],
                            f'{entry["va"]:08X} differs from its originally installed row')


# the record v7 bindings: record v3's build sees original_proof above; record v1 (as v5 bound it) gets _history above
v3.original_proof = original_proof
v3.v1 = v4._Bound(_record_v1, revision=v5._bound.revision, _first_parent=v5._first_parent, _history=_history)

SCHEMA = v6.SCHEMA
RECORD = v6.RECORD
RECORDS = v6.RECORDS
PROJECT = v6.PROJECT
sha = v6.sha
encode = v6.encode
split = v6.split
compose = v6.compose
load_record = v6.load_record
pre_revision_manifest = v6.pre_revision_manifest
pre_revision_files = v6.pre_revision_files
overlay = v6.overlay
replay_history = v6.replay_history
build = v6.build  # record v6's memory sharing around record v5's build (record v3's _build with the bindings above)
TOOLS = ('tools/recovery_source_revision_history_v7.py', 'tools/recovery_source_revision_history_v6.py',
         'tools/recovery_source_revision_history_v5.py', 'tools/recovery_source_revision_history_v4.py',
         'tools/recovery_source_revision_history_v3.py')


def main():
    parser = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    parser.add_argument('action', choices=('build', 'check', 'history'))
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
                   record_sha256={path: sha(read(path)) for path in RECORDS}, record_tool='v7', passed=True)
    if args.action == 'history':
        summary['history'] = replay_history(manifest, record)
    print(json.dumps(summary, indent=1))


if __name__ == '__main__':
    main()
