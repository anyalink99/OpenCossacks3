"""Replay the accepted component notification from this compiler carrier."""
from address_link import address_fields
from trial import read, require, v


NOTIFICATION_PROOF = v.D / 'experiments/action-family-20261118/proof.json'
SYMBOL = 'Classes.TComponent.FreeNotification'
NATIVE = 0x42E490


def notification(compiled, native, mapped, idr, map_text, pairs):
    compiled_start, = mapped[1, SYMBOL.casefold()]
    ledger, = [r for r in read(v.ROOT / 'recovery/accepted.json')['functions'] if r['va'] == NATIVE]
    path = NOTIFICATION_PROOF.relative_to(v.ROOT).as_posix()
    record, = [r for r in read(NOTIFICATION_PROOF)['functions'] if r['va'] == NATIVE]
    require(record['symbol'] == SYMBOL and record['status'] == 'full_pascal_exact' and
            ledger['ranges'] == [[NATIVE, NATIVE + record['size']]] and path in ledger['proof_sources'],
            'Missing accepted FreeNotification body')
    baseline = v.image_bytes(native, NATIVE, record['size'])
    require(v.sha(baseline) == record['native_sha256'] and baseline.hex() == record['native'],
            'Archived native FreeNotification bytes differ')
    bounds = v.code_symbols(map_text, compiled, 'Classes', allow_methods=True)
    handler, = mapped[1, 'system.@handlefinally']
    current, current_graph = v.s.managed.bounded(compiled, compiled_start, bounds[compiled_start]['upper_bound'], handler)
    require(len(current) == record['size'], 'Unexpected FreeNotification compiler extent')
    current_fields = {f.offset: f for f in address_fields(v.decode(current, compiled_start), compiled_start, compiled)}
    bindings = dict(pairs)
    checks = {}
    for patch in record['patches']:
        if patch['evidence'] != 'pinned_symbol_binding':
            continue
        field = current_fields[patch['offset']]
        ca, va = field.target, patch['native_target']
        require(field.kind == patch['kind'] and field.width == patch['width'], 'Notification operand role changed')
        if field.kind == 'image_memory':
            evidence = v.scene.class_cell(compiled, ca, native, va)
            require(evidence and evidence['compiled_class']['name'] == evidence['native_class']['name'] == 'TList'
                    and evidence['compiled_class']['instance_size'] == evidence['native_class']['instance_size'] == 16,
                    'Notification list constructor uses a different class')
        else:
            names = ['system.tobject.create', 'classes.tlist.indexof', 'classes.tlist.add']
            name, = [name for name in names if mapped[1, name] == {ca} and idr[name] == {va}]
            evidence = dict(kind='unique MAP and IDR runtime call', symbol=name, compiled=ca, native=va)
        require(bindings.get(ca, va) == va, 'Conflicting notification runtime operand')
        bindings[ca], checks[field.offset] = va, evidence
    patches = v.prove_body(current, compiled_start, compiled, baseline, NATIVE, native, bindings,
                           finally_handlers=(0x404D1C,))
    return compiled_start, NATIVE, dict(kind='accepted FreeNotification replay', path=path,
        compiled_sha256=v.sha(current), native_sha256=record['native_sha256'], compiled_graph=current_graph,
        compiled=compiled_start, native=NATIVE, patches=patches, runtime_operands=checks)
