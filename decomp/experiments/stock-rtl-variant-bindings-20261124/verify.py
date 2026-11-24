"""Fresh stock Variants and SysUtils proofs with independently identified call targets."""
import argparse
from bisect import bisect_right
from collections import defaultdict
from importlib.util import module_from_spec, spec_from_file_location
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
from recovery_dcu_retirement import exchange
from recovery_osw_bindings import class_header_bindings
from recovery_scan_anchors import mask
from recovery_scan_engine import declarations, line_tables, load_image, map_entries, unique_bindings
from recovery_scan_imports import CHECKER, checker as imports
from recovery_scan_inputs import IDR, INDEX, names_and_bounds, read

COMMON = D / 'experiments/stock-d7-paired-abi-20261124/verify.py'
NUMERIC = D / 'experiments/fast-script-98af/proof.json'
ARRAY = D / 'experiments/variants-array-info-owner-20261121/proof.json'
HISTORICAL = D / 'reference/native_ranges.json'
STOCK = D / 'reference/delphi7/Source/Rtl/Sys'
FINALLY = 0x404D1C
RETIRED = {0x4127E0, 0x420358}


def shared():
    spec = spec_from_file_location('_rtl_binding_shared', COMMON)
    module = module_from_spec(spec)
    spec.loader.exec_module(module)
    module.HERE = HERE
    return module


def bind_donor(compiled, native, ledger, path, va, choices, tops, fin, *, recursive=False):
    donor, = (r for r in read(path)['functions'] if r['va'] == va)
    extent = donor['size']
    assert ledger[va]['ranges'] == [[va, va + extent]]
    assert sha(image_bytes(native, va, extent)) == donor['native_sha256']
    matches = []
    for ca in choices:
        try:
            code, *_ = frames.bounded(compiled, ca, tops[bisect_right(tops, ca)], (fin,))
        except ValueError:
            continue
        if len(code) == extent and mask(compiled, ca, extent) == mask(native, va, extent):
            matches.append((ca, code))
    (ca, code), = matches
    if recursive:
        raw, *_ = frames.bounded(native, va, va + extent, (FINALLY,))
        assert len(raw) == extent
        patches = prove_body(code, ca, compiled, raw, va, native, {})
        assert patches and all(p['evidence'] == 'same_internal_instruction' for p in patches)
    return ca, dict(native=va, size=extent, compiled=ca, donor=path.relative_to(ROOT).as_posix(),
                    native_sha256=donor['native_sha256'])


def main():
    if sys.flags.optimize:
        raise RuntimeError('Proofs require assertions')
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    args = parser.parse_args()
    cases, root_inputs = HERE / 'cases.json', HERE / 'root-inputs.json'
    for name, digest in read(root_inputs).items():
        path = (ROOT / name).resolve()
        assert path == IDR or path.is_relative_to(ROOT / 'tools')
        assert sha(path.read_bytes()) == digest, name
    rows = read(cases)['targets']
    base = shared()
    manifest_path = P / 'project.json'
    manifest = read(manifest_path)
    ledger = read(ROOT / 'recovery/accepted.json')
    accepted = {r['va']: r for r in ledger['functions']}
    history = read(HISTORICAL)
    names, _, spans, starts = names_and_bounds()
    retirements = []
    layers = list(manifest['pascal_layers'])
    for i, layer in enumerate(layers):
        if layer.get('origin') != 'stock_dcu':
            continue
        kept = [f for f in layer['functions'] if f['va'] not in RETIRED]
        if kept != layer['functions']:
            kept_layer = dict(layer, functions=kept)
            layers[i] = kept_layer
            retirements.append((layer, kept_layer))
    removed = {f['va'] for old, new in retirements for f in old['functions'] if f not in new['functions']}
    assert removed == (RETIRED if args.install else set())
    uppers = base.verified_targets(rows, dict(manifest, pascal_layers=layers), ledger,
                                  history, spans, starts, not args.install)
    native = load_image()
    native_import = imports.import_thunks(native)
    mapped_names = names | {'c3stock' + k: v for k, v in names.items() if k.startswith('variants.')}
    mapped_names.update({'c3stockvariants._' + k.split('.@', 1)[1]: v
                         for k, v in names.items() if k.startswith('variants.@') and len(v) == 1})
    grouped = defaultdict(list)
    for row in rows:
        grouped[row['seed']].append(row)
    additions, proofs = [], []
    proof_inputs = {Path(__file__), cases, root_inputs, COMMON, NUMERIC, ARRAY, HISTORICAL, INDEX,
                    STOCK / 'SysUtils.pas', STOCK / 'Variants.pas', Path(frames.__file__), CHECKER,
                    D / 'experiments/rtl-probe123-batch-20261120/verify.py',
                    D / 'experiments/save-replay-38/carrier_compile.py'}
    proof_inputs.update(D / 'toolchain/c3' / f'{n}.py' for n in ('address_link', 'graph_link', 'library_batch'))

    with TemporaryDirectory(prefix='vb-', dir=ROOT / '.local') as temp:
        for i, (seed, targets) in enumerate(grouped.items()):
            layer, = (q for q in manifest['pascal_layers'] if q.get('module') == seed)
            settings = {k: v for k, v in layer.items() if k not in EXCLUDED}
            proof_inputs.update(P / p['path'] for p in settings['sources'])
            rebuilt, mp = compile_workspace(Path(temp) / str(i), settings)
            text = mp.read_text(encoding='latin1')
            entries = map_entries(text, rebuilt)
            mapped = base.entry_map(entries)
            tops = sorted({a for v in mapped.values() for a in v})
            fin, = mapped['system.@handlefinally']
            bound = class_header_bindings(rebuilt, native)[0]
            bound.update(unique_bindings(entries, mapped_names))
            bound[fin] = FINALLY
            ci = imports.import_thunks(rebuilt)
            lines = line_tables(text, rebuilt)
            witness = {}
            picked = {r['va'] for r in targets}
            if picked & {0x41D0E8, 0x41D7C4}:
                ca, rec = bind_donor(rebuilt, native, accepted, NUMERIC, 0x4207C4,
                                     mapped['c3stockvariants.findcustomvarianttype'], tops, fin)
                bound[ca], witness[ca] = 0x4207C4, rec
            if 0x4204D4 in picked:
                ca, rec = bind_donor(rebuilt, native, accepted, ARRAY, 0x420488,
                                     mapped['c3stockvariants.getvardataarrayinfo'], tops, fin, recursive=True)
                bound[ca], witness[ca] = 0x420488, rec
            records = []
            for row in targets:
                symbol, va, size = row['symbol'], row['va'], row['size']
                unit = symbol.partition('.')[0]
                assert va in mapped_names[symbol]
                source, = (P / q['path'] for q in settings['sources'] if Path(q['path']).name.lower() == unit + '.pas')
                stock = (STOCK / ('SysUtils.pas' if unit == 'sysutils' else 'Variants.pas')).read_bytes()
                if unit != 'sysutils':
                    stock = stock.replace(b'unit Variants;', b'unit C3StockVariants;', 1)
                assert source.read_bytes() == stock
                parsed = declarations.source_index(source)
                raw, nf, ng = frames.bounded(native, va, uppers[va], (FINALLY,))
                assert len(raw) == size
                hits = []
                for a in mapped[symbol]:
                    code, cf, cg = frames.bounded(rebuilt, a, tops[bisect_right(tops, a)], (fin,))
                    if len(code) != size:
                        continue
                    owner = declarations.source_owner(parsed, lines[unit], symbol, a, size)
                    if owner['declaration'] == row['declaration'] and owner['parent'] is None:
                        hits.append((a, code, cf, cg, owner))
                (ca, code, cf, cg, owner), = hits
                local = dict(bound)
                for left, right in zip(cf, nf, strict=True):
                    if left.kind == right.kind == 'relative_branch' and not ca <= left.target < ca + size:
                        api = ci(left.target)
                        if api and api == native_import(right.target):
                            assert local.setdefault(left.target, right.target) == right.target
                patches = prove_body(code, ca, rebuilt, raw, va, native, local, finally_handlers=(FINALLY,))
                link = dict(schema=1, compiled_va=ca, native_va=va, size=size,
                            native_sha256=sha(raw), compiled_sha256=sha(code), patches=patches,
                            instruction_sizes=[j.size for j in decode(code, ca)], compiled_finally_handlers=[fin])
                assert replay_link(code, ca, rebuilt, va, link) == raw
                label = mapped[symbol][ca]
                chunks = history['ranges'][str(va)]['chunks']
                indexed = sum(q['end'] - q['start'] for q in chunks)
                record = dict(va=va, size=size, unit=unit, name=label.partition('.')[2], indexed_bytes=indexed,
                              baseline_sha256=link['native_sha256'], link_proof=link,
                              instructions=len(link['instruction_sizes']),
                              file_offset=native.get_offset_from_rva(va - manifest['image_base']))
                if len(mapped[symbol]) == 1:
                    record['map_symbol'] = label
                records.append(record)
                proofs.append(dict(link, va=va, symbol=label, status='full_pascal_exact', source=owner,
                                   graph=cg, native_graph=ng, native_chunks=chunks, indexed_bytes=indexed,
                                   outside_index_bytes=size-indexed, code=code.hex(), native=raw.hex(),
                                   call_donors=[witness[p['compiled_target']] for p in patches
                                                if p['compiled_target'] in witness]))
                bound[ca] = va
                witness[ca] = dict(native=va, compiled=ca, size=size, native_sha256=sha(raw))
                print(f'{va:08X} {size:4} {label}', flush=True)
            additions.append(dict(settings, module=HERE.name + '-' + seed, functions=records,
                                  origin='recovered_pascal', claim='Stock Delphi RTL and verified call dependencies.'))
    total = sum(r['size'] for r in proofs)
    indexed = sum(r['indexed_bytes'] for r in proofs)
    document = dict(module=HERE.name, functions=proofs, accepted_count=len(proofs), full_native_bytes=total,
                    indexed_bytes=indexed, outside_index_bytes=total-indexed, source_edit_tested=False,
                    runtime_tested=False, pins=dict(binary_sha256=sha(native.__data__), index_sha256=sha(HISTORICAL.read_bytes())))
    pins = {p.relative_to(D).as_posix(): sha(p.read_bytes()) for p in proof_inputs}
    pp, pi = HERE / 'proof.json', HERE / 'inputs-sha256.json'
    present = [p for p in manifest['pascal_layers'] if p.get('module', '').startswith(HERE.name + '-')]
    if args.install:
        assert not present
        for old, new in retirements:
            exchange(old, new, additions)
        manifest['pascal_layers'] = layers + additions
        pp.write_bytes(base.encoded(document))
        pi.write_bytes(base.encoded(pins))
        manifest_path.write_bytes(base.encoded(manifest))
    else:
        assert present == additions and pp.read_bytes() == base.encoded(document) and read(pi) == pins
    print(f'{len(proofs)} bodies, {total} bytes, {indexed} historically indexed')


if __name__ == '__main__':
    main()
