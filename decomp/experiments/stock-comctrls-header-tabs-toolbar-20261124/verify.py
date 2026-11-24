"""Stock ComCtrls list-column, tab text and toolbar proofs."""
from importlib.util import module_from_spec, spec_from_file_location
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

from address_link import decode, image_bytes, prove_body, relocation_types, replay_link, resource_string_identity, sha
from recovery_scan_imports import checker, CHECKER
import d7_frames_bounds as frames
from recovery_carriers import EXCLUDED, compile_workspace
import recovery_osw_bindings as osw
import recovery_scan_engine as engine
from recovery_scan_inputs import INDEX, IDR, Intervals, names_and_bounds, read


STOCK = REFERENCE / 'delphi7/Source'
UNITS = {'comctrls': STOCK / 'Vcl/ComCtrls.pas'}
FINALLY = 0x404D1C
HISTORICAL = REFERENCE / 'native_ranges.json'
ROOT_INPUTS = HERE / 'root-inputs.json'


DONORS = DECOMP / 'experiments/stock-rtl-variant-bindings-20261124/verify.py'
INSERT = DECOMP / 'experiments/vcl-tab-text-window-20261120/proof.json'
HANDLE = DECOMP / 'experiments/official-vcl-107/proof.json'
PARENT_REPORT = DECOMP / 'experiments/combined-main-20261122/proof.json'
COMSTRS = STOCK / 'Vcl/ComStrs.pas'
COMMCTRL = STOCK / 'Rtl/Win/CommCtrl.pas'


def pointer(pe, cell):
    assert relocation_types(pe).get(cell) == 3
    return int.from_bytes(image_bytes(pe, cell, 4), 'little')


def array_type(pe, start):
    # Delphi emits the local dynamic-array TypeInfo just before UpdateColumnOrder.
    cell = start - 36
    record = pointer(pe, cell)
    assert record == cell+4
    data = image_bytes(pe, record, 30)
    # tkDynArray, compiler name .27, element size, cleanup type, varInteger.
    assert data[:17] == bytes.fromhex('11032e3237040000000000000003000000')
    integer_cell = pointer(pe, record+17)
    assert data[21:] == b'\x08ComCtrls'
    integer = pointer(pe, integer_cell)
    assert integer == integer_cell+4
    assert image_bytes(pe, integer, 18) == bytes.fromhex('0107496e74656765720400000080ffffff7f')
    assert {p-cell for p in relocation_types(pe) if cell <= p < cell+34} == {0,21}
    return cell, dict(cell=cell, record=record, element_integer=integer, element_size=4)


def nested_caller(pe, parent, child):
    assert image_bytes(pe, parent, 12) == bytes.fromhex('558bec515356578bda8945fc')
    start = parent+0x3D
    push, call, pop = decode(image_bytes(pe,start,7),start)
    assert push.bytes == b'\x55' and call.mnemonic == 'call' and call.operands[0].imm == child
    assert pop.bytes == b'\x59'
    return dict(parent=parent, call=call.address, static_link='EBP', parent_self_slot=-4)


def bind_operands(image, native, entries, symbols, starts, fin, source_path, lines, ca, va, size, ledger):
    receipt, bind = {}, {}
    if va in (0x451180, 0x45BA40):
        spec = spec_from_file_location('_comctrls_donor', DONORS)
        helper = module_from_spec(spec)
        spec.loader.exec_module(helper)
        name, proof, target = (('comctrls.ttabstrings.insert', INSERT, 0x451300) if va == 0x451180 else
                               ('controls.twincontrol.handleneeded', HANDLE, 0x492300))
        assert proof.relative_to(ROOT).as_posix() in ledger[target]['proof_sources']
        donor, rec = helper.bind_donor(image, native, ledger, proof, target, symbols[name], starts, fin)
        receipt['donor'] = rec
        if va == 0x45BA40:
            bind[donor] = target
        else:
            rf, = (r for r in read(INSERT)['functions'] if r['va'] == target)
            fields = frames.bounded(image, donor, starts[bisect_right(starts,donor)], (fin,))[1]
            arr = None
            for offset, kind in [(51,'image_memory'),(126,'image_memory'),(131,'relative_branch')]:
                x, = (f for f in fields if f.offset == offset and f.kind == kind)
                patch, = (p for p in rf['patches'] if p['offset'] == offset and p['kind'] == kind)
                y = patch['native_target']
                if offset == 51:
                    arr = x.target-8, y-8
                    for pe, address in [(image,arr[0]),(native,arr[1])]:
                        assert image_bytes(pe,address,16) == bytes.fromhex('0000000004000000')*2
                        assert not any(address <= p < address+16 for p in relocation_types(pe))
                    name_matches = {e['address'] for e in entries if e['symbol'].lower()=='comctrls.rtl'}
                    assert {x.target, arr[0]} <= name_matches
                    assert 'TCIF_RTLREADING = $0004;' in COMMCTRL.read_text(encoding='latin1')
                    bind[arr[0]] = arr[1]
                else:
                    if offset == 126:
                        for pe, addr in [(image,x.target),(native,y)]:
                            _, strings = resource_string_identity(pe,pointer(pe,addr))
                            assert strings == {0:'Failed to set tab "%s" at index %d'}
                        assert 'sTabFailSet = \'Failed to set tab "%s" at index %d\';' in COMSTRS.read_text(encoding='latin1')
                    bind[x.target] = y
            receipt['tab_tables'] = dict(compiled=arr[0], native=arr[1], donor_operand_offset=51)
    if va == 0x4567F4:
        cl, nl = array_type(image, ca), array_type(native, va)
        bind[cl[0]] = nl[0]
        pc, = symbols['comctrls.tcustomlistview.headerwndproc']
        owner, = (r for r in read(PARENT_REPORT)['functions'] if r['va'] == 0x456930)
        assert PARENT_REPORT.relative_to(ROOT).as_posix() in ledger[0x456930]['proof_sources']
        assert sha(image_bytes(native, 0x456930, owner['size'])) == owner['native_sha256']
        csite, nsite = nested_caller(image,pc,ca), nested_caller(native,0x456930,va)
        _, line = max((addr,n) for addr,n in lines if pc <= addr <= csite['call'])
        assert source_path.read_text(encoding='latin1').splitlines()[line-1].strip() == 'if FUpdatingColumnOrder then UpdateColumnOrder;'
        assert 'ColumnOrder: array of Integer;' in source_path.read_text(encoding='latin1')
        receipt.update(array_type=dict(compiled=cl[1],native=nl[1]), caller=dict(compiled=csite,native=nsite,line=line))
    return bind, receipt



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
    ledger = {r['va']: r for r in read(ROOT / 'recovery/accepted.json')['functions']}
    ci, ni = checker.import_thunks(image), checker.import_thunks(native)
    known.update(engine.unique_bindings(entries, names))
    known[finally_at] = FINALLY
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
        code, cf, compiled_graph = frames.bounded(image, ca, compiled_upper, (finally_at,))
        raw, nf, native_graph = frames.bounded(native, va, native_upper, (FINALLY,))
        assert len(code) == len(raw) == size, (symbol, len(code), len(raw), size)
        declaration = engine.declarations.source_owner(
            engine.declarations.source_index(source_path), lines[unit], symbol, ca, size,
        )
        if va == 0x4567F4:
            assert declaration['parent'] == 'procedure TCustomListView.HeaderWndProc(var Message: TMessage);'
        else:
            assert declaration['parent'] is None
        instructions = decode(code, ca)
        bindings = dict(known)
        extra, data_proofs = bind_operands(image, native, entries, symbols, starts, finally_at,
                                           source_path, lines[unit], ca, va, size, ledger)
        for addr, target in extra.items():
            assert bindings.setdefault(addr, target) == target
        for left, right in zip(cf, nf, strict=True):
            if left.kind == right.kind == 'relative_branch' and not ca <= left.target < ca+size:
                api = ci(left.target)
                if api and api == ni(right.target):
                    assert bindings.setdefault(left.target,right.target) == right.target
        patches = prove_body(code, ca, image, raw, va, native, bindings, finally_handlers=(FINALLY,))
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
    files = {Path(__file__), cases_path, ROOT_INPUTS, INDEX, HISTORICAL, DONORS, INSERT, HANDLE, PARENT_REPORT, COMMCTRL, COMSTRS, CHECKER, engine.MODULE, osw.METADATA,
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
