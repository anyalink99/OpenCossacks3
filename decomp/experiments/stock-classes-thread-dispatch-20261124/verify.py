"""Fresh stock Classes thread dispatch proof."""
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
from recovery_scan_anchors import mask
import d7_frames_bounds as frames
import d7_except_sparse_link as sparse
from address_link import resource_string_identity
from recovery_frame_review import RUNTIME_NAMES,NATIVE_RUNTIMES
from recovery_scan_imports import CHECKER, UniqueThunks, checker, witness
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
        if row['symbol']=='classes.tthread.synchronize':
            assert names[row['symbol']]=={row['va'],0x42e240}
        else:
            assert names.get(row['symbol'])=={row['va']},row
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


REPORTS = DECOMP/'experiments'
COMBINED = REPORTS/'combined-main-20261122/proof.json'
HOOK = REPORTS/'forms-focus-callbacks-20261119/proof.json'
RTLCONSTS = STOCK/'Rtl/Common/RTLConsts.pas'
DONORS = {
    'main_id': ('classes-threads-and-global-components-20261120',0x42e31c,'classes.tthread.waitfor',21),
    'lock': ('fast-classes-135',0x42dbec,'classes.donethreadsynchronization',1),
    'list': ('delphi-wide-unit-lifecycle-20261121',0x42f5fc,'classes.finalization',116),
    'current_id': ('classes-threads-and-global-components-20261120',0x42e31c,'classes.tthread.waitfor',15),
    'enter': ('fast-classes-115',0x423e94,'classes.treggroups.lock',5),
    'leave': ('fast-rtl-123',0x423f4c,'classes.treggroups.unlock',5),
    'close': ('fast-classes-135',0x42dbec,'classes.donethreadsynchronization',17),
    'overload': ('rtl-thread-methods-20261120',0x42e240,'classes.tthread.synchronize',29),
}
DUPLICATE_IMPORTS = {'current_id':'GetCurrentThreadId','enter':'EnterCriticalSection',
                     'leave':'LeaveCriticalSection','close':'CloseHandle'}

def donor_binding(key,compiled,native,mapped,starts,ledger,fin):
    experiment,va,name,offset=DONORS[key]
    path=REPORTS/experiment/'proof.json'
    rel=path.relative_to(ROOT).as_posix()
    sources=ledger[va]['proof_sources']
    row,=(r for r in read(path)['functions'] if r['va']==va)
    if rel not in sources:
        assert COMBINED.relative_to(ROOT).as_posix() in sources
        combined,=(r for r in read(COMBINED)['functions'] if r['va']==va)
        assert rel in combined['reports'] and combined['native_sha256']==row['native_sha256']
    size=row['size']
    assert ledger[va]['ranges']==[[va,va+size]]
    raw,nfields,_=frames.bounded(native,va,va+size,(FINALLY,))
    assert len(raw)==size and sha(raw)==row['native_sha256']
    matches=[]
    for ca in mapped[name]:
        try:
            code,fields,_=frames.bounded(compiled,ca,starts[bisect_right(starts,ca)],(fin,))
        except ValueError:
            continue
        if len(code)==size and mask(compiled,ca,size)==mask(native,va,size):
            matches.append((ca,code,fields))
    (ca,code,fields),=matches
    bindings={}
    by_off={f.offset:f for f in fields}
    native_by_off={f.offset:f for f in nfields}
    assert len(by_off)==len(native_by_off)==len(row['patches'])
    for p in row['patches']:
        f=by_off[p['offset']]
        nf=native_by_off[p['offset']]
        assert nf.target==p['native_target'] and f.kind==p['kind']==nf.kind
        assert f.width==nf.width==p['width']
        assert bindings.setdefault(f.target,nf.target)==nf.target
    patches=prove_body(code,ca,compiled,raw,va,native,bindings,finally_handlers=(FINALLY,))
    witness=dict(va=va,compiled_va=ca,source=rel,native_sha256=sha(raw),operand_offset=offset)
    link=dict(schema=1,compiled_va=ca,native_va=va,size=size,compiled_sha256=sha(code),native_sha256=sha(raw),
              patches=patches,instruction_sizes=[i.size for i in decode(code,ca)],compiled_finally_handlers=[fin])
    assert replay_link(code,ca,compiled,va,link)==raw
    if offset is None:
        return ca,va,witness
    return by_off[offset].target,native_by_off[offset].target,witness





def wake_event(compiled,native,entries,ledger):
    va=0x47DDF0
    assert HOOK.relative_to(ROOT).as_posix() in ledger[va]['proof_sources']
    row,=(r for r in read(HOOK)['functions'] if r['va']==va)
    body=image_bytes(native,va,row['size'])
    assert sha(body)==row['native_sha256']
    p,=(p for p in row['patches'] if p['kind']=='image_memory' and p['offset']==2)
    indirect=p['native_target']
    assert relocation_types(native)[indirect]==3
    b=int.from_bytes(image_bytes(native,indirect,4),'little')
    a,={e['address'] for e in entries if e['symbol'].casefold()=='classes.wakemainthread'}
    for pe,at in ((compiled,a),(native,b)):
        assert image_bytes(pe,at,8)==bytes(8)
        section=pe.get_section_by_rva(at-pe.OPTIONAL_HEADER.ImageBase)
        assert section.Characteristics & 0x80000000 and not section.Characteristics & 0x20000000
    return a,b,dict(native_donor=va,indirect_native_cell=indirect,compiled=a,native=b,width=8)


def error_cell(pe,fields):
    text='CheckSynchronize called from thread $%x, which is NOT the main thread'
    assert text in RTLCONSTS.read_text(encoding='latin1')
    refs=relocation_types(pe)
    hits={}
    for f in fields:
        if f.kind!='image_memory' or refs.get(f.target)!=3:
            continue
        desc=int.from_bytes(image_bytes(pe,f.target,4),'little')
        identity=resource_string_identity(pe,desc)
        if identity and identity[1]=={0:text}:
            hits[f.target]=desc
    (cell,desc),=hits.items()
    target=desc.to_bytes(4,'little')
    assert [at for at,k in refs.items() if k==3 and image_bytes(pe,at,4)==target]==[cell]
    return cell,dict(descriptor=desc,text=text)


def verify_carrier(home,seed,rows,native,manifest,names,ownership):
    settings={k:v for k,v in seed.items() if k not in EXCLUDED}
    compiled,mp=compile_workspace(home,settings)
    text=mp.read_text(encoding='latin1')
    entries=engine.map_entries(text,compiled)
    mapped,starts=entry_ranges(entries)
    cr={k:next(iter(mapped[n])) for k,n in RUNTIME_NAMES.items() if mapped.get(n)}
    assert all(len(mapped[RUNTIME_NAMES[k]])==1 for k in cr)
    fin=cr['finally']
    src,=(PROJECT/r['path'] for r in settings['sources'] if Path(r['path']).name.casefold()=='classes.pas')
    assert src.read_bytes()==UNITS['classes'].read_bytes()
    lines=engine.line_tables(text,compiled)['classes']
    index=engine.declarations.source_index(src)
    ledger={r['va']:r for r in read(ROOT/'recovery/accepted.json')['functions']}
    base=engine.unique_bindings(entries,names)
    base.update(osw.class_header_bindings(compiled,native)[0])
    for role,address in cr.items():assert base.setdefault(address,NATIVE_RUNTIMES[role])==NATIVE_RUNTIMES[role]
    donors={k:donor_binding(k,compiled,native,mapped,starts,ledger,fin) for k in DONORS}
    ci,ni=UniqueThunks(compiled),UniqueThunks(native)
    checks=(checker.import_thunks(compiled),checker.import_thunks(native))
    groups,proofs={},[]
    for row in rows:
        va,size,symbol=row['va'],row['size'],row['symbol']
        checking=symbol=='classes.checksynchronize'
        ca=next(iter(mapped[symbol])) if checking else donors['overload'][0]
        assert ca in mapped[symbol]
        if checking:assert len(mapped[symbol])==1
        else:assert donors['overload'][1]==va
        own=engine.declarations.source_owner(index,lines,symbol,ca,size)
        assert own['parent'] is None and own['declaration']==row['declaration']
        chunks,top=ownership[va]
        if checking:
            code,cg,ins,cf=sparse.bounded(compiled,ca,starts[bisect_right(starts,ca)],cr)
            raw,ng,_,nf=sparse.bounded(native,va,top,NATIVE_RUNTIMES)
        else:
            code,cf,cg=frames.bounded(compiled,ca,starts[bisect_right(starts,ca)],(fin,))
            raw,nf,ng=frames.bounded(native,va,top,(FINALLY,))
            ins=decode(code,ca)
        assert len(code)==len(raw)==size
        bindings=dict(base)
        witnesses=[]
        for key in ['main_id','lock','list','current_id','enter','leave']+([] if checking else ['close']):
            a,b,w=donors[key]
            if key in DUPLICATE_IMPORTS:
                expected=(b'kernel32.dll',DUPLICATE_IMPORTS[key].encode())
                assert checks[0](a)==checks[1](b)==expected
            assert any(f.target==a and g.target==b for f,g in zip(cf,nf,strict=True))
            assert bindings.setdefault(a,b)==b
            witnesses.append(dict(w,role=key,compiled_target=a,native_target=b))
        imports=['InterlockedExchange','SetEvent'] if checking else ['CreateEventA','WaitForSingleObject']
        for name in imports:
            lib=(b'kernel32.dll',name.encode())
            a,=(addr for addr,label in ci.names.items() if lib==label)
            b,=(addr for addr,label in ni.names.items() if lib==label)
            assert bindings.setdefault(a,b)==b
            witnesses.append(witness(ci,ni,a,b,'relative_branch'))
        if checking:
            a,ca_res=error_cell(compiled,cf)
            b,na_res=error_cell(native,nf)
            assert bindings.setdefault(a,b)==b
            witnesses.append(dict(compiled=a,native=b,compiled_resource=ca_res,native_resource=na_res))
            link=sparse.prove(code,ca,compiled,raw,va,native,bindings,compiled_runtimes=cr,native_runtimes=NATIVE_RUNTIMES)
            assert sparse.replay(code,ca,compiled,va,link)==raw
        else:
            a,b,event=wake_event(compiled,native,entries,ledger)
            for offset in (0,2,4):
                assert any(f.target==a+offset and g.target==b+offset for f,g in zip(cf,nf,strict=True))
                assert bindings.setdefault(a+offset,b+offset)==b+offset
            witnesses.extend([event,donors['overload'][2]])
            patches=prove_body(code,ca,compiled,raw,va,native,bindings,finally_handlers=(FINALLY,))
            link=dict(schema=1,compiled_va=ca,native_va=va,size=size,compiled_sha256=sha(code),native_sha256=sha(raw),
                      patches=patches,instruction_sizes=[i.size for i in ins],compiled_finally_handlers=[fin])
            assert replay_link(code,ca,compiled,va,link)==raw
        indexed=sum(c['end']-c['start'] for c in chunks)
        label,={e['symbol'] for e in entries if e['address']==ca and e['symbol'].casefold()==symbol}
        proofs.append(dict(link,va=va,name=label.partition('.')[2],symbol=label,source=own,status='full_pascal_exact',
                           graph=cg,native_graph=ng,native_chunks=chunks,indexed_bytes=indexed,outside_index_bytes=size-indexed,
                           code=code.hex(),native=raw.hex(),operand_witnesses=witnesses))
        rec=dict(va=va,name=label.partition('.')[2],unit='Classes',size=size,indexed_bytes=indexed,
                 baseline_sha256=sha(raw),file_offset=native.get_offset_from_rva(va-manifest['image_base']),
                 link_proof=link,instructions=len(link['instruction_sizes']))
        if len(mapped[symbol])==1:rec['map_symbol']=label
        key=HERE.name+('-exception' if checking else '-frames')
        groups[key]=dict(settings,module=key,origin='recovered_pascal',functions=[rec],claim='Delphi main-thread synchronization and request dispatch.')
    return list(groups.values()),proofs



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
    files = {Path(__file__), cases_path, ROOT_INPUTS, COMBINED, HOOK, RTLCONSTS, CHECKER, Path(frames.__file__),
             Path(sparse.__file__), Path(import_module(sparse.bounded.__module__).__file__),
             INDEX, HISTORICAL, engine.MODULE, osw.METADATA,
             DECOMP / 'experiments/save-replay-38/carrier_compile.py'}
    files.update(DECOMP / 'toolchain/c3' / name for name in (
        'address_link.py', 'graph_link.py', 'library_batch.py',
    ))
    files.update(REPORTS/e/'proof.json' for e,_,_,_ in DONORS.values())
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
