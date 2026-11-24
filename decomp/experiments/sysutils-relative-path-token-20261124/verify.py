"""Rebuild the nested SysUtils path tokenizer and verify both of its native ownership anchors."""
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


STOCK = REFERENCE / 'delphi7/Source'
UNITS = {'sysutils': STOCK / 'Rtl/Sys/SysUtils.pas'}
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
SIBLING = REPORTS / 'rtl-relative-path-20261121/proof.json'
PARENT = 'function ExtractRelativePath(const BaseName, DestName: string): string;'


def settings_for(seed):
    directory = 'pascal-rtl-relative-token'
    settings = {key: value for key, value in seed.items() if key not in EXCLUDED}
    sources = [row for row in settings['sources'] if row['path'] not in (
        'pascal-fast-rtl-123/SysUtils.pas',
        'pascal-rtl-relative-path-20261120/RTLRelativePathProbe.dpr',
    )]
    for filename in ('SysUtils.pas', 'RTLRelativePathProbe.dpr'):
        path = directory + '/' + filename
        sources.append(dict(path=path, sha256=sha((PROJECT / path).read_bytes())))
    return dict(settings, source_directory=directory, sources=sources)


def owner_witness(compiled, native, mapped, starts, names, declarations, lines, finally_handler):
    sibling, = read(SIBLING)['functions']
    va = sibling['va']
    assert va == 0x40D27C and sibling['source']['parent'] == PARENT
    accepted, = (r for r in read(ROOT / 'recovery/accepted.json')['functions'] if r['va'] == va)
    combined, = (r for r in read(COMBINED)['functions'] if r['va'] == va)
    assert COMBINED.relative_to(ROOT).as_posix() in accepted['proof_sources']
    assert SIBLING.relative_to(ROOT).as_posix() in combined['reports']
    assert combined['native_sha256'] == sibling['native_sha256']
    helper, = mapped['sysutils.extractfilepathnodrive']
    token, = mapped['sysutils.next']
    parent, = mapped['sysutils.extractrelativepath']
    assert helper < token < parent
    assert mask(compiled, helper, sibling['size']) == mask(native, va, sibling['size'])
    assert sha(image_bytes(native, va, sibling['size'])) == sibling['native_sha256']
    source = engine.declarations.source_owner(declarations, lines, 'sysutils.extractfilepathnodrive',
                                               helper, sibling['size'])
    assert source['parent'] == PARENT and source['declaration'] == sibling['source']['declaration']
    native_parent, = names['sysutils.sub_0040d310']
    native_token, = names['sysutils.sub_0040d2e0']
    assert va + sibling['size'] == native_token and native_token + 48 == native_parent
    _, left, _ = frames.bounded(compiled, parent, starts[bisect_right(starts, parent)], (finally_handler,))
    _, right, _ = frames.bounded(native, native_parent, native_parent + 438, (FINALLY,))
    def calls(fields, known, next_token):
        return ['sibling' if field.target == known else 'token' for field in fields
                if field.kind == 'relative_branch' and field.target in (known, next_token)]
    sequence = ['sibling'] * 2 + ['token'] * 5
    assert calls(left, helper, token) == calls(right, va, native_token) == sequence
    return dict(parent=PARENT, compiled_parent=parent, native_parent=native_parent,
                sibling_va=va, sibling_compiled=helper, sibling_sha256=sibling['native_sha256'],
                source=SIBLING.relative_to(ROOT).as_posix(), call_order=sequence)



def verify_carrier(home,seed,rows,native,manifest,names,ownership):
    settings=settings_for(seed)
    compiled,mp=compile_workspace(home,settings)
    text=mp.read_text(encoding='latin1')
    entries=engine.map_entries(text,compiled)
    mapped,starts=entry_ranges(entries)
    fin,=mapped['system.@handlefinally']
    source = PROJECT / 'pascal-rtl-relative-token/SysUtils.pas'
    stock = UNITS['sysutils'].read_bytes()
    assert sha(stock) == 'a9d2ae6a5df749a44b4fb25caed779f200ce47640666aecd63d48eaae8b33660'
    begin = b'  function Next(var Lead: PChar): PChar;'
    outer = b'\r\nbegin\r\n  if SameFilename('
    left = stock.index(begin)
    right = stock.index(outer, left)
    adapted = source.read_bytes()
    assert adapted[:left] == stock[:left] and adapted[adapted.index(outer,left):] == stock[right:]
    lines = engine.line_tables(text, compiled)['sysutils']
    index = engine.declarations.source_index(source)
    base = engine.unique_bindings(entries, names)
    witness = owner_witness(compiled, native, mapped, starts, names, index, lines, fin)
    records,proofs=[],[]
    for row in rows:
        va,size,symbol=row['va'],row['size'],row['symbol']
        ca,=mapped[symbol]
        own=engine.declarations.source_owner(index,lines,symbol,ca,size)
        assert own['parent'] == PARENT and own['declaration'] == 'function Next(var Lead: PChar): PChar;'
        chunks,top=ownership[va]
        code,cf,cg=frames.bounded(compiled,ca,starts[bisect_right(starts,ca)],(fin,))
        raw,nf,ng=frames.bounded(native,va,top,(FINALLY,))
        assert len(code)==len(raw)==size
        scan, = mapped['sysutils.ansistrscan']
        native_scan, = names['sysutils.ansistrscan']
        assert base[scan] == native_scan == 0x411DE0
        for fields, start, callee in ((cf, ca, scan), (nf, va, native_scan)):
            assert [(f.offset, f.width, f.kind, f.target) for f in fields] == [
                (17, 1, 'relative_branch', start + 41),
                (23, 4, 'relative_branch', callee),
                (33, 1, 'relative_branch', start + 41),
            ]
        bindings = base
        witnesses = [witness, dict(symbol='SysUtils.AnsiStrScan', operand_offset=23,
                                   compiled_target=scan, native_target=native_scan)]
        patches=prove_body(code,ca,compiled,raw,va,native,bindings,finally_handlers=(FINALLY,))
        link=dict(schema=1,compiled_va=ca,native_va=va,size=size,compiled_sha256=sha(code),native_sha256=sha(raw),
                  patches=patches,instruction_sizes=[i.size for i in decode(code,ca)],compiled_finally_handlers=[fin])
        assert replay_link(code,ca,compiled,va,link)==raw
        indexed=sum(c['end']-c['start'] for c in chunks)
        label,={e['symbol'] for e in entries if e['address']==ca and e['symbol'].casefold()==symbol}
        proofs.append(dict(link,va=va,name=label.partition('.')[2],symbol=label,source=own,status='full_pascal_exact',
                           graph=cg,native_graph=ng,native_chunks=chunks,indexed_bytes=indexed,outside_index_bytes=size-indexed,
                           code=code.hex(),native=raw.hex(),operand_witnesses=witnesses))
        records.append(dict(va=va,name=label.partition('.')[2],unit='SysUtils',map_symbol=label,size=size,indexed_bytes=indexed,
                            baseline_sha256=sha(raw),file_offset=native.get_offset_from_rva(va-manifest['image_base']),
                            link_proof=link,instructions=len(link['instruction_sizes'])))
    layer=dict(settings,module=HERE.name+'-frames',origin='recovered_pascal',functions=records,
               claim='Nested path tokenizer preserving the returned component while advancing the cursor.')
    return [layer],proofs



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
    files.add(SIBLING)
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
