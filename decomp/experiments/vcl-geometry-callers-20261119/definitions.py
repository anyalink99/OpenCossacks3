"""Rebind the accepted Classes record-result wrappers to this compiler run."""
from address_link import address_fields
from trial import read, require, v


GEOMETRY_PROOF = v.D / 'experiments/classes-geometry-20261118/proof.json'
WRAPPERS = {'Classes.Rect': 'Types.Rect', 'Classes.Bounds': 'Types.Bounds'}


def geometry(compiled, native, mapped, map_text, pairs):
    archive = read(GEOMETRY_PROOF)
    proof_path = GEOMETRY_PROOF.relative_to(v.ROOT).as_posix()
    ledger = {row['va']: row for row in read(v.ROOT / 'recovery/accepted.json')['functions']}
    bounds = v.code_symbols(map_text, compiled, 'Classes', allow_methods=True)
    type_bounds = v.code_symbols(map_text, compiled, 'Types', allow_methods=True)
    handler, = mapped[1, 'system.@handlefinally']
    for record in archive['functions']:
        symbol, va, size = record['symbol'], record['va'], record['size']
        if symbol not in WRAPPERS:
            continue
        require(ledger[va]['ranges'] == [[va, va + size]] and proof_path in ledger[va]['proof_sources'],
                'Archived Classes wrapper lost accepted ownership')
        baseline = v.image_bytes(native, va, size)
        require(baseline.hex() == record['native'] and v.sha(baseline) == record['native_sha256'], 'Native geometry wrapper changed')
        ca, = mapped[1, symbol.casefold()]
        code, graph = v.s.managed.bounded(compiled, ca, bounds[ca]['upper_bound'], handler)
        require(len(code) == size, 'Incomplete Classes wrapper')
        inner, = [row for row in archive['abi']['retained_dependencies'] if row['symbol'] == WRAPPERS[symbol]]
        target, = mapped[1, inner['symbol'].casefold()]
        actual, target_graph = v.s.managed.bounded(compiled, target, type_bounds[target]['upper_bound'], handler)
        original = v.image_bytes(native, inner['native_va'], inner['size'])
        require(actual == original and v.sha(original) == inner['sha256'] and not inner['graph']['fields'],
                'Types helper body differs from archived relocation-free implementation')
        field, = address_fields(v.decode(code, ca), ca, compiled)
        archived, = [patch for patch in record['patches'] if patch['evidence'] == 'pinned_symbol_binding']
        require(field.kind == 'relative_branch' and field.target == target and
                field.offset == archived['offset'] and inner['native_va'] == archived['native_target'],
                'Geometry helper call identity differs')
        bindings = dict(pairs)
        require(bindings.get(target, inner['native_va']) == inner['native_va'], 'Conflicting Types address binding')
        bindings[target] = inner['native_va']
        patches = v.prove_body(code, ca, compiled, baseline, va, native, bindings, finally_handlers=(0x404D1C,))
        yield ca, va, dict(kind='Complete accepted geometry wrapper replay', proof=proof_path, symbol=symbol,
            compiled=ca, native=va, compiled_graph=graph, native_sha256=record['native_sha256'], patches=patches,
            retained=dict(symbol=inner['symbol'], compiled=target, native=inner['native_va'],
                          graph=target_graph, sha256=inner['sha256'], credit=0))
