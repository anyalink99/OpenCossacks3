"""Replace nine stock-DCU Variants slots with proved Pascal from C3StockVariants.pas.

Uses the general DCU retirement rule (tools/recovery_dcu_retirement.py): each retired
stock row is replaced at the identical interval by a freshly proved Pascal body.
    python decomp/experiments/variants-dcu-slots-20261122/verify.py [--install]
"""
import argparse
import importlib.util
import tempfile
from pathlib import Path

HERE = Path(__file__).resolve().parent
EXP = HERE.parent
_spec = importlib.util.spec_from_file_location('_variants_remainder', EXP / 'variants-pascal-remainder-20261122/verify.py')
vr = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(vr)
from address_link import prove_body, replay_link, decode  # noqa: E402
from recovery_dcu_retirement import exchange  # noqa: E402

ROOT, PROJECT, base, read, digest = vr.ROOT, vr.PROJECT, vr.base, vr.read, vr.digest
STOCK = 'pascal-stock-rtl'
SCAFFOLD_PROBE = 'TCustomVariantType._AddRef'   # constant-result stub: must stay zero-credit DCU


def run(install, refresh=False):
    native = base.engine.load_image()
    project = read(PROJECT / 'project.json')
    layers = project['pascal_layers']
    stock_index, = [i for i, l in enumerate(layers) if l.get('source_directory') == STOCK]
    stock = layers[stock_index]
    cases = read(HERE / 'cases.json')
    targets = {c['va'] for c in cases}
    mine = [l for l in layers if l.get('module') == HERE.name]
    if install:
        assert not mine and not (HERE / 'proof.json').exists()
        rows = {f['va']: f for f in stock['functions'] if f['va'] in targets}
    else:
        assert len(mine) == 1 and not any(f['va'] in targets for f in stock['functions'])
        old = read(ROOT / 'decomp/experiments/variants-dcu-slots-20261122/retired.json')
        rows = {r['va']: r for r in old}
    assert rows.keys() == targets
    template, = [l for l in layers if l.get('module') == vr.STOCK_DIR.name]
    seed, = [l for l in layers if l.get('module') == 'remainder-seven-20261121']
    layer = vr.recipe(seed, vr.stock.SLUG, 'VariantOperationProbe.dpr', [vr.DPR])
    assert layer == {k: v for k, v in template.items() if k not in ('module', 'functions', 'claim')}
    index = read(ROOT / 'decomp/reference/native_ranges.json')
    ref = (HERE / 'proof.json').relative_to(ROOT).as_posix()
    occupied = [(f['va'], f['va'] + f['size']) for l in [project['pascal'], *layers] if l.get('module') != HERE.name
                for f in l['functions'] if f['va'] not in targets]
    occupied.extend((a, b) for r in read(ROOT / 'recovery/accepted.json')['functions']
                    if ref not in r['proof_sources'] for a, b in r['ranges'])
    nh = tuple(vr.native_finally_handlers(native))
    results, installations = [], []
    with tempfile.TemporaryDirectory(prefix='vd', dir=ROOT / '.local') as temp:
        work = Path(temp) / 'p'
        compiled, text = base.shared.compile_owned(base.helper, work, layer)
        entries = base.map_entries(text, compiled)
        mapped = base.MapBounds(text, compiled, entries).for_unit(vr.UNIT.lower())
        lines = base.engine.line_tables(text, compiled)[vr.UNIT.lower()]
        syntax = base.engine.declarations.source_index(work / vr.SOURCE)
        symbols = {}
        for r in entries:
            symbols.setdefault(r['symbol'].lower(), set()).add(r['address'])
        handler, = symbols['system.@handlefinally']
        _, known, anchors = vr.stock.setup(compiled, native, entries)
        known = dict(known)
        known[handler] = nh[0]
        spans, data_evidence = vr.data_bindings(compiled, native, entries, symbols)
        cast, cast_evidence = vr.accepted_overload(compiled, native, symbols)
        known[cast] = vr.VARCAST
        stub, = [a for a, m in mapped.items() if m['name'].casefold() == SCAFFOLD_PROBE.casefold()]
        try:
            base.engine.declarations.source_owner(syntax, lines, (vr.UNIT + '.' + SCAFFOLD_PROBE).lower(), stub, 10)
        except Exception as error:  # the shared declaration checker must refuse constant stubs
            assert 'scaffold' in str(error), error
        else:
            raise AssertionError('constant-result stub was not refused')
        for case in cases:
            va, method = case['va'], case['method']
            row = rows[va]
            label = vr.UNIT + '.' + method
            assert row['map_symbol'] == 'Variants.' + method and row['size'] == case['size']
            chunks = [(c['start'], c['end']) for c in index['ranges'][str(va)]['chunks']]
            assert chunks == [(va, va + row['size'])], label
            assert not any(a < va + row['size'] and va < b for a, b in occupied), label
            ca, = [a for a, m in mapped.items() if m['name'].casefold() == method.casefold()]
            cap = mapped[ca]['upper_bound']
            code, _ = base.bounded_body(compiled, ca, cap, profile='recovery', finally_handlers=(handler,))
            raw, _ = base.bounded_body(native, va, va + row['size'], profile='recovery', finally_handlers=nh)
            assert len(code) == len(raw) == row['size'] and digest(raw) == row['baseline_sha256'], label
            source = base.engine.declarations.source_owner(syntax, lines, label.lower(), ca, len(code))
            assert source['declaration'] == case['declaration'], source
            patches = prove_body(code, ca, compiled, raw, va, native, known, spans=spans, finally_handlers=nh)
            instructions = decode(code, ca)
            result = dict(va=va, compiled_va=ca, size=len(raw), symbol=label, map_symbol=label, name=method,
                          profile='ordinary', native_chunks=[dict(start=va, end=va + len(raw))],
                          indexed_bytes=len(raw), outside_index_bytes=0, code=code.hex(), native=raw.hex(),
                          compiled_sha256=digest(code), native_sha256=digest(raw),
                          instruction_sizes=[i.size for i in instructions], patches=patches,
                          graph=None, native_graph=None,
                          compiled_finally_handlers=[handler] if any(p['native_target'] == nh[0] for p in patches) else [],
                          source=dict(source, path=vr.SOURCE), status='full_pascal_exact', retired_dcu_row=row)
            proof = vr.link_proof(result)
            assert replay_link(code, ca, compiled, va, proof) == raw
            results.append(result)
            installations.append(dict(unit=vr.UNIT, name=method, map_symbol=label, va=va, size=len(raw),
                                      indexed_bytes=len(raw), baseline_sha256=row['baseline_sha256'],
                                      file_offset=row['file_offset'], instructions=len(instructions), link_proof=proof))
            print('proved', hex(va), len(raw), label, flush=True)
    layer.update(module=HERE.name, functions=installations,
                 claim='Editable source replacing stock DCU slots at identical intervals; fresh MAP/CFG and strict replay.')
    retained = dict(stock, functions=[f for f in stock['functions'] if f['va'] not in targets])
    if install:
        assert [r['va'] for r in exchange(stock, retained, [layer])] == sorted(targets, key=[f['va'] for f in stock['functions']].index)
    total = sum(r['size'] for r in results)
    report = dict(module=HERE.name, accepted_count=len(results), full_native_bytes=total, indexed_bytes=total,
                  outside_index_bytes=0, functions=results, anchors=anchors, data_bindings=data_evidence,
                  overload_bindings=[cast_evidence], retirement=dict(rule='recovery_dcu_retirement', version=1,
                  stock_layer=STOCK, retired=sorted(targets), excluded_scaffold=SCAFFOLD_PROBE),
                  pins=dict(binary_sha256=vr.BASELINE, index_sha256=digest((ROOT / 'decomp/reference/native_ranges.json').read_bytes())),
                  source_edit_completed=False, runtime_tested=False)
    pins = {p.relative_to(ROOT).as_posix(): digest(p.read_bytes()) for p in (
        Path(__file__), HERE / 'cases.json', EXP / 'variants-pascal-remainder-20261122/verify.py',
        ROOT / 'tools/recovery_dcu_retirement.py', ROOT / 'tools/recovery_sysutils_transition.py', *vr.CHECKED)}
    pins.update({'decomp/recovered/' + s['path']: s['sha256'] for s in layer['sources']})
    if install:
        layers[stock_index] = retained
        layers.append(layer)
        (PROJECT / 'project.json').write_bytes(base.v.ENC(project))
        (HERE / 'retired.json').write_bytes(base.encode([rows[c['va']] for c in cases]))
        (HERE / 'proof.json').write_bytes(base.encode(report))
        (HERE / 'inputs-sha256.json').write_bytes(base.encode(pins))
    else:
        assert mine == [layer]
        assert report == read(HERE / 'proof.json')
        if refresh:   # inputs changed without changing the proof: record their current digests
            (HERE / 'inputs-sha256.json').write_bytes(base.encode(pins))
        assert pins == read(HERE / 'inputs-sha256.json')
    print('Fresh source bytes', total, flush=True)


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--install', action='store_true')
    parser.add_argument('--refresh-pins', action='store_true')
    options = parser.parse_args()
    run(options.install, options.refresh_pins)
