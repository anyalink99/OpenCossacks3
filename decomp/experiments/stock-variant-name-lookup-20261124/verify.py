"""Recompile the stock string overload and replay its complete finally graph."""
import argparse
from bisect import bisect_right
from importlib.util import spec_from_file_location, module_from_spec
from pathlib import Path
import sys
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
D, ROOT = HERE.parents[1], HERE.parents[2]
P = D / 'recovered'
sys.path[:0] = [str(ROOT / 'tools'), str(D / 'toolchain/c3')]
from address_link import decode, image_bytes, prove_body, replay_link, sha
import d7_frames_bounds as frames
from recovery_carriers import EXCLUDED, compile_workspace
from recovery_scan_engine import declarations, line_tables, load_image, map_entries, unique_bindings
from recovery_scan_imports import CHECKER, checker
from recovery_scan_inputs import read, names_and_bounds, INDEX, IDR

BIND = D / 'experiments/stock-rtl-variant-bindings-20261124/verify.py'
spec = spec_from_file_location('_stock_variant_bindings', BIND)
prior = module_from_spec(spec)
spec.loader.exec_module(prior)
FINALLY = prior.FINALLY
NUM, VA = 0x4207C4, 0x42087C
SYMBOL = 'c3stockvariants.findcustomvarianttype'
CELLS = {'lvartypes': 0x8FFCE0, 'lvartypesync': 0x8FFCE4, 'cinvalidcustomvarianttype': 0x8F2FEC}


def main():
    if sys.flags.optimize:
        raise RuntimeError('Proofs require assertions')
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    install = parser.parse_args().install
    common = prior.shared()
    common.HERE = HERE
    cases, rootpins = HERE / 'cases.json', HERE / 'root-inputs.json'
    for key, expected in read(rootpins).items():
        path = (ROOT / key).resolve()
        assert path == IDR or path.is_relative_to(ROOT / 'tools')
        assert sha(path.read_bytes()) == expected, key
    targets = read(cases)['targets']
    target, = targets
    assert target == {'va': VA, 'size': 231}
    ledger = read(ROOT / 'recovery/accepted.json')
    accepted = {r['va']: r for r in ledger['functions']}
    manifest_path = P / 'project.json'
    manifest = read(manifest_path)
    history = read(prior.HISTORICAL)
    names, _, spans, starts = names_and_bounds()
    upper = common.verified_targets(targets, manifest, ledger, history, spans, starts, not install)[VA]
    native = load_image()
    seed, = (r for r in manifest['pascal_layers'] if r.get('module') == 'stock-variant-operators-20261121')
    settings = {k: v for k, v in seed.items() if k not in EXCLUDED}
    source, = (P / r['path'] for r in settings['sources'] if r['path'].endswith('C3StockVariants.pas'))
    stock = prior.STOCK / 'Variants.pas'
    assert source.read_bytes() == stock.read_bytes().replace(b'unit Variants;', b'unit C3StockVariants;', 1)
    probe = P / 'pascal-stock-variant-name/VariantNameLookup.dpr'
    sources = [r for r in settings['sources'] if not r['path'].lower().endswith('.dpr')]
    settings.update(source_directory=probe.parent.name, entry_point=probe.name, output_image=probe.stem+'.dll',
                    sources=[*sources, {'path': probe.relative_to(P).as_posix(), 'sha256': sha(probe.read_bytes())}])
    with TemporaryDirectory(prefix='vn-', dir=ROOT / '.local') as temp:
        compiled, mp = compile_workspace(Path(temp) / 'p', settings)
        text = mp.read_text(encoding='latin1')
        entries = map_entries(text, compiled)
        mapped = common.entry_map(entries)
        tops = sorted({a for s in mapped.values() for a in s})
        fin, = mapped['system.@handlefinally']
        numeric, witness = prior.bind_donor(compiled, native, accepted, prior.NUMERIC, NUM,
                                            mapped[SYMBOL], tops, fin)
        ca, = set(mapped[SYMBOL]) - {numeric}
        assert {NUM, VA} <= names['variants.findcustomvarianttype']
        donor, = (r for r in read(prior.NUMERIC)['functions'] if r['va'] == NUM)
        _, fields, _ = frames.bounded(compiled, numeric, tops[bisect_right(tops, numeric)], (fin,))
        by_offset = {f.offset: f for f in fields}
        known = unique_bindings(entries, names)
        known[fin] = FINALLY
        cell_evidence = {}
        for name, native_cell in CELLS.items():
            addr, = {e['address'] for e in entries if e['symbol'].casefold() == 'c3stockvariants.'+name}
            patches = [p for p in donor['patches'] if p['native_target'] == native_cell]
            assert patches and all(p['evidence'] == 'pinned_symbol_binding' and
                                   by_offset[p['offset']].target == addr and by_offset[p['offset']].kind == p['kind']
                                   for p in patches)
            assert known.setdefault(addr, native_cell) == native_cell
            cell_evidence[name] = dict(compiled=addr, native=native_cell, donor_offsets=[p['offset'] for p in patches])
        raw, nf, ng = frames.bounded(native, VA, upper, (FINALLY,))
        code, cf, cg = frames.bounded(compiled, ca, tops[bisect_right(tops, ca)], (fin,))
        assert len(raw) == len(code) == target['size']
        decl = declarations.source_owner(declarations.source_index(source),
                                         line_tables(text, compiled)['c3stockvariants'], SYMBOL, ca, len(code))
        assert decl['declaration'].startswith('function FindCustomVariantType(const TypeName: string;') and decl['parent'] is None
        ci, ni = checker.import_thunks(compiled), checker.import_thunks(native)
        for left, right in zip(cf, nf, strict=True):
            if left.kind == right.kind == 'relative_branch' and not ca <= left.target < ca+len(code):
                api = ci(left.target)
                if api and api == ni(right.target):
                    assert known.setdefault(left.target, right.target) == right.target
        patches = prove_body(code, ca, compiled, raw, VA, native, known, finally_handlers=(FINALLY,))
        link = dict(schema=1, compiled_va=ca, native_va=VA, size=len(raw), native_sha256=sha(raw),
                    compiled_sha256=sha(code), patches=patches, instruction_sizes=[i.size for i in decode(code, ca)],
                    compiled_finally_handlers=[fin])
        assert replay_link(code, ca, compiled, VA, link) == raw
    chunks = history['ranges'][str(VA)]['chunks']
    indexed = sum(c['end']-c['start'] for c in chunks)
    rec = dict(va=VA, size=len(raw), unit='C3StockVariants', name='FindCustomVariantType',
               file_offset=native.get_offset_from_rva(VA-manifest['image_base']), baseline_sha256=sha(raw),
               indexed_bytes=indexed, instructions=len(link['instruction_sizes']), link_proof=link)
    layer = dict(settings, module=HERE.name+'-variants', origin='recovered_pascal', functions=[rec],
                 claim='Delphi 7 string type lookup and complete finally handlers.')
    proof = dict(link, va=VA, symbol=mapped[SYMBOL][ca], source=decl, status='full_pascal_exact',
                 graph=cg, native_graph=ng, native_chunks=chunks, code=code.hex(), native=raw.hex(),
                 indexed_bytes=indexed, outside_index_bytes=len(raw)-indexed, numeric_overload=witness, cells=cell_evidence)
    report = dict(module=HERE.name, functions=[proof], full_native_bytes=len(raw), accepted_count=1,
                  indexed_bytes=indexed, outside_index_bytes=len(raw)-indexed, runtime_tested=False, source_edit_tested=False,
                  pins=dict(binary_sha256=sha(native.__data__), index_sha256=sha(prior.HISTORICAL.read_bytes())))
    inputs = {Path(__file__), BIND, cases, rootpins, prior.COMMON, prior.NUMERIC, prior.HISTORICAL, INDEX, CHECKER,
              source, stock, probe, Path(frames.__file__), D/'experiments/save-replay-38/carrier_compile.py'}
    inputs.update(D/'toolchain/c3'/f'{name}.py' for name in ('address_link','graph_link','library_batch'))
    pins = {p.relative_to(D).as_posix(): sha(p.read_bytes()) for p in inputs}
    current = [r for r in manifest['pascal_layers'] if r.get('module') == layer['module']]
    pp, pi = HERE/'proof.json', HERE/'inputs-sha256.json'
    if install:
        assert not current
        manifest['pascal_layers'].append(layer)
        manifest_path.write_bytes(common.encoded(manifest))
        pp.write_bytes(common.encoded(report))
        pi.write_bytes(common.encoded(pins))
    else:
        assert current == [layer] and pp.read_bytes() == common.encoded(report) and read(pi) == pins
    print(f'{VA:08X} {len(raw)} bytes ({indexed} indexed), {len(patches)} operand fields')


if __name__ == '__main__':
    main()
