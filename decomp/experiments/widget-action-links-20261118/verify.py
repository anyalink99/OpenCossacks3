"""Fresh four-family VCL action-link proof using the pinned VCL142 carrier."""

import argparse
import importlib.util
import json
from pathlib import Path
import re
import shutil
import tempfile

HERE = Path(__file__).resolve().parent
MENU = HERE.parent / 'menu-action-links-20261118'
spec = importlib.util.spec_from_file_location('_menu_link_proof', MENU / 'verify.py')
menu = importlib.util.module_from_spec(spec)
spec.loader.exec_module(menu)
from address_link import decode, image_bytes, relocation_types, replay_link
from graph_link import code_symbols

D, ROOT, vcl, shared = menu.D, menu.ROOT, menu.vcl, menu.shared
VCL142 = HERE.parent / 'official-vcl-142'
carrier = vcl.load('_widget_link_vcl142', VCL142 / 'build.py')
sha, read = shared.sha, shared.read
MODULE = 'widget-action-links'
REPORT = HERE.relative_to(ROOT).as_posix() + '/proof.json'
LINKS = {
    'Buttons.TSpeedButtonActionLink': [
        ('AssignClient', 0x448120, 34, 0), ('IsCheckedLinked', 0x448144, 74, 36),
        ('IsGroupIndexLinked', 0x448190, 46, 44), ('SetChecked', 0x4481C0, 30, 80),
        ('SetGroupIndex', 0x4481E0, 30, 88),
    ],
    'StdCtrls.TButtonActionLink': [
        ('AssignClient', 0x46B7F0, 34, 0), ('IsCheckedLinked', 0x46B814, 54, 36),
        ('SetChecked', 0x46B84C, 97, 80),
    ],
    'ComCtrls.TToolButtonActionLink': [
        ('AssignClient', 0x45F1D0, 34, 0), ('IsCheckedLinked', 0x45F1F4, 50, 36),
        ('IsImageIndexLinked', 0x45F228, 53, 60), ('SetChecked', 0x45F260, 30, 80),
        ('SetImageIndex', 0x45F280, 30, 108),
    ],
    'Controls.TControlActionLink': [
        ('IsEnabledLinked', 0x48A9D0, 51, 40), ('IsOnExecuteLinked', 0x48AA70, 39, 8),
        ('SetCaption', 0x48AA98, 30, 76), ('SetEnabled', 0x48AAB8, 30, 84),
        ('SetHint', 0x48AAD8, 35, 104), ('SetVisible', 0x48AAFC, 30, 116),
        ('SetOnExecute', 0x48AB1C, 43, 16), ('SetHelpType', 0x48ABEC, 29, 100),
    ],
}
METHODS = {f'{owner}.{method}': (va, size, (owner.split('.')[1], slot))
           for owner, methods in LINKS.items() for method, va, size, slot in methods}
TERMINALS = {
    'System.@AsClass': 0x404730, 'System.@LStrAsg': 0x405454,
    'System.@HandleFinally': shared.FINALLY,
}
INSTALLED = {
    'ActnList.TActionLink.IsCheckedLinked': 0x47011C,
    'ActnList.TActionLink.IsEnabledLinked': 0x470130,
    'ActnList.TActionLink.IsImageIndexLinked': 0x470194,
    'Buttons.TSpeedButton.SetDown': 0x448A70,
    'Controls.TControlActionLink.AssignClient': 0x48A850,
    'Controls.TWinControlActionLink.AssignClient': 0x48E01C,
    'Controls.TControl.SetText': 0x48BB64,
    'Controls.TControl.SetVisible': 0x48BA54,
    'ComCtrls.TToolButton.SetImageIndex': 0x45A684,
}
PROPERTY_ANCHORS = [
    ('Buttons.TSpeedButton.SetGroupIndex', 'TSpeedButton', 'GroupIndex', 0x448AFC, 360),
    ('ComCtrls.TToolButton.SetDown', 'TToolButton', 'Down', 0x45A5E8, 362),
]


def setter_property(image, vmt, cls, prop):
    ptr = vcl.prior.ptr

    def short(at):
        size = image_bytes(image, at, 1)[0]
        return image_bytes(image, at + 1, size).decode('ascii'), at + 1 + size

    info = ptr(image, vmt - 60)
    assert image_bytes(image, info, 1) == b'\x07'
    name, at = short(info + 1)
    assert name == cls and ptr(image, at) == vmt
    unit, at = short(at + 10)
    assert unit in ('Buttons', 'ComCtrls')
    count = int.from_bytes(image_bytes(image, at, 2), 'little')
    assert 0 < count <= 256
    at += 2
    for _ in range(count):
        name, end = short(at + 26)
        if name == prop:
            return ptr(image, at + 4), ptr(image, at + 8)
        at = end
    raise ValueError(f'No published property {cls}.{prop}')


def native_contract(native, index, manifest, classes):
    menu.properties.ownership(index, manifest, classes, METHODS, MODULE, REPORT)
    result = {}
    for symbol, (va, size, (cls, slot)) in METHODS.items():
        row = classes[cls]
        assert vcl.prior.ptr(native, row['vmt'] + slot) == va
        assert any(item['offset'] == slot and item['address'] == va for item in row['virtual_methods'])
        raw, graph = vcl.prior.managed.bounded(native, va, va + size, shared.FINALLY)
        assert len(raw) == size
        if symbol.endswith('.AssignClient'):
            offset = 40 if cls == 'TButtonActionLink' else 32
            assert raw.endswith(bytes([0x89, 0x43, offset, 0x5E, 0x5B, 0xC3]))
        if symbol == 'Controls.TControlActionLink.SetOnExecute':
            assert bytes.fromhex('8b43188b55088990200100008b550c899024010000') in raw
        result[symbol] = dict(va=va, size=size, native=raw.hex(), native_sha256=sha(raw),
                              native_graph=graph, native_owner=cls, vmt_slot=slot,
                              indexed_bytes=0, outside_index_bytes=size, native_chunks=[])
    return result


def prove(native, compiled, map_text, manifest, classes, native_rows):
    entries = vcl.base.b.b.b.map_entries(map_text, compiled)

    def address(symbol):
        at, = {q['address'] for q in entries if q['symbol'] == symbol and q['segment'] == 1}
        return at

    vmts = {}
    ptr = vcl.prior.ptr
    names = {cls.split('.')[1] for cls in LINKS} | {
        'TSpeedButton', 'TToolButton', 'TButtonControl', 'TControl', 'TCustomAction',
        'TBasicAction', 'TBasicActionLink', 'TActionLink', 'TWinControlActionLink',
    }
    for name in sorted(names):
        cv, nv = vcl.prior.class_identity(compiled, native, name)
        assert nv == classes[name]['vmt']
        assert ptr(compiled, cv - 40) == classes[name]['size']
        vmts[name] = dict(compiled=cv, native=nv, size=classes[name]['size'])
    for link in {key.split('.')[1] for key in LINKS} | {'TWinControlActionLink', 'TActionLink'}:
        parent = classes[link]['parent_name']
        for image, side in [(compiled, 'compiled'), (native, 'native')]:
            assert ptr(image, ptr(image, vmts[link][side] - 36)) == vmts[parent][side]

    catalog = read(D / 'reference/library_matches.json')
    assert catalog['input_sha256'] == sha(bytes(native.__data__))
    terminals = {(row['symbol'], int(row['address'], 16)) for row in catalog['matches'] + catalog['identities']}
    historical = carrier.read('historical-boundaries.json')
    bindings = {}
    for symbol, va in TERMINALS.items():
        if (symbol, va) not in terminals:
            assert historical[symbol]['va'] == va
            carrier.verify_historical(symbol, historical[symbol])
        bindings[address(symbol)] = va
    for cls in ('TSpeedButton', 'TToolButton', 'TButtonControl', 'TCustomAction'):
        cv, nv = (vmts[cls][side] for side in ('compiled', 'native'))
        assert ptr(compiled, cv - 76) == cv and ptr(native, nv - 76) == nv
        assert relocation_types(compiled).get(cv - 76) == relocation_types(native).get(nv - 76) == 3
        bindings[cv - 76] = nv - 76
    for symbol, va in INSTALLED.items():
        target, = [row for layer in manifest['pascal_layers'] for row in layer.get('functions', [])
                   if row['va'] == va and row['map_symbol'] == symbol]
        assert sha(image_bytes(native, va, target['size'])) == target['baseline_sha256']
        bindings[address(symbol)] = va
    for symbol, cls, prop, va, offset in PROPERTY_ANCHORS:
        at = address(symbol)
        assert setter_property(compiled, vmts[cls]['compiled'], cls, prop) == (0xFF000000 | offset, at)
        assert setter_property(native, vmts[cls]['native'], cls, prop) == (0xFF000000 | offset, va)
        bindings[at] = va
    inherited = address('Classes.TBasicActionLink.IsOnExecuteLinked')
    assert ptr(compiled, vmts['TBasicActionLink']['compiled'] + 8) == inherited
    assert ptr(native, vmts['TBasicActionLink']['native'] + 8) == 0x42ECC4
    assert image_bytes(compiled, inherited, 3) == image_bytes(native, 0x42ECC4, 3) == b'\xb0\x01\xc3'
    bindings[inherited] = 0x42ECC4

    finally_c = address('System.@HandleFinally')
    symbols = {unit: code_symbols(map_text, compiled, unit, allow_methods=True)
               for unit in ('Controls', 'Buttons', 'StdCtrls', 'ComCtrls')}
    rows = []
    for symbol, row in native_rows.items():
        at = address(symbol)
        unit, name = symbol.split('.', 1)
        assert ptr(compiled, vmts[row['native_owner']]['compiled'] + row['vmt_slot']) == at
        code, graph = vcl.prior.managed.bounded(compiled, at, symbols[unit][at]['upper_bound'], finally_c)
        raw = bytes.fromhex(row['native'])
        assert len(code) == len(raw), symbol
        va = row['va']
        patches = vcl.base.p.prove_body(code, at, compiled, raw, va, native, bindings,
                                       finally_handlers=(shared.FINALLY,))
        proof = dict(row, name=name, symbol=symbol, map_symbol=symbol, compiled_va=at,
                     code=code.hex(), compiled_sha256=sha(code), graph=graph, patches=patches,
                     instruction_sizes=[i.size for i in decode(code, at)],
                     compiled_finally_handlers=[finally_c], status='full_pascal_exact')
        assert replay_link(code, at, compiled, va, vcl.proof(proof)) == raw
        rows.append(proof)
    size = sum(r['size'] for r in rows)
    return dict(schema=1, module=MODULE, functions=rows, matched_count=len(rows),
                full_native_bytes=size, indexed_bytes=0, outside_index_bytes=size,
                abi=dict(convention='Delphi register', class_vmts=vmts,
                         parent_link_client_offset=24, speed_and_tool_client_offset=32, button_client_offset=40,
                         control_on_click_code_data=[288, 292], property_setters=PROPERTY_ANCHORS),
                source_edit_completed=False, runtime_tested=False)


def main():
    parser = argparse.ArgumentParser()
    phase = parser.add_mutually_exclusive_group()
    phase.add_argument('--native-evidence', type=Path)
    phase.add_argument('--freeze-install', action='store_true')
    args = parser.parse_args()
    native, index, manifest, _ = vcl.base.p.inputs()
    classes = menu.routing.parent.metadata(native)
    native_rows = native_contract(native, index, manifest, classes)
    if args.native_evidence:
        with args.native_evidence.open('xb') as file:
            file.write(carrier.ENC(native_rows))
        return
    seed, = [r for r in manifest['pascal_layers'] if r.get('module') == carrier.MODULE]
    prior_pins = read(VCL142 / 'inputs-sha256.json')
    paths = [HERE / 'verify.py', VCL142 / 'inputs-sha256.json', MENU / 'verify.py',
             MENU / 'inputs-sha256.json']

    def pins():
        for relative, expected in prior_pins.items():
            assert sha((D / relative).read_bytes()) == expected, relative
        return {**prior_pins, **{path.relative_to(D).as_posix(): sha(path.read_bytes()) for path in paths}}

    before = pins()
    if not args.freeze_install:
        assert before == read(HERE / 'inputs-sha256.json')
    source = carrier.source_entries()
    for symbol in METHODS:
        body, = source[symbol.lower()]
        assert not re.search(r'\b(?:asm|assembler)\b', body, re.I), symbol
    unit = D / 'recovered' / carrier.UNIT
    archives = ROOT / '.local' / MODULE
    archives.mkdir(exist_ok=True)
    out = Path(tempfile.mkdtemp(prefix='proof-', dir=archives))
    shutil.copytree(unit, out / carrier.UNIT, ignore=shutil.ignore_patterns('build', '__pycache__', '*.dcu', '*.drc'))
    compiled = carrier.base.carrier_compile.compile_carrier(out, carrier.settings(manifest))
    for name in ('Buttons', 'StdCtrls', 'Controls', 'ComCtrls'):
        assert (out / carrier.UNIT / f'{name}.dcu').stat().st_size > 1024
    map_text = (out / carrier.UNIT / 'build' / (carrier.ENTRY + '.map')).read_text()
    report = prove(native, compiled, map_text, manifest, classes, native_rows)
    encoded = carrier.ENC(report)
    (out / 'proof.json').write_bytes(encoded)
    assert pins() == before
    layer = shared.layer_for(seed, native, manifest, report['functions'])
    layer.update(module=MODULE, claim='21 exact source-backed VCL action link methods')
    for row, body in zip(layer['functions'], report['functions']):
        row['unit'] = body['symbol'].split('.', 1)[0]
    installed = [row for row in manifest['pascal_layers'] if row.get('module') == MODULE]
    if args.freeze_install:
        assert not installed
        with (HERE / 'inputs-sha256.json').open('xb') as file:
            file.write(carrier.ENC(before))
        with (HERE / 'proof.json').open('xb') as file:
            file.write(encoded)
        manifest['pascal_layers'].append(layer)
        (D / 'recovered/project.json').write_bytes((json.dumps(manifest, indent=2) + '\n').encode())
    else:
        assert installed == [json.loads(carrier.ENC(layer))]
        assert (HERE / 'proof.json').read_bytes() == encoded
    print(json.dumps(dict(passed=True, bodies=len(METHODS), bytes=report['full_native_bytes'], archive=str(out))))


if __name__ == '__main__':
    main()
