"""Source extension v1 (RULES4): an accepted Pascal row grows by bytes that a fresh strict proof of the same routine owns.

Owner decisions 2026-11-30 (new prover rules; source revisions of accepted bodies) applied to the assembler's dead
end-RET after accepted BASM bodies: the 112 Indy IdWinSock2 stubs were accepted in round 326 as 12-byte rows
(d7-basm-indirect-v1 ends the walk at `jmp eax`); their 13th byte, the C3 every asm `end` emits, is now proved by
d7-basm-indirect-dead-end-ret-v1. The row must grow from 12 to 13 bytes. Source revision v1
(tools/recovery_source_revision.py) admits only an identical interval, so this is a separate, versioned declaration:

    "source_extension": {"schema": 1, "extends": [{"module": <earlier layer module>, "va": <VA>,
                                                   "position": <index of the row in that layer>, "row": <the row>}, ...]}

on a new ``recovered_pascal`` layer (the extension layer) that installs each listed VA again. An earlier layer may then
drop exactly the declared rows (nothing else of it changes; it may be left with no rows and stays in place, so the
ledger labels ``recovered/project.json:setN`` of every layer keep their positions). For each declared entry:

* the earlier layer is a unique, earlier ``recovered_pascal`` layer named `module`; its row at `position` in the base
  manifest equals the declared `row` exactly (the record is the installed row itself, so a pre-extension view is
  rebuilt from the manifest alone: ``pre_extension_manifest``); the current manifest no longer has it there;
* the extension layer's row at VA keeps VA, file_offset, indexed_bytes and the routine name (`name`), is strictly
  larger, and its link proof covers it (native_va = VA, size, native_sha256 = baseline_sha256); the declared row's link
  proof covered the old size the same way;
* `check_prefix` (run by the round's verify with the native bytes of the fresh proof): the old row's baseline hash is the
  SHA-256 of the first old-size bytes of the new native body, so the old body is a prefix of the new one;
* the extension bytes [old end, new end) are owned by no other installed row (the ordinary overlap check of the new layer
  against the normalized base) and the extension adds no indexed bytes (indexed_bytes unchanged).

Ledger (``extended_entry``): the VA's accepted entry keeps VA and indexed ranges; its single range [VA, old end) becomes
[VA, new end) (credit only for the new bytes, no double credit); proof sources may lose the earlier layer's label and must
gain the extension layer's label, plus at most a newly registered experiment with its own verifier.

``normalize_previous`` runs before tools/recovery_source_revision.py's (v1) normalizer: it removes the extended rows
from the base manifest's earlier layers, so v1 and the ordinary prefix check see only what is left. ``revise`` is the
same step for a publication route's ledger transition (route 13's ``revise`` pattern).
"""
import hashlib

VERSION = 1
FIELD = 'source_extension'
SAME = ('va', 'file_offset', 'indexed_bytes', 'name')


def _require(condition, message):
    if not condition:
        raise ValueError(message)


def label(index):
    """Ledger proof-source label of pascal_layers[index] (set0 is project['pascal'])."""
    return f'recovered/project.json:set{index + 1}'


def _covers(row):
    proof = row.get('link_proof') or {}
    return (proof.get('native_va') == row['va'] and proof.get('size') == row['size']
            and proof.get('native_sha256') == row['baseline_sha256'])


def retirements(before, after):
    """{va: (earlier layer index, extension layer index, old row, new row)} after checking every declaration."""
    previous, current = before.get('pascal_layers', []), after.get('pascal_layers', [])
    if len(current) < len(previous):
        return {}
    result = {}
    for offset, layer in enumerate(current[len(previous):]):
        if FIELD not in layer:
            continue
        target = len(previous) + offset
        declaration = layer[FIELD]
        _require(layer.get('origin') == 'recovered_pascal', 'A source extension layer must be recovered_pascal')
        _require(isinstance(declaration, dict) and set(declaration) == {'schema', 'extends'} and declaration['schema'] == 1
                 and isinstance(declaration['extends'], list) and declaration['extends'], 'Invalid source_extension declaration')
        rows = {}
        for row in layer.get('functions', []):
            _require(row['va'] not in rows, 'Duplicate row in a source extension layer')
            rows[row['va']] = row
        for item in declaration['extends']:
            _require(isinstance(item, dict) and set(item) == {'module', 'va', 'position', 'row'}
                     and isinstance(item['va'], int) and isinstance(item['position'], int) and item['position'] >= 0
                     and isinstance(item['module'], str) and isinstance(item['row'], dict), 'Invalid source_extension entry')
            va = item['va']
            _require(va not in result, f'Extension of {va:08X} declared twice')
            _require(va in rows, f'Source extension does not install {va:08X}')
            indices = [i for i, q in enumerate(previous) if q.get('module') == item['module']]
            _require(len(indices) == 1, f'Extended layer {item["module"]} is not one earlier layer')
            index = indices[0]
            old_layer = previous[index]
            _require(old_layer.get('origin') == 'recovered_pascal', f'Extended layer {item["module"]} is not recovered_pascal')
            functions = old_layer.get('functions', [])
            _require(item['position'] < len(functions) and functions[item['position']] == item['row'],
                     f'Declared row {va:08X} is not the installed row of {item["module"]}')
            _require(index < len(current) and all(q['va'] != va for q in current[index].get('functions', [])),
                     f'Extended row {va:08X} is still installed in {item["module"]}')
            old, new = item['row'], rows[va]
            _require(all(old.get(k) == new.get(k) for k in SAME) and old['va'] == va,
                     f'Source extension changes the identity of {va:08X}')
            _require(isinstance(new['size'], int) and new['size'] > old['size'], f'Source extension of {va:08X} does not grow')
            _require(_covers(old) and _covers(new), f'Link proofs of {va:08X} do not cover their rows')
            result[va] = (index, target, old, new)
    return result


def normalize_previous(before, after):
    """The base manifest with the declared extended rows removed from their earlier layers (for the prefix check)."""
    extended = retirements(before, after)
    if not extended:
        return before
    layers = list(before['pascal_layers'])
    for va, (index, _, _, _) in extended.items():
        layers[index] = dict(layers[index], functions=[q for q in layers[index]['functions'] if q['va'] != va])
    return dict(before, pascal_layers=layers)


def check_prefix(old_row, native_body):
    """The old row's native body is the prefix of the new one (native_body: the new row's native bytes)."""
    _require(len(native_body) > old_row['size']
             and hashlib.sha256(bytes(native_body[:old_row['size']])).hexdigest() == old_row['baseline_sha256'],
             f'Old body of {old_row["va"]:08X} is not a prefix of the extended body')
    return True


def extended_entry(before, after, extended, labels):
    """An extended VA's ledger entry: the same VA and indexed ranges, the single range grown to the new row's end, and
    the proof-source move described in the module docstring."""
    if after is None or before['va'] not in extended:
        return False
    index, target, old, new = extended[before['va']]
    va = before['va']
    if set(after) != set(before) or after['va'] != va or after['indexed_ranges'] != before['indexed_ranges']:
        return False
    if before['ranges'] != [[va, va + old['size']]] or after['ranges'] != [[va, va + new['size']]]:
        return False
    was, now = set(before['proof_sources']), set(after['proof_sources'])
    return (label(target) in now and was - now <= {label(index)} and now - was <= {label(target)} | set(labels)
            and after['proof_sources'] == sorted(after['proof_sources']))


def revise(old_manifest, new_manifest, old_ledger, ledger, labels):
    """(base manifest with the extended rows removed, ledger with each extended entry in its accepted form), for a
    publication route's transition: every extended VA must satisfy extended_entry; it is then compared as its accepted
    entry by the historical chain, whose prefix checks stay unchanged."""
    extended = retirements(old_manifest, new_manifest)
    if not extended:
        return old_manifest, ledger
    accepted = {f['va']: f for f in old_ledger['functions']}
    current = {f['va']: f for f in ledger['functions']}
    for va in extended:
        _require(va in accepted and extended_entry(accepted[va], current.get(va), extended, labels),
                 f'Ledger entry of extended {va:08X} differs beyond its range growth and proof-source move')
    functions = [accepted[f['va']] if f['va'] in extended else f for f in ledger['functions']]
    return normalize_previous(old_manifest, new_manifest), dict(ledger, functions=functions)


def pre_extension_manifest(manifest):
    """The manifest as before every recorded extension (newest first): each declared row returns to its earlier layer at
    its position and leaves the extension layer (a layer left empty is removed). For derivations frozen before an
    extension, as tools/recovery_source_revision_history.py's views for source revisions."""
    layers = list(manifest['pascal_layers'])
    for target in reversed([i for i, q in enumerate(layers) if FIELD in q]):
        layer = layers[target]
        items = layer[FIELD]['extends']
        modules = {q.get('module'): i for i, q in enumerate(layers[:target])}
        restored = {}
        for item in items:
            _require(item['module'] in modules, f'Extended layer {item["module"]} missing')
            restored.setdefault(modules[item['module']], []).append(item)
        for index, entries in restored.items():
            functions = list(layers[index]['functions'])
            for item in sorted(entries, key=lambda e: e['position']):
                _require(all(q['va'] != item['va'] for q in functions) and item['position'] <= len(functions),
                         f'Row {item["va"]:08X} cannot return to {item["module"]}')
                functions.insert(item['position'], item['row'])
            layers[index] = dict(layers[index], functions=functions)
        gone = {item['va'] for item in items}
        kept = [q for q in layer['functions'] if q['va'] not in gone]
        if kept:
            layers[target] = dict({k: v for k, v in layer.items() if k != FIELD}, functions=kept)
        else:
            del layers[target]
    return dict(manifest, pascal_layers=layers)
