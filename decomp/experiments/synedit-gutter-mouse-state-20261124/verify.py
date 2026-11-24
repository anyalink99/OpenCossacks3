"""SynEdit mouse selection and editor gutter handling."""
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
from recovery_carriers import EXCLUDED, compile_workspace
import recovery_osw_bindings as osw
import recovery_scan_engine as engine
from recovery_scan_inputs import INDEX, IDR, Intervals, names_and_bounds, read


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
UPSTREAM = PROJECT / 'pascal-synedit78/upstream/SynEdit.pas'
ORIGIN = PROJECT / 'pascal-synedit78/upstream.json'
EDITED = PROJECT / 'pascal-synedit-gutter-mouse/SynEdit.pas'
HELPERS = {
    'synedit-78': ('pixelstorowcolumn', 'getselavail', 'invalidateselection', 'setblockbegin',
                   'getcaretxy', 'setselectionmode', 'ispointinselection', 'getoptions'),
    'fast-synedit-126': ('computecaret', 'setblockend', 'displaytobufferpos'),
    'synedit-mousedown-20261121': ('executemousedown',),
}


def mouse_source():
    old = UPSTREAM.read_bytes()
    origin = read(ORIGIN)
    assert origin['version'] == 'SynEdit2.0.6'
    assert origin['archive_sha256'] == 'bb5616177fb533f87cdeff9f7e6afef5fa4ee2d47f6cb7a2d5244026c1340a62'
    assert sha(old) == '3947ac96dbbd3e45efc952ddf3ae6ad0e6f8d0d4af807a475f96bafe2b348dd2'
    assert any(row['path'] == 'upstream/SynEdit.pas' and row['sha256'] == sha(old) for row in origin['files'])
    start = old.index(b'  if (X < fGutterWidth +2) then', old.index(b'procedure TCustomSynEdit.MouseDown'))
    end = old.index(b'  SetFocus;', start)
    expected = b'\r\n'.join((b'  if X < fGutterWidth then', b'    Include(fStateFlags, sfPossibleGutterClick);',
                              b'  if (sfPossibleGutterClick in fStateFlags) and (Button = mbRight) then',
                              b'    DoOnGutterClick(Button, X, Y);', b'', b''))
    assert EDITED.read_bytes() == old[:start] + expected + old[end:]


def dynamic_dispatch(compiled, native, ca, va):
    import struct
    _, classes = osw.class_header_bindings(compiled, native)
    row, = (r for r in classes if r['compiled_class'] == 'TCustomSynEdit')
    assert row['native_class'] == 'TCustomSynEdit' and row['compiled_instance_size'] == row['native_instance_size'] == 1080
    for pe, header, target in [(compiled,row['compiled_header'],ca), (native,row['native_header'],va)]:
        cell = header + osw.SELF - 48
        rel = relocation_types(pe)
        assert rel.get(cell) == 3
        table, = struct.unpack('<I',image_bytes(pe,cell,4))
        count, = struct.unpack('<H',image_bytes(pe,table,2))
        assert 1 <= count <= 512
        ids = struct.unpack('<'+'h'*count,image_bytes(pe,table+2,2*count))
        assert len(set(ids)) == len(ids)
        ptr = table+2+2*count+4*ids.index(-43)
        assert rel.get(ptr) == 3 and image_bytes(pe,ptr,4) == struct.pack('<I',target)
    return dict(kind='dynamic_method', message_index=-43, class_header=row)


def dependencies(compiled, native, manifest, mapped, ledger, cf, nf):
    from recovery_scan_imports import UniqueThunks, witness
    consumers = {(f.target,n.target) for f,n in zip(cf,nf,strict=True) if f.kind == n.kind == 'relative_branch'}
    found = []
    layers = manifest['pascal_layers']
    for label, suffixes in HELPERS.items():
        path = REPORTS / label / 'proof.json'
        rel = path.relative_to(ROOT).as_posix()
        rows = read(path)['functions']
        for suffix in suffixes:
            prefix = 'syneditkbdhandler.tsyneditkbdhandler.' if suffix == 'executemousedown' else 'synedit.tcustomsynedit.'
            symbol = prefix + suffix
            record, = (r for r in rows if (r.get('map_symbol') or r['symbol']).lower() == symbol)
            va, size = record['va'], record['size']
            assert rel in ledger[va]['proof_sources'] and ledger[va]['ranges'] == [[va,va+size]]
            installed, = (r for layer in layers if layer.get('origin') == 'recovered_pascal'
                          for r in layer['functions'] if r['va'] == va)
            assert installed['map_symbol'].lower() == symbol and installed['size'] == size
            assert sha(image_bytes(native,va,size)) == installed['baseline_sha256'] == record['native_sha256']
            ca, = mapped[symbol]
            assert (ca,va) in consumers and mask(compiled,ca,size) == mask(native,va,size)
            found.append((ca,va,dict(kind='accepted_callee',symbol=symbol,report=rel,
                                     native_sha256=record['native_sha256'],size=size)))
    ca, = mapped['windows.setfocus']
    va, = {v for c,v in consumers if c==ca}
    api = witness(UniqueThunks(compiled),UniqueThunks(native),ca,va,'relative_branch')
    assert api and api['library'] == 'user32.dll' and api['symbol'] == 'SetFocus'
    found.append((ca,va,api))
    return found



def settings_for(seed):
    new='pascal-synedit-gutter-mouse'
    conf={k:v for k,v in seed.items() if k not in EXCLUDED}
    sources=[x for x in conf['sources'] if x['path'] not in ('pascal-synedit78/upstream/SynEdit.pas','pascal-synedit78/SynProbe.dpr')]
    for file in ('SynEdit.pas','SynProbe.dpr'):
        path=new+'/'+file
        sources.append(dict(path=path,sha256=sha((PROJECT/path).read_bytes())))
    return dict(conf,source_directory=new,sources=sources)


def verify_carrier(home,seed,rows,native,manifest,names,ownership):
    mouse_source()
    settings = settings_for(seed)
    compiled,mp=compile_workspace(home,settings)
    text=mp.read_text(encoding='latin1')
    entries=engine.map_entries(text,compiled)
    mapped,starts=entry_ranges(entries)
    fin,=mapped['system.@handlefinally']
    lines = engine.line_tables(text, compiled)['synedit']
    index = engine.declarations.source_index(EDITED)
    ledger={r['va']:r for r in read(ROOT/'recovery/accepted.json')['functions']}
    base=engine.unique_bindings(entries,names)
    base.update(osw.class_header_bindings(compiled,native)[0])
    assert base.setdefault(fin,FINALLY)==FINALLY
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
        witnesses = [dynamic_dispatch(compiled, native, ca, va)]
        for x, y, proof in dependencies(compiled, native, manifest, mapped, ledger, cf, nf):
            assert bindings.setdefault(x,y) == y
            witnesses.append(dict(proof, compiled_target=x, native_target=y))
        patches=prove_body(code,ca,compiled,raw,va,native,bindings,finally_handlers=(FINALLY,))
        link=dict(schema=1,compiled_va=ca,native_va=va,size=size,compiled_sha256=sha(code),native_sha256=sha(raw),
                  patches=patches,instruction_sizes=[i.size for i in decode(code,ca)],compiled_finally_handlers=[fin])
        assert replay_link(code,ca,compiled,va,link)==raw
        indexed=sum(c['end']-c['start'] for c in chunks)
        label,={e['symbol'] for e in entries if e['address']==ca and e['symbol'].casefold()==symbol}
        proofs.append(dict(link,va=va,name=label.partition('.')[2],symbol=label,source=own,status='full_pascal_exact',
                           graph=cg,native_graph=ng,native_chunks=chunks,indexed_bytes=indexed,outside_index_bytes=size-indexed,
                           code=code.hex(),native=raw.hex(),operand_witnesses=witnesses))
        records.append(dict(va=va,name=label.partition('.')[2],unit='SynEdit',map_symbol=label,size=size,indexed_bytes=indexed,
                            baseline_sha256=sha(raw),file_offset=native.get_offset_from_rva(va-manifest['image_base']),
                            link_proof=link,instructions=len(link['instruction_sizes'])))
    layer=dict(settings,module=HERE.name+'-frames',origin='recovered_pascal',functions=records,
               claim='Source reconstruction of SynEdit mouse selection and native editor-gutter click handling.')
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
    files = {Path(__file__), cases_path, ROOT_INPUTS, UPSTREAM, ORIGIN, Path(frames.__file__),
             INDEX, HISTORICAL, engine.MODULE, osw.METADATA,
             DECOMP / 'experiments/save-replay-38/carrier_compile.py'}
    files.update(DECOMP / 'toolchain/c3' / name for name in (
        'address_link.py', 'graph_link.py', 'library_batch.py',
    ))
    from recovery_scan_imports import CHECKER
    files.add(CHECKER)
    files.update(REPORTS / name / 'proof.json' for name in HELPERS)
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
