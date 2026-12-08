"""Source revision record v9 (PERF15, wave 14): record v7's build with a content-addressed per-revision cache.

    python tools/recovery_source_revision_history_v9.py build|check

Record v7 (tools/recovery_source_revision_history_v7.py, SHA-256 pinned here and executed from its verified bytes,
unchanged) builds through records v6, v5 and v4 down to record v3's ``_build``. That loop loads the full Git manifest at
the parent and at the commit of every recorded revision: 214 loads, 1,914 of 2,250 s at 134 revisions (PERF15
profile, 2026-12-08). A pack adding one revision pays for all of them again.

v9 replaces exactly one binding: record v3's ``_build`` (looked up by record v3's ``build``) becomes the function below.
It is record v3's ``_build`` with the same statements in the same order, executed in record v3's module globals (so
``v1``, ``original_proof``, ``unchained``, ``require`` and ``LEDGER`` are the objects record v7 bound). Only the facts
each revision derives from its two Git manifests are moved into ``revision_facts``:
  * record v3's ``retirements(before, after)``;
  * the layer at the revision's position in the commit's manifest;
  * per retired va: the source layer's module, the matching row positions and that row in the parent's manifest;
  * ``original_proof``'s proof path and SHA-256 for the row.
Every check of the loop then runs on those facts exactly as before: the ``unchained`` tie to the current layer, the
declared-layer checks, the single-row unpack, ``len(revised) == len(retired)``, record v1's ``_history`` and build()'s
reproduction of the stored rows.

The facts depend only on immutable Git objects (the commit, its parent and the ledger at the parent) and on the code
that derives them, so they are cached in .local/source-revision-record-v9-cache/. The key is the SHA-256 of:
  * the commit id, the parent id, the revision position, the revision module and its declared retirements;
  * the SHA-256 of every tools/recovery_source_revision*.py, tools/project_manifest.py and this file;
  * the Python version.
A hit re-checks the entry's own key and the digest of its facts. A missing, truncated or tampered entry, or one with
another key, is not used: the facts are derived afresh from Git and stored again. C3_RECORD_CACHE=off disables the
cache; =read-only stores nothing. The record written is the record v7 build's (``build`` reproduces the stored rows);
``check`` is record v7's.
"""
import argparse
import hashlib
import json
import os
from pathlib import Path
import sys
import types

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
if str(HERE) not in sys.path:
    sys.path.insert(0, str(HERE))
V7_PATH = HERE / 'recovery_source_revision_history_v7.py'
V7_SHA256 = '7777b5c40d7e2c0871fa936224abbe36ca5ae40e23577295e425a7ac9115fa6d'
CACHE = ROOT / '.local/source-revision-record-v9-cache'
STATS = dict(hits=0, misses=0, refused=0, stored=0)


def _load_v7():
    data = V7_PATH.read_bytes()
    if hashlib.sha256(data).hexdigest() != V7_SHA256:
        raise ValueError('Pinned source revision record v7 code changed: tools/recovery_source_revision_history_v7.py')
    module = types.ModuleType('_recovery_source_revision_history_v7_pinned')
    module.__file__ = str(V7_PATH)
    sys.modules[module.__name__] = module
    exec(compile(data, str(V7_PATH), 'exec'), module.__dict__)
    return module


v7 = _load_v7()
v3 = v7.v3
require = v7.require


def tool_digests():
    """{repository path: sha256} of the code the cached facts are derived by."""
    paths = sorted({*HERE.glob('recovery_source_revision*.py'), HERE / 'project_manifest.py', Path(__file__).resolve()})
    return {p.relative_to(ROOT).as_posix(): hashlib.sha256(p.read_bytes()).hexdigest() for p in paths}


TOOLS = tool_digests()


def cache_key(commit, parent, position, layer, field):
    body = dict(schema=1, commit=commit, parent=parent, position=position, module=layer.get('module'),
                retires=layer[field]['retires'], tools=TOOLS, python=sys.version)
    return hashlib.sha256(json.dumps(body, sort_keys=True).encode()).hexdigest()


def _digest(facts):
    return hashlib.sha256(json.dumps(facts, sort_keys=True).encode()).hexdigest()


def cache_load(key):
    path = CACHE / key[:2] / (key + '.json')
    if os.environ.get('C3_RECORD_CACHE') == 'off' or not path.exists():
        return None
    try:
        entry = json.loads(path.read_bytes())
        if entry.get('key') != key or _digest(entry['facts']) != entry.get('sha256'):
            raise ValueError('entry')
        return entry['facts']
    except (ValueError, KeyError, TypeError):
        STATS['refused'] += 1
        return None


def cache_store(key, facts):
    if os.environ.get('C3_RECORD_CACHE') in ('off', 'read-only'):
        return
    path = CACHE / key[:2] / (key + '.json')
    path.parent.mkdir(parents=True, exist_ok=True)
    tmp = path.with_suffix('.tmp%d' % os.getpid())
    tmp.write_text(json.dumps(dict(key=key, sha256=_digest(facts), facts=facts)), encoding='utf-8')
    os.replace(tmp, path)
    STATS['stored'] += 1


# Record v3's _build, statement for statement, with the Git-derived facts of each revision taken from revision_facts.
_BUILD = '''
def _build():
    """Record v3's _build (record v2's chained revisions, original proof by original_proof), with each revision's
    Git-derived facts from revision_facts (record v9)."""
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
        facts = revision_facts(commit, parent, position, layer, field, at, ledger_at, git)
        revised = {va: (source, target) for va, source, target in facts['revised']}
        require(unchained(facts['after_layer'], layer, gone.get(layer['module'], set())),
                'Revision layer changed after its round: ' + path)
        retired = []
        for item in layer[field]['retires']:
            source, target = revised[item['va']]
            row_facts = facts['rows'][str(item['va'])]
            require(target == position and row_facts['source_module'] == item['module'],
                    f'Revision of {item["va"]:08X} not in its declared layers')
            spot, = row_facts['spots']
            retired.append(dict(module=item['module'], va=item['va'], position=spot, proof=row_facts['proof'],
                                proof_sha256=row_facts['proof_sha256'], row=row_facts['row']))
        require(len(revised) == len(retired), 'Round retires rows of another declaration')
        revisions.append(dict(commit=commit, parent=parent, layer=layer['module'], retired=retired,
                              subject=git('log', '-1', '--format=%s', commit).decode().strip()))
    record = dict(schema=v1.SCHEMA, rule=field, revisions=revisions,
                  meaning='Rows retired by source revisions, exactly as installed in the parent commit of each '
                          'revision round; tools/recovery_source_revision_history.py rebuilds the pre-revision view')
    v1._history(record, index, current)
    return record
'''


def derive_facts(commit, parent, position, layer, field, at, ledger_at, git):
    """The Git-derived facts of one revision, computed exactly as record v3's loop computes them."""
    before, after = at(parent), at(commit)
    revised = v3.v1.revision.retirements(before, after)
    rows = {}
    for va, (source, _target) in revised.items():
        source_layer = before['pascal_layers'][source]
        functions = source_layer['functions']
        spots = [n for n, row in enumerate(functions) if row['va'] == va]
        entry = dict(source_module=source_layer.get('module'), spots=spots)
        if len(spots) == 1 and any(item['va'] == va for item in layer[field]['retires']):
            row = functions[spots[0]]
            proof, data = v3.original_proof(git, commit, ledger_at(parent), source, source_layer.get('module'), row)
            entry.update(row=row, proof=proof, proof_sha256=v3.sha(data))
        rows[str(va)] = entry
    return dict(revised=[[va, s, t] for va, (s, t) in sorted(revised.items())],
                after_layer=after['pascal_layers'][position], rows=rows)


def revision_facts(commit, parent, position, layer, field, at, ledger_at, git):
    key = cache_key(commit, parent, position, layer, field)
    facts = cache_load(key)
    if facts is not None:
        STATS['hits'] += 1
        return facts
    STATS['misses'] += 1
    facts = derive_facts(commit, parent, position, layer, field, at, ledger_at, git)
    cache_store(key, facts)
    return json.loads(json.dumps(facts))  # the same JSON values a hit returns


_namespace = dict(v3.__dict__, revision_facts=revision_facts)
exec(compile(_BUILD, __file__ + ':_BUILD', 'exec'), _namespace)
v3._build = _namespace['_build']  # record v3's build() calls its global _build: the one binding of record v9

build = v7.build
check_record = v7.check_record
RECORD = v7.RECORD
RECORDS = v7.RECORDS
PROJECT = v7.PROJECT
encode = v7.encode
split = v7.split
compose = v7.compose
sha = v7.sha
pre_revision_manifest = v7.pre_revision_manifest


def main():
    parser = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    parser.add_argument('action', choices=('build', 'check'))
    args = parser.parse_args()

    def read(path):
        return (ROOT / path).read_bytes()

    if args.action == 'build':
        (ROOT / RECORD).write_bytes(encode(build()))
    first, second = split(read)
    record = compose(first, second)
    manifest = json.loads(read(PROJECT))
    summary = check_record(read, manifest, record)
    summary.update(record_sha256={path: sha(read(path)) for path in RECORDS}, record_tool='v9', cache=dict(STATS),
                   passed=True)
    print(json.dumps(summary, indent=1))


if __name__ == '__main__':
    main()
