"""Source revision v3: v2 plus a revision that retires every row of an earlier Pascal layer (owner decision 2026-12-04).

Version 2 (tools/recovery_source_revision_v2.py, SHA-pinned below and executed from its verified bytes, unchanged; it
pins v1's code itself) runs v1's transition check, in which a revised earlier layer "must retire some rows and keep at
least one". Owner decision Q-ANONI3 (wave 13, 2026-12-04 16:20) admits exactly one more case: a source revision may
retire ALL rows of a published (BASE) ``recovered_pascal`` layer. Such a layer is *fully retired*: it stays in place
with no rows (as an absorbed layer of tools/recovery_source_absorption.py does), so the ledger labels
``recovered/project.json:setN`` keep their positions; its sources stay as frozen history.

A BASE layer counts as fully retired when the candidate layer at its index equals the BASE layer with ``functions``
emptied (nothing else of it changes) and the BASE layer had rows. Each of its rows must then satisfy every per-row
condition v1 puts on a retired row:

- exactly one declaration ``{"module": <its module>, "va": <VA>}`` in the ``source_revision`` of a layer the candidate
  appends; that layer is ``recovered_pascal`` and installs the VA again with an identical interval: same VA, size,
  indexed_bytes, file_offset, baseline_sha256 and a link proof replaying to that native hash (native_va, size,
  native_sha256 = the BASE row's baseline_sha256);
- the module names exactly one layer of BASE and of the candidate (a declaration is addressed by module and VA);
- a row of a fully retired layer is not passed on by a v2 link in the same transition (one revision per transition).

v2 (hence v1, unchanged) then checks the rest of the transition on a view of the candidate in which every fully retired
layer is shown as in BASE and its declarations are removed from their revision layers (a revision layer left without
declarations loses ``source_revision``). Every other declaration, link and earlier layer gets v2's/v1's own checks,
including "keep at least one row" for a layer that is only partly revised; as in v1 whenever a revision is
declared, no other earlier ``recovered_pascal`` layer may change without a declared revision. ``retirements`` returns v2's map plus
{VA: (fully retired layer index, declaring layer index)}; the ledger rule (``revised_entry``, v1's code) therefore
requires the declaring layer's label for each such VA. Without a fully retired layer every function returns exactly
what v2 returns.
"""
import copy
import hashlib
from pathlib import Path
import types

HERE = Path(__file__).resolve().parent
V2_PATH = HERE / 'recovery_source_revision_v2.py'
V2_SHA256 = '7a596bfe6867f489156637b374a016a11b0df91ac9ff19b5140bfd43f21a026c'


def _load_v2():
    data = V2_PATH.read_bytes()
    if hashlib.sha256(data).hexdigest() != V2_SHA256:
        raise ValueError('Pinned source revision v2 changed: tools/recovery_source_revision_v2.py')
    module = types.ModuleType('_recovery_source_revision_v2_pinned')
    module.__file__ = str(V2_PATH)
    exec(compile(data, str(V2_PATH), 'exec'), module.__dict__)
    return module


v2 = _load_v2()
v1 = v2.v1
VERSION = 3
FIELD = v2.FIELD
SAME = v2.SAME
label = v2.label
revised_entry = v2.revised_entry
links = v2.links
_require = v2._require


def fully_retired(before, after):
    """Indices of BASE recovered_pascal layers that had rows and that the candidate keeps with no rows and otherwise
    unchanged."""
    previous, current = before.get('pascal_layers', []), after.get('pascal_layers', [])
    if len(current) < len(previous):
        return []
    result = []
    for index, old in enumerate(previous):
        new = current[index]
        if (old.get('origin') == 'recovered_pascal' and old.get('functions') and new != old
                and new.get('functions') == [] and new == dict(old, functions=[])):
            result.append(index)
    return result


def view(before, after):
    """(candidate with every fully retired layer shown as in BASE and its declarations removed,
    {va: (fully retired layer index, declaring layer index)}) after checking every per-row condition."""
    indices = fully_retired(before, after)
    if not indices:
        return after, {}
    previous, current = before['pascal_layers'], after['pascal_layers']
    layers = [copy.deepcopy(layer) for layer in current]
    owners = {}
    for index in indices:
        module = previous[index].get('module')
        _require(isinstance(module, str) and sum(q.get('module') == module for q in previous) == 1
                 and sum(q.get('module') == module for q in current) == 1,
                 f'Fully retired layer {module} is not one addressable layer')
        for row in previous[index]['functions']:
            _require((module, row['va']) not in owners, f'Duplicate row {row["va"]:08X} in {module}')
            owners[(module, row['va'])] = (index, row)
    found = {}
    for target in range(len(previous), len(current)):
        layer = current[target]
        declaration = layer.get(FIELD)
        if not isinstance(declaration, dict) or not isinstance(declaration.get('retires'), list):
            continue  # v1 validates every other declaration on the view
        keep = []
        for item in declaration['retires']:
            key = (item.get('module'), item.get('va')) if isinstance(item, dict) else None
            if key not in owners:
                keep.append(item)
                continue
            _require(set(item) == {'module', 'va'} and isinstance(item['va'], int), 'Invalid source_revision entry')
            _require(layer.get('origin') == 'recovered_pascal', 'A source revision layer must be recovered_pascal')
            _require(key not in found, f'Retirement of {item["va"]:08X} declared twice')
            index, old = owners[key]
            rows = [row for row in layer.get('functions', []) if row['va'] == old['va']]
            _require(len(rows) == 1, f'Source revision does not install {old["va"]:08X}')
            new = rows[0]
            proof = new.get('link_proof') or {}
            _require(all(new.get(k) == old.get(k) for k in SAME) and proof.get('native_va') == old['va']
                     and proof.get('size') == old['size'] and proof.get('native_sha256') == old['baseline_sha256'],
                     f'Source revision changes the interval at {old["va"]:08X}')
            found[key] = (index, target)
        if len(keep) != len(declaration['retires']):
            if keep:
                layers[target][FIELD] = dict(declaration, retires=keep)
            else:
                del layers[target][FIELD]
    missing = sorted(set(owners) - set(found), key=lambda key: key[1])
    _require(not missing, 'Retired row without a declared revision: '
             + ', '.join(f'{module} {va:08X}' for module, va in missing))
    for _, earlier, va in v2.links(before, after):
        _require(all(target != earlier or v != va for (_, v), (_, target) in found.items()),
                 f'Row {va:08X} of a fully retired layer is revised twice in one transition')
    for index in indices:
        layers[index] = previous[index]
    return dict(after, pascal_layers=layers), {va: value for (_, va), value in found.items()}


def retirements(before, after):
    """v2's {va: (earlier layer index, revision layer index)} plus the rows of every fully retired layer."""
    collapsed, full = view(before, after)
    result = v2.retirements(before, collapsed)
    if not full:
        return result
    sources = {index for index, _ in result.values()} | {index for index, _ in full.values()}
    for index, old in enumerate(before['pascal_layers']):
        # as v1 does whenever a transition declares a revision: no other earlier Pascal layer changes undeclared
        _require(index in sources or old.get('origin') != 'recovered_pascal' or after['pascal_layers'][index] == old,
                 f'Earlier Pascal layer {old.get("module")} changes without a declared revision')
    for va, value in full.items():
        _require(va not in result, f'{va:08X} is retired twice')
        result[va] = value
    return result


def normalize_previous(before, after):
    """v2's normalizer with the v3 retirements (authorize declared source revisions before the ordinary prefix check)."""
    revised = retirements(before, after)
    if not revised:
        return before
    layers = list(before['pascal_layers'])
    for index in {index for index, _ in revised.values()}:
        layers[index] = after['pascal_layers'][index]
    return dict(before, pascal_layers=layers)
