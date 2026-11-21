"""Validate the direct MAP-owned calls in the accepted dispatcher and its peers."""
import json
from hashlib import sha256

from d7_switch_link import PROFILE, bounded, replay
from runtime_slots import call


def recover(v, helper, batch, nested, exp, manifest, index, ledger, compiled, native,
            entries, text, idr, selection, known):
    mapped, _ = helper.symbols(entries)
    parents = {row['va']: row for layer in [manifest['pascal'], *manifest['pascal_layers']]
               for row in layer['functions']}
    accepted = {row['va']: row for row in ledger['functions']}
    frozen_path = exp/'delphi-synedit-switch-tables-20261121/proof.json'
    frozen = json.loads(frozen_path.read_bytes())
    stable_parent = next(row for row in frozen['functions'] if row['va'] == 0x8B59C8)
    prior = v.load('_installed_synedit_caller',
                   exp/'delphi-editor-marks-and-socket-lists-20261121/witnesses.py')
    require = helper.require

    def at(symbol):
        value, = mapped[1, symbol.casefold()]
        return value

    def exact_parent(va):
        row = parents[va]
        size = row['size']
        symbol = row.get('map_symbol') or '.'.join((row['unit'], row['name']))
        addr = at(symbol)
        raw = v.image_bytes(native, va, size)
        require(accepted[va]['ranges'] == [[va, va+size]]
                and sha256(raw).hexdigest() == row['baseline_sha256'], 'Different installed parent')
        return addr, size, symbol, row, raw

    parent = 0x8B59C8
    addr, size, symbol, row, raw = exact_parent(parent)
    receipt = row['link_proof']
    require(receipt['cfg_profile'] == PROFILE and stable_parent['va'] == parent
            and stable_parent['native_sha256'] == row['baseline_sha256'], 'Missing dispatcher proof')
    code = v.image_bytes(compiled, addr, size)
    require(replay(code, addr, compiled, parent, receipt) == raw, 'Different dispatcher producer replay')
    left = bounded(compiled, addr, addr+size, receipt['compiled_finally_handlers'])
    right = bounded(native, parent, parent+size, receipt['native_finally_handlers'])
    require(left[1] == right[1] == receipt['native_graph'], 'Different dispatcher control flow')

    def direct_pair(ca, va, off, a, b):
        return (a.relative and b.relative and a.kind == b.kind == 'relative_branch'
                and call(compiled, ca+off-1) == a.target and call(native, va+off-1) == b.target)

    caller = {a.offset: (a,b) for a,b in zip(left[3], right[3])}
    owners = {}
    peers = {
        0x8b557c: (0x8b5574, 3, 'SynEdit.TCustomSynEdit.EnsureCursorPosVisibleEx'),
        0x8a6b18: (0x8a6994, 29, 'SynEditTextBuffer.TSynEditUndoList.Clear'),
        0x8bb658: (0x8bbf40, 22, 'SynEdit.TCustomSynEdit.SetModified'),
    }
    for va, (base, offset, label) in peers.items():
        ca, extent, scope, _, _ = exact_parent(base)
        a,b = prior.paired_fields(v, compiled, native, ca, base, extent)[offset]
        require(direct_pair(ca, base, offset, a, b) and (a.target,b.target) == (at(label),va),
                'Different call in ' + scope)
        known[a.target][va].append(dict(kind='direct_call_from_accepted_pascal', parent=base,
                                        symbol=label, offset=offset))

    for candidate in selection['candidates']:
        va = candidate['va']
        base, offset, kind, name = candidate['anchor']
        ca = at(name)
        a,b = caller[offset]
        require(base == parent and kind == 'relative_branch' and direct_pair(addr,parent,offset,a,b)
                and (a.target,b.target) == (ca,va), 'Different dispatcher target for ' + name)
        evidence = dict(kind='direct_call_from_accepted_synedit_dispatcher', parent=parent,
                        symbol=name, offset=offset, parent_native_sha256=row['baseline_sha256'])
        owners[va] = (ca,evidence)
    return owners
