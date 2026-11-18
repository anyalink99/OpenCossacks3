"""Verify VCL callbacks that use named Windows import thunks or IAT cells."""
import argparse
from collections import defaultdict
import importlib.util
import json
from pathlib import Path
import re
import shutil
import tempfile

HERE = Path(__file__).resolve().parent
DYNAMIC = HERE.parent / 'vcl-control-message-dispatch-20261118'
spec = importlib.util.spec_from_file_location('_vcl_windows_dispatch', DYNAMIC / 'verify.py')
dynamic = importlib.util.module_from_spec(spec)
spec.loader.exec_module(dynamic)
from address_link import decode, image_bytes, relocation_types, replay_link
from graph_link import code_symbols

D, ROOT, vcl, read, sha, ptr = dynamic.D, dynamic.ROOT, dynamic.vcl, dynamic.read, dynamic.sha, dynamic.ptr
virtual = dynamic.base


def prove(compiled, native, map_text, manifest, contract, rows):
    entries = vcl.base.b.b.b.map_entries(map_text, compiled)
    code_names = defaultdict(set)
    for r in entries:
        if r['segment'] == 1:
            code_names[r['symbol']].add(r['address'])
    def address(symbol):
        at, = code_names[symbol]
        return at

    reloc_c, reloc_n = relocation_types(compiled), relocation_types(native)
    classes = {}
    def class_pair(name, width):
        if name not in classes:
            cv, nv = vcl.prior.class_identity(compiled, native, name)
            assert ptr(compiled, cv-40) == ptr(native, nv-40) == width
            assert ptr(compiled, cv-76) == cv and ptr(native, nv-76) == nv
            assert reloc_c.get(cv-76) == reloc_n.get(nv-76) == 3
            classes[name] = dict(compiled_vmt=cv, native_vmt=nv, size=width)
        r = classes[name]
        assert r['size'] == width
        return r['compiled_vmt'], r['native_vmt']

    def thunk(pe, va, reloc, imports, expected):
        blob = image_bytes(pe, va, 6)
        assert blob[:2] == b'\xff\x25' and reloc.get(va+2) == 3
        cell = int.from_bytes(blob[2:], 'little')
        assert imports[cell] == expected
        return cell

    catalog = read(D / 'reference/library_matches.json')
    assert sha(native.__data__) == catalog['input_sha256']
    catalog_pairs = {(r['symbol'],int(r['address'],16)) for key in ('matches','identities') for r in catalog[key]}
    installed = defaultdict(list)
    for layer in [manifest['pascal'], *manifest['pascal_layers']]:
        for r in layer['functions']:
            installed[r['va']].append(r)
    imports_c, imports_n = vcl.prior.imports(compiled), vcl.prior.imports(native)
    bindings, witnesses = {}, []
    for witness in contract['bindings']:
        va, kind, args = witness['va'], witness['kind'], witness['args']
        evidence = {}
        if kind == 'installed':
            symbol, size, expected = args
            r, = [row for row in installed[va] if row.get('map_symbol') == symbol]
            assert (r['size'], r['baseline_sha256']) == (size, expected)
            assert sha(image_bytes(native, va, size)) == expected
            at = address(symbol)
        elif kind == 'catalog':
            symbol, = args
            assert (symbol,va) in catalog_pairs
            at = address(symbol)
        elif kind == 'historical':
            symbol, path = args
            assert vcl.historical_pair(path, symbol, va)
            at = address(symbol)
        elif kind in ('class_cell','class_vmt','vmt_slot'):
            cv, nv = class_pair(args[0], args[-1])
            if kind == 'vmt_slot':
                offset = args[1]
                at = ptr(compiled, cv+offset)
                assert ptr(native, nv+offset) == va
                assert reloc_c.get(cv+offset) == reloc_n.get(nv+offset) == 3
            else:
                offset = -76 if kind == 'class_cell' else 0
                at = cv+offset
                assert nv+offset == va
        elif kind == 'import_thunk':
            symbol, dll, entry = args
            at = address(symbol)
            expected = (dll,entry)
            cell_c = thunk(compiled, at, reloc_c, imports_c, expected)
            cell_n = thunk(native, va, reloc_n, imports_n, expected)
            evidence = dict(compiled_import_cell=cell_c, native_import_cell=cell_n, source_credit=0)
        elif kind == 'import_iat':
            dll, entry = args
            expected = (dll,entry)
            at, = [address for address,identity in imports_c.items() if identity == expected]
            native_cell, = [address for address,identity in imports_n.items() if identity == expected]
            assert native_cell == va
            evidence = dict(source_credit=0)
        else:
            raise ValueError(f'Unsupported native dependency {kind}')
        assert at not in bindings or bindings[at] == va
        bindings[at] = va
        witnesses.append(dict(witness, compiled_va=at, **evidence))

    finally_c = address('System.@HandleFinally')
    symbols = code_symbols(map_text, compiled, contract['unit'], allow_methods=True)
    targets, tables = {}, {}
    dispatch = contract['dispatch']
    for row in rows:
        symbol = contract['unit'] + '.' + row['method']
        at = address(symbol)
        cls, slot, va = row['cls'], row['slot'], row['va']
        cv,nv = class_pair(cls,row['width'])
        assert nv == row['vmt']
        if dispatch == 'dmt':
            if cls not in tables:
                tables[cls] = dynamic.dmt(compiled, cv, reloc_c)
            cell = tables[cls][slot]['cell']
            assert tables[cls][slot]['va'] == at
        else:
            assert dispatch == 'vmt'
            cell = cv+slot
            assert ptr(compiled, cell) == at
            assert reloc_c.get(cell) == reloc_n.get(nv+slot) == 3
        assert at not in bindings or bindings[at] == va
        bindings[at] = va
        targets[va] = (symbol,at,cell)

    results = []
    for row in rows:
        va = row['va']
        symbol,at,cell = targets[va]
        code, graph = vcl.prior.managed.bounded(compiled, at, symbols[at]['upper_bound'], finally_c)
        raw = bytes.fromhex(row['native'])
        patches = vcl.base.p.prove_body(code,at,compiled,raw,va,native,bindings,
                                       finally_handlers=(virtual.NATIVE_FINALLY,))
        handlers = [finally_c] if any(p['compiled_target'] == finally_c for p in patches) else []
        link = dict(row, name=row['method'], symbol=symbol, map_symbol=symbol, compiled_va=at,
                    compiled_dispatch_cell=cell, graph=graph, patches=patches, code=code.hex(),
                    compiled_sha256=sha(code), instruction_sizes=[i.size for i in decode(code,at)],
                    compiled_finally_handlers=handlers, status='full_pascal_exact')
        assert replay_link(code,at,compiled,va,vcl.proof(link)) == raw
        results.append(link)
    size = sum(r['size'] for r in results)
    indexed = sum(r['indexed_bytes'] for r in results)
    return dict(schema=1,module=contract['module'],functions=results,matched_count=len(results),
                full_native_bytes=size,indexed_bytes=indexed,outside_index_bytes=size-indexed,
                abi=dict(dispatch=dispatch,classes=classes,bindings=witnesses),
                source_edit_completed=False,runtime_tested=False)


def main(here=HERE):
    parser = argparse.ArgumentParser()
    phase = parser.add_mutually_exclusive_group()
    phase.add_argument('--native-evidence',type=Path)
    phase.add_argument('--freeze-install',action='store_true')
    args = parser.parse_args()
    contract_file = here/'contract.json'
    contract = read(contract_file)
    native,index,manifest,_ = vcl.base.p.inputs()
    metadata = virtual.carrier.base.menu.routing.parent.metadata(native)
    assert contract['dispatch'] in ('vmt','dmt')
    owner = dynamic.native_evidence if contract['dispatch'] == 'dmt' else virtual.owner_contract
    rows = owner(here,contract,native,index,manifest,metadata)
    if args.native_evidence:
        with args.native_evidence.open('xb') as output:
            output.write(vcl.ENC(rows))
        return
    original,bodies = virtual.bodies_for_unit(contract['unit'])
    for row in rows:
        body, = bodies[row['method']]
        assert not re.search(r'(?im)^\s*(asm|assembler)\b',body)
    seed, = [r for r in manifest['pascal_layers'] if r.get('module') == dynamic.full.SEED]
    carrier_pins = read(DYNAMIC/'inputs-sha256.json')
    paths = {HERE/'verify.py',here/'verify.py',DYNAMIC/'inputs-sha256.json',contract_file,original,
             D/'reference/library_matches.json'}
    paths.update(ROOT/r['args'][1] for r in contract['bindings'] if r['kind'] == 'historical')
    def pins():
        for relative,expected in carrier_pins.items():
            assert sha((D/relative).read_bytes()) == expected, relative
        return {**carrier_pins,**{p.relative_to(D).as_posix():sha(p.read_bytes()) for p in paths}}

    before = pins()
    if not args.freeze_install:
        assert before == read(here/'inputs-sha256.json')
    archives = ROOT/'.local'/contract['module']
    archives.mkdir(exist_ok=True)
    out = Path(tempfile.mkdtemp(prefix='proof-',dir=archives))
    source = seed['source_directory']
    for name in sorted({source,*seed['unit_directories']}):
        shutil.copytree(D/'recovered'/name,out/name,
                        ignore=shutil.ignore_patterns('build','__pycache__','*.dcu','*.drc'))
    settings = vcl.settings(manifest)
    settings.update({key:seed[key] for key in ('source_directory','unit_directories','entry_point','output_image')})
    compiled = vcl.base.carrier_compile.compile_carrier(out,settings)
    assert any(path.stat().st_size > 1024 for path in out.rglob(contract['unit']+'.dcu'))
    map_path = out/source/'build'/Path(seed['entry_point']).with_suffix('.map')
    report = prove(compiled,native,map_path.read_text(),manifest,contract,rows)
    encoded = vcl.ENC(report)
    (out/'proof.json').write_bytes(encoded)
    assert pins() == before
    layer = virtual.carrier.base.shared.layer_for(seed,native,manifest,report['functions'])
    layer.update(module=contract['module'],claim=contract['claim'])
    for row in layer['functions']:
        row['unit'] = contract['unit']
    installed = [r for r in manifest['pascal_layers'] if r.get('module') == contract['module']]
    if args.freeze_install:
        assert not installed
        for filename,data in [('inputs-sha256.json',vcl.ENC(before)),('proof.json',encoded)]:
            with (here/filename).open('xb') as output:
                output.write(data)
        manifest['pascal_layers'].append(layer)
        (D/'recovered/project.json').write_bytes((json.dumps(manifest,indent=2)+'\n').encode())
    else:
        assert installed == [json.loads(vcl.ENC(layer))]
        assert (here/'proof.json').read_bytes() == encoded
    print(json.dumps(dict(passed=True,bodies=len(rows),bytes=report['full_native_bytes'],archive=str(out))))


if __name__ == '__main__':
    main()
