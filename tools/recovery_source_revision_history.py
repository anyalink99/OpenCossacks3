"""Source revision history v1: the pre-revision manifest view for derivations frozen before a source revision.

A source revision (tools/recovery_source_revision.py, owner decision 2026-11-30) retires whole rows from an earlier
``recovered_pascal`` layer and installs them again, at the identical interval, in a new layer that declares
``source_revision``. The installed tree (and so the whole EXE) uses the new rows. Derivations frozen *before* the
revision pin the old rows (for example ``body_pin`` of pascal-operand-relocations-20261124 hashes map_symbol and
compiled_sha256, and several ownership adapters look the consumer body up by its layer and MAP symbol). They are
checked on the manifest as it was before the revision, never by relaxing their pins.

``decomp/recovered/source-revisions.json`` keeps every retired row exactly as it was installed before its revision
(taken from the parent commit of the revision round), with its position in the earlier layer and the frozen proof of
the round that originally proved it. ``pre_revision_manifest`` rebuilds that view from the current manifest:

* each recorded revision layer must be present with exactly the recorded ``source_revision`` declaration; every
  ``source_revision`` layer of the manifest must be recorded (no unrecorded revision passes);
* each recorded row must have the native identity of the row the revision installed (the fields
  recovery_source_revision compares: VA, size, indexed_bytes, file_offset, baseline_sha256 and the link proof's
  native_va, size and native_sha256);
* revisions are undone newest first: the rows go back into their earlier layers at their recorded positions and the
  revision layer's copies are removed (a layer left empty is removed; it did not exist before the revision).

``check_record`` additionally ties every recorded row to the frozen proof.json of its original round (pinned by
SHA-256): map_symbol, name, compiled_va, compiled_sha256, native hash and size, and checks that the accepted ledger
still names that proof and the revision layer's label for the VA.

``pre_revision_files`` gives the same view as stored files (project.json, the sharded index and the changed layer
files, encoded by tools/project_manifest.py) for frozen code that reads the manifest through its reader.

Only derivations frozen before a revision get this view; the installed tree, the whole-image accounting and every
check on current rows keep the current manifest. ``build`` (Git history, run once when a revision round lands) writes
the record; ``check`` verifies it against the working tree; ``history`` also compares every partial view with the
manifest of the parent commit of each revision round (Git).
"""
import argparse
import copy
import hashlib
import json
from pathlib import Path
import subprocess
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
if str(HERE) not in sys.path:
    sys.path.insert(0, str(HERE))
import recovery_source_revision as revision  # noqa: E402

SCHEMA = 1
RECORD = 'decomp/recovered/source-revisions.json'
PROJECT = 'decomp/recovered/project.json'
PROOF_FIELDS = (('map_symbol', 'map_symbol'), ('name', 'name'), ('size', 'size'), ('native_sha256', 'baseline_sha256'))
LINK_FIELDS = (('compiled_sha256', 'compiled_sha256'), ('compiled_va', 'compiled_va'), ('native_sha256', 'native_sha256'),
               ('size', 'size'))


def require(condition, message):
    if not condition:
        raise ValueError(message)


def sha(data):
    return hashlib.sha256(data).hexdigest()


def encode(value):
    return (json.dumps(value, ensure_ascii=True, sort_keys=True, indent=1, allow_nan=False) + '\n').encode('utf-8')


def identity(row):
    """The interval fields recovery_source_revision v1 requires to stay identical across a revision."""
    proof = row.get('link_proof') or {}
    return ([row['va']] + [row.get(k) for k in revision.SAME]
            + [proof.get('native_va'), proof.get('size'), proof.get('native_sha256')])


def load_record(read):
    record = json.loads(read(RECORD))
    require(isinstance(record, dict) and record.get('schema') == SCHEMA and record.get('rule') == revision.FIELD
            and isinstance(record.get('revisions'), list) and record['revisions'], 'Invalid source revision record')
    seen = set()
    for item in record['revisions']:
        require(set(item) == {'commit', 'parent', 'subject', 'layer', 'retired'} and isinstance(item['retired'], list)
                and item['retired'] and item['layer'] not in seen, 'Invalid recorded revision')
        seen.add(item['layer'])
        for entry in item['retired']:
            require(set(entry) == {'module', 'va', 'position', 'proof', 'proof_sha256', 'row'}
                    and entry['row'].get('va') == entry['va'] and isinstance(entry['position'], int)
                    and entry['position'] >= 0, 'Invalid recorded row')
    return record


def _layers(manifest):
    """Unique module -> index for recovered_pascal layers (a module name must name one layer to be addressable)."""
    result, duplicate = {}, set()
    for index, layer in enumerate(manifest['pascal_layers']):
        module = layer.get('module')
        if module in result:
            duplicate.add(module)
        result[module] = index
    return result, duplicate


def pre_revision_manifest(manifest, record, first=0):
    """The manifest with the recorded revisions[first:] undone (newest first); every other field is unchanged."""
    return dict(manifest, pascal_layers=_undo(manifest, record, first)[0])


def _undo(manifest, record, first):
    """(view layers, index of each view layer in manifest['pascal_layers'])."""
    revisions = record['revisions']
    require(0 <= first <= len(revisions), 'Invalid revision cut')
    declared = [layer.get('module') for layer in manifest['pascal_layers'] if revision.FIELD in layer]
    require(declared == [item['layer'] for item in revisions], 'Unrecorded or missing source revision layers: '
            + ', '.join(str(m) for m in declared))
    layers = list(manifest['pascal_layers'])
    origins = list(range(len(layers)))
    for item in reversed(revisions[first:]):
        modules, duplicate = _layers(dict(manifest, pascal_layers=layers))
        require(item['layer'] in modules and item['layer'] not in duplicate, 'Ambiguous revision layer ' + item['layer'])
        target = modules[item['layer']]
        layer = layers[target]
        declaration = layer[revision.FIELD]
        require(declaration == {'schema': 1, 'retires': [{'module': e['module'], 'va': e['va']} for e in item['retired']]},
                'Revision layer differs from its record: ' + item['layer'])
        installed = {row['va']: row for row in layer['functions']}
        require(len(installed) == len(layer['functions']), 'Duplicate row in a revision layer')
        restored = {}
        for entry in item['retired']:
            module = entry['module']
            require(module in modules and module not in duplicate and modules[module] < target
                    and layers[modules[module]].get('origin') == 'recovered_pascal',
                    f'Retired layer {module} is not an earlier recovered_pascal layer')
            new = installed[entry['va']]
            require(identity(new) == identity(entry['row']),
                    f'Recorded row {entry["va"]:08X} differs from its revision in native identity')
            restored.setdefault(modules[module], []).append(entry)
        for index, entries in restored.items():
            old = dict(layers[index])
            functions = list(old['functions'])
            present = {row['va'] for row in functions}
            for entry in sorted(entries, key=lambda e: e['position']):
                require(entry['va'] not in present and entry['position'] <= len(functions),
                        f'Recorded row {entry["va"]:08X} cannot return to {entry["module"]}')
                functions.insert(entry['position'], copy.deepcopy(entry['row']))
                present.add(entry['va'])
            old['functions'] = functions
            layers[index] = old
        retired = {entry['va'] for entry in item['retired']}
        kept = [row for row in layer['functions'] if row['va'] not in retired]
        if kept:
            layers[target] = dict({k: v for k, v in layer.items() if k != revision.FIELD}, functions=kept)
        else:
            del layers[target]
            del origins[target]
    return layers, origins


def pre_revision_files(read, manifest, record, first=0):
    """The same view as stored files, for frozen code that reads the manifest itself instead of taking it as an
    argument: {repository path: bytes or a zero-argument function producing them}. The sharded index and the changed
    layer files are rebuilt with tools/project_manifest.py's own encoding (a layer file of a view equals, byte for byte,
    the file of the parent commit of the undone revision when nothing else changed since); project.json is the view's
    materialized manifest. The current bundle is first tied to `manifest` for every layer the view changes."""
    import project_manifest as storage
    layers, origins = _undo(manifest, record, first)
    prefix = 'decomp/recovered/'
    index_bytes = read(prefix + storage.INDEX)
    index = storage.parse(index_bytes)
    require(len(index['pascal_layers']) == len(manifest['pascal_layers']), 'Manifest bundle and project.json differ')
    files, refs = {}, []
    for view, origin in zip(layers, origins):
        ref = index['pascal_layers'][origin]
        if view is manifest['pascal_layers'][origin]:
            refs.append(ref)
            continue
        raw = read(prefix + ref['path'])
        require(sha(raw) == ref['sha256'], 'Manifest part hash mismatch: ' + ref['path'])
        stored = storage.parse(raw)
        plain = lambda layer: {k: v for k, v in layer.items() if k not in (*storage.SHARED, 'functions', revision.FIELD)}
        require(plain(stored) == plain(manifest['pascal_layers'][origin]) == plain(view)
                and stored['functions'] == manifest['pascal_layers'][origin]['functions'],
                'Manifest bundle and project.json differ at ' + ref['path'])
        stored = {k: v for k, v in stored.items() if k != revision.FIELD or k in view}
        data = storage.encode(dict(stored, functions=view['functions']))
        files[prefix + ref['path']] = data
        refs.append({'path': ref['path'], 'sha256': sha(data)})
    expanded = dict(manifest, pascal_layers=layers)
    cache = {}

    def materialized():
        if 'project' not in cache:
            cache['project'] = storage.encode(expanded)
        return cache['project']

    def bundle():
        if 'index' not in cache:
            cache['index'] = storage.encode(dict(index, pascal_layers=refs,
                                                 expanded_sha256=sha(storage.canonical(expanded))))
        return cache['index']

    files[prefix + storage.INDEX] = bundle
    files[prefix + storage.LEGACY] = materialized
    return files


def overlay(read, files):
    """A reader that serves the view's files and every other path from `read`."""
    def reader(path):
        value = files.get(path)
        if value is None:
            return read(path)
        return value() if callable(value) else value
    return reader


def check_record(read, manifest, record, ledger=None):
    """Tie every recorded row to its frozen original proof and to the revision now installed; return a summary."""
    modules, duplicate = _layers(manifest)
    accepted = {row['va']: row for row in (ledger or json.loads(read('recovery/accepted.json')))['functions']}
    proofs, rows, size = {}, set(), 0
    for item in record['revisions']:
        require(item['layer'] in modules and item['layer'] not in duplicate, 'Missing revision layer ' + item['layer'])
        label = revision.label(modules[item['layer']])
        installed = {row['va']: row for row in manifest['pascal_layers'][modules[item['layer']]]['functions']}
        for entry in item['retired']:
            row, va = entry['row'], entry['va']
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
            require(all(original.get(p) == row.get(r) for p, r in PROOF_FIELDS)
                    and all(original.get(p) == link.get(r) for p, r in LINK_FIELDS)
                    and link.get('native_va') == va and row.get('map_symbol', row['name']) == original['symbol'],
                    f'Recorded row {va:08X} differs from its original proof')
            require(identity(installed[va]) == identity(row), f'Revision of {va:08X} changes the interval')
            entry_ledger = accepted.get(va)
            require(entry_ledger is not None and entry['proof'] in entry_ledger['proof_sources']
                    and label in entry_ledger['proof_sources']
                    and sum(b - a for a, b in entry_ledger['ranges']) == row['size']
                    and entry_ledger['ranges'][0][0] == va, f'Ledger entry of {va:08X} does not name both proofs')
            size += row['size']
    return dict(revisions=len(record['revisions']), rows=len(rows), bytes=size, proofs=len(proofs))


# ---------------------------------------------------------------- build from Git history (run when a revision lands)

def _git(*args):
    return subprocess.run(['git', *args], cwd=ROOT, check=True, capture_output=True).stdout


def _first_parent(path):
    """(commit that brought the file into this first-parent line, every first-parent commit that touched it)."""
    commits = _git('log', '--first-parent', '--format=%H', 'HEAD', '--', path).decode().split()
    require(commits, 'No history for ' + path)
    first = commits[-1]
    exists = subprocess.run(['git', 'cat-file', '-e', first + '^:' + path], cwd=ROOT, capture_output=True)
    require(exists.returncode != 0, 'Unexpected history for ' + path)
    return first, commits


def build():
    import project_manifest
    index = json.loads((ROOT / 'decomp/recovered/project-manifest.json').read_bytes())
    current = project_manifest.load(ROOT / 'decomp/recovered')
    loaded = {}

    def at(commit):
        if commit not in loaded:
            loaded[commit] = project_manifest.load_git(ROOT, commit)
        return loaded[commit]

    revisions = []
    for position, layer in enumerate(current['pascal_layers']):
        if revision.FIELD not in layer:
            continue
        path = 'decomp/recovered/' + index['pascal_layers'][position]['path']
        commit, _ = _first_parent(path)
        parent = _git('rev-parse', commit + '^').decode().strip()
        before, after = at(parent), at(commit)
        revised = revision.retirements(before, after)
        require(after['pascal_layers'][position] == layer, 'Revision layer changed after its round: ' + path)
        retired = []
        for item in layer[revision.FIELD]['retires']:
            source, target = revised[item['va']]
            require(target == position and before['pascal_layers'][source].get('module') == item['module'],
                    f'Revision of {item["va"]:08X} not in its declared layers')
            functions = before['pascal_layers'][source]['functions']
            spot, = [n for n, row in enumerate(functions) if row['va'] == item['va']]
            proof = f'decomp/experiments/{item["module"]}/proof.json'
            retired.append(dict(module=item['module'], va=item['va'], position=spot, proof=proof,
                                proof_sha256=sha(_git('show', commit + ':' + proof)), row=functions[spot]))
        require(len(revised) == len(retired), 'Round retires rows of another declaration')
        revisions.append(dict(commit=commit, parent=parent, layer=layer['module'], retired=retired,
                              subject=_git('log', '-1', '--format=%s', commit).decode().strip()))
    record = dict(schema=SCHEMA, rule=revision.FIELD, revisions=revisions,
                  meaning='Rows retired by source revisions, exactly as installed in the parent commit of each '
                          'revision round; tools/recovery_source_revision_history.py rebuilds the pre-revision view')
    _history(record, index, current)
    return record


def _history(record, index, current):
    """Each retired row equals the row its layer installed when the layer file entered the first-parent history (a
    round commit, or the merge that integrated it), and the layer file changed only at the recorded revision rounds."""
    revised_commits = {item['commit'] for item in record['revisions']}
    wanted = {entry['module'] for item in record['revisions'] for entry in item['retired']}
    modules, duplicate = _layers(current)
    require(wanted <= set(modules) and not wanted & duplicate, 'Retired layers are not addressable')
    for module in sorted(wanted):
        path = 'decomp/recovered/' + index['pascal_layers'][modules[module]]['path']
        added, commits = _first_parent(path)
        require(set(commits) - {added} <= revised_commits, f'{path} changed outside its recorded revisions')
        layer = json.loads(_git('show', added + ':' + path))
        require(layer.get('module') == module, 'Layer file names another module: ' + path)
        rows = {row['va']: row for row in layer['functions']}
        for item in record['revisions']:
            for entry in item['retired']:
                if entry['module'] == module:
                    require(rows.get(entry['va']) == entry['row'],
                            f'{entry["va"]:08X} differs from its originally installed row')


def replay_history(manifest, record):
    """Git cross-check: undoing revisions[k:] of the current manifest gives, as a prefix, exactly the Pascal layers
    of the parent commit of revision k (the layers added after that parent follow unchanged)."""
    import project_manifest
    result = []
    for k, item in enumerate(record['revisions']):
        parent = project_manifest.load_git(ROOT, item['parent'])
        view = pre_revision_manifest(manifest, record, k)
        count = len(parent['pascal_layers'])
        require(view['pascal'] == parent['pascal'] and view['pascal_layers'][:count] == parent['pascal_layers'],
                f'Pre-revision view {k} differs from {item["parent"]}')
        later = [layer.get('module') for layer in view['pascal_layers'][count:]]
        result.append(dict(parent=item['parent'], layers=count, later_layers=later))
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    parser.add_argument('action', choices=('build', 'check', 'history'),
                        help='build: write the record from Git history; check: record against the working tree; '
                             'history: check, then compare every pre-revision view with its parent commit (Git)')
    args = parser.parse_args()

    def read(path):
        return (ROOT / path).read_bytes()

    if args.action == 'build':
        record = build()
        (ROOT / RECORD).write_bytes(encode(record))
    record = load_record(read)
    manifest = json.loads(read(PROJECT))
    summary = check_record(read, manifest, record)
    view = pre_revision_manifest(manifest, record)
    summary.update(layers_before=len(manifest['pascal_layers']), layers_after=len(view['pascal_layers']),
                   record_sha256=sha(read(RECORD)), passed=True)
    if args.action == 'history':
        summary['history'] = replay_history(manifest, record)
    print(json.dumps(summary, indent=1))


if __name__ == '__main__':
    main()
