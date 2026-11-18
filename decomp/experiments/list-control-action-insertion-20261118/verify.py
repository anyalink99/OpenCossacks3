"""Recover four ComCtrls action link AddItem overrides by typed VMT slot."""
import argparse
import importlib.util
import json
from pathlib import Path
import re
import shutil
import tempfile

HERE = Path(__file__).resolve().parent
PRIOR = HERE.parent / 'static-list-notifications-20261118'
spec = importlib.util.spec_from_file_location('_static_notifications', PRIOR / 'verify.py')
prior = importlib.util.module_from_spec(spec)
spec.loader.exec_module(prior)
from address_link import decode, image_bytes, relocation_types, replay_link
from graph_link import code_symbols

D, ROOT, vcl = prior.D, prior.ROOT, prior.vcl
read, sha, ptr = prior.read, prior.sha, prior.ptr
MODULE = 'list-control-action-insertion'
REPORT = HERE.relative_to(ROOT).as_posix() + '/proof.json'
CLASSES = {'TListViewActionLink': (0x44EE94, 40), 'TComboBoxExActionLink': (0x450C0C, 40),
           'TListActionLink': (0x44B3FC, 40), 'TCustomComboBoxEx': (0x450A34, 672),
           'TListControlItem': (0x44A7DC, 28)}
METHODS = {
    ('TListViewActionLink', 148): (0x4605A4, 118),
    ('TListViewActionLink', 144): (0x46061C, 55),
    ('TComboBoxExActionLink', 148): (0x460688, 110),
    ('TComboBoxExActionLink', 144): (0x4606F8, 51),
}
CALLEES = {
    'ComCtrls.TListItems.Add': 0x4554FC, 'ComCtrls.TListItem.SetCaption': 0x454F9C,
    'ComCtrls.TListItem.SetImage': 0x455154, 'ComCtrls.TListItem.SetData': 0x45504C,
    'ComCtrls.TComboExItems.AddItem': 0x45F404, 'System.@LStrClr': 0x405400,
}
RTL = {'System.@AsClass': ('3ds-material-50', 0x404730),
       'System.@LStrAddRef': ('3ds-support-47', 0x4058B0)}


def native_evidence(native, index, manifest, metadata):
    spans = {va: va + size for va, size in METHODS.values()}
    def overlaps(start, end, other):
        return start < spans[other] and other < end
    for va in spans:
        assert str(va) not in index['ranges']
    for owner in index['ranges'].values():
        assert not any(overlaps(c['start'], c['end'], va) for va in spans for c in owner['chunks'])
    for chunk in metadata.values():
        for entry in chunk['virtual_methods'] + chunk['dynamic_methods']:
            assert all(not va < entry['address'] < end for va, end in spans.items())
    for layer in [manifest['pascal'], *manifest['pascal_layers']]:
        if layer.get('module') != MODULE:
            assert not any(overlaps(r['va'], r['va'] + r['size'], va)
                           for va in spans for r in layer['functions'])
    for row in read(ROOT / 'recovery/accepted.json')['functions']:
        if row['va'] in spans:
            assert REPORT in row['proof_sources'] and row['ranges'] == [[row['va'], spans[row['va']]]]
        else:
            assert not any(overlaps(start, end, va) for start, end in row['ranges'] for va in spans)
    for name, (vmt, width) in CLASSES.items():
        assert (metadata[name]['vmt'], metadata[name]['size']) == (vmt, width), name
    for cls in ('TListViewActionLink', 'TComboBoxExActionLink'):
        assert ptr(native, ptr(native, CLASSES[cls][0] - 36)) == CLASSES['TListActionLink'][0]
    rows = {}
    for (cls, slot), (va, size) in METHODS.items():
        assert ptr(native, CLASSES[cls][0] + slot) == va
        raw, graph = vcl.prior.managed.bounded(native, va, va + size, prior.base.shared.FINALLY)
        assert len(raw) == size
        returns = [bytes(ins.bytes) for ins in decode(raw, va) if ins.mnemonic == 'ret']
        assert returns == ([b'\xc3', b'\xc2\x04\x00'] if slot == 148 else [b'\xc3'])
        rows[f'{cls}:{slot}'] = dict(va=va, size=size, native=raw.hex(), native_sha256=sha(raw),
                                   native_graph=graph, native_chunks=[], owner=cls, slot=slot,
                                   indexed_bytes=0, outside_index_bytes=size)
    return rows


def prove(native, compiled, map_text, manifest, rows):
    entries = vcl.base.b.b.b.map_entries(map_text, compiled)
    def address(symbol):
        at, = {r['address'] for r in entries if r['symbol'] == symbol and r['segment'] == 1}
        return at
    calls = {}
    for symbol, va in CALLEES.items():
        installed, = [r for layer in [manifest['pascal'], *manifest['pascal_layers']]
                      for r in layer['functions'] if r['va'] == va and r['map_symbol'] == symbol]
        assert sha(image_bytes(native, va, installed['size'])) == installed['baseline_sha256']
        calls[symbol] = dict(native_va=va, compiled_va=address(symbol), kind='installed')
    for symbol, (experiment, va) in RTL.items():
        witness = f'decomp/experiments/{experiment}/build.py'
        assert vcl.historical_pair(witness, symbol, va)
        calls[symbol] = dict(native_va=va, compiled_va=address(symbol), kind='retained', witness=witness)
    finally_c = address('System.@HandleFinally')
    finally_n = prior.base.shared.FINALLY
    calls['System.@HandleFinally'] = dict(native_va=finally_n, compiled_va=finally_c, kind='D7 finally')
    classes, bindings = {}, {}
    for name, (nv, width) in CLASSES.items():
        cv, native_vmt = vcl.prior.class_identity(compiled, native, name)
        assert native_vmt == nv and ptr(compiled, cv - 40) == width
        classes[name] = dict(compiled_vmt=cv, native_vmt=nv, size=width)
    for cls in ('TListViewActionLink', 'TComboBoxExActionLink'):
        cv = classes[cls]['compiled_vmt']
        assert ptr(compiled, ptr(compiled, cv - 36)) == classes['TListActionLink']['compiled_vmt']
    cv, nv = classes['TCustomComboBoxEx']['compiled_vmt'], classes['TCustomComboBoxEx']['native_vmt']
    assert ptr(compiled, cv - 76) == cv and ptr(native, nv - 76) == nv
    assert relocation_types(compiled).get(cv - 76) == relocation_types(native).get(nv - 76) == 3
    bindings[cv - 76] = nv - 76
    bindings.update((row['compiled_va'], row['native_va']) for row in calls.values())
    symbols = code_symbols(map_text, compiled, 'ComCtrls', allow_methods=True)
    results = []
    for row in rows.values():
        cls, slot, va = row['owner'], row['slot'], row['va']
        symbol = 'ComCtrls.' + cls + '.AddItem'
        at = ptr(compiled, classes[cls]['compiled_vmt'] + slot)
        overloads = {r['address'] for r in entries if r['symbol'] == symbol and r['segment'] == 1}
        assert len(overloads) == 2 and at in overloads
        code, graph = vcl.prior.managed.bounded(compiled, at, symbols[at]['upper_bound'], finally_c)
        raw = bytes.fromhex(row['native'])
        signature = 'Caption:String; ImageIndex:Integer; Data:Pointer' if slot == 148 else 'Item:TListControlItem'
        handlers = (finally_n,) if slot == 148 else ()
        patches = vcl.base.p.prove_body(code, at, compiled, raw, va, native, bindings, finally_handlers=handlers)
        link = dict(row, name=f'{cls}.AddItem({signature})', symbol=symbol, compiled_va=at, code=code.hex(),
                    compiled_sha256=sha(code), graph=graph, patches=patches,
                    instruction_sizes=[ins.size for ins in decode(code, at)],
                    compiled_finally_handlers=[finally_c] if handlers else [], status='full_pascal_exact')
        assert replay_link(code, at, compiled, va, vcl.proof(link)) == raw
        results.append(link)
    count = sum(r['size'] for r in results)
    return dict(schema=1, module=MODULE, functions=results, matched_count=len(results), full_native_bytes=count,
                indexed_bytes=0, outside_index_bytes=count, abi=dict(convention='Delphi register', classes=classes,
                calls=calls, item_slot=144, caption_slot=148), source_edit_completed=False, runtime_tested=False)


def main():
    parser = argparse.ArgumentParser()
    phase = parser.add_mutually_exclusive_group()
    phase.add_argument('--native-evidence', type=Path)
    phase.add_argument('--freeze-install', action='store_true')
    args = parser.parse_args()
    native, index, manifest, _ = vcl.base.p.inputs()
    rows = native_evidence(native, index, manifest, prior.base.menu.routing.parent.metadata(native))
    if args.native_evidence:
        with args.native_evidence.open('xb') as output:
            output.write(vcl.ENC(rows))
        return
    seed, = [r for r in manifest['pascal_layers'] if r.get('module') == prior.MODULE]
    original = D / 'reference/delphi7/Source/Vcl/ComCtrls.pas'
    prior_pins = read(PRIOR / 'inputs-sha256.json')
    paths = [HERE / 'verify.py', PRIOR / 'inputs-sha256.json', original]
    paths.extend(D / 'experiments' / exp / 'build.py' for exp, _ in RTL.values())
    def pins():
        for relative, expected in prior_pins.items():
            assert sha((D / relative).read_bytes()) == expected, relative
        return {**prior_pins, **{p.relative_to(D).as_posix(): sha(p.read_bytes()) for p in paths}}
    before = pins()
    if not args.freeze_install:
        assert before == read(HERE / 'inputs-sha256.json')
    source = D / 'recovered/pascal-vcl-142/ComCtrls.pas'
    assert source.read_bytes() == original.read_bytes()
    for cls in ('TListViewActionLink', 'TComboBoxExActionLink'):
        bodies = re.findall(rf'(?ms)^procedure {cls}\.AddItem\b.*?(?=^end;)', source.read_text(encoding='latin1'))
        assert len(bodies) == 2 and all(not re.search(r'\b(?:asm|assembler)\b', body, re.I) for body in bodies)
    archives = ROOT / '.local' / MODULE
    archives.mkdir(exist_ok=True)
    out = Path(tempfile.mkdtemp(prefix='proof-', dir=archives))
    for unit in [seed['source_directory'], *seed['unit_directories']]:
        shutil.copytree(D / 'recovered' / unit, out / unit,
                        ignore=shutil.ignore_patterns('build', '__pycache__', '*.dcu', '*.drc'))
    settings = vcl.settings(manifest)
    settings.update({key: seed[key] for key in ('source_directory', 'entry_point', 'output_image', 'unit_directories')})
    compiled = vcl.base.carrier_compile.compile_carrier(out, settings)
    assert any(path.stat().st_size > 1024 for path in out.rglob('ComCtrls.dcu'))
    map_path = out / seed['source_directory'] / 'build/ListActionProbe.map'
    report = prove(native, compiled, map_path.read_text(), manifest, rows)
    encoded = vcl.ENC(report)
    (out / 'proof.json').write_bytes(encoded)
    assert pins() == before
    layer = prior.base.shared.layer_for(seed, native, manifest, report['functions'])
    layer.update(module=MODULE, claim='Four ListView and ComboBoxEx AddItem overloads')
    for row in layer['functions']:
        row['unit'] = 'ComCtrls'
        row.pop('map_symbol')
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
