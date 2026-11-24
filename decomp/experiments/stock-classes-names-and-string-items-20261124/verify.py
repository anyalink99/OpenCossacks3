"""Delphi 7 global component name validation and string list updates."""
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
import recovery_dcu_retirement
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


REPORTS = DECOMP/'experiments'
COMBINED = REPORTS/'combined-main-20261122/proof.json'
DONORS = {
    'namespace': ('delphi-wide-unit-lifecycle-20261121', 0x42f6ac, 'classes.classes', 63),
    'sync_event': ('fast-classes-135', 0x42dc04, 'classes.resetsyncevent', 1),
    'classes.isuniqueglobalcomponentname': ('rtl-core-20261116', 0x42a8c8, 'classes.finduniquename', 63),
    'classes.tstrings.setnamevalueseparator': ('fast-classes-103', 0x427534, 'classes.tstrings.getnamevalueseparator', 14),
    'classes.tstringlist.exchangeitems': ('classes-string-list-and-filer-20261120', 0x4277a8, 'classes.tstringlist.exchange', 74),
}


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


def verify_carrier(home,seed,rows,native,manifest,names,ownership):
    settings={k:v for k,v in seed.items() if k not in EXCLUDED}
    compiled,mp=compile_workspace(home,settings)
    text=mp.read_text(encoding='latin1')
    entries=engine.map_entries(text,compiled)
    mapped,starts=entry_ranges(entries)
    fin,=mapped['system.@handlefinally']
    src,=(PROJECT/r['path'] for r in settings['sources'] if Path(r['path']).name.casefold()=='classes.pas')
    assert src.read_bytes()==UNITS['classes'].read_bytes()
    lines=engine.line_tables(text,compiled)['classes']
    index=engine.declarations.source_index(src)
    ledger={r['va']:r for r in read(ROOT/'recovery/accepted.json')['functions']}
    base=engine.unique_bindings(entries,names)
    base.update(osw.class_header_bindings(compiled,native)[0])
    assert base.setdefault(fin,FINALLY)==FINALLY
    donors={k:donor_binding(k,compiled,native,mapped,starts,ledger,fin) for k in DONORS}
    records,proofs=[],[]
    for row in rows:
        va,size,symbol=row['va'],row['size'],row['symbol']
        ca,=mapped[symbol]
        own=engine.declarations.source_owner(index,lines,symbol,ca,size)
        assert own['parent'] is None
        chunks,top=ownership[va]
        code,cf,cg=frames.bounded(compiled,ca,starts[bisect_right(starts,ca)],(fin,))
        raw,nf,ng=frames.bounded(native,va,top,(FINALLY,))
        assert len(code)==len(raw)==size
        bindings=dict(base)
        witnesses=[]
        caller_target, native_target, caller = donors[symbol]
        assert (caller_target, native_target) == (ca, va)
        witnesses.append(dict(caller, kind='accepted_caller'))
        if symbol == 'classes.isuniqueglobalcomponentname':
            lo, native_lo, left = donors['namespace']
            hi, native_hi, right = donors['sync_event']
            cells = {e['symbol'].lower(): e['address'] for e in entries
                     if lo <= e['address'] <= hi}
            assert cells == {'classes.globalnamespace': lo,
                             'classes.isuniqueglobalcomponentnameproc': lo + 4,
                             'classes.syncevent': hi}
            assert hi - lo == native_hi - native_lo == 8
            for pe, addr in [(compiled, lo), (native, native_lo)]:
                rva = addr - pe.OPTIONAL_HEADER.ImageBase
                section = pe.get_section_by_rva(rva)
                assert section.Characteristics & 0x80000000 and not section.Characteristics & 0x20000000
                assert section.contains_rva(rva + 11) and addr % 4 == 0
            callback, native_callback = lo + 4, native_lo + 4
            refs = [(f.offset, n.offset) for f, n in zip(cf, nf, strict=True)
                    if f.target == callback and n.target == native_callback]
            assert refs == [(5, 5), (16, 16)]
            assert bindings.setdefault(callback, native_callback) == native_callback
            witnesses.append(dict(kind='declared_callback_between_two_globals',
                                  lower=left, upper=right, compiled=callback, native=native_callback))
        patches=prove_body(code,ca,compiled,raw,va,native,bindings,finally_handlers=(FINALLY,))
        link=dict(schema=1,compiled_va=ca,native_va=va,size=size,compiled_sha256=sha(code),native_sha256=sha(raw),
                  patches=patches,instruction_sizes=[i.size for i in decode(code,ca)],compiled_finally_handlers=[fin])
        assert replay_link(code,ca,compiled,va,link)==raw
        indexed=sum(c['end']-c['start'] for c in chunks)
        label,={e['symbol'] for e in entries if e['address']==ca and e['symbol'].casefold()==symbol}
        proofs.append(dict(link,va=va,name=label.partition('.')[2],symbol=label,source=own,status='full_pascal_exact',
                           graph=cg,native_graph=ng,native_chunks=chunks,indexed_bytes=indexed,outside_index_bytes=size-indexed,
                           code=code.hex(),native=raw.hex(),operand_witnesses=witnesses))
        records.append(dict(va=va,name=label.partition('.')[2],unit='Classes',map_symbol=label,size=size,indexed_bytes=indexed,
                            baseline_sha256=sha(raw),file_offset=native.get_offset_from_rva(va-manifest['image_base']),
                            link_proof=link,instructions=len(link['instruction_sizes'])))
    layer=dict(settings,module=HERE.name+'-frames',origin='recovered_pascal',functions=records,
               claim='Delphi component name validation, string item exchange and separator updates.')
    return [layer],proofs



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
    retirements = []
    dcu_vas = {0x42754c, 0x427804}
    for i, layer in enumerate(manifest['pascal_layers']):
        if layer.get('origin') == 'stock_dcu':
            keep = [f for f in layer['functions'] if f['va'] not in dcu_vas]
            if keep != layer['functions']:
                retained = dict(layer, functions=keep)
                retirements.append((layer, retained))
                manifest['pascal_layers'][i] = retained
    retired = {f['va'] for old, new in retirements for f in old['functions'] if f not in new['functions']}
    assert retired == (dcu_vas if args.install else set())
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
    files.update(REPORTS/e/'proof.json' for e,_,_,_ in DONORS.values())
    files.update(UNITS.values())
    files.update(PROJECT / source['path'] for layer in layers for source in layer['sources'])
    pins = {path.relative_to(DECOMP).as_posix(): sha(path.read_bytes()) for path in files}
    installed = [layer for layer in manifest['pascal_layers']
                 if layer.get('module', '').startswith(HERE.name + '-')]
    if args.install:
        assert not installed
        for old, retained in retirements:
            recovery_dcu_retirement.exchange(old, retained, layers)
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
