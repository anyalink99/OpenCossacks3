"""Fresh stock Classes property-value reader proof."""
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

from address_link import image_bytes, relocation_types, resource_string_identity, sha
sys.path.insert(0, str(DECOMP / 'experiments/save-replay-19'))
import case_finally as cases
from recovery_carriers import EXCLUDED, compile_workspace
import recovery_osw_bindings as osw
import recovery_scan_engine as engine
from recovery_scan_inputs import INDEX, IDR, Intervals, names_and_bounds, read


STOCK = REFERENCE / 'delphi7/Source'
UNITS = {'classes': STOCK / 'Rtl/Common/Classes.pas'}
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


SIGNATURE = DECOMP / 'experiments/delphi-stock-rtl-properties-20261120/proof.json'
RTLCONSTS = STOCK / 'Rtl/Common/RTLConsts.pas'
CHECKER = Path(cases.__file__)
ENVELOPE = CHECKER.with_name('case_finally_envelope.py')


def xrefs(image, target):
    expected = target.to_bytes(4, 'little')
    return sorted(at for at, kind in relocation_types(image).items()
                  if kind == 3 and image_bytes(image, at, 4) == expected)


def resource_cell(image, start, field):
    address = field.target
    relocs = relocation_types(image)
    assert field.offset == 108 and field.kind == 'image_memory'
    assert relocs[start + field.offset] == relocs[address] == 3
    descriptor = int.from_bytes(image_bytes(image, address, 4), 'little')
    _, texts = resource_string_identity(image, descriptor)
    assert texts == {0: 'Property is read-only'}
    assert xrefs(image, descriptor) == [address]
    return dict(cell=address, descriptor=descriptor, text=texts[0])


def method_record(image, start, field, instructions, read_va, set_va):
    address = field.target
    assert field.kind == 'image_immediate' and field.offset == 597
    arm = {i.address - start: i for i in instructions}
    assert (arm[584].mnemonic, arm[584].op_str) == ('cmp', 'al, 0xd')
    assert arm[586].mnemonic in ('jne', 'jnz') and arm[586].operands[0].imm == start + 614
    assert arm[596].mnemonic == 'mov' and arm[596].op_str.startswith('ecx, ')
    for offset, target in [(591, read_va), (607, set_va)]:
        assert arm[offset].mnemonic == 'call'
        assert arm[offset].operands[0].imm == target
    assert image_bytes(image, start + 601, 6) == bytes.fromhex('8b55f48b45f8')
    assert image_bytes(image, address, 8) == bytes(8)
    assert xrefs(image, address) == [start + field.offset]
    assert not any(address <= r < address + 8 for r in relocation_types(image))
    return dict(record=address, use_offset=field.offset, size=8,
                read_value=read_va, set_method_prop=set_va)


def verify_carrier(home, seed, rows, native, manifest, names, ownership):
    row, = rows
    va, size, name = row['va'], row['size'], row['symbol']
    settings = {k:v for k,v in seed.items() if k not in EXCLUDED}
    compiled, map_path = compile_workspace(home, settings)
    text = map_path.read_text(encoding='latin1')
    entries = engine.map_entries(text, compiled)
    symbols, starts = entry_ranges(entries)
    source, = (PROJECT / s['path'] for s in settings['sources']
               if Path(s['path']).name.lower() == 'classes.pas')
    assert source.read_bytes() == UNITS['classes'].read_bytes()
    pascal = source.read_text(encoding='latin1')
    assert 'NilMethod: TMethod = (Code: nil; Data: nil);' in pascal
    assert pascal.count('NilMethod') == 2
    assert 'SetMethodProp(Instance, PropInfo, NilMethod);' in pascal
    assert "SReadOnlyProperty = 'Property is read-only';" in RTLCONSTS.read_text(encoding='latin1')
    assert 'ReadError(@SReadOnlyProperty)' in pascal
    tables = engine.line_tables(text, compiled)['classes']
    ca, = symbols[name]
    fin, = symbols['system.@handlefinally']
    chunks, upper = ownership[va]
    code, _, cin, cf = cases.bounded(compiled, ca, starts[bisect_right(starts,ca)], (fin,))
    raw, _, nin, nf = cases.bounded(native, va, upper, (FINALLY,))
    assert len(code) == len(raw) == size
    own = engine.declarations.source_owner(engine.declarations.source_index(source), tables, name, ca, size)
    assert own['parent'] is None
    bindings = engine.unique_bindings(entries, names)
    bindings.update(osw.class_header_bindings(compiled, native)[0])
    assert bindings[fin] == FINALLY
    witnesses = []
    for image, start, ins, fields, target_names in (
        (compiled, ca, cin, cf, symbols), (native, va, nin, nf, names)
    ):
        fields_by_offset = {f.offset:f for f in fields}
        read_va, = target_names['classes.treader.readvalue']
        set_va, = target_names['typinfo.setmethodprop']
        method = method_record(image,start,fields_by_offset[597],ins,read_va,set_va)
        witnesses.append(dict(resource=resource_cell(image,start,fields_by_offset[108]), method=method))
    left, right = witnesses
    compiled_nil, = {e['address'] for e in entries if e['symbol'].casefold() == 'classes.nilmethod'}
    assert compiled_nil == left['method']['record']
    donor_va = 0x42D988
    ledger_row, = (r for r in read(ROOT / 'recovery/accepted.json')['functions'] if r['va'] == donor_va)
    assert SIGNATURE.relative_to(ROOT).as_posix() in ledger_row['proof_sources']
    donor, = (r for r in read(SIGNATURE)['functions'] if r['va'] == donor_va)
    assert sha(image_bytes(native,donor_va,donor['size'])) == donor['native_sha256']
    patch, = (p for p in donor['patches'] if p['offset'] == 1 and p['kind'] == 'image_immediate')
    signature = patch['native_target']
    assert image_bytes(native, signature, 4) == b'TPF0'
    assert signature + 4 == right['method']['record']
    for group, key in [('resource','cell'), ('method','record')]:
        address, target = left[group][key], right[group][key]
        assert bindings.setdefault(address,target) == target
    patches, cg, ng = cases.prove(code,ca,compiled,raw,va,native,bindings,finally_handlers=(FINALLY,))
    link = dict(schema=1, compiled_va=ca, native_va=va, size=size, compiled_sha256=sha(code),
                native_sha256=sha(raw), cfg_profile=cases.PROFILE, compiled_case_shape=cg,
                native_case_shape=ng, compiled_finally_handlers=[fin],
                checker_sha256={p.name:sha(p.read_bytes()) for p in (CHECKER,ENVELOPE)},
                instruction_sizes=[i.size for i in cin], patches=patches)
    assert cases.replay(code,ca,compiled,va,link) == raw
    indexed = sum(c['end'] - c['start'] for c in chunks)
    label, = {e['symbol'] for e in entries if e['address'] == ca and e['symbol'].casefold() == name}
    proof = dict(link, va=va,name=label.partition('.')[2],symbol=label,source=own,status='full_pascal_exact',
                 native_chunks=chunks,indexed_bytes=indexed,outside_index_bytes=size-indexed,graph=cg,
                 native_graph=ng,code=code.hex(),native=raw.hex(),operand_witnesses=witnesses,
                 signature_donor=dict(va=donor_va,reference=signature,operand_offset=1))
    rec = dict(va=va,name=label.partition('.')[2],unit='Classes',map_symbol=label,size=size,indexed_bytes=indexed,
               baseline_sha256=sha(raw),file_offset=native.get_offset_from_rva(va-manifest['image_base']),
               link_proof=link,instructions=len(cin))
    layer = dict(settings,module=HERE.name+'-case-finally',origin='recovered_pascal',functions=[rec],
                 claim='Stock Delphi property-value reader with guarded dense case and managed cleanup.')
    return [layer], [proof]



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
            layers.extend(layer)
            functions.extend(result)
    functions.sort(key=lambda row: row['va'])
    total = sum(r['size'] for r in functions)
    indexed = sum(r['indexed_bytes'] for r in functions)
    document = dict(module=HERE.name, functions=functions, accepted_count=len(functions),
                    full_native_bytes=total, indexed_bytes=indexed, outside_index_bytes=total-indexed,
                    pins=dict(binary_sha256=sha(native.__data__), index_sha256=sha(HISTORICAL.read_bytes())),
                    source_edit_tested=False,
                    runtime_tested=False)
    files = {Path(__file__), cases_path, ROOT_INPUTS, SIGNATURE, RTLCONSTS, CHECKER, ENVELOPE,
             INDEX, HISTORICAL, engine.MODULE, osw.METADATA,
             DECOMP / 'experiments/save-replay-38/carrier_compile.py'}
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
