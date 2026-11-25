"""Verify the source-declared Indy status array and its paired native finalizer."""
import argparse
import importlib.util
import re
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

from address_link import resource_string_identity, decode, image_bytes, prove_body, relocation_types, replay_link, sha
from recovery_scan_anchors import mask
import d7_frames_bounds as frames
from recovery_carriers import EXCLUDED, compile_workspace
import recovery_osw_bindings as osw
import recovery_scan_engine as engine
from recovery_scan_inputs import INDEX, IDR, Intervals, names_and_bounds, read


STOCK = REFERENCE / 'delphi7/Source'
UNITS = {n: STOCK / 'Indy' / (n + '.pas') for n in ('IdComponent', 'IdResourceStrings')}
FINALLY = 0x404D1C
HISTORICAL = REFERENCE / 'native_ranges.json'
ROOT_INPUTS = HERE / 'root-inputs.json'


def encoded(value):
    return (json.dumps(value, indent=2, sort_keys=True) + '\n').encode()


def verify_ownership(rows, manifest, ledger, names, spans, starts, index, replay):
    for row in rows:
        assert names.get(row['native_symbol']) == {row['va']}, row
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
        chunks = index.get(str(va), {}).get('chunks', [])
        assert all(va <= part['start'] < part['end'] <= end for part in chunks), row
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


REPORTS = DECOMP / 'experiments'
COMBINED = REPORTS / 'combined-main-20261122/proof.json'
PREVIOUS = REPORTS / 'delphi-unit-import-tables-20261121/proof.json'
SCOPE = REPORTS / 'delphi-unit-managed-storage-20261121/verify.py'
SOURCE_DIR = 'pascal-network-indy-20261115'
FINALIZER = 0x5B13BC
INITIALIZER = 0x5B1404


def source_contract(settings):
    sources = {row['path'] for row in settings['sources']}
    stock = REFERENCE / 'delphi7/Source/Indy'
    result = {}
    for name in ('IdComponent', 'IdResourceStrings'):
        filename = name + '.pas'
        path = SOURCE_DIR + '/' + filename
        assert path in sources and (PROJECT/path).read_bytes() == (stock/filename).read_bytes()
        result[name] = (stock/filename).read_text(encoding='latin1')
    unit = result['IdComponent']
    declaration, = re.findall(r'IdStati:\s*array\[TIdStatus\] of string\s*=\s*\((.*?)\);', unit, re.S)
    labels = [token.strip() for token in declaration.split(',')]
    names, = re.findall(r'TIdStatus\s*=\s*\((.*?)\);', unit, re.S)
    enum = re.sub(r'//[^\n]*', '', names).split(',')
    assert len(labels) == len(enum) == 9
    definitions = dict(re.findall(r"^\s*(RSStatus\w+)\s*=\s*'([^']*)';", result['IdResourceStrings'], re.M))
    return labels, [definitions[label] for label in labels]


def verify_carrier(home, seed, rows, native, manifest, names, ownership):
    from d7_unit_lifecycle import PROFILE, select_table, NATIVE_STARTUP_TABLE, replay
    settings = {k: v for k, v in seed.items() if k not in EXCLUDED}
    row, = rows
    assert row['va'] == FINALIZER and row['size'] == 69
    labels, strings = source_contract(settings)
    compiled, mp = compile_workspace(home, settings)
    entries = engine.map_entries(mp.read_text(encoding='latin1'), compiled)
    symbols = defaultdict(set)
    for entry in entries:
        symbols[entry['segment'], entry['symbol'].casefold()].add(entry['address'])
    init, = symbols[1, 'idcomponent.idcomponent']
    fini, = symbols[1, 'system.@handlefinally']
    finalize, = symbols[1, 'system.@finalizearray']
    menus_report = SCOPE.with_name('proof.json')
    menus, = (q for q in read(menus_report)['functions'] if q['va'] == 0x486078)
    old_menus, = (q for q in read(COMBINED)['functions'] if q['va'] == menus['va'])
    assert menus_report.relative_to(ROOT).as_posix() in old_menus['reports']
    assert sha(image_bytes(native, menus['va'], menus['size'])) == menus['native_sha256'] == old_menus['native_sha256']
    site = menus['va'] + 71
    instruction = image_bytes(native,site,5)
    assert instruction[0] == 0xE8
    ndone = site + 5 + int.from_bytes(instruction[1:], 'little', signed=True)
    previous_call, = (q for q in menus['patches'] if q['offset'] == 72)
    assert previous_call['native_target'] == ndone and previous_call['kind'] == 'relative_branch'
    assert names['idcomponent.initialization'] == {INITIALIZER} and ndone == 0x406270
    frozen, = (q for q in read(PREVIOUS)['functions'] if q['va'] == INITIALIZER)
    accepted, = (q for q in read(ROOT/'recovery/accepted.json')['functions'] if q['va'] == INITIALIZER)
    combined, = (q for q in read(COMBINED)['functions'] if q['va'] == INITIALIZER)
    assert PREVIOUS.relative_to(ROOT).as_posix() in combined['reports']
    assert COMBINED.relative_to(ROOT).as_posix() in accepted['proof_sources'] or PREVIOUS.relative_to(ROOT).as_posix() in accepted['proof_sources']
    assert combined['native_sha256'] == frozen['native_sha256']
    contract, = (q for q in frozen['bindings'].values() if q['kind'] == 'paired_delphi_initialization_import_table')
    assert contract['unit'] == 'idcomponent' and contract['loader'] == 'resstringimports'
    assert contract['count'] == len(strings)
    result = []
    for pe, ini, table_base, role, handler, release, ct, rows_key in (
        (compiled, init, None, 'compiled', fini, finalize, contract['compiled_table'], 'compiled_entries'),
        (native, INITIALIZER, NATIVE_STARTUP_TABLE, 'native', FINALLY, ndone, contract['native_table'], 'native_entries'),
    ):
        def pointer(at):
            assert reloc.get(at) == 3
            return int.from_bytes(image_bytes(pe, at, 4), 'little')
        reloc = relocation_types(pe)
        table, pairs = select_table(pe, (ini,), table_base)
        ordinal, (ini, term) = next((i,p) for i,p in enumerate(pairs) if p[0] == ini)
        assert table == frozen[role + '_startup'] and list((ini, term)) == frozen[role + '_lifecycle']
        assert ordinal == frozen[role+'_unit_index']
        assert sha(image_bytes(pe, ini, frozen['size'])) == frozen[role+'_sha256']
        assert pointer(ini+10) == ct and int.from_bytes(image_bytes(pe, ct, 4),'little') == 9
        elements = contract[rows_key]
        base = pointer(term+26)
        for i, elem in enumerate(elements):
            dst = pointer(ct + 4 + i*8)
            res = pointer(pointer(ct + 8 + i*8))
            assert dst == elem['destination'] and res == elem['source']
            instance, values = resource_string_identity(pe,res)
            expected_instance = symbols[2, 'sysinit.hinstance'] if pe is compiled else {0x8fd668}
            assert instance in expected_instance and values == {0: strings[8-i]}
            assert dst == base + 4*(8-i) and elem['value'] == {'0': strings[8-i]}
        assert image_bytes(pe, term+30, 5) == b'\xb9\x09\x00\x00\x00'
        cell = pointer(term + 37)
        typeinfo = pointer(cell)
        assert image_bytes(pe,typeinfo,8) == b'\x0a\x06String'
        section = pe.get_section_by_rva(typeinfo-pe.OPTIONAL_HEADER.ImageBase)
        assert section and not section.Characteristics & 0x80000000
        assert not any(typeinfo <= a < typeinfo+8 for a in reloc)
        counter = pointer(ini+2)
        assert counter == pointer(term+19)
        assert image_bytes(pe,ini,2) == b'\x83\x2d' and image_bytes(pe,ini+6,1)==b'\x01'
        assert image_bytes(pe,term+17,2) == b'\xff\x05'
        code, fields, _ = frames.bounded(pe,term,ini,(handler,))
        assert len(code) == row['size'] and code[-1:] == b'\xc3'
        assert [(f.offset,f.target) for f in fields] == [
            (7,term+60),(19,counter),(24,term+46),(26,base),(37,cell),
            (42,release),(55,term+67),(61,handler),(66,term+59),
        ]
        graph, full_fields = lifecycle_graph(pe,code,term,handler)
        assert [(f.offset,f.kind,f.width,f.target) for f in full_fields] == [
            (f.offset,f.kind,f.width,f.target) for f in fields]
        witness=dict(table=table,ordinal=ordinal,initialization=ini,finalization=term,
                     imports=ct,array=base,string_type_cell=cell,string_type=typeinfo,guard=counter,
                     finalize_array=release,finally_handler=handler)
        result.append((term,code,graph,witness))
    (ca,code,cg,cw),(va,raw,ng,nw)=result
    assert va == FINALIZER and symbols[2,'idcomponent.idstati'] == {cw['array']}
    assert cg['instruction_sizes'] == ng['instruction_sizes']
    bindings={cw[k]:nw[k] for k in ('guard','array','string_type_cell','finalize_array','finally_handler')}
    patches=prove_body(code,ca,compiled,raw,va,native,bindings,finally_handlers=(FINALLY,))
    link=dict(cfg_profile=PROFILE,unit_role='finalization',compiled_unit_index=cw['ordinal'],
              compiled_initializer=init,compiled_finalizer=ca,compiled_va=ca,native_va=va,
              size=len(raw),compiled_sha256=sha(code),native_sha256=sha(raw),
              instruction_sizes=cg['instruction_sizes'],compiled_finally_handlers=[fini],patches=patches)
    assert replay(code,ca,compiled,va,link) == raw
    chunks,top=ownership[va]
    assert va+len(raw) <= top and not chunks
    proof=dict(link, va=va,symbol='IdComponent.Finalization',code=code.hex(),native=raw.hex(),
               graph=cg,native_graph=ng,native_chunks=chunks,indexed_bytes=0,outside_index_bytes=len(raw),
               managed_source=dict(path=SOURCE_DIR+'/IdComponent.pas',declaration='IdStati',
                                   resources=labels,values=strings),compiled_storage=cw,native_storage=nw,
               initializer_proof=PREVIOUS.relative_to(ROOT).as_posix(),status='full_pascal_exact')
    record=dict(va=va,size=len(raw),unit='IdComponent',name='Finalization',map_symbol='IdComponent.IdComponent',
                indexed_bytes=0,file_offset=native.get_offset_from_rva(va-manifest['image_base']),
                instructions=len(link['instruction_sizes']),baseline_sha256=sha(raw),link_proof=link)
    layer=dict(settings,module=HERE.name+'-managed',functions=[record],
               claim='Finalization of the nine source-declared Indy status strings.')
    return [layer],[proof]


def lifecycle_graph(image, code, at, handler):
    spec=importlib.util.spec_from_file_location('_indy_status_lifecycle',SCOPE)
    shared=importlib.util.module_from_spec(spec)
    spec.loader.exec_module(shared)
    return shared.graph(engine,image,code,at,handler)



def main():
    if sys.flags.optimize:
        raise RuntimeError('Proofs require Python assertions')
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    parser.add_argument('--prove-only', action='store_true', help='Check source, native ownership and replay without writing files')
    args = parser.parse_args()
    assert not (args.prove_only and args.install)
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
    files = {Path(__file__), cases_path, ROOT_INPUTS, COMBINED, Path(frames.__file__),
             INDEX, HISTORICAL, engine.MODULE, osw.METADATA,
             DECOMP / 'experiments/save-replay-38/carrier_compile.py'}
    files.update(DECOMP / 'toolchain/c3' / name for name in (
        'address_link.py', 'graph_link.py', 'library_batch.py',
    ))
    files.update([HERE/'check_source_edit.py', PREVIOUS, SCOPE, SCOPE.with_name('proof.json'), SCOPE.with_name('storage.py'), DECOMP/'toolchain/c3/d7_unit_lifecycle.py',
                  DECOMP/'toolchain/c3/d7_unit_lifecycle_install.py'])
    files.update(UNITS.values())
    files.update(PROJECT / source['path'] for layer in layers for source in layer['sources'])
    pins = {path.relative_to(DECOMP).as_posix(): sha(path.read_bytes()) for path in files}
    installed = [layer for layer in manifest['pascal_layers']
                 if layer.get('module', '').startswith(HERE.name + '-')]
    if args.prove_only:
        assert not installed and not proof_path.exists() and not pin_path.exists()
    elif args.install:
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
