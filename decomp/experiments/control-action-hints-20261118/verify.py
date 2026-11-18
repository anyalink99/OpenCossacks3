"""Fresh VCL142 proof for control action hints, help and change propagation."""

import argparse
import importlib.util
import json
from pathlib import Path
import re
import shutil
import tempfile

HERE = Path(__file__).resolve().parent
WIDGET = HERE.parent / 'widget-action-links-20261118'
spec = importlib.util.spec_from_file_location('_widget_link_proof', WIDGET / 'verify.py')
widget = importlib.util.module_from_spec(spec)
spec.loader.exec_module(widget)
from address_link import ansi_literal, decode, image_bytes, replay_link
from graph_link import code_symbols

D, ROOT, vcl, shared = widget.D, widget.ROOT, widget.vcl, widget.shared
carrier, menu = widget.carrier, widget.menu
sha, read = shared.sha, shared.read
MODULE = 'control-action-hints'
REPORT = HERE.relative_to(ROOT).as_posix() + '/proof.json'
METHODS = {
    'Controls.TControlActionLink.DoShowHint': (0x48A86C, 222, ('TControlActionLink', 120)),
    'Controls.TControlActionLink.SetHelpKeyword': (0x48ABAC, 30, ('TControlActionLink', 96)),
    'Controls.TControl.IsShowHintStored': (0x48BC4C, 9, ('TLabel', 'ShowHint')),
    'Controls.TControl.CMParentShowHintChanged': (0x48D7E4, 37, ('TControl', -20445)),
    'Controls.TControl.DoActionChange': (0x48DB0C, 35, ('TControl', 'Action.OnChange')),
}
GLOBAL = vcl.EXP / 'global_contracts.py'
SET_ACTION = 0x48AE80
SET_ACTION_SIZE = 123
INSTALLED = {
    'Menus.ShortCutToText': 0x480AA8,
    'Controls.TControl.SetHelpKeyword': 0x48B488,
    'Controls.TControl.SetShowHint': 0x48BC84,
}
TERMINALS = {
    'System.@IsClass': 0x40470C,
    'System.@CallDynaInst': 0x40477C,
    'System.@LStrAsg': 0x405454,
    'System.@LStrClr': 0x405400,
    'System.@HandleFinally': shared.FINALLY,
}


def show_hint_entry(image, vmt):
    ptr = vcl.prior.ptr

    def short(at):
        size = image_bytes(image, at, 1)[0]
        return image_bytes(image, at + 1, size).decode('ascii'), at + 1 + size

    info = ptr(image, vmt - 60)
    assert image_bytes(image, info, 1) == b'\x07'
    cls, at = short(info + 1)
    assert cls == 'TLabel' and ptr(image, at) == vmt
    unit, at = short(at + 10)
    assert unit == 'StdCtrls'
    count = int.from_bytes(image_bytes(image, at, 2), 'little')
    assert 0 < count <= 256
    at += 2
    for _ in range(count):
        name, end = short(at + 26)
        if name == 'ShowHint':
            assert ptr(image, at + 4) == 0xFF000099
            return ptr(image, at + 12)
        at = end
    raise ValueError('Missing TLabel.ShowHint property')


def entry_address(image, vmt, selector, setter):
    if isinstance(selector, int):
        return menu.routing.dispatch(image, vmt, selector)
    if selector == 'ShowHint':
        return show_hint_entry(image, vmt)
    assert selector == 'Action.OnChange'
    return menu.callback(image, setter, image_bytes(image, setter, SET_ACTION_SIZE))


def native_contract(native, index, manifest, classes):
    menu.properties.ownership(index, manifest, classes, METHODS, MODULE, REPORT)
    setter = 'Controls.TControl.SetAction'
    installed, = [r for layer in manifest['pascal_layers'] for r in layer.get('functions', [])
                  if r['va'] == SET_ACTION and r['map_symbol'] == setter]
    assert installed['size'] == SET_ACTION_SIZE
    assert sha(image_bytes(native, SET_ACTION, SET_ACTION_SIZE)) == installed['baseline_sha256']
    assert ansi_literal(native, 0x48A954) == b'\xff\xff\xff\xff\x07\x00\x00\x00%s (%s)\0'
    result = {}
    for symbol, (va, size, (cls, selector)) in METHODS.items():
        assert entry_address(native, classes[cls]['vmt'], selector, SET_ACTION) == va
        raw, graph = vcl.prior.managed.bounded(native, va, va + size, shared.FINALLY)
        assert len(raw) == size
        if symbol.endswith('DoShowHint'):
            assert any(field['kind'] == 'image_immediate' and field['target'] == 0x48A954
                       for field in graph['fields'])
        if symbol.endswith('SetHelpKeyword'):
            assert any(field['kind'] == 'relative_branch' and field['target'] == 0x48B488
                       for field in graph['fields'])
        result[symbol] = dict(va=va, size=size, native=raw.hex(), native_sha256=sha(raw),
                              native_graph=graph, entry_witness=(cls, selector),
                              native_chunks=[], indexed_bytes=0, outside_index_bytes=size)
    return result


def prove(native, compiled, index, manifest, map_text, classes, native_rows):
    entries = vcl.base.b.b.b.map_entries(map_text, compiled)
    names = {row['symbol']: row['address'] for row in entries}

    def address(symbol):
        at, = {row['address'] for row in entries if row['symbol'] == symbol and row['segment'] == 1}
        return at

    ptr = vcl.prior.ptr
    vmts = {}
    for cls in ['TControlActionLink', 'TControl', 'TLabel', 'TCustomAction', 'TApplication']:
        cv, nv = vcl.prior.class_identity(compiled, native, cls)
        assert nv == classes[cls]['vmt'] and ptr(compiled, cv - 40) == classes[cls]['size']
        vmts[cls] = dict(compiled=cv, native=nv, size=classes[cls]['size'])

    bindings = {}
    historical = carrier.read('historical-boundaries.json')
    library = read(D / 'reference/library_matches.json')
    assert library['input_sha256'] == sha(bytes(native.__data__))
    terminals = {(row['symbol'], int(row['address'], 16)) for row in library['matches'] + library['identities']}
    for symbol, va in TERMINALS.items():
        if (symbol, va) not in terminals:
            assert historical[symbol]['va'] == va
            carrier.verify_historical(symbol, historical[symbol])
        bindings[address(symbol)] = va
    for symbol, va in INSTALLED.items():
        row, = [r for layer in manifest['pascal_layers'] for r in layer.get('functions', [])
                if r['va'] == va and r['map_symbol'] == symbol]
        assert sha(image_bytes(native, va, row['size'])) == row['baseline_sha256']
        bindings[address(symbol)] = va

    format_binding, = [r for layer in manifest['pascal_layers'] for r in layer.get('functions', [])
                       if r['va'] == 0x40DDF8 and r['name'] == 'Format']
    assert sha(image_bytes(native, 0x40DDF8, format_binding['size'])) == format_binding['baseline_sha256']
    format_symbol = 'SysUtils.Format'
    assert {r['segment'] for r in entries if r['symbol'] == format_symbol} == {1, 2}
    bindings[address(format_symbol)] = 0x40DDF8
    action = vmts['TCustomAction']
    assert ptr(compiled, action['compiled'] - 76) == action['compiled']
    assert ptr(native, action['native'] - 76) == action['native'] and action['native'] - 76 == 0x46F624
    bindings[action['compiled'] - 76] = action['native'] - 76
    helper = vcl.load('_checked_application_cell', GLOBAL)
    global_bindings, globals_report = helper.pin(compiled, native, names, index, vcl.prior)
    application, = [row for row in globals_report if row['symbol'] == 'Forms.Application']
    cell_c, = application['compiled_cells']
    assert global_bindings[cell_c] == 0x8FC6AC
    bindings[cell_c] = 0x8FC6AC

    setter = address('Controls.TControl.SetAction')
    finally_c = address('System.@HandleFinally')
    symbols = code_symbols(map_text, compiled, 'Controls', allow_methods=True)
    out = []
    for symbol, row in native_rows.items():
        at = address(symbol)
        cls, selector = row['entry_witness']
        assert entry_address(compiled, vmts[cls]['compiled'], selector, setter) == at
        code, graph = vcl.prior.managed.bounded(compiled, at, symbols[at]['upper_bound'], finally_c)
        raw = bytes.fromhex(row['native'])
        assert len(code) == len(raw), symbol
        va = row['va']
        patches = vcl.base.p.prove_body(code, at, compiled, raw, va, native, bindings,
                                       finally_handlers=(shared.FINALLY,))
        proof = dict(row, name=symbol.split('.', 1)[1], symbol=symbol, map_symbol=symbol,
                     compiled_va=at, code=code.hex(), compiled_sha256=sha(code), graph=graph, patches=patches,
                     instruction_sizes=[i.size for i in decode(code, at)],
                     compiled_finally_handlers=[finally_c], status='full_pascal_exact')
        assert replay_link(code, at, compiled, va, vcl.proof(proof)) == raw
        out.append(proof)
    return dict(schema=1, module=MODULE, functions=out, matched_count=len(out), indexed_bytes=0,
                full_native_bytes=sum(r['size'] for r in out), outside_index_bytes=sum(r['size'] for r in out),
                abi=dict(convention='Delphi register', class_vmts=vmts,
                         hint_argument='Borrowed managed string by reference in EDX',
                         action_change_event=[8, 12], help_keyword_slot=96, help_context_slot=92),
                native_application=application, native_hint_format='%s (%s)',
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
    seed, = [layer for layer in manifest['pascal_layers'] if layer.get('module') == carrier.MODULE]
    prior_pins = read(WIDGET / 'inputs-sha256.json')
    paths = [HERE / 'verify.py', WIDGET / 'verify.py', WIDGET / 'inputs-sha256.json', GLOBAL,
             D / 'recovered/pascal-vcl-107/Controls.pas']

    def inputs():
        for relative, expected in prior_pins.items():
            assert sha((D / relative).read_bytes()) == expected, relative
        return {**prior_pins, **{p.relative_to(D).as_posix(): sha(p.read_bytes()) for p in paths}}

    before = inputs()
    if not args.freeze_install:
        assert before == read(HERE / 'inputs-sha256.json')
    source = carrier.source_entries()
    for symbol in METHODS:
        body, = source[symbol.lower()]
        assert not re.search(r'\b(?:asm|assembler)\b', body, re.I), symbol
    archives = ROOT / '.local' / MODULE
    archives.mkdir(exist_ok=True)
    out = Path(tempfile.mkdtemp(prefix='proof-', dir=archives))
    shutil.copytree(D / 'recovered' / carrier.UNIT, out / carrier.UNIT,
                    ignore=shutil.ignore_patterns('build', '__pycache__', '*.dcu', '*.drc'))
    compiled = carrier.base.carrier_compile.compile_carrier(out, carrier.settings(manifest))
    assert (out / carrier.UNIT / 'Controls.dcu').stat().st_size > 1024
    map_text = (out / carrier.UNIT / 'build' / (carrier.ENTRY + '.map')).read_text()
    report = prove(native, compiled, index, manifest, map_text, classes, native_rows)
    encoded = carrier.ENC(report)
    (out / 'proof.json').write_bytes(encoded)
    assert inputs() == before
    layer = shared.layer_for(seed, native, manifest, report['functions'])
    layer.update(module=MODULE, claim='Five exact VCL control action hint, help and notification bodies')
    for row in layer['functions']:
        row['unit'] = 'Controls'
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
