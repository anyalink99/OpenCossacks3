"""Fresh stock VCL graphics, window and stream proof."""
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

from address_link import decode, image_bytes, prove_body, relocation_types, replay_link, sha
import d7_frames_bounds as frames
import d7_except_sparse_link as sparse
from recovery_frame_review import RUNTIME_NAMES,NATIVE_RUNTIMES
from recovery_scan_imports import CHECKER,UniqueThunks,witness
from recovery_carriers import EXCLUDED, compile_workspace
import recovery_osw_bindings as osw
import recovery_scan_engine as engine
from recovery_scan_inputs import INDEX, IDR, Intervals, names_and_bounds, read


STOCK = REFERENCE / 'delphi7/Source'
UNITS = {'classes': STOCK / 'Rtl/Common/Classes.pas', 'controls': STOCK/'Vcl/Controls.pas', 'graphics': STOCK/'Vcl/Graphics.pas'}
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


RECORDS = DECOMP / 'experiments/3ds-support-47/contracts.py'
APPLICATION = DECOMP / 'experiments/action-routing-20261118/proof.json'


def target_of(bindings, compiled, native):
    assert bindings.setdefault(compiled,native) == native


def record_slot(pe):
    marker = b'\x0e\x0bTFileFormat'
    slots = []
    refs = relocation_types(pe)
    for section in pe.sections:
        data = section.get_data()[:section.Misc_VirtualSize]
        pos = data.find(marker)
        while pos >= 0:
            at = pe.OPTIONAL_HEADER.ImageBase + section.VirtualAddress + pos - 4
            if refs.get(at)==3 and int.from_bytes(image_bytes(pe,at,4),'little')==at+4:
                slots.append(at)
            pos = data.find(marker,pos+1)
    slot, = slots
    spec = spec_from_file_location('_stock_record_contract', RECORDS)
    mod = module_from_spec(spec)
    spec.loader.exec_module(mod)
    schema = mod.record_schema(pe,slot)
    assert schema == dict(kind='record',name='TFileFormat',size=16,managed_fields=[
        dict(offset=i,type=dict(kind='AnsiString',width=4)) for i in (4,8)])
    return slot,schema


def application_cells(compiled,native,entries):
    donor=read(APPLICATION)
    row=donor['application_boundary']
    assert row['symbol']=='Forms.Application' and row['class_name']=='TApplication'
    assert sha(image_bytes(native,row['native_initializer'],row['native_initializer_size']))==row['native_initializer_sha256']
    ledger={e['va']:e for e in read(ROOT/'recovery/accepted.json')['functions']}
    assert all(APPLICATION.relative_to(ROOT).as_posix() in ledger[f['va']]['proof_sources'] for f in donor['functions'])
    variable, = {e['address'] for e in entries if e['symbol'].casefold()=='forms.application'}
    cells=[]
    for pe,var in ((compiled,variable),(native,row['native_va'])):
        cell, = (p for p,k in relocation_types(pe).items() if k==3 and
                 not pe.get_section_by_rva(p-pe.OPTIONAL_HEADER.ImageBase).Characteristics & 0x20000000 and
                 int.from_bytes(image_bytes(pe,p,4),'little')==var)
        cells.append(cell)
    assert row['native_cells']==[cells[1]]
    return cells


def verify_carrier(home,seed,rows,native,manifest,names,ownership):
    settings={k:v for k,v in seed.items() if k not in EXCLUDED}
    compiled,mp=compile_workspace(home,settings)
    text=mp.read_text(encoding='latin1')
    entries=engine.map_entries(text,compiled)
    mapped,starts=entry_ranges(entries)
    lines=engine.line_tables(text,compiled)
    cr={k:next(iter(mapped[n])) for k,n in RUNTIME_NAMES.items() if mapped.get(n)}
    assert all(len(mapped[RUNTIME_NAMES[k]])==1 for k in cr)
    base=engine.unique_bindings(entries,names)
    base.update(osw.class_header_bindings(compiled,native)[0])
    for role,address in cr.items():
        target_of(base,address,NATIVE_RUNTIMES[role])
    ci,ni=UniqueThunks(compiled),UniqueThunks(native)
    layers,proofs={},[]
    for row in rows:
        va,size,symbol=row['va'],row['size'],row['symbol']
        unit=symbol.partition('.')[0]
        src,=(PROJECT/p['path'] for p in settings['sources'] if Path(p['path']).name.casefold()==unit+'.pas')
        assert src.read_bytes()==UNITS[unit].read_bytes()
        ca,=mapped[symbol]
        owner=engine.declarations.source_owner(engine.declarations.source_index(src),lines[unit],symbol,ca,size)
        assert owner['parent'] is None
        chunks,top=ownership[va]
        cap=starts[bisect_right(starts,ca)]
        bindings=dict(base)
        witnesses=[]
        if symbol=='graphics.tfileformatslist.add':
            a,layout=record_slot(compiled)
            b,other=record_slot(native)
            assert other==layout
            target_of(bindings,a,b)
            witnesses.append(dict(compiled=a,native=b,layout=layout))
        if symbol=='graphics.tbitmap.savetoclipboardformat':
            imported=(b'gdi32.dll',b'DeleteObject')
            a,=(x for x,n in ci.names.items() if n==imported)
            b,=(x for x,n in ni.names.items() if n==imported)
            assert a in mapped['windows.deleteobject']
            target_of(bindings,a,b)
            witnesses.append(witness(ci,ni,a,b,'relative_branch'))
        if symbol=='controls.twincontrol.mainwndproc':
            a,b=application_cells(compiled,native,entries)
            target_of(bindings,a,b)
            witnesses.append(dict(compiled=a,native=b,source='Forms.Application',donor=APPLICATION.relative_to(ROOT).as_posix()))
        if row['profile']=='d7_except_sparse_link':
            code,cg,ins,_=sparse.bounded(compiled,ca,cap,cr)
            raw,ng,_,_=sparse.bounded(native,va,top,NATIVE_RUNTIMES)
            link=sparse.prove(code,ca,compiled,raw,va,native,bindings,compiled_runtimes=cr,native_runtimes=NATIVE_RUNTIMES)
            replay=sparse.replay
        else:
            assert row['profile']=='d7_frames_bounds'
            code,_,cg=frames.bounded(compiled,ca,cap,(cr['finally'],))
            raw,_,ng=frames.bounded(native,va,top,(FINALLY,))
            ins=decode(code,ca)
            patches=prove_body(code,ca,compiled,raw,va,native,bindings,finally_handlers=(FINALLY,))
            link=dict(schema=1,compiled_va=ca,native_va=va,size=size,compiled_sha256=sha(code),native_sha256=sha(raw),
                      patches=patches,instruction_sizes=[i.size for i in ins],compiled_finally_handlers=[cr['finally']])
            replay=replay_link
        assert len(code)==len(raw)==size and replay(code,ca,compiled,va,link)==raw
        indexed=sum(c['end']-c['start'] for c in chunks)
        label,={e['symbol'] for e in entries if e['address']==ca and e['symbol'].casefold()==symbol}
        proof=dict(link,va=va,name=label.partition('.')[2],symbol=label,source=owner,status='full_pascal_exact',
                   graph=cg,native_graph=ng,native_chunks=chunks,indexed_bytes=indexed,outside_index_bytes=size-indexed,
                   code=code.hex(),native=raw.hex(),operand_witnesses=witnesses)
        rec=dict(va=va,name=label.partition('.')[2],unit=label.partition('.')[0],map_symbol=label,size=size,indexed_bytes=indexed,
                 baseline_sha256=sha(raw),file_offset=native.get_offset_from_rva(va-manifest['image_base']),
                 link_proof=link,instructions=len(link['instruction_sizes']))
        key=HERE.name+'-'+seed['module']+'-'+row['profile']
        layer=layers.setdefault(key,dict(settings,module=key,origin='recovered_pascal',functions=[],
                                        claim='Delphi 7 source, named imports, RTTI and VCL application ownership.'))
        layer['functions'].append(rec)
        proofs.append(proof)
    return list(layers.values()),proofs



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
    files = {Path(__file__), cases_path, ROOT_INPUTS, RECORDS, APPLICATION, CHECKER, Path(frames.__file__),
             Path(sparse.__file__), Path(import_module(sparse.bounded.__module__).__file__),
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
