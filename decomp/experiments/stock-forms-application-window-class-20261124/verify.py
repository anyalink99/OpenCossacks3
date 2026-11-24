"""Fresh source proof for the Delphi 7 application window."""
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
UNITS = {name.lower(): STOCK / 'Vcl' / (name + '.pas') for name in ('Forms',)}
FINALLY = 0x404D1C
HISTORICAL = REFERENCE / 'native_ranges.json'
ROOT_INPUTS = HERE / 'root-inputs.json'


def encoded(value):
    return (json.dumps(value, indent=2, sort_keys=True) + '\n').encode()


def verify_ownership(rows, manifest, ledger, names, spans, starts, index, replay):
    for row in rows:
        assert row['symbol'] == 'forms.tapplication.createhandle'
        assert names['forms.sub_0047b500'] == {row['va']}, row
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
    'set_long': ('fast-vcl-109', 0x4733b4, 'forms.showmdiclientedge', 49),
    'send_message': ('commctrl-listview-methods-20261118', 0x43ac04, 'commctrl.listview_finditem', 9),
    'set_class_long': ('vcl-application-lifecycle-20261120', 0x47d1dc, 'forms.tapplication.iconchanged', 52),
    'system_menu': ('fast-vcl-109', 0x477f00, 'forms.modifysystemmenu', 76),
    'delete_menu': ('delphi-stock-support-units-20261120', 0x43d998, 'toolwin.modifysystemmenu', 79),
    'get_class_info': ('vcl-dialog-flags-main-instance-20261119', 0x48f0dc, 'controls.twincontrol.createsubclass', 26),
    'register_class': ('classes-window-instance-lifetime-20261120', 0x42f520, 'classes.allocatehwnd', 85),
    'is_console': ('sysutils-bool-and-exception-display-20261120', 0x410ce8, 'sysutils.showexception', 21),
    'default_proc': ('fast-vcl-129', 0x4461e4, 'clipbrd.tclipboard.wndproc', 22),
    'hinstance': ('vcl-forms-window-startup-20261119', 0x47a360, 'forms.tscreen.createcursors', 48),
    'load_string': ('fast-rtl-123', 0x410e90, 'sysutils.exception.createres', 27),
    'screen_metric': ('fast-vcl-113', 0x47a1f4, 'forms.tscreen.getdesktopheight', 3),
    'new_style': ('vcl-standard-dispatch-off-index-20261119', 0x469e84, 'stdctrls.tcustomcombo.cmctl3dchanged', 7),
}


def prove_window_class(pe, defproc):
    """Resolve the writable WNDCLASS from its complete initializer."""
    import struct
    rows = []
    relocs = relocation_types(pe)
    for section in pe.sections:
        if not section.Characteristics & 0x80000000 or section.Characteristics & 0x20000000:
            continue
        base = pe.OPTIONAL_HEADER.ImageBase + section.VirtualAddress
        raw = section.get_data()[:section.Misc_VirtualSize]
        prefix = struct.pack('<9I', 0, defproc, 0, 0, 0, 0, 0, 0, 0)
        offset = raw.find(prefix)
        while offset >= 0:
            start = base + offset
            if (offset % 4 == 0 and offset + 40 <= len(raw)
                    and {i for i in range(40) if start+i in relocs} == {4, 36}):
                name, = struct.unpack_from('<I', raw, offset+36)
                if image_bytes(pe, name, 13) == b'TApplication\x00':
                    rows.append(start)
            offset = raw.find(prefix, offset+1)
    start, = rows
    return start


def creation_evidence(compiled, native, entries, mapped, starts, names, donors, bindings,
                      ca, va, cf, nf, fin):
    import struct
    from address_link import resource_string_identity
    from recovery_scan_imports import UniqueThunks, witness
    compiled_imports, native_imports = UniqueThunks(compiled), UniqueThunks(native)
    values = [(a, b, data) for a, b, data in donors.values()]
    defproc, original_proc, _ = donors['default_proc']
    window = prove_window_class(compiled, defproc)
    native_window = prove_window_class(native, original_proc)
    assert {e['address'] for e in entries if e['symbol'].lower() == 'forms.windowclass'} == {window}
    for offset in (0, 4, 16, 36):
        values.append((window+offset, native_window+offset,
                       dict(kind='declared_WNDCLASS', field_offset=offset)))

    members = {a.offset:(a, b) for a,b in zip(cf,nf,strict=True) if a.offset == b.offset}
    hinst, old_hinst, _ = donors['hinstance']
    resource, native_resource = members[133]
    for pe, f, instance in [(compiled, resource, hinst), (native, native_resource, old_hinst)]:
        assert f.kind == 'image_memory' and relocation_types(pe).get(f.target) == 3
        descriptor, = struct.unpack('<I', image_bytes(pe, f.target, 4))
        assert resource_string_identity(pe, descriptor) == (instance, {0: 'Error creating window class'})
        assert image_bytes(pe, f.target, 4) == struct.pack('<I', descriptor)
    values.append((resource.target, native_resource.target, dict(kind='Consts.SWindowClass')))

    wrapper, original = members[240]
    assert wrapper.kind == original.kind == 'relative_branch'
    assert mapped['windows.createwindow'] == {wrapper.target}
    cc, fields, cg = frames.bounded(compiled, wrapper.target, starts[bisect_right(starts, wrapper.target)], (fin,))
    nc, old_fields, ng = frames.bounded(native, original.target, original.target + len(cc), (FINALLY,))
    local = dict(bindings)
    assert len(cc) == len(nc) == 85
    assert [f.offset for f in fields] == [f.offset for f in old_fields] == [15, 62, 71]
    for i, system_symbol in ((0, 'system.get8087cw'), (2, 'system.set8087cw')):
        assert mapped[system_symbol] == {fields[i].target} and names[system_symbol] == {old_fields[i].target}
        assert local[fields[i].target] == old_fields[i].target
    winapi = witness(compiled_imports, native_imports, fields[1].target, old_fields[1].target, fields[1].kind)
    assert winapi and winapi['symbol'] == 'CreateWindowExA' and winapi['library'] == 'user32.dll'
    assert local.setdefault(fields[1].target, old_fields[1].target) == old_fields[1].target
    patches = prove_body(cc, wrapper.target, compiled, nc, original.target, native, local)
    link = dict(schema=1, compiled_va=wrapper.target, native_va=original.target, size=len(cc),
                compiled_sha256=sha(cc), native_sha256=sha(nc), patches=patches,
                instruction_sizes=[ins.size for ins in decode(cc, wrapper.target)])
    assert replay_link(cc, wrapper.target, compiled, original.target, link) == nc
    values.append((wrapper.target, original.target, dict(kind='Windows.CreateWindow', link=link, import_id=winapi)))
    for a, b in members.values():
        api = witness(compiled_imports, native_imports, a.target, b.target, a.kind)
        if api:
            values.append((a.target, b.target, api))

    parents = []
    constructor, = mapped['forms.tapplication.create']
    original_constructor, = names['forms.tapplication.create']
    original_destroy, = names['forms.tapplication.destroy']
    for pe, start, end, target in [(compiled, constructor, starts[bisect_right(starts,constructor)], ca),
                                   (native, original_constructor, original_destroy, va)]:
        code = image_bytes(pe, start, end-start)
        # IsLibrary byte test, jump past the call, Self in EAX, and the next flag store.
        trace = bytes.fromhex('80380075078bc3e8')
        hits = [i for i in range(len(code)-14) if code.startswith(trace,i)
                and start+i+12+struct.unpack_from('<i',code,i+8)[0] == target
                and code[i+12:i+16] == bytes.fromhex('c6435901')]
        offset, = hits
        parents.append(start+offset+7)
    return values, dict(kind='TApplication.Create', compiled_call=parents[0], native_call=parents[1])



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
    owners = {}
    for unit, stock in UNITS.items():
        src, = (PROJECT / r['path'] for r in settings['sources']
                if Path(r['path']).name.lower() == stock.name.lower())
        assert src.read_bytes() == stock.read_bytes()
        owners[unit] = (engine.declarations.source_index(src), engine.line_tables(text, compiled)[unit])
    ledger={r['va']:r for r in read(ROOT/'recovery/accepted.json')['functions']}
    base=engine.unique_bindings(entries,names)
    base.update(osw.class_header_bindings(compiled,native)[0])
    assert base.setdefault(fin,FINALLY)==FINALLY
    donors={k:donor_binding(k,compiled,native,mapped,starts,ledger,fin) for k in DONORS}
    records,proofs=[],[]
    for row in rows:
        va,size,symbol=row['va'],row['size'],row['symbol']
        ca,=mapped[symbol]
        unit = symbol.partition('.')[0]
        index, lines = owners[unit]
        own=engine.declarations.source_owner(index,lines,symbol,ca,size)
        assert own['parent'] is None
        chunks,top=ownership[va]
        code,cf,cg=frames.bounded(compiled,ca,starts[bisect_right(starts,ca)],(fin,))
        raw,nf,ng=frames.bounded(native,va,top,(FINALLY,))
        assert len(code)==len(raw)==size
        bindings=dict(base)
        witnesses=[]
        selected, parent = creation_evidence(compiled, native, entries, mapped, starts, names, donors,
                                             bindings, ca, va, cf, nf, fin)
        witnesses.append(parent)
        for a,b,w in selected:
            assert bindings.setdefault(a,b)==b
            assert any(f.target==a and g.target==b for f,g in zip(cf,nf,strict=True))
            witnesses.append(dict(w,compiled_target=a,native_target=b))
        patches=prove_body(code,ca,compiled,raw,va,native,bindings,finally_handlers=(FINALLY,))
        link=dict(schema=1,compiled_va=ca,native_va=va,size=size,compiled_sha256=sha(code),native_sha256=sha(raw),
                  patches=patches,instruction_sizes=[i.size for i in decode(code,ca)],compiled_finally_handlers=[fin])
        assert replay_link(code,ca,compiled,va,link)==raw
        indexed=sum(c['end']-c['start'] for c in chunks)
        label,={e['symbol'] for e in entries if e['address']==ca and e['symbol'].casefold()==symbol}
        proofs.append(dict(link,va=va,name=label.partition('.')[2],symbol=label,source=own,status='full_pascal_exact',
                           graph=cg,native_graph=ng,native_chunks=chunks,indexed_bytes=indexed,outside_index_bytes=size-indexed,
                           code=code.hex(),native=raw.hex(),operand_witnesses=witnesses))
        records.append(dict(va=va,name=label.partition('.')[2],unit=UNITS[unit].stem,map_symbol=label,size=size,indexed_bytes=indexed,
                            baseline_sha256=sha(raw),file_offset=native.get_offset_from_rva(va-manifest['image_base']),
                            link_proof=link,instructions=len(link['instruction_sizes'])))
    layer=dict(settings,module=HERE.name+'-frames',origin='recovered_pascal',functions=records,
               claim='Stock Delphi application window class registration, creation and menu configuration.')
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
    files = {Path(__file__), cases_path, ROOT_INPUTS, COMBINED, Path(frames.__file__),
             INDEX, HISTORICAL, engine.MODULE, osw.METADATA,
             DECOMP / 'experiments/save-replay-38/carrier_compile.py'}
    files.update(DECOMP / 'toolchain/c3' / name for name in (
        'address_link.py', 'graph_link.py', 'library_batch.py',
    ))
    files.update(REPORTS/e/'proof.json' for e,_,_,_ in DONORS.values())
    from recovery_scan_imports import CHECKER
    files.add(CHECKER)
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
