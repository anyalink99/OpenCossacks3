"""Install the two Delphi static list collection notifications."""
import argparse
import importlib.util
import json
from pathlib import Path
import re
import shutil
import tempfile

HERE = Path(__file__).resolve().parent
BASE = HERE.parent / 'list-action-collections-20261118'
spec = importlib.util.spec_from_file_location('_list_collections', BASE / 'verify.py')
base = importlib.util.module_from_spec(spec)
spec.loader.exec_module(base)
from address_link import decode, image_bytes, relocation_types, replay_link
from graph_link import code_symbols

D, ROOT, vcl = base.D, base.ROOT, base.vcl
read, sha, ptr = base.read, base.sha, vcl.prior.ptr
MODULE = 'static-list-notifications'
CARRIER = 'pascal-list-action-controls'
ENTRY = 'ListActionProbe.dpr'
UNITS = ('pascal-vcl-142', vcl.UNIT)
RTL_EVIDENCE = {'System.@IsClass': ('save-replay-42', 0x40470C),
                'System.@AsClass': ('3ds-material-50', 0x404730)}
REPORT = HERE.relative_to(ROOT).as_posix() + '/proof.json'
METHODS = {
    'Notify': (0x44BCDC, 404, 0, 20),
    'Update': (0x44BE70, 281, 281, 28),
}
CLASSES = {'TStaticListItems': (0x44B040, 44), 'TCustomListView': (0x44EC34, 888),
           'TCustomComboBoxEx': (0x450A34, 672)}
CALLEES = {
    'Classes.TList.Get': 0x424D50, 'Classes.TCollectionItem.GetIndex': 0x425A7C,
    'Classes.TCollection.Update': 0x4260D8, 'ListActns.TListControlItems.GetListItem': 0x44B770,
    'ComCtrls.TComboExItems.Add': 0x45F3F8, 'ComCtrls.TListItems.Add': 0x4554FC,
    'ComCtrls.TListItems.Delete': 0x455E60, 'ComCtrls.TListItems.GetItem': 0x455588,
    'ComCtrls.TListItem.SetCaption': 0x454F9C, 'ComCtrls.TListItem.SetImage': 0x455154,
    'ComCtrls.TListItem.SetData': 0x45504C,
}


def native_evidence(native, index, manifest, metadata):
    spans = {va: va + size for va, size, _, _ in METHODS.values()}
    def overlaps(start, end, other):
        return start < spans[other] and other < end
    for owner, row in index['ranges'].items():
        assert not any(overlaps(c['start'], c['end'], va) for va in spans if va != int(owner)
                       for c in row['chunks'])
    for layer in [manifest['pascal'], *manifest['pascal_layers']]:
        if layer.get('module') != MODULE:
            assert not any(overlaps(r['va'], r['va'] + r['size'], va)
                           for va in spans for r in layer['functions'])
    for row in read(ROOT / 'recovery/accepted.json')['functions']:
        if row['va'] in spans:
            assert REPORT in row['proof_sources'] and row['ranges'] == [[row['va'], spans[row['va']]]]
        else:
            assert not any(overlaps(start, end, va) for start, end in row['ranges'] for va in spans)
    for info in metadata.values():
        for entry in info['virtual_methods'] + info['dynamic_methods']:
            assert all(not va < entry['address'] < end for va, end in spans.items())
    rows = {}
    for cls, (vmt, width) in CLASSES.items():
        assert metadata[cls]['vmt'] == vmt and metadata[cls]['size'] == width
    for name, (va, size, indexed, slot) in METHODS.items():
        assert ptr(native, CLASSES['TStaticListItems'][0] + slot) == va
        chunks = index['ranges'].get(str(va), {}).get('chunks', [])
        assert chunks == ([dict(start=va, end=va + indexed)] if indexed else [])
        raw, graph = vcl.prior.managed.bounded(native, va, va + size, base.shared.FINALLY)
        assert len(raw) == size
        rows[name] = dict(va=va, size=size, native=raw.hex(), native_sha256=sha(raw), native_graph=graph,
                          native_chunks=chunks, vmt_slot=slot, indexed_bytes=indexed, outside_index_bytes=size-indexed)
    return rows


def prove(native, compiled, map_text, manifest, rows):
    entries = vcl.base.b.b.b.map_entries(map_text, compiled)
    def address(symbol):
        at, = {row['address'] for row in entries if row['symbol'] == symbol and row['segment'] == 1}
        return at
    bindings = {}
    for name, (experiment, va) in RTL_EVIDENCE.items():
        evidence = f'decomp/experiments/{experiment}/build.py'
        assert vcl.historical_pair(evidence, name, va)
        bindings[address(name)] = va
    abi = dict(convention='Delphi register', explicit_arguments={'Item': 'EDX', 'Action': 'CL'},
               collection_clients='borrowed VCL control action links', classes={}, calls=[])
    compiled_reloc, native_reloc = relocation_types(compiled), relocation_types(native)
    for cls, (nv, width) in CLASSES.items():
        cv, native_vmt = vcl.prior.class_identity(compiled, native, cls)
        assert native_vmt == nv and ptr(compiled, cv - 40) == width
        assert ptr(compiled, cv - 76) == cv and ptr(native, nv - 76) == nv
        assert compiled_reloc.get(cv - 76) == native_reloc.get(nv - 76) == 3
        abi['classes'][cls] = dict(compiled_vmt=cv, native_vmt=nv, size=width)
        bindings[cv - 76] = nv - 76
    for symbol, va in CALLEES.items():
        installed, = [r for layer in manifest['pascal_layers'] for r in layer['functions']
                      if r['va'] == va and r['map_symbol'] == symbol]
        assert sha(image_bytes(native, va, installed['size'])) == installed['baseline_sha256']
        at = address(symbol)
        bindings[at] = va
        abi['calls'].append(dict(symbol=symbol, native_va=va, compiled_va=at))
    symbols = code_symbols(map_text, compiled, 'ListActns', allow_methods=True)
    results = []
    for name, row in rows.items():
        method = 'TStaticListItems.' + name
        symbol = 'ListActns.' + method
        at = address(symbol)
        assert ptr(compiled, abi['classes']['TStaticListItems']['compiled_vmt'] + row['vmt_slot']) == at
        code, graph = vcl.prior.managed.bounded(compiled, at, symbols[at]['upper_bound'],
                                                address('System.@HandleFinally'))
        raw = bytes.fromhex(row['native'])
        va = row['va']
        patches = vcl.base.p.prove_body(code, at, compiled, raw, va, native, bindings)
        link = dict(row, name=method, symbol=symbol, map_symbol=symbol, compiled_va=at, code=code.hex(),
                    compiled_sha256=sha(code), graph=graph, patches=patches,
                    instruction_sizes=[ins.size for ins in decode(code, at)],
                    compiled_finally_handlers=[], status='full_pascal_exact')
        assert replay_link(code, at, compiled, va, vcl.proof(link)) == raw
        results.append(link)
    count = sum(r['size'] for r in results)
    indexed = sum(r['indexed_bytes'] for r in results)
    return dict(schema=1, module=MODULE, functions=results, matched_count=len(results),
                full_native_bytes=count, indexed_bytes=indexed, outside_index_bytes=count-indexed,
                abi=abi, source_edit_completed=False, runtime_tested=False)


def main():
    parser = argparse.ArgumentParser()
    phase = parser.add_mutually_exclusive_group()
    phase.add_argument('--native-evidence', type=Path)
    phase.add_argument('--freeze-install', action='store_true')
    args = parser.parse_args()
    native, index, manifest, _ = vcl.base.p.inputs()
    rows = native_evidence(native, index, manifest, base.menu.routing.parent.metadata(native))
    if args.native_evidence:
        with args.native_evidence.open('xb') as output:
            output.write(vcl.ENC(rows))
        return
    seed, = [r for r in manifest['pascal_layers'] if r.get('module') == vcl.MODULE]
    original = D / 'reference/delphi7/Source/Vcl/ListActns.pas'
    controls_seed, = [r for r in manifest['pascal_layers'] if r.get('module') == 'official-vcl-142']
    carrier = D / 'recovered' / CARRIER / ENTRY
    prior_pins = read(BASE / 'inputs-sha256.json')
    for row in controls_seed['sources']:
        prior_pins['recovered/' + row['path']] = row['sha256']
    paths = [HERE / 'verify.py', BASE / 'inputs-sha256.json', carrier]
    paths.extend(D / 'experiments' / exp / 'build.py' for exp, _ in RTL_EVIDENCE.values())
    def pins():
        for relative, expected in prior_pins.items():
            assert sha((D / relative).read_bytes()) == expected, relative
        return {**prior_pins, **{p.relative_to(D).as_posix(): sha(p.read_bytes()) for p in paths}}
    before = pins()
    if not args.freeze_install:
        assert before == read(HERE / 'inputs-sha256.json')
    unit = D / 'recovered' / vcl.UNIT
    assert (unit / 'ListActns.pas').read_bytes() == original.read_bytes()
    source = (unit / 'ListActns.pas').read_text(encoding='latin1').split('implementation', 1)[1]
    for name in METHODS:
        body = re.search(rf'(?ms)^procedure TStaticListItems\.{name}\b.*?(?=^end;)', source)
        assert body and not re.search(r'\b(?:asm|assembler)\b', body[0], re.I)
    archives = ROOT / '.local' / MODULE
    archives.mkdir(exist_ok=True)
    out = Path(tempfile.mkdtemp(prefix='proof-', dir=archives))
    for name in UNITS:
        shutil.copytree(D / 'recovered' / name, out / name,
                        ignore=shutil.ignore_patterns('build', '__pycache__', '*.dcu', '*.drc'))
    (out / CARRIER).mkdir()
    shutil.copy2(carrier, out / CARRIER / ENTRY)
    settings = vcl.settings(manifest)
    settings.update(source_directory=CARRIER, entry_point=ENTRY, output_image='ListActionProbe.dll',
                    unit_directories=list(UNITS))
    compiled = vcl.base.carrier_compile.compile_carrier(out, settings)
    for name in ('ListActns', 'ComCtrls'):
        assert any(path.stat().st_size > 1024 for path in out.rglob(f'{name}.dcu'))
    report = prove(native, compiled, (out / CARRIER / 'build/ListActionProbe.map').read_text(), manifest, rows)
    encoded = vcl.ENC(report)
    (out / 'proof.json').write_bytes(encoded)
    assert pins() == before
    layer = base.shared.layer_for(seed, native, manifest, report['functions'])
    layer.update(module=MODULE, claim='Delphi static list notifications to ComboBoxEx and ListView',
                 source_directory=CARRIER, entry_point=ENTRY, output_image='ListActionProbe.dll',
                 unit_directories=list(UNITS),
                 sources=[*seed['sources'], *controls_seed['sources'],
                          dict(path=CARRIER + '/' + ENTRY, sha256=sha(carrier.read_bytes()))])
    for row in layer['functions']:
        row['unit'] = 'ListActns'
    installed = [r for r in manifest['pascal_layers'] if r.get('module') == MODULE]
    if args.freeze_install:
        assert not installed
        for filename, data in [('inputs-sha256.json', vcl.ENC(before)), ('proof.json', encoded)]:
            with (HERE / filename).open('xb') as output:
                output.write(data)
        manifest['pascal_layers'].append(layer)
        (D / 'recovered/project.json').write_bytes((json.dumps(manifest, indent=2) + '\n').encode())
    else:
        assert installed == [json.loads(vcl.ENC(layer))]
        assert (HERE / 'proof.json').read_bytes() == encoded
    print(json.dumps(dict(passed=True, bodies=len(METHODS), bytes=report['full_native_bytes'], archive=str(out))))


if __name__ == '__main__':
    main()
