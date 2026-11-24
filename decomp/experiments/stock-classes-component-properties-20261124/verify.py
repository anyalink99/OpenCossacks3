"""Fresh stock Classes component and property streaming proofs."""
from importlib.util import spec_from_file_location, module_from_spec
from importlib import import_module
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

from address_link import image_bytes, prove_body, sha
import d7_case_link as cases
import d7_except_sparse_link as sparse
import d7_except_link_v4 as v4
import d7_frames_bounds as frames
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


PRIOR = DECOMP / 'experiments/stock-rtl-variant-bindings-20261124/verify.py'
EXP = DECOMP / 'experiments'
SUB = EXP / 'classes-property-and-reader-20261120/proof.json'
TYPE_DONOR = EXP / 'rtl-streaming-20261116/proof.json'
RUNTIME_NAMES = {'finally':'system.@handlefinally','any':'system.@handleanyexception',
                 'typed':'system.@handleonexception','done':'system.@doneexcept',
                 'raise':'system.@raiseagain','exit_finally':'system.@tryfinallyexit'}
NATIVE_RUNTIMES = {'finally': 4214044, 'any': 4213352, 'typed': 4213652, 'done': 4214224, 'raise': 4214140, 'exit_finally': 4214272}


def simple_donor(compiled, native, ledger, path, va, symbols, name, starts, fin):
    spec = spec_from_file_location('_stock_stream_donor', PRIOR)
    helper = module_from_spec(spec)
    spec.loader.exec_module(helper)
    assert path.relative_to(ROOT).as_posix() in ledger[va]['proof_sources']
    return helper.bind_donor(compiled,native,ledger,path,va,symbols[name],starts,fin)


def component_array(compiled, native, ledger, symbols, starts, fin):
    va = 0x4296D4
    ca, witness = simple_donor(compiled, native, ledger, SUB, va, symbols,
                               'classes.checksubcomponents', starts, fin)
    donor, = (r for r in read(SUB)['functions'] if r['va'] == va)
    patch, = (p for p in donor['patches'] if p['offset'] == 66 and p['kind'] == 'image_memory')
    _, fields, _ = frames.bounded(compiled, ca, starts[bisect_right(starts,ca)], (fin,))
    field, = (f for f in fields if f.offset == 66 and f.kind == patch['kind'])
    assert patch['native_target'] == 0x429674
    return field.target, patch['native_target'], dict(witness, operand_offset=66)


def prop_info(compiled, native, ledger, symbols, starts, fin, names, native_starts):
    outer, target = 0x420F60, 0x420EF0
    assert TYPE_DONOR.relative_to(ROOT).as_posix() in ledger[outer]['proof_sources']
    donor, = (r for r in read(TYPE_DONOR)['functions'] if r['va'] == outer)
    assert sha(image_bytes(native, outer, donor['size'])) == donor['native_sha256']
    patch, = (p for p in donor['patches'] if p['offset'] == 6 and p['kind'] == 'relative_branch')
    assert patch['native_target'] == target and target in names['typinfo.getpropinfo']
    ca, = symbols['typinfo.getpropinfo']
    co, _, _ = frames.bounded(compiled, ca, starts[bisect_right(starts,ca)], (fin,))
    raw, _, _ = frames.bounded(native, target, native_starts[bisect_right(native_starts,target)], (FINALLY,))
    assert len(co) == len(raw) == 112
    patches = prove_body(co,ca,compiled,raw,target,native,{})
    assert len(patches) == 10 and all(p['evidence']=='same_internal_instruction' for p in patches)
    return ca, target, dict(compiled=ca,native=target,size=112,native_sha256=sha(raw),
                            donor=TYPE_DONOR.relative_to(ROOT).as_posix(),calling_va=outer,operand_offset=6,
                            internal_fields=len(patches),source_credit=0)


def verify_carrier(home, seed, rows, native, manifest, names, ownership):
    settings={k:v for k,v in seed.items() if k not in EXCLUDED}
    compiled,mp=compile_workspace(home,settings)
    text=mp.read_text(encoding='latin1')
    entries=engine.map_entries(text,compiled)
    symbols,starts=entry_ranges(entries)
    lines=engine.line_tables(text,compiled)['classes']
    source,=(PROJECT/r['path'] for r in settings['sources'] if Path(r['path']).name.lower()=='classes.pas')
    assert source.read_bytes()==UNITS['classes'].read_bytes()
    index=engine.declarations.source_index(source)
    ledger={r['va']:r for r in read(ROOT/'recovery/accepted.json')['functions']}
    cr={k:next(iter(symbols[n])) for k,n in RUNTIME_NAMES.items()}
    assert all(len(symbols[n])==1 for n in RUNTIME_NAMES.values())
    base=engine.unique_bindings(entries,names)
    base.update(osw.class_header_bindings(compiled,native)[0])
    base.update({r:NATIVE_RUNTIMES[k] for k,r in cr.items()})
    fin=cr['finally']
    layers,proofs=[],[]
    native_starts = names_and_bounds()[3]
    profiles = {m.__name__:m for m in (sparse,v4,cases)}
    for row in rows:
        va,size,name=row['va'],row['size'],row['symbol']
        ca,=symbols[name]
        cap=starts[bisect_right(starts,ca)]
        chunks,top=ownership[va]
        linker=profiles[row['profile']]
        exception=linker is not cases
        code,cg,ins,cf=linker.bounded(compiled,ca,cap,cr if exception else (fin,))
        raw,ng,_,nf=linker.bounded(native,va,top,NATIVE_RUNTIMES if exception else (FINALLY,))
        assert len(code)==len(raw)==size
        own=engine.declarations.source_owner(index,lines,name,ca,size)
        assert own['parent'] is None
        bindings=dict(base)
        witnesses=[]
        if va == 0x429A88:
            addr, target, receipt = component_array(compiled,native,ledger,symbols,starts,fin)
            assert bindings.setdefault(addr,target) == target
            witnesses.append(receipt)
        if va == 0x42A23C:
            addr, target, receipt = prop_info(compiled,native,ledger,symbols,starts,fin,names,native_starts)
            assert bindings.setdefault(addr,target) == target
            witnesses.append(receipt)
        if exception:
            link=linker.prove(code,ca,compiled,raw,va,native,bindings,compiled_runtimes=cr,native_runtimes=NATIVE_RUNTIMES)
        else:
            patches,left,right=cases.prove(code,ca,compiled,raw,va,native,bindings,finally_handlers=(FINALLY,))
            link=dict(schema=1,compiled_va=ca,native_va=va,size=size,compiled_sha256=sha(code),native_sha256=sha(raw),
                      cfg_profile=cases.PROFILE,compiled_case_shape=left,native_case_shape=right,
                      compiled_finally_handlers=[fin],instruction_sizes=[i.size for i in ins],patches=patches)
        assert linker.replay(code,ca,compiled,va,link)==raw
        indexed=sum(c['end']-c['start'] for c in chunks)
        label,={e['symbol'] for e in entries if e['segment']==1 and e['address']==ca and e['symbol'].casefold()==name}
        proof=dict(link,va=va,name=label.partition('.')[2],symbol=label,source=own,status='full_pascal_exact',
                   native_chunks=chunks,indexed_bytes=indexed,outside_index_bytes=size-indexed,graph=cg,
                   native_graph=ng,code=code.hex(),native=raw.hex(),operand_witnesses=witnesses)
        rec=dict(va=va,name=label.partition('.')[2],unit='Classes',map_symbol=label,size=size,indexed_bytes=indexed,
                 baseline_sha256=sha(raw),file_offset=native.get_offset_from_rva(va-manifest['image_base']),
                 link_proof=link,instructions=len(ins))
        module = HERE.name + '-' + linker.PROFILE
        current = next((layer for layer in layers if layer['module']==module), None)
        if current is None:
            current = dict(settings, module=module, origin='recovered_pascal', functions=[],
                           claim='Stock Classes property/component streaming and complete case/exception proofs.')
            layers.append(current)
        current['functions'].append(rec)
        proofs.append(proof)
        print(f'{va:08X} {size} bytes {label}',flush=True)
    return layers,proofs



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
    files = {Path(__file__), cases_path, ROOT_INPUTS, PRIOR, SUB, TYPE_DONOR, INDEX, HISTORICAL, engine.MODULE, osw.METADATA,
             DECOMP / 'experiments/save-replay-38/carrier_compile.py'}
    files.update(Path(x.__file__) for x in (frames, cases, sparse, v4))
    files.update(Path(import_module(m.bounded.__module__).__file__) for m in (v4,sparse))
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
