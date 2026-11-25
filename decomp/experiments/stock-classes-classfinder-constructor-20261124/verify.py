"""Fresh stock Classes class finder constructor proof."""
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


DONOR = DECOMP / 'experiments/delphi-stock-class-registration-20261120/proof.json'


def registry_init(image, cell, constructor):
    refs = relocation_types(image)
    matches = []
    for at, kind in refs.items():
        if kind != 3 or image_bytes(image,at,4) != cell.to_bytes(4,'little'):
            continue
        sequence = image_bytes(image, at-13, 17)
        if sequence[:3] != bytes.fromhex('b201a1') or sequence[7] != 0xe8 or sequence[12] != 0xa3:
            continue
        if at-1+int.from_bytes(sequence[8:12],'little',signed=True) != constructor:
            continue
        vmt_cell = int.from_bytes(sequence[3:7],'little')
        assert refs[at-10] == refs[vmt_cell] == 3
        assert int.from_bytes(image_bytes(image,vmt_cell,4),'little') == vmt_cell+76
        matches.append(at)
    at, = matches
    section=image.get_section_by_rva(cell-image.OPTIONAL_HEADER.ImageBase)
    assert section.Characteristics & 0x80000000 and not section.Characteristics & 0x20000000
    off=cell-image.OPTIONAL_HEADER.ImageBase-section.VirtualAddress
    assert 0 <= off <= section.Misc_VirtualSize-4
    assert off >= section.SizeOfRawData or image_bytes(image,cell,4) == bytes(4)
    return at


def verify_carrier(home, seed, rows, native, manifest, names, ownership):
    row, = rows
    va,size,symbol = row['va'],row['size'],row['symbol']
    settings = {k:v for k,v in seed.items() if k not in EXCLUDED}
    compiled,mp = compile_workspace(home,settings)
    text = mp.read_text(encoding='latin1')
    entries = engine.map_entries(text,compiled)
    mapped,starts = entry_ranges(entries)
    ca, = mapped[symbol]
    fin, = mapped['system.@handlefinally']
    lines = engine.line_tables(text,compiled)['classes']
    src, = (PROJECT / p['path'] for p in settings['sources'] if Path(p['path']).name.casefold() == 'classes.pas')
    assert src.read_bytes() == UNITS['classes'].read_bytes()
    owner = engine.declarations.source_owner(engine.declarations.source_index(src),lines,symbol,ca,size)
    assert owner['declaration'].casefold().startswith('constructor tclassfinder.create(') and owner['parent'] is None
    chunks,top = ownership[va]
    code,cf,cg = frames.bounded(compiled,ca,starts[bisect_right(starts,ca)],(fin,))
    raw,nf,ng = frames.bounded(native,va,top,(FINALLY,))
    assert len(code)==len(raw)==size
    accepted, = (r for r in read(ROOT/'recovery/accepted.json')['functions'] if r['va']==0x424278)
    assert DONOR.relative_to(ROOT).as_posix() in accepted['proof_sources']
    donor = read(DONOR)
    row, = donor['functions']
    assert row['va'] == accepted['va'] and sha(image_bytes(native,row['va'],row['size'])) == row['native_sha256']
    anchor, = (binding for binding in donor['bindings'].values() if binding.get('kind')=='Named Classes RegGroups initialized by typed constructor')
    nc = anchor['native']
    cc, = {e['address'] for e in entries if e['symbol'].casefold()=='classes.reggroups'}
    ctor, = mapped['classes.treggroups.create']
    nctor, = names['classes.treggroups.create']
    new_init=registry_init(compiled,cc,ctor)
    old_init=registry_init(native,nc,nctor)
    assert old_init==anchor['native_writer']
    pascal=src.read_text(encoding='latin1')
    needle='RegGroups := TRegGroups.Create;'
    assert pascal.count(needle)==1
    line=pascal.count('\n',0,pascal.index(needle))+1
    assert any(new_init-13 <= at <= new_init+4 and abs(ln-line)<=1 for at,ln in lines)
    bindings=engine.unique_bindings(entries,names)
    bindings.update(osw.class_header_bindings(compiled,native)[0])
    assert bindings.setdefault(fin,FINALLY)==FINALLY and bindings.setdefault(cc,nc)==nc
    patches=prove_body(code,ca,compiled,raw,va,native,bindings,finally_handlers=(FINALLY,))
    link=dict(schema=1,compiled_va=ca,native_va=va,size=size,compiled_sha256=sha(code),native_sha256=sha(raw),
              patches=patches,instruction_sizes=[i.size for i in decode(code,ca)],compiled_finally_handlers=[fin])
    assert replay_link(code,ca,compiled,va,link)==raw
    indexed=sum(c['end']-c['start'] for c in chunks)
    label, = {e['symbol'] for e in entries if e['address']==ca and e['symbol'].casefold()==symbol}
    proof=dict(link,va=va,symbol=label,name=label.partition('.')[2],source=owner,status='full_pascal_exact',
               graph=cg,native_graph=ng,native_chunks=chunks,indexed_bytes=indexed,outside_index_bytes=size-indexed,
               code=code.hex(),native=raw.hex(),registry=dict(compiled=cc,native=nc,compiled_writer=new_init,
                                                             native_writer=old_init,donor=row['va']))
    rec=dict(va=va,name=label.partition('.')[2],unit='Classes',map_symbol=label,size=size,indexed_bytes=indexed,
             baseline_sha256=sha(raw),file_offset=native.get_offset_from_rva(va-manifest['image_base']),
             link_proof=link,instructions=len(link['instruction_sizes']))
    return [dict(settings,module=HERE.name+'-frames',origin='recovered_pascal',functions=[rec],
                 claim='Stock TClassFinder constructor with typed registration registry and complete cleanup.')],[proof]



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
    files = {Path(__file__), cases_path, ROOT_INPUTS, DONOR, Path(frames.__file__),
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
