"""Source revision v2: v1 plus chained revisions inside one unpublished transition (owner decision 2026-12-03).

Version 1 (tools/recovery_source_revision.py, SHA-pinned below and executed from its verified bytes, unchanged) checks a
transition BASE -> candidate: every layer the candidate appends that declares ``source_revision`` must install every row
it retires, and an earlier (BASE) layer may only drop declared rows. A row revised twice inside one transition cannot
satisfy that: when a later revision retires it from an earlier revision layer that is itself new in the transition (not
yet published), the earlier layer no longer installs it.

Version 2 resolves such chains and then runs v1 unchanged:

- a *link* is a declaration ``{"module": M, "va": V}`` of an appended revision layer L where M names an appended layer of
  the same transition that precedes L. M must be a revision layer that itself declares the retirement of V, must no
  longer install V and must keep at least one row; L must install V or pass it on by a further link. Each (M, V) is
  linked at most once, and a link never names a BASE (published) layer: retiring from a published layer is v1's
  ordinary revision, with all of v1's conditions;
- v1 then checks the transition on a view of the candidate in which every chained row is installed again in the layer
  that first revised it (the row of the last layer of its chain, so v1 compares that row's interval with the BASE row:
  same VA, size, indexed_bytes, file_offset, baseline_sha256 and a link proof replaying to that native hash) and every
  link is removed from its layer (a layer left without declarations loses ``source_revision``). Every other
  declaration, the prefix rule for BASE layers and the at-least-one-row rule are v1's own code;
- ``retirements`` returns v1's map with each chained VA pointing at the last layer of its chain, so the ledger rule
  (``revised_entry``, v1's code) requires the label of the layer that now installs the row.

Without links every function returns exactly what v1 returns. The record of the chain (each link is its own recorded
revision, and the earlier layer may change only at that revision's commit, by exactly the linked rows) is checked by
tools/recovery_source_revision_history_v2.py.
"""
import copy
import hashlib
from pathlib import Path
import types

HERE = Path(__file__).resolve().parent
V1_PATH = HERE / 'recovery_source_revision.py'
V1_SHA256 = '4dbfba31b830c821ed8f374feb04ae1644be013884e7d0b501108b9d17c65496'


def _load_v1():
    data = V1_PATH.read_bytes()
    if hashlib.sha256(data).hexdigest() != V1_SHA256:
        raise ValueError('Pinned source revision v1 changed: tools/recovery_source_revision.py')
    module = types.ModuleType('_recovery_source_revision_v1_pinned')
    module.__file__ = str(V1_PATH)
    exec(compile(data, str(V1_PATH), 'exec'), module.__dict__)
    return module


v1 = _load_v1()
VERSION = 2
FIELD = v1.FIELD
SAME = v1.SAME
label = v1.label
revised_entry = v1.revised_entry
_require = v1._require


def links(before, after):
    """[(index of the linking layer, index of the earlier appended layer, va)] of every chained retirement."""
    previous, current = before.get('pascal_layers', []), after.get('pascal_layers', [])
    if len(current) < len(previous):
        return []
    appended = {layer.get('module'): len(previous) + offset
                for offset, layer in enumerate(current[len(previous):])}
    _require(len(appended) == len(current) - len(previous), 'Ambiguous appended layer module')
    published = {layer.get('module') for layer in previous}
    result, seen = [], set()
    for index in range(len(previous), len(current)):
        layer = current[index]
        if FIELD not in layer or not isinstance(layer[FIELD], dict):
            continue
        for item in layer[FIELD].get('retires') or []:
            if not isinstance(item, dict) or item.get('module') not in appended:
                continue  # a BASE layer (or an invalid entry): v1 decides
            module, va = item['module'], item.get('va')
            _require(module not in published, f'Chained revision names a published layer {module}')
            earlier = appended[module]
            _require(earlier < index, f'Chained revision of {va:08X} names a later layer {module}')
            source = current[earlier]
            declared = (source.get(FIELD) or {}).get('retires') or []
            _require(source.get('origin') == 'recovered_pascal' and any(e.get('va') == va for e in declared),
                     f'Chained revision of {va:08X}: {module} did not revise it')
            _require(all(row['va'] != va for row in source.get('functions', [])),
                     f'Chained revision of {va:08X}: {module} still installs it')
            _require(source.get('functions'), f'Chained revision empties {module}')
            _require((module, va) not in seen, f'Chained revision of {va:08X} from {module} declared twice')
            seen.add((module, va))
            result.append((index, earlier, va))
    return result


def view(before, after):
    """(candidate with every chain collapsed into its first revision layer, {va: last layer of its chain})."""
    chained = links(before, after)
    if not chained:
        return after, {}
    layers = [copy.deepcopy(layer) for layer in after['pascal_layers']]
    holder = {}
    for index, earlier, va in chained:
        holder[(earlier, va)] = index
    final = {}
    for index, earlier, va in chained:
        if any(e == index and v == va for e, v in holder):
            continue  # passed on again: the chain ends further on
        last = index
        start = earlier
        while True:
            back = [e for (e, v), target in holder.items() if target == start and v == va]
            if not back:
                break
            start = back[0]
        rows = [row for row in after['pascal_layers'][last]['functions'] if row['va'] == va]
        _require(len(rows) == 1, f'Chained revision of {va:08X}: {after["pascal_layers"][last].get("module")} does '
                 'not install it')
        final[va] = (start, last)
    for (earlier, va), index in holder.items():
        layer = layers[index]
        layer['functions'] = [row for row in layer['functions'] if row['va'] != va]
        retires = [e for e in layer[FIELD]['retires'] if not (e.get('module') == after['pascal_layers'][earlier]
                                                               .get('module') and e.get('va') == va)]
        if retires:
            layer[FIELD] = dict(layer[FIELD], retires=retires)
        else:
            del layer[FIELD]
    for va, (start, last) in final.items():
        row, = [r for r in after['pascal_layers'][last]['functions'] if r['va'] == va]
        layers[start]['functions'] = layers[start]['functions'] + [copy.deepcopy(row)]
    return dict(after, pascal_layers=layers), {va: last for va, (start, last) in final.items()}


def retirements(before, after):
    """v1's {va: (earlier layer index, revision layer index)}, chains resolved to the layer that now installs the row."""
    collapsed, final = view(before, after)
    result = v1.retirements(before, collapsed)
    for va, last in final.items():
        _require(va in result, f'Chained revision of {va:08X} retires no published row')
        result[va] = (result[va][0], last)
    return result


def normalize_previous(before, after):
    """v1's normalizer with the v2 retirements (authorize declared source revisions before the ordinary prefix check)."""
    revised = retirements(before, after)
    if not revised:
        return before
    layers = list(before['pascal_layers'])
    for index in {index for index, _ in revised.values()}:
        layers[index] = after['pascal_layers'][index]
    return dict(before, pascal_layers=layers)
