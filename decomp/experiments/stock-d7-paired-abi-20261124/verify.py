"""Prove three nested Classes procedures and the stock TRect canvas overload."""
import argparse
from bisect import bisect_right
from collections import defaultdict
from importlib.util import module_from_spec, spec_from_file_location
import json
from pathlib import Path
import sys
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
D = HERE.parents[1]
ROOT = D.parent
P = D / 'recovered'
sys.path[:0] = [str(ROOT / 'tools'), str(D / 'toolchain/c3')]

from address_link import decode, image_bytes, sha
from capstone.x86_const import X86_OP_IMM, X86_OP_MEM, X86_OP_REG, X86_REG_EBP
import d7_except_link as exception
from recovery_carriers import EXCLUDED, compile_workspace
import recovery_osw_bindings as osw
import recovery_scan_engine as engine
from recovery_scan_inputs import IDR, INDEX, Intervals, names_and_bounds, read


FINALLY = 0x404D1C
RUNTIMES = {
    'finally': ('system.@handlefinally', FINALLY),
    'any': ('system.@handleanyexception', 0x404A68),
    'typed': ('system.@handleonexception', 0x404B94),
    'done': ('system.@doneexcept', 0x404DD0),
    'raise': ('system.@raiseagain', 0x404D7C),
    'exit_finally': ('system.@tryfinallyexit', 0x404E00),
}
PARENT = 'classes.treader.readcomponent'
PARENT_VA = 0x429A88
RECTANGLE = 'graphics.tcanvas.rectangle'
RECTANGLE_COORDS = 0x43285C
RECTANGLE_RECT = 0x4328A4
RECTANGLE_WITNESS = D / 'experiments/vcl-listview-workarea-paint-20261118/proof.json'
SHARED = D / 'experiments/library-vcl-frame-profile-20261121/verify.py'
HISTORICAL = D / 'reference/native_ranges.json'
STOCK_CLASSES = D / 'reference/delphi7/Source/Rtl/Common/Classes.pas'
STOCK_GRAPHICS = D / 'reference/delphi7/Source/Vcl/Graphics.pas'
CALLS = {
    0x429834: (136, 'CreateComponent;'),
    0x429944: (206, 'SetCompName;'),
    0x4299E4: (127, 'FindExistingComponent else'),
}


def encoded(document):
    return (json.dumps(document, indent=2, sort_keys=True) + '\n').encode()


def toolchain():
    spec = spec_from_file_location('_stock_rectangle_checker', SHARED)
    shared = module_from_spec(spec)
    spec.loader.exec_module(shared)
    return shared


def entry_map(entries):
    result = defaultdict(dict)
    for row in entries:
        if row['segment'] == 1:
            result[row['symbol'].casefold()][row['address']] = row['symbol']
    return result


def source_input(settings, stem, reference):
    row, = (r for r in settings['sources']
            if Path(r['path']).stem.casefold() == stem and
            Path(r['path']).suffix.casefold() == '.pas')
    path = P / row['path']
    assert path.read_bytes() == reference.read_bytes()
    assert sha(path.read_bytes()) == row['sha256']
    return row['path'], engine.declarations.source_index(path)


def caller_witness(pe, parent, upper, child, offset):
    code = image_bytes(pe, parent, upper - parent)
    assert code[:6] == bytes.fromhex('558bec83c4d8')
    ins = decode(code, parent)
    pos, = (i for i, inst in enumerate(ins)
            if inst.mnemonic == 'call' and inst.operands[0].type == X86_OP_IMM and
            inst.operands[0].imm == child)
    previous, call, following = ins[pos - 1:pos + 2]
    assert call.address - parent == offset
    assert previous.bytes == b'\x55' and following.bytes == b'\x59'
    assert previous.address + previous.size == call.address
    assert call.address + call.size == following.address
    return dict(parent=parent, upper=upper, call=call.address, offset=offset, static_link='EBP',
                argument_bytes=4, caller_cleanup='pop ecx', parent_frame_bytes=40)


def static_links(instructions, start):
    references = []
    for i in instructions:
        for op in i.operands:
            if op.type == X86_OP_MEM and op.mem.base == X86_REG_EBP and op.mem.disp == 8:
                assert i.mnemonic == 'mov' and op.size == 4 and i.operands[0].type == X86_OP_REG
                references.append([i.address - start, i.reg_name(i.operands[0].reg)])
    assert references
    return references


def prove_nested(rows, settings, compiled, native, text, entries, mapped, names, index, manifest, owners):
    source_path, source = source_input(settings, 'classes', STOCK_CLASSES)
    refs = engine.line_tables(text, compiled)['classes']
    source_lines = (P / source_path).read_text(encoding='latin1').splitlines()
    pc, = mapped[PARENT]
    assert names[PARENT] == {PARENT_VA}
    prefix = index[str(PARENT_VA)]['chunks'][0]
    assert prefix['start'] == PARENT_VA
    caller_size = prefix['end'] - PARENT_VA
    caller = engine.declarations.source_owner(source, refs, PARENT, pc, caller_size)
    assert caller['parent'] is None
    starts = sorted({va for names in mapped.values() for va in names})
    nr, cr = {}, {}
    for kind, (label, at) in RUNTIMES.items():
        assert names[label] == {at} and len(mapped[label]) == 1
        nr[kind], cr[kind] = at, next(iter(mapped[label]))
    known = osw.renamed_name_bindings(entries, names)
    known.update(osw.class_header_bindings(compiled, native)[0])
    known.update(osw.installed_symbol_bindings(entries, compiled, native, manifest)[0])
    known.update(engine.unique_bindings(entries, names))
    known.update({cr[role]: nr[role] for role in nr})
    for row in rows:
        va, size, symbol = row['va'], row['size'], row['symbol']
        assert names[symbol] == {va}
        ca, = mapped[symbol]
        compiled_upper = starts[bisect_right(starts, ca)]
        native_upper = owners[va]
        code, cg, ci, _ = exception.bounded(compiled, ca, compiled_upper, cr)
        raw, ng, ni, _ = exception.bounded(native, va, native_upper, nr)
        assert len(code) == len(raw) == size and cg == ng
        child = engine.declarations.source_owner(source, refs, symbol, ca, size)
        assert child['parent'] == caller['declaration']
        offset, statement = CALLS[va]
        cv = caller_witness(compiled, pc, pc + caller_size, ca, offset)
        nv = caller_witness(native, PARENT_VA, prefix['end'], va, offset)
        _, line = max((pos, line) for pos, line in refs if pc <= pos <= cv['call'])
        assert statement in source_lines[line - 1].strip(), (statement, source_lines[line - 1])
        accesses = static_links(ci, ca)
        assert accesses == static_links(ni, va)
        link = exception.prove(code, ca, compiled, raw, va, native, known,
                               compiled_runtimes=cr, native_runtimes=nr)
        assert exception.replay(code, ca, compiled, va, link) == raw
        yield row, mapped[symbol][ca], link, dict(
            source=dict(child, path=source_path),
            call_site=dict(source_line=line, declaration=caller['declaration'],
                           compiled=cv, native=nv, static_link_accesses=accesses),
            code=code.hex(), native=raw.hex(),
        )


def prove_rectangle(rows, settings, compiled, native, text, mapped, names, index, catalog, ledger):
    shared = toolchain()
    source_path, _ = source_input(settings, 'graphics', STOCK_GRAPHICS)
    row, = rows
    assert row['va'] == RECTANGLE_RECT
    alternatives = [RECTANGLE_COORDS, RECTANGLE_RECT]
    assert names[RECTANGLE] == set(alternatives) and len(mapped[RECTANGLE]) == len(alternatives)
    accepted = next(r for r in ledger['functions'] if r['va'] == RECTANGLE_COORDS)
    report = RECTANGLE_WITNESS.relative_to(ROOT).as_posix()
    assert report in accepted['proof_sources'] and accepted['ranges'] == [[RECTANGLE_COORDS, RECTANGLE_COORDS + 65]]
    old = next(r for r in read(RECTANGLE_WITNESS)['functions'] if r['va'] == RECTANGLE_COORDS)
    assert old['status'] == 'full_pascal_exact'
    assert old['overload']['parameters'] == ['X1', 'Y1', 'X2', 'Y2']
    bounds = shared.code_symbols(text, compiled, 'Graphics', allow_methods=True)
    lines = shared.old.scene.line_table(text, compiled, 'Graphics')
    identities = shared.identity_inventory(native, catalog)
    boundaries = shared.Boundaries(compiled, native, {k: set(v) for k, v in mapped.items()},
                                  identities, text)
    boundaries.finally_at, = mapped['system.@handlefinally']
    assert boundaries.runtime.get(boundaries.finally_at, FINALLY) == FINALLY
    coords, rect = sorted(mapped[RECTANGLE], key=lambda at: len(shared.old.prior.managed.bounded(
        compiled, at, bounds[at]['upper_bound'], boundaries.finally_at,
    )[0]), reverse=True)
    options = dict(source=source_path, native_name='Graphics.TCanvas.Rectangle',
                   overload_pool=alternatives)
    coords_proof = shared.variant(native, compiled, index,
                                  dict(options, va=RECTANGLE_COORDS, size=65, symbol=mapped[RECTANGLE][coords]),
                                  coords, bounds, lines, boundaries, {})
    assert coords_proof['native_sha256'] == old['native_sha256']
    assert 'X1, Y1, X2, Y2: Integer' in coords_proof['source']['signature']
    result = shared.variant(native, compiled, index, options | row | {'symbol': mapped[RECTANGLE][rect]},
                            rect, bounds, lines, boundaries, {coords: RECTANGLE_COORDS})
    assert 'const Rect: TRect' in result['source']['signature']
    assert any(p['compiled_target'] == coords and p['native_target'] == RECTANGLE_COORDS
               for p in result['patches'])
    keys = ('schema', 'compiled_va', 'native_va', 'size', 'compiled_sha256', 'native_sha256',
            'patches', 'instruction_sizes', 'compiled_finally_handlers')
    link = {k: result[k] for k in keys}
    details = {k: result[k] for k in ('source', 'code', 'native', 'graph', 'native_graph', 'native_owner')}
    details['coordinate_overload'] = dict(accepted_report=report, proof=coords_proof)
    yield row, mapped[RECTANGLE][rect], link, details


def verified_targets(targets, manifest, ledger, index, spans, starts, replay):
    report = (HERE / 'proof.json').relative_to(ROOT).as_posix()
    prefix = HERE.name + '-'
    used = [tuple(span) for row in ledger['functions'] for span in row['ranges']
            if not replay or report not in row['proof_sources']]
    used.extend((f['va'], f['va'] + f['size'])
                for layer in [manifest['pascal'], *manifest['pascal_layers']]
                if not replay or not layer.get('module', '').startswith(prefix)
                for f in layer['functions'])
    occupied = Intervals(used)
    result = {}
    for row in targets:
        va, end = row['va'], row['va'] + row['size']
        upper = starts[bisect_right(starts, va)]
        chunks = index['ranges'][str(va)]['chunks']
        assert chunks and all(va <= x['start'] < x['end'] <= end for x in chunks)
        assert end <= upper and not occupied.overlaps(va, end)
        assert not any(lo < end and va < hi and owner != va for lo, hi, owner in spans)
        result[va] = upper
    selected = Intervals([(r['va'], r['va'] + r['size']) for r in targets])
    assert sum(r['size'] for r in targets) == sum(hi-lo for lo, hi in zip(selected.starts, selected.ends))
    return result


def main():
    if sys.flags.optimize:
        raise RuntimeError('Proofs require Python assertions')
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    args = parser.parse_args()
    cases, root_inputs = HERE / 'cases.json', HERE / 'root-inputs.json'
    for rel, expected in read(root_inputs).items():
        path = (ROOT / rel).resolve()
        assert path == IDR or path.is_relative_to(ROOT / 'tools')
        assert sha(path.read_bytes()) == expected, rel
    targets = read(cases)['targets']
    manifest_path = P / 'project.json'
    manifest, ledger = read(manifest_path), read(ROOT / 'recovery/accepted.json')
    index, catalog = read(HISTORICAL), read(INDEX)['rows']
    names, _, spans, starts = names_and_bounds()
    owners = verified_targets(targets, manifest, ledger, index, spans, starts, not args.install)
    native = engine.load_image()
    groups = defaultdict(list)
    for row in targets:
        groups[row['seed']].append(row)
    layers, functions = [], []
    with TemporaryDirectory(prefix='sp-', dir=ROOT / '.local') as scratch:
        for i, (module, rows) in enumerate(groups.items()):
            seed, = (layer for layer in manifest['pascal_layers'] if layer.get('module') == module)
            settings = {k: v for k, v in seed.items() if k not in EXCLUDED}
            compiled, map_path = compile_workspace(Path(scratch) / str(i), settings)
            text = map_path.read_text(encoding='latin1')
            entries = engine.map_entries(text, compiled)
            mapped = entry_map(entries)
            if rows[0]['symbol'] == RECTANGLE:
                result = prove_rectangle(rows, settings, compiled, native, text, mapped,
                                         names, index, catalog, ledger)
            else:
                result = prove_nested(rows, settings, compiled, native, text, entries,
                                      mapped, names, index['ranges'], manifest, owners)
            records = []
            for row, symbol, link, details in result:
                va, size = row['va'], row['size']
                unit, name = symbol.split('.', 1)
                chunks = index['ranges'][str(va)]['chunks']
                covered = sum(c['end'] - c['start'] for c in chunks)
                record = dict(va=va, size=size, unit=unit, name=name, indexed_bytes=covered,
                              baseline_sha256=link['native_sha256'], link_proof=link,
                              instructions=len(link['instruction_sizes']),
                              file_offset=native.get_offset_from_rva(va - manifest['image_base']))
                if len(mapped[symbol.casefold()]) == 1:
                    record['map_symbol'] = symbol
                records.append(record)
                functions.append(dict(va=va, size=size, symbol=symbol, status='full_pascal_exact',
                                      indexed_bytes=covered, outside_index_bytes=size-covered, native_chunks=chunks,
                                      link_proof=link, native_sha256=link['native_sha256'], **details))
                print(f'{va:08X} {size:4} {symbol}', flush=True)
            layers.append(dict(settings, module=HERE.name + '-' + module, origin='recovered_pascal',
                               claim='Stock Delphi methods with independently checked lexical or overload ABI.',
                               functions=records))
    functions.sort(key=lambda r: r['va'])
    total = sum(r['size'] for r in functions)
    covered = sum(r['indexed_bytes'] for r in functions)
    report = dict(module=HERE.name, functions=functions, accepted_count=len(functions),
                  full_native_bytes=total, indexed_bytes=covered, outside_index_bytes=total-covered,
                  pins=dict(index_sha256=sha(HISTORICAL.read_bytes()), binary_sha256=sha(native.__data__)),
                  scope='Stock Classes and Graphics from the Delphi 7 source snapshot',
                  source_edit_tested=False, runtime_tested=False)
    pin_paths = {Path(__file__), cases, root_inputs, SHARED, RECTANGLE_WITNESS, STOCK_CLASSES,
                 STOCK_GRAPHICS, INDEX, HISTORICAL, osw.METADATA, engine.MODULE}
    pin_paths.update(D / 'toolchain/c3' / (name + '.py') for name in
                     ('address_link', 'd7_except_link', 'd7_except_cfg', 'graph_link', 'library_batch'))
    pin_paths.add(D / 'experiments/save-replay-38/carrier_compile.py')
    pin_paths.update(P / source['path'] for layer in layers for source in layer['sources'])
    pins = {p.relative_to(D).as_posix(): sha(p.read_bytes()) for p in pin_paths}
    present = [p for p in manifest['pascal_layers'] if p.get('module', '').startswith(HERE.name + '-')]
    report_path, pins_path = HERE / 'proof.json', HERE / 'inputs-sha256.json'
    if args.install:
        assert not present
        manifest['pascal_layers'].extend(layers)
        report_path.write_bytes(encoded(report))
        pins_path.write_bytes(encoded(pins))
        manifest_path.write_bytes(encoded(manifest))
    else:
        assert layers == present
        assert encoded(report) == report_path.read_bytes()
        assert pins == read(pins_path)
    print(f'{len(functions)} bodies, {total} bytes, {covered} indexed bytes')


if __name__ == '__main__':
    main()
