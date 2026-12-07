"""Source revision history v8: record v7's tool with (d) pass-report original proofs admitted (coordinator decision
2026-12-07, wave 14 ANON15, under the standing rule: versioned tool on the SHA-pinned record v7).

Record v7 (tools/recovery_source_revision_history_v7.py, SHA-pinned here and executed from its verified bytes,
unchanged; it pins v6 -> v5 -> v4 -> v3) ties a retired row only to an original proof at
``decomp/experiments/<dir>/proof.json``. The October 2025 GLScene rounds (glscene-lifecycle-20261025 and its sibling
batches) stored their complete instruction/relocation proofs as a pass report instead:
``decomp/experiments/<dir>/pass<NN>/report.json`` (``functions`` with ``va``, ``name``, ``symbol``, ``size``,
``compiled_size``, ``compiled_va``, ``compiled_sha256``, ``baseline_sha256`` and ``status``; no ``module`` key), with
the installed layers beside it as ``decomp/experiments/<dir>/layer-<suffix>.json``. Example: TGLSceneBuffer
PushModelViewMatrix 0x4D1950 of layer glscene-lifecycle-svn-2004-06-30-GLScene, whose only experiment proof source is
glscene-lifecycle-20261025/pass06/report.json. Record v7 refuses such a row ("No single original proof").

(d) admits a pass report as the original proof of a retired row only when ALL of these hold:

- its path is one of the row's ledger proof sources (as for every original proof) and matches
  ``decomp/experiments/<dir>/pass<NN>/report.json``; the report is a JSON object without ``module``;
- the report has exactly one function at the VA, with ``status`` ``address_resolved_exact`` and without
  ``native_sha256``/``map_symbol`` keys, and the row has no ``map_symbol`` (record v3's symbol of the row is then its
  ``name``); the function's ``name`` equals the row's ``name``; its ``size`` and ``compiled_size`` equal the row's
  ``size`` and the row's link proof ``size``; its ``baseline_sha256`` equals the row's ``baseline_sha256`` and the
  link proof's ``native_sha256``; its ``compiled_sha256``/``compiled_va`` equal the link proof's; the link proof's
  ``native_va`` is the VA (record v1's PROOF_FIELDS and LINK_FIELDS with the report's key for the native hash);
- the experiment directory holds exactly one layer file ``layer-<suffix>.json`` (``<suffix>`` a hyphen-separated tail
  of the retired module's name) whose ``module`` is the retired module, that layer has exactly one row at the VA, and
  that row equals the retired row (so the report's experiment provably installed this very row).

Build: ``original_proof`` is record v7's first (record v3's choice, then v7's (a)/(b)); only when record v7 finds no
single proof is (d) applied, and then exactly one ledger proof source must qualify. Rows record v7 can tie are tied to
the same proof. ``check_record`` is record v7's check; an entry whose stored proof path is a pass report gets (d)
instead of record v3's directory tie and matches_row; for every other entry it is record v7's code, so on every record
record v7 accepts it returns the same summary. ``_history`` and every other binding are record v7's. The inventory
binds this check through decomp/experiments/source-inventory-v9-20261207/inventory.py.
"""
import argparse
import hashlib
import json
from pathlib import Path
import re
import subprocess
import sys
import types

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
if str(HERE) not in sys.path:
    sys.path.insert(0, str(HERE))

V7_PATH = HERE / 'recovery_source_revision_history_v7.py'
V7_SHA256 = '7777b5c40d7e2c0871fa936224abbe36ca5ae40e23577295e425a7ac9115fa6d'


def _load_v7():
    data = V7_PATH.read_bytes()
    if hashlib.sha256(data).hexdigest() != V7_SHA256:
        raise ValueError('Pinned source revision record v7 code changed: tools/recovery_source_revision_history_v7.py')
    module = types.ModuleType('_recovery_source_revision_history_v7_pinned')
    module.__file__ = str(V7_PATH)
    exec(compile(data, str(V7_PATH), 'exec'), module.__dict__)
    return module


v7 = _load_v7()
v6 = v7.v6
v3 = v7.v3  # the record v3 instance record v7 bound (original_proof, v1)
_record_v1 = v7._record_v1
require = v7.require
REPORT_PATH = re.compile(r'decomp/experiments/([A-Za-z0-9][A-Za-z0-9._-]*)/pass[0-9]{2}/report\.json')
EXACT = 'address_resolved_exact'


# --- (d): a pass report as the original proof of a retired row -----------------------------------------------------

def report_directory(path):
    """``<dir>`` of a pass report path ``decomp/experiments/<dir>/pass<NN>/report.json``, else None."""
    match = REPORT_PATH.fullmatch(path) if isinstance(path, str) else None
    return match.group(1) if match else None


def layer_paths(directory, module):
    """The candidate layer files of `module` in the experiment `directory`: layer-<every hyphen tail of module>.json."""
    parts = module.split('-') if isinstance(module, str) else []
    return [f'decomp/experiments/{directory}/layer-{"-".join(parts[k:])}.json' for k in range(len(parts))]


def experiment_row(load, directory, module, va):
    """The single row at `va` of the single layer file of `directory` naming `module` (load(path) -> bytes or None),
    else None."""
    found = []
    for path in layer_paths(directory, module):
        data = load(path)
        if data is None:
            continue
        layer = json.loads(data)
        if isinstance(layer, dict) and layer.get('module') == module:
            found.append([row for row in layer.get('functions', []) if isinstance(row, dict) and row.get('va') == va])
    if len(found) != 1 or len(found[0]) != 1:
        return None
    return found[0][0]


def report_matches(function, row, va):
    """(d)'s field tie of a pass report function to a recorded row (see the module docstring)."""
    link = row.get('link_proof') or {}
    size, native = row.get('size'), row.get('baseline_sha256')
    return (isinstance(function, dict) and isinstance(size, int) and isinstance(native, str)
            and isinstance(row.get('name'), str) and 'map_symbol' not in row
            and function.get('status') == EXACT and 'native_sha256' not in function and 'map_symbol' not in function
            and function.get('va') == va and link.get('native_va') == va
            and function.get('name') == row['name']
            and function.get('size') == size and function.get('compiled_size') == size and link.get('size') == size
            and function.get('baseline_sha256') == native and link.get('native_sha256') == native
            and isinstance(function.get('compiled_sha256'), str)
            and function.get('compiled_sha256') == link.get('compiled_sha256')
            and isinstance(function.get('compiled_va'), int) and function.get('compiled_va') == link.get('compiled_va'))


def report_tie(path, proof, load, module, row, va):
    """True when the pass report `proof` at `path` is (d)'s original proof of `row` of `module`."""
    directory = report_directory(path)
    if directory is None or not isinstance(proof, dict) or 'module' in proof:
        return False
    if not report_matches(v3.proof_function(proof, va), row, va):
        return False
    return experiment_row(load, directory, module, va) == row


_v7_original_proof = v7.original_proof


def original_proof(git, commit, parent_ledger, source, module, row):
    """record v7's original_proof; only when it finds no single proof, the one pass report tied by (d)."""
    try:
        return _v7_original_proof(git, commit, parent_ledger, source, module, row)
    except ValueError as error:
        if not str(error).startswith('No single original proof'):
            raise
    va = row['va']
    entry = parent_ledger[va]  # record v3 already required the entry to name the retired layer

    def load(path):
        try:
            return git('show', commit + ':' + path)
        except subprocess.CalledProcessError:  # absent at the revision commit
            return None

    found = {}
    for path in sorted(entry['proof_sources']):
        if report_directory(path) is None:
            continue
        data = load(path)
        if data is not None and report_tie(path, json.loads(data), load, module, row, va):
            found[path] = data
    require(len(found) == 1, f'No single original proof of {va:08X} among its ledger proof sources (record v8)')
    (path, data), = found.items()
    return path, data


def check_record(read, manifest, record, ledger=None):
    """record v7's check_record (same code and summary); an entry whose original proof is a pass report is tied by
    (d) instead of record v3's directory tie and record v7's matches_row."""
    modules, duplicate = _record_v1._layers(manifest)
    accepted = {row['va']: row for row in (ledger or json.loads(read(v3.LEDGER)))['functions']}
    later = v3.chains(record)
    proofs, rows, counted, size = {}, set(), set(), 0

    def load(path):
        try:
            return read(path)
        except Exception:  # absent: the candidate layer file does not qualify
            return None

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
            report = directory is None and report_directory(entry['proof']) is not None
            require((directory is not None or report) and entry_ledger is not None
                    and entry['proof'] in entry_ledger['proof_sources'], 'Unexpected original proof')
            if entry['proof'] not in proofs:
                data = read(entry['proof'])
                proofs[entry['proof']] = (v3.sha(data), json.loads(data))
            digest, proof = proofs[entry['proof']]
            if report:
                require(digest == entry['proof_sha256'] and isinstance(proof, dict) and 'module' not in proof,
                        'Original proof changed: ' + entry['proof'])
                require(report_tie(entry['proof'], proof, load, entry['module'], row, va),
                        f'Recorded row {va:08X} differs from its original proof')
            else:
                require(digest == entry['proof_sha256'] and v7.proof_module_ok(proof, directory, entry['module']),
                        'Original proof changed: ' + entry['proof'])
                require(v7.matches_row(v3.proof_function(proof, va), row, va),
                        f'Recorded row {va:08X} differs from its original proof')
            require(v3.identity(installed[va]) == v3.identity(row), f'Revision of {va:08X} changes the interval')
            require(label in entry_ledger['proof_sources']
                    and sum(b - a for a, b in entry_ledger['ranges']) == row['size']
                    and entry_ledger['ranges'][0][0] == va, f'Ledger entry of {va:08X} does not name both proofs')
            if va not in counted:
                counted.add(va)
                size += row['size']
    return dict(revisions=len(record['revisions']), rows=len(rows), bytes=size, proofs=len(proofs))


# the record v8 binding: record v3's build (as record v7 bound it) sees original_proof above
v3.original_proof = original_proof

SCHEMA = v7.SCHEMA
RECORD = v7.RECORD
RECORDS = v7.RECORDS
PROJECT = v7.PROJECT
V6_SHA256 = v7.V6_SHA256
sha = v7.sha
encode = v7.encode
split = v7.split
compose = v7.compose
load_record = v7.load_record
pre_revision_manifest = v7.pre_revision_manifest
pre_revision_files = v7.pre_revision_files
overlay = v7.overlay
replay_history = v7.replay_history
_history = v7._history
build = v7.build  # record v6's memory sharing around record v5's build (record v3's _build with the bindings above)
TOOLS = ('tools/recovery_source_revision_history_v8.py', *v7.TOOLS)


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
                   record_sha256={path: sha(read(path)) for path in RECORDS}, record_tool='v8', passed=True)
    if args.action == 'history':
        summary['history'] = replay_history(manifest, record)
    print(json.dumps(summary, indent=1))


if __name__ == '__main__':
    main()
