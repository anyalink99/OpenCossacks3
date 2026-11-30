"""Source revision v1: replace the source of an accepted Pascal body at its identical interval.

Owner decision 2026-11-30: an accepted body may get a better (natural) source. Its old source and proof stay as frozen
history; the body earns no new credit. In manifest terms an earlier ``recovered_pascal`` layer may drop whole function
rows only when the same candidate appends a ``recovered_pascal`` layer that declares

    "source_revision": {"schema": 1, "retires": [{"module": <earlier layer module>, "va": <VA>}, ...]}

and installs each listed row again with an identical interval: same VA, size, indexed_bytes, file_offset and
baseline_sha256, and a link proof that replays to that native hash (native_va, size, native_sha256). Nothing else of the
earlier layer changes (its sources stay as they were) and it keeps at least one row. Every declared retirement must
happen, and a retired row needs exactly one declaration. The replacement is a normal new layer: the ordinary prefix,
overlap and fresh-proof checks apply to it unchanged.

In the ledger a revised VA keeps its entry (VA, ranges, indexed ranges); only its proof sources move: the label of the
earlier layer (``recovered/project.json:set<i+1>``) may disappear, and the label of the revision layer must appear
together with, at most, the newly registered experiment that proves it.
"""

VERSION = 1
FIELD = 'source_revision'
SAME = ('size', 'indexed_bytes', 'file_offset', 'baseline_sha256')


def _require(condition, message):
    if not condition:
        raise ValueError(message)


def label(index):
    """Ledger proof-source label of pascal_layers[index] (set0 is project['pascal'])."""
    return f'recovered/project.json:set{index + 1}'


def retirements(before, after):
    """Return {va: (earlier layer index, revision layer index)} after checking every condition of v1."""
    previous, current = before.get('pascal_layers', []), after.get('pascal_layers', [])
    if len(current) < len(previous):
        return {}
    declared = {}
    for offset, layer in enumerate(current[len(previous):]):
        if FIELD not in layer:
            continue
        revision = layer[FIELD]
        _require(layer.get('origin') == 'recovered_pascal', 'A source revision layer must be recovered_pascal')
        _require(isinstance(revision, dict) and set(revision) == {'schema', 'retires'} and revision['schema'] == 1
                 and isinstance(revision['retires'], list) and revision['retires'], 'Invalid source_revision declaration')
        rows = {}
        for row in layer.get('functions', []):
            _require(row['va'] not in rows, 'Duplicate row in a source revision layer')
            rows[row['va']] = row
        for item in revision['retires']:
            _require(isinstance(item, dict) and set(item) == {'module', 'va'} and isinstance(item['va'], int)
                     and isinstance(item['module'], str), 'Invalid source_revision entry')
            key = (item['module'], item['va'])
            _require(key not in declared, f'Retirement of {item["va"]:08X} declared twice')
            _require(item['va'] in rows, f'Source revision does not install {item["va"]:08X}')
            declared[key] = (len(previous) + offset, rows[item['va']])
    if not declared:
        return {}  # no revision declared: earlier layers stay for the ordinary prefix check, unchanged behaviour
    result = {}
    for index, old in enumerate(previous):
        new = current[index]
        if new == old or old.get('origin') != 'recovered_pascal':
            continue  # other layers are left to the other normalizers and the ordinary prefix check
        keep = {row['va'] for row in new.get('functions', [])}
        _require(new == dict(old, functions=[row for row in old['functions'] if row['va'] in keep]),
                 'A revised Pascal layer may only drop whole rows')
        retired = [row for row in old['functions'] if row['va'] not in keep]
        _require(retired and keep, 'A revised Pascal layer must retire some rows and keep at least one')
        for row in retired:
            key = (old.get('module'), row['va'])
            _require(key in declared, f'Retired row {row["va"]:08X} of {old.get("module")} has no declared revision')
            target, replacement = declared.pop(key)
            proof = replacement.get('link_proof') or {}
            _require(all(replacement.get(k) == row.get(k) for k in SAME) and replacement['va'] == row['va']
                     and proof.get('native_va') == row['va'] and proof.get('size') == row['size']
                     and proof.get('native_sha256') == row['baseline_sha256'],
                     f'Source revision changes the interval at {row["va"]:08X}')
            _require(row['va'] not in result, f'{row["va"]:08X} is retired twice')
            result[row['va']] = (index, target)
    _require(not declared, 'Declared source revisions without a retired row: '
             + ', '.join(f'{va:08X}' for _, va in sorted(declared)))
    return result


def normalize_previous(before, after):
    """Authorize declared source revisions before the ordinary prefix check."""
    revised = retirements(before, after)
    if not revised:
        return before
    layers = list(before['pascal_layers'])
    for index in {index for index, _ in revised.values()}:
        layers[index] = after['pascal_layers'][index]
    return dict(before, pascal_layers=layers)


def revised_entry(before, after, revised, labels):
    """A revised VA's ledger entry: identical but for the proof-source move described in the module docstring."""
    if after is None or before['va'] not in revised:
        return False
    if {k: v for k, v in after.items() if k != 'proof_sources'} != {k: v for k, v in before.items() if k != 'proof_sources'}:
        return False
    index, target = revised[before['va']]
    old, new = set(before['proof_sources']), set(after['proof_sources'])
    return (label(target) in new and old - new <= {label(index)} and new - old <= {label(target)} | set(labels)
            and after['proof_sources'] == sorted(after['proof_sources']))
