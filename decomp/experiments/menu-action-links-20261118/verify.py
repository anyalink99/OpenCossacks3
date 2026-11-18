"""Menu-side action links, callbacks, and invocation, with native ownership."""

import argparse
import importlib.util
import json
from pathlib import Path
import shutil
import tempfile

HERE = Path(__file__).resolve().parent
PROPERTIES = HERE.parent / 'action-properties-20261118'
spec = importlib.util.spec_from_file_location('_menu_action_properties', PROPERTIES / 'verify.py')
properties = importlib.util.module_from_spec(spec)
spec.loader.exec_module(properties)
from address_link import decode, image_bytes, relocation_types, replay_link
from graph_link import code_symbols

D, ROOT, vcl, shared = properties.D, properties.ROOT, properties.vcl, properties.shared
routing = properties.routing
sha, read = shared.sha, shared.read
MODULE = 'menu-action-links'
REPORT = HERE.relative_to(ROOT).as_posix() + '/proof.json'
LINK = 'TMenuActionLink'
ITEM = 'TMenuItem'
METHODS = {
    # Method: native address, size, indexed byte count, independent entry witness.
    'TMenuActionLink.IsAutoCheckLinked': (0x480FA4, 37, 0, (LINK, 120)),
    'TMenuActionLink.IsCheckedLinked': (0x481004, 47, 0, (LINK, 36)),
    'TMenuActionLink.IsOnExecuteLinked': (0x4811A0, 39, 0, (LINK, 8)),
    'TMenuActionLink.SetAutoCheck': (0x4811C8, 29, 0, (LINK, 72)),
    'TMenuActionLink.SetCaption': (0x4811E8, 30, 0, (LINK, 76)),
    'TMenuActionLink.SetChecked': (0x481208, 30, 0, (LINK, 80)),
    'TMenuActionLink.SetEnabled': (0x481228, 30, 0, (LINK, 84)),
    'TMenuActionLink.SetHelpContext': (0x481248, 26, 0, (LINK, 92)),
    'TMenuActionLink.SetHint': (0x481264, 33, 0, (LINK, 104)),
    'TMenuActionLink.SetImageIndex': (0x481288, 30, 0, (LINK, 108)),
    'TMenuActionLink.SetVisible': (0x4812C8, 30, 0, (LINK, 116)),
    'TMenuActionLink.SetOnExecute': (0x4812E8, 43, 0, (LINK, 16)),
    'TMenuItem.DoActionChange': (0x483B18, 35, 0, (ITEM, 'OnChange')),
    'TMenuItem.SetAction': (0x483884, 109, 109, (ITEM, 'Action')),
    'TMenuItem.ActionChange': (0x4839F8, 285, 0, (ITEM, -17)),
    'TMenuItem.Click': (0x4836B4, 175, 175, (ITEM, 68)),
}
NATIVE_SET_ACTION = METHODS['TMenuItem.SetAction'][0]
INSTALLED = {
    'ActnList.TActionLink.IsCheckedLinked': 0x47011C,
    'Classes.TComponent.FreeNotification': 0x42E490,
    'Menus.TMenuItem.GetAction': 0x4833E8,
    'Menus.TMenuItem.SetCaption': 0x483268,
    'Menus.TMenuItem.SetImageIndex': 0x483458,
    'Menus.TMenuItem.SetShortCut': 0x483434,
    'Menus.TMenuItem.SetVisible': 0x483448,
}
RETAINED_SETTERS = {
    'Checked': (0x4832D8, 56),
    'Enabled': (0x48332C, 57),
    'GroupIndex': (0x4833A4, 63),
}
TERMINALS = {
    'System.@AsClass': 0x404730,
    'System.@IsClass': 0x40470C,
    'System.@LStrAsg': 0x405454,
    'System.TObject.Free': 0x404574,
}


def properties_of(image, vmt, name):
    ptr = vcl.prior.ptr

    def short(at):
        size = image_bytes(image, at, 1)[0]
        return image_bytes(image, at + 1, size).decode('ascii'), at + 1 + size

    info = ptr(image, vmt - 60)
    assert image_bytes(image, info, 1) == b'\x07'
    cls, at = short(info + 1)
    assert cls == name and ptr(image, at) == vmt
    unit, at = short(at + 10)
    assert unit in ('Menus', 'ActnList')
    count = int.from_bytes(image_bytes(image, at, 2), 'little')
    assert 0 < count <= 256
    at += 2
    props = {}
    for _ in range(count):
        prop, end = short(at + 26)
        props[prop] = (ptr(image, at + 4), ptr(image, at + 8))
        at = end
    return props


def callback(image, setter, body):
    matches = [i for i in decode(body, setter) if bytes(i.bytes[:3]) == b'\xc7\x40\x08']
    ins, = matches
    assert image_bytes(image, ins.address - 3, 3) == b'\x89\x58\x0c'
    assert relocation_types(image).get(ins.address + 3) == 3
    return int.from_bytes(ins.bytes[3:], 'little')


def native_contract(native, index, manifest, classes):
    spans = {va: va + size for va, size, _, _ in METHODS.values()}
    ordered = sorted(spans.items())
    assert all(end <= start for (_, end), (start, _) in zip(ordered, ordered[1:]))

    def overlaps(lo, hi, va):
        return lo < spans[va] and va < hi

    for owner, desc in index['ranges'].items():
        assert not any(overlaps(c['start'], c['end'], va) for va in spans if va != int(owner)
                       for c in desc['chunks'])
    for layer in [manifest['pascal'], *manifest['pascal_layers']]:
        if layer.get('module') != MODULE:
            assert not any(overlaps(row['va'], row['va'] + row['size'], va)
                           for row in layer.get('functions', []) for va in spans)
    for row in read(ROOT / 'recovery/accepted.json')['functions']:
        if row['va'] in spans:
            assert REPORT in row['proof_sources'] and row['ranges'] == [[row['va'], spans[row['va']]]]
        else:
            assert not any(overlaps(lo, hi, va) for lo, hi in row['ranges'] for va in spans)
    for cls in classes.values():
        for method in cls['virtual_methods'] + cls['dynamic_methods']:
            assert all(not va < method['address'] < end for va, end in spans.items()), method

    item_props = properties_of(native, classes[ITEM]['vmt'], ITEM)
    assert item_props['Action'][1] == NATIVE_SET_ACTION
    results = {}
    for method, (va, size, indexed, entry) in METHODS.items():
        owner, selector = entry
        chunks = index['ranges'].get(str(va), {}).get('chunks', [])
        assert chunks == ([dict(start=va, end=va + indexed)] if indexed else [])
        if isinstance(selector, int):
            assert routing.dispatch(native, classes[owner]['vmt'], selector) == va
        elif selector == 'OnChange':
            assert callback(native, NATIVE_SET_ACTION,
                            image_bytes(native, NATIVE_SET_ACTION, METHODS['TMenuItem.SetAction'][1])) == va
        else:
            assert item_props[selector][1] == va
        raw, graph = vcl.prior.managed.bounded(native, va, va + size, shared.FINALLY)
        assert len(raw) == size, method
        results[method] = dict(va=va, size=size, native=raw.hex(), native_sha256=sha(raw),
                               native_graph=graph, native_chunks=chunks, entry_witness=entry,
                               indexed_bytes=indexed, outside_index_bytes=size - indexed)
    return results


def prove(native, compiled, map_text, manifest, classes, native_rows):
    entries = vcl.base.b.b.b.map_entries(map_text, compiled)
    names = {row['symbol']: row['address'] for row in entries}

    def address(symbol):
        at, = {row['address'] for row in entries if row['symbol'] == symbol and row['segment'] == 1}
        return at

    ptr = vcl.prior.ptr
    vmts = {}
    for cls in [LINK, ITEM, 'TActionLink', 'TCustomAction', 'TAction', 'TBasicActionLink', 'TBasicAction']:
        cv, nv = vcl.prior.class_identity(compiled, native, cls)
        assert nv == classes[cls]['vmt'] and ptr(compiled, cv - 40) == classes[cls]['size']
        vmts[cls] = dict(compiled=cv, native=nv, size=classes[cls]['size'])
    for image, side in [(compiled, 'compiled'), (native, 'native')]:
        assert ptr(image, ptr(image, vmts[LINK][side] - 36)) == vmts['TActionLink'][side]
        assert ptr(image, ptr(image, vmts['TActionLink'][side] - 36)) == vmts['TBasicActionLink'][side]
    item_c = properties_of(compiled, vmts[ITEM]['compiled'], ITEM)
    item_n = properties_of(native, vmts[ITEM]['native'], ITEM)
    for name, offset in {'AutoCheck': 168, 'Caption': 48, 'Checked': 56, 'Enabled': 57,
                         'GroupIndex': 63, 'HelpContext': 84, 'Hint': 88, 'ImageIndex': 64,
                         'OnClick': 136, 'Visible': 62}.items():
        assert item_c[name][0] == item_n[name][0] == 0xFF000000 | offset

    bindings = {}
    for name, (va, offset) in RETAINED_SETTERS.items():
        at = address(f'Menus.TMenuItem.Set{name}')
        assert item_c[name] == (0xFF000000 | offset, at)
        assert item_n[name] == (0xFF000000 | offset, va)
        assert next(r['set'] for r in classes[ITEM]['properties'] if r['name'] == name) == {'kind': 'Static', 'value': va}
        bindings[at] = va
    pool, _ = vcl.terminals(compiled, native, names)
    for symbol, va in TERMINALS.items():
        at = address(symbol)
        assert pool[at] == va
        bindings[at] = va
    for symbol, va in INSTALLED.items():
        owner, = [r for layer in manifest['pascal_layers'] for r in layer.get('functions', [])
                  if r['va'] == va and r['map_symbol'] == symbol]
        assert sha(image_bytes(native, va, owner['size'])) == owner['baseline_sha256']
        bindings[address(symbol)] = va
    c_action, n_action = (vmts['TCustomAction'][side] for side in ('compiled', 'native'))
    assert pool[c_action - 76] == n_action - 76
    bindings[c_action - 76] = n_action - 76
    helper = 'System.@CallDynaInst'
    record = read(routing.VCL / 'historical-boundaries.json')[helper]
    assert record['va'] == 0x40477C and vcl.historical_pair(record['file'], helper, record['va'])
    bindings[address(helper)] = record['va']
    inherited = address('Classes.TBasicActionLink.IsOnExecuteLinked')
    assert ptr(compiled, vmts['TBasicActionLink']['compiled'] + 8) == inherited
    assert ptr(native, vmts['TBasicActionLink']['native'] + 8) == 0x42ECC4
    assert image_bytes(compiled, inherited, 3) == image_bytes(native, 0x42ECC4, 3) == b'\xb0\x01\xc3'
    bindings[inherited] = 0x42ECC4

    finally_c = address('System.@HandleFinally')
    symbols = code_symbols(map_text, compiled, 'Menus', allow_methods=True)
    out = []
    for method, row in native_rows.items():
        symbol = 'Menus.' + method
        at = address(symbol)
        cls, selector = row['entry_witness']
        if isinstance(selector, int):
            assert routing.dispatch(compiled, vmts[cls]['compiled'], selector) == at
        elif selector == 'OnChange':
            setter = address('Menus.TMenuItem.SetAction')
            assert callback(compiled, setter, image_bytes(compiled, setter, METHODS['TMenuItem.SetAction'][1])) == at
        else:
            assert item_c[selector][1] == at
        code, graph = vcl.prior.managed.bounded(compiled, at, symbols[at]['upper_bound'], finally_c)
        raw = bytes.fromhex(row['native'])
        assert len(code) == len(raw), method
        va = row['va']
        patches = vcl.base.p.prove_body(code, at, compiled, raw, va, native, bindings,
                                       finally_handlers=(shared.FINALLY,))
        proof = dict(row, compiled_va=at, code=code.hex(), compiled_sha256=sha(code),
                     name=method, symbol=symbol, map_symbol=symbol, graph=graph, patches=patches,
                     instruction_sizes=[i.size for i in decode(code, at)],
                     compiled_finally_handlers=[finally_c], status='full_pascal_exact')
        assert replay_link(code, at, compiled, va, vcl.proof(proof)) == raw
        bindings[at] = va
        out.append(proof)
    count = sum(row['size'] for row in out)
    indexed = sum(row['indexed_bytes'] for row in out)
    return dict(schema=1, module=MODULE, functions=out, matched_count=len(out),
                full_native_bytes=count, indexed_bytes=indexed, outside_index_bytes=count - indexed,
                abi=dict(convention='Delphi register', class_vmts=vmts, menu_action_link_offset=68,
                         client_offset=24, on_click_code_data=[136, 140], link_on_change_code_data=[8, 12],
                         retained_menu_setters=RETAINED_SETTERS), source_edit_completed=False, runtime_tested=False)


def main():
    parser = argparse.ArgumentParser()
    phase = parser.add_mutually_exclusive_group()
    phase.add_argument('--native-evidence', type=Path)
    phase.add_argument('--freeze-install', action='store_true')
    args = parser.parse_args()
    native, index, manifest, _ = vcl.base.p.inputs()
    classes = routing.parent.metadata(native)
    native_rows = native_contract(native, index, manifest, classes)
    if args.native_evidence:
        with args.native_evidence.open('xb') as file:
            file.write(vcl.ENC(native_rows))
        return
    seed, = [row for row in manifest['pascal_layers'] if row.get('module') == vcl.MODULE]
    prior_pins = read(PROPERTIES / 'inputs-sha256.json')
    helper = read(routing.VCL / 'historical-boundaries.json')['System.@CallDynaInst']['file']
    original = D / 'reference/delphi7/Source/Vcl/Menus.pas'
    paths = [HERE / 'verify.py', PROPERTIES / 'inputs-sha256.json', original, ROOT / helper]

    def inputs():
        for relative, expected in prior_pins.items():
            assert sha((D / relative).read_bytes()) == expected, relative
        return {**prior_pins, **{path.relative_to(D).as_posix(): sha(path.read_bytes()) for path in paths}}

    before = inputs()
    if not args.freeze_install:
        assert before == read(HERE / 'inputs-sha256.json')
    shared.source_contract(seed)
    unit = D / 'recovered' / vcl.UNIT
    assert (unit / 'Menus.pas').read_bytes() == original.read_bytes()
    archives = ROOT / '.local' / MODULE
    archives.mkdir(exist_ok=True)
    out = Path(tempfile.mkdtemp(prefix='proof-', dir=archives))
    shutil.copytree(unit, out / vcl.UNIT, ignore=shutil.ignore_patterns('build', '__pycache__', '*.dcu', '*.drc'))
    compiled = vcl.base.carrier_compile.compile_carrier(out, vcl.settings(manifest))
    assert (out / vcl.UNIT / 'Menus.dcu').stat().st_size > 1000
    map_text = (out / vcl.UNIT / 'build/RTLProbe117.map').read_text()
    report = prove(native, compiled, map_text, manifest, classes, native_rows)
    encoded = vcl.ENC(report)
    (out / 'proof.json').write_bytes(encoded)
    assert inputs() == before
    layer = shared.layer_for(seed, native, manifest, report['functions'])
    layer.update(module=MODULE, claim='Menu action linkage and callback propagation, 16 exact bodies')
    for row in layer['functions']:
        row['unit'] = 'Menus'
    installed = [row for row in manifest['pascal_layers'] if row.get('module') == MODULE]
    if args.freeze_install:
        assert not installed
        with (HERE / 'inputs-sha256.json').open('xb') as file:
            file.write(vcl.ENC(before))
        with (HERE / 'proof.json').open('xb') as file:
            file.write(encoded)
        manifest['pascal_layers'].append(layer)
        (D / 'recovered/project.json').write_bytes((json.dumps(manifest, indent=2) + '\n').encode())
    else:
        assert installed == [json.loads(vcl.ENC(layer))]
        assert (HERE / 'proof.json').read_bytes() == encoded
    print(json.dumps(dict(passed=True, bodies=len(METHODS), bytes=report['full_native_bytes'], archive=str(out))))


if __name__ == '__main__':
    main()
