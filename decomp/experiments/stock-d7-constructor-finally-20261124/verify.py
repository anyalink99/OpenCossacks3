"""Fresh stock Delphi constructor/finally proofs and fixed-slot installation."""
import argparse
from bisect import bisect_right
from collections import defaultdict
import json
from pathlib import Path
import sys
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
DECOMP = ROOT / 'decomp'
PROJECT = DECOMP / 'recovered'
REFERENCE = DECOMP / 'reference'
sys.path[:0] = [str(ROOT / 'tools'), str(DECOMP / 'toolchain/c3')]

from address_link import address_fields, decode, prove_body, replay_link, sha
import d7_frames_bounds as frames
from recovery_carriers import EXCLUDED, compile_workspace
import recovery_osw_bindings as osw
import recovery_scan_engine as engine
from recovery_scan_inputs import INDEX, IDR, Intervals, names_and_bounds, read


STOCK = REFERENCE / 'delphi7/Source'
UNITS = {
    'classes': STOCK / 'Rtl/Common/Classes.pas',
    'controls': STOCK / 'Vcl/Controls.pas',
    'forms': STOCK / 'Vcl/Forms.pas',
    'grids': STOCK / 'Vcl/Grids.pas',
}
FINALLY = 0x404D1C
HISTORICAL = REFERENCE / 'native_ranges.json'
ROOT_INPUTS = HERE / 'root-inputs.json'


def encoded(value):
    return (json.dumps(value, indent=2, sort_keys=True) + '\n').encode()


def verify_ownership(rows, manifest, ledger, names, spans, starts, index, replay):
    for row in rows:
        assert names.get(row['symbol']) == {row['va']}, row
    report_path = (HERE / 'proof.json').relative_to(ROOT).as_posix()
    used = [tuple(span) for entry in ledger['functions']
            if not replay or report_path not in entry['proof_sources']
            for span in entry['ranges']]
    used += [(record['va'], record['va'] + record['size'])
             for layer in [manifest['pascal'], *manifest['pascal_layers']]
             if not replay or not layer.get('module', '').startswith(HERE.name + '-')
             for record in layer['functions']]
    occupied = Intervals(used)
    owned = {}
    for row in rows:
        va, end = row['va'], row['va'] + row['size']
        assert not occupied.overlaps(va, end), row
        assert not any(lo < end and va < hi and owner != va for lo, hi, owner in spans), row
        next_entry = starts[bisect_right(starts, va)]
        assert end <= next_entry, row
        chunks = index[str(va)]['chunks']
        assert chunks and all(va <= part['start'] < part['end'] <= end for part in chunks), row
        owned[va] = (chunks, next_entry)
    selected = Intervals([(r['va'], r['va'] + r['size']) for r in rows])
    assert sum(r['size'] for r in rows) == sum(
        hi - lo for lo, hi in zip(selected.starts, selected.ends)
    )
    return owned


def entry_ranges(entries):
    symbols = defaultdict(set)
    for e in entries:
        if e['segment'] == 1:
            symbols[e['symbol'].casefold()].add(e['address'])
    starts = sorted(set().union(*symbols.values()))
    return symbols, starts


def verify_carrier(home, seed, rows, native, manifest, names, ownership):
    settings = {k: v for k, v in seed.items() if k not in EXCLUDED}
    image, map_path = compile_workspace(home, settings)
    map_text = map_path.read_text(encoding='latin1')
    entries = engine.map_entries(map_text, image)
    symbols, starts = entry_ranges(entries)
    lines = engine.line_tables(map_text, image)
    finally_at, = symbols['system.@handlefinally']
    assert names['system.@handlefinally'] == {FINALLY}
    known = osw.renamed_name_bindings(entries, names)
    known.update(osw.class_header_bindings(image, native)[0])
    known.update(osw.installed_symbol_bindings(entries, image, native, manifest)[0])
    known.update(engine.unique_bindings(entries, names))
    known[finally_at] = FINALLY
    data_addresses = sorted({e['address'] for e in entries if e['segment'] == 2})
    source_paths = {Path(r['path']).stem.casefold(): r for r in seed['sources']
                    if Path(r['path']).suffix.casefold() == '.pas'}
    functions, installed = [], []
    for row in rows:
        symbol, va, size = row['symbol'], row['va'], row['size']
        unit, name = symbol.split('.', 1)
        source = source_paths[unit]
        source_path = PROJECT / source['path']
        assert source_path.read_bytes() == UNITS[unit].read_bytes()
        assert sha(source_path.read_bytes()) == source['sha256']
        ca, = symbols[symbol]
        compiled_upper = starts[bisect_right(starts, ca)]
        chunks, native_upper = ownership[va]
        code, _, compiled_graph = frames.bounded(image, ca, compiled_upper, (finally_at,))
        raw, _, native_graph = frames.bounded(native, va, native_upper, (FINALLY,))
        assert len(code) == len(raw) == size, (symbol, len(code), len(raw), size)
        declaration = engine.declarations.source_owner(
            engine.declarations.source_index(source_path), lines[unit], symbol, ca, size,
        )
        assert declaration['parent'] is None, declaration
        instructions = decode(code, ca)
        data_targets = set()
        for field in address_fields(instructions, ca, image):
            pos = bisect_right(data_addresses, field.target) - 1
            if pos >= 0:
                data_targets.add(data_addresses[pos])
        spans, data_proofs = osw.data_window_spans(image, entries, native, sorted(data_targets))
        patches = prove_body(code, ca, image, raw, va, native, known, spans=spans,
                             finally_handlers=(FINALLY,))
        link = dict(schema=1, compiled_va=ca, native_va=va, size=size,
                    compiled_sha256=sha(code), native_sha256=sha(raw), patches=patches,
                    instruction_sizes=[i.size for i in instructions],
                    compiled_finally_handlers=[finally_at])
        assert replay_link(code, ca, image, va, link) == raw, symbol
        indexed = sum(part['end'] - part['start'] for part in chunks)
        label = next(e['symbol'] for e in entries if e['segment'] == 1 and
                     e['address'] == ca and e['symbol'].casefold() == symbol)
        proof = dict(link, va=va, name=name, symbol=label, status='full_pascal_exact',
                     source=dict(declaration, path=source['path'], stock_sha256=source['sha256']),
                     native_chunks=chunks, indexed_bytes=indexed, outside_index_bytes=size-indexed,
                     compiled_graph=compiled_graph, native_graph=native_graph,
                     native_upper=native_upper, compiled_upper=compiled_upper,
                     native_entry_names=sorted(n for n, found in names.items() if va in found),
                     code=code.hex(), native=raw.hex(), data_witnesses=data_proofs)
        functions.append(proof)
        installed.append(dict(name=name, unit=unit, map_symbol=label, va=va, size=size,
                              indexed_bytes=indexed, instructions=len(instructions), link_proof=link,
                              baseline_sha256=sha(raw),
                              file_offset=native.get_offset_from_rva(va-manifest['image_base'])))
        print(f'{va:08X} {size:4} {label}', flush=True)
    layer = dict(settings, module=HERE.name + '-' + rows[0]['seed'], origin='recovered_pascal',
                 claim='Stock Delphi Pascal with complete constructor or finally-frame link proofs.',
                 functions=installed)
    return layer, functions


def main():
    if sys.flags.optimize:
        raise RuntimeError('Proofs require Python assertions')
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    args = parser.parse_args()
    for path, digest in read(ROOT_INPUTS).items():
        source = (ROOT / path).resolve()
        assert source == IDR or source.is_relative_to(ROOT / 'tools')
        assert sha(source.read_bytes()) == digest, path
    cases_path = HERE / 'cases.json'
    manifest_path = PROJECT / 'project.json'
    ledger_path = ROOT / 'recovery/accepted.json'
    proof_path = HERE / 'proof.json'
    pin_path = HERE / 'inputs-sha256.json'
    manifest, ledger = read(manifest_path), read(ledger_path)
    rows = read(cases_path)['targets']
    names, _, spans, starts = names_and_bounds()
    ownership = verify_ownership(rows, manifest, ledger, names, spans, starts,
                                 read(HISTORICAL)['ranges'], not args.install)
    native = engine.load_image()
    groups = defaultdict(list)
    for row in rows:
        groups[row['seed']].append(row)
    layers, functions = [], []
    with TemporaryDirectory(prefix='df-', dir=ROOT / '.local') as scratch:
        for i, (module, items) in enumerate(groups.items()):
            seed, = (layer for layer in manifest['pascal_layers'] if layer.get('module') == module)
            layer, result = verify_carrier(Path(scratch) / str(i), seed, items, native,
                                           manifest, names, ownership)
            layers.append(layer)
            functions.extend(result)
    functions.sort(key=lambda row: row['va'])
    total = sum(r['size'] for r in functions)
    indexed = sum(r['indexed_bytes'] for r in functions)
    document = dict(module=HERE.name, functions=functions, accepted_count=len(functions),
                    full_native_bytes=total, indexed_bytes=indexed, outside_index_bytes=total-indexed,
                    pins=dict(binary_sha256=sha(native.__data__), index_sha256=sha(HISTORICAL.read_bytes())),
                    source_edit_tested=False,
                    runtime_tested=False)
    files = {Path(__file__), cases_path, ROOT_INPUTS, INDEX, HISTORICAL, engine.MODULE, osw.METADATA,
             DECOMP / 'experiments/save-replay-38/carrier_compile.py'}
    files.add(Path(frames.__file__))
    files.update(DECOMP / 'toolchain/c3' / name for name in (
        'address_link.py', 'graph_link.py', 'library_batch.py',
    ))
    files.update(UNITS.values())
    files.update(PROJECT / source['path'] for layer in layers for source in layer['sources'])
    pins = {path.relative_to(DECOMP).as_posix(): sha(path.read_bytes()) for path in files}
    installed = [layer for layer in manifest['pascal_layers']
                 if layer.get('module', '').startswith(HERE.name + '-')]
    if args.install:
        assert not installed
        manifest['pascal_layers'].extend(layers)
        proof_path.write_bytes(encoded(document))
        pin_path.write_bytes(encoded(pins))
        manifest_path.write_bytes(encoded(manifest))
    else:
        assert layers == installed
        assert encoded(document) == proof_path.read_bytes()
        assert pins == read(pin_path)
    print(f'{len(functions)} bodies, {total} bytes, {indexed} indexed bytes', flush=True)


if __name__ == '__main__':
    main()
