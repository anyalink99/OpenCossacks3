"""Source absorption v1 (wave 13, owner decision Q-EXECC-1 of 2026-12-04): a fresh strict proof of a whole routine
contains earlier accepted Pascal rows that were really pieces of it.

Template rounds 151, 168 and 179 (2026-11-23..28, before the natural-sources rule) installed small "routines" that are
fragments of larger native routines: a case branch reached through a jump table, or an asm label whose address the
routine stores (`sub_0050675B` inside OSWVectorFileObjects TFGVertexIndexList.TriangleCount 0x506734, `sub_00404DC7` =
the @@exit label of System._RaiseAgain 0x404D7C). The real routine cannot be installed while the fragment rows stay, and
the fragments cannot be retired: source revision v1/v2 (tools/recovery_source_revision*.py) needs the identical
interval, source extension v1 (tools/recovery_source_extension.py) the same VA with the old body as prefix. This is a
separate, versioned declaration on a new ``recovered_pascal`` layer (the absorbing layer):

    "source_absorption": {"schema": 1, "absorbs": [{"module": <earlier layer module>, "va": <absorbed VA>,
                                                    "position": <index of the row in that layer>, "row": <the row>}, ...]}

The earlier layer drops exactly the declared rows (nothing else of it changes; it may be left with no rows and stays in
place, so the ledger labels ``recovered/project.json:setN`` keep their positions). For each declared entry:

* the earlier layer is a unique, earlier ``recovered_pascal`` layer named `module`; its row at `position` in the base
  manifest equals the declared `row` exactly (so the pre-absorption view is rebuilt from the manifest alone:
  ``pre_absorption_manifest``); the current manifest no longer has it there;
* exactly one row of the absorbing layer contains the absorbed row wholly and starts strictly before it (a row at the
  same VA is source extension v1's case, not this one); the file offsets agree with the VA distance; the absorbed row
  adds no indexed bytes (v1 absorbs only rows outside the fixed index: indexed_bytes 0);
* both link proofs cover their rows (native_va = VA, size, native_sha256 = baseline_sha256);
* ``check_slice`` (run by the round's verify with the native bytes of the fresh proof): the absorbed row's baseline hash
  is the SHA-256 of the same slice of the new row's native body;
* the new row's other bytes are owned by no other installed row (the ordinary overlap check of the new layer against the
  normalized base). The new row itself is an ordinary fresh strict proof: no rule is relaxed.

Ledger: tools/recovery.py ledger folds (``fold``) every absorbed VA's entry into the entry of the row that absorbed it,
so the absorbed entry is retired into the new one: its ranges (inside the new row), indexed ranges (none) and proof
sources join the new entry, whose range is exactly the new row's interval. Credit therefore counts only bytes not
counted before (the ledger's byte totals are interval unions). ``absorbed_entry`` is the preflight's check of that
transition for each retired accepted entry.

``normalize_previous`` runs with source extension v1's normalizer before source revision's: it removes the absorbed
rows from the base manifest's earlier layers, so the prefix check sees only what is left.
"""
import hashlib

VERSION = 1
FIELD = 'source_absorption'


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


def _inside(old, new):
    return new['va'] < old['va'] and old['va'] + old['size'] <= new['va'] + new['size']


def retirements(before, after):
    """{absorbed va: (earlier layer index, absorbing layer index, old row, new row)} after checking every declaration."""
    previous, current = before.get('pascal_layers', []), after.get('pascal_layers', [])
    if len(current) < len(previous):
        return {}
    result = {}
    for offset, layer in enumerate(current[len(previous):]):
        if FIELD not in layer:
            continue
        target = len(previous) + offset
        declaration = layer[FIELD]
        _require(layer.get('origin') == 'recovered_pascal', 'A source absorption layer must be recovered_pascal')
        _require(isinstance(declaration, dict) and set(declaration) == {'schema', 'absorbs'} and declaration['schema'] == 1
                 and isinstance(declaration['absorbs'], list) and declaration['absorbs'], 'Invalid source_absorption declaration')
        rows = {}
        for row in layer.get('functions', []):
            _require(row['va'] not in rows, 'Duplicate row in a source absorption layer')
            rows[row['va']] = row
        for item in declaration['absorbs']:
            _require(isinstance(item, dict) and set(item) == {'module', 'va', 'position', 'row'}
                     and isinstance(item['va'], int) and isinstance(item['position'], int) and item['position'] >= 0
                     and isinstance(item['module'], str) and isinstance(item['row'], dict), 'Invalid source_absorption entry')
            va = item['va']
            _require(va not in result, f'Absorption of {va:08X} declared twice')
            _require(va not in rows, f'Absorbed {va:08X} is installed again at its own VA (source extension, not absorption)')
            indices = [i for i, q in enumerate(previous) if q.get('module') == item['module']]
            _require(len(indices) == 1, f'Absorbed layer {item["module"]} is not one earlier layer')
            index = indices[0]
            old_layer = previous[index]
            _require(old_layer.get('origin') == 'recovered_pascal', f'Absorbed layer {item["module"]} is not recovered_pascal')
            functions = old_layer.get('functions', [])
            _require(item['position'] < len(functions) and functions[item['position']] == item['row'],
                     f'Declared row {va:08X} is not the installed row of {item["module"]}')
            _require(index < len(current) and all(q['va'] != va for q in current[index].get('functions', [])),
                     f'Absorbed row {va:08X} is still installed in {item["module"]}')
            old = item['row']
            _require(old['va'] == va and isinstance(old['size'], int) and old['size'] > 0, f'Declared row {va:08X} is invalid')
            hosts = [q for q in rows.values() if isinstance(q.get('size'), int) and _inside(old, q)]
            _require(len(hosts) == 1, f'Absorbed row {va:08X} does not lie wholly inside one row of the absorbing layer')
            new = hosts[0]
            _require(old.get('file_offset') - new.get('file_offset') == va - new['va'],
                     f'File offsets of {va:08X} and its absorbing row {new["va"]:08X} disagree')
            _require(old.get('indexed_bytes') == 0, f'Absorbed row {va:08X} has indexed bytes (not admitted by v1)')
            _require(_covers(old) and _covers(new), f'Link proofs of {va:08X} and {new["va"]:08X} do not cover their rows')
            result[va] = (index, target, old, new)
    return result


def absorbing(manifest):
    """{absorbed va: absorbing row} of every absorption recorded in `manifest` (for the ledger fold): the absorbed VA
    maps to the one row of its absorbing layer that contains it."""
    result = {}
    for layer in manifest.get('pascal_layers', []):
        declaration = layer.get(FIELD)
        if declaration is None:
            continue
        _require(isinstance(declaration, dict) and declaration.get('schema') == 1, 'Invalid source_absorption declaration')
        for item in declaration['absorbs']:
            hosts = [q for q in layer.get('functions', []) if _inside(item['row'], q)]
            _require(len(hosts) == 1 and item['va'] not in result, f'Absorbed row {item["va"]:08X} has no single absorbing row')
            result[item['va']] = hosts[0]
    return result


def normalize_previous(before, after):
    """The base manifest with the declared absorbed rows removed from their earlier layers (for the prefix check)."""
    absorbed = retirements(before, after)
    if not absorbed:
        return before
    layers = list(before['pascal_layers'])
    for va, (index, _, _, _) in absorbed.items():
        layers[index] = dict(layers[index], functions=[q for q in layers[index]['functions'] if q['va'] != va])
    return dict(before, pascal_layers=layers)


def check_slice(old_row, new_row, native_body):
    """The absorbed row's native body is the same slice of the absorbing row's native body (native_body: its bytes)."""
    start = old_row['va'] - new_row['va']
    _require(len(native_body) == new_row['size'] and 0 < start and start + old_row['size'] <= len(native_body)
             and hashlib.sha256(bytes(native_body[start:start + old_row['size']])).hexdigest() == old_row['baseline_sha256'],
             f'Body of {old_row["va"]:08X} is not the slice of the absorbing body {new_row["va"]:08X}')
    return True


def fold(functions, manifest):
    """tools/recovery.py ledger: retire every absorbed VA's entry into its absorbing row's entry (in place, on the
    {va: entry} map before the ranges are united). Returns the number of folded entries."""
    count = 0
    for va, host in sorted(absorbing(manifest).items()):
        entry = functions.pop(va, None)
        if entry is None:
            continue
        target = functions.get(host['va'])
        _require(target is not None, f'Absorbing row {host["va"]:08X} has no ledger entry')
        _require(all(host['va'] <= lo and hi <= host['va'] + host['size'] for lo, hi in entry['ranges']) and not entry['indexed_ranges'],
                 f'Ledger entry {va:08X} is not wholly inside its absorbing row {host["va"]:08X}')
        target['ranges'] += entry['ranges']
        target['proof_sources'] += entry['proof_sources']
        count += 1
    return count


def absorbed_entry(before, current, absorbed, labels):
    """An absorbed VA's accepted entry (`before`) is retired into the new entry of its absorbing row: no entry at its VA
    is left, the new entry's range is exactly the absorbing row's interval (it contains the old ranges), the old entry
    had no indexed bytes, and the new entry keeps every old proof source except the earlier layer's label and has the
    absorbing layer's label (`current`: {va: entry} of the new ledger)."""
    va = before['va']
    if va not in absorbed or va in current:
        return False
    index, target, _, new = absorbed[va]
    after = current.get(new['va'])
    if after is None or before['indexed_ranges'] or after['ranges'] != [[new['va'], new['va'] + new['size']]]:
        return False
    if not all(new['va'] <= lo and hi <= new['va'] + new['size'] for lo, hi in before['ranges']):
        return False
    was, now = set(before['proof_sources']), set(after['proof_sources'])
    return label(target) in now and was - {label(index)} <= now and after['proof_sources'] == sorted(after['proof_sources'])


def pre_absorption_manifest(manifest):
    """The manifest as before every recorded absorption (newest first): each declared row returns to its earlier layer at
    its position and the absorbing rows leave their layer (a layer left empty is removed). For derivations frozen
    before an absorption, as tools/recovery_source_extension.py's pre_extension_manifest."""
    layers = list(manifest['pascal_layers'])
    for target in reversed([i for i, q in enumerate(layers) if FIELD in q]):
        layer = layers[target]
        items = layer[FIELD]['absorbs']
        modules = {q.get('module'): i for i, q in enumerate(layers[:target])}
        restored = {}
        for item in items:
            _require(item['module'] in modules, f'Absorbed layer {item["module"]} missing')
            restored.setdefault(modules[item['module']], []).append(item)
        for index, entries in restored.items():
            functions = list(layers[index]['functions'])
            for item in sorted(entries, key=lambda e: e['position']):
                _require(all(q['va'] != item['va'] for q in functions) and item['position'] <= len(functions),
                         f'Row {item["va"]:08X} cannot return to {item["module"]}')
                functions.insert(item['position'], item['row'])
            layers[index] = dict(layers[index], functions=functions)
        hosts = {q['va'] for item in items for q in layer['functions'] if _inside(item['row'], q)}
        kept = [q for q in layer['functions'] if q['va'] not in hosts]
        if kept:
            layers[target] = dict({k: v for k, v in layer.items() if k != FIELD}, functions=kept)
        else:
            del layers[target]
    return dict(manifest, pascal_layers=layers)
