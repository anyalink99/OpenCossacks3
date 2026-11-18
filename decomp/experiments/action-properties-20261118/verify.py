"""Fresh proof for ActnList property propagation and secondary shortcut storage."""

import argparse
import importlib.util
import json
from pathlib import Path
import re
import shutil
import tempfile

HERE = Path(__file__).resolve().parent
LIFETIME = HERE.parent / 'action-list-lifecycle-20261118'
spec = importlib.util.spec_from_file_location('_action_list_lifetime', LIFETIME / 'verify.py')
lifetime = importlib.util.module_from_spec(spec)
spec.loader.exec_module(lifetime)
from address_link import decode, image_bytes, replay_link
from graph_link import code_symbols

D, ROOT, vcl, shared = lifetime.D, lifetime.ROOT, lifetime.vcl, lifetime.shared
read, sha = shared.read, shared.sha
routing = lifetime.routing
MODULE = 'action-properties'
REPORT = HERE.relative_to(ROOT).as_posix() + '/proof.json'
METHODS = {
    # Method: native entry, byte extent, entry witness.
    'TContainedAction.SetCategory': (0x46FBF0, 43, ('TContainedAction', 'Category', 'set')),
    'TCustomAction.SetGroupIndex': (0x470590, 85, ('TAction', 'GroupIndex', 'set')),
    'TCustomAction.SetHelpType': (0x4705E8, 88, ('TAction', 'HelpType', 'set')),
    'TCustomAction.SetHelpContext': (0x4706A8, 85, ('TCustomAction', 72)),
    'TCustomAction.SetName': (0x470880, 76, ('TCustomAction', 24)),
    'TCustomAction.DoHint': (0x4708CC, 38, ('TCustomAction', -18)),
    'TCustomAction.SetSecondaryShortCuts': (0x47097C, 49, ('TAction', 'SecondaryShortCuts', 'set')),
    'TCustomAction.IsSecondaryShortCutsStored': (0x4709B0, 35, ('TAction', 'SecondaryShortCuts', 'stored')),
}
INSTALLED = {
    'Classes.TComponent.SetName': 0x42E918,
    'ActnList.TCustomAction.SetCaption': 0x4703B0,
}
TERMINALS = {
    'System.@LStrCmp': 0x40580C,
    'System.@LStrAsg': 0x405454,
    'System.@AsClass': 0x404730,
    'System.@IsClass': 0x40470C,
    'System.TObject.Create': 0x404544,
    'Classes.TList.Get': 0x424D50,
}


def static_property(image, vmt, cls, name, role):
    ptr = vcl.prior.ptr

    def short(at):
        size = image_bytes(image, at, 1)[0]
        return image_bytes(image, at + 1, size).decode('ascii'), at + size + 1

    info = ptr(image, vmt - 60)
    assert image_bytes(image, info, 1) == b'\x07'
    observed_class, at = short(info + 1)
    assert observed_class == cls and ptr(image, at) == vmt
    unit, at = short(at + 10)
    assert unit == 'ActnList'
    count = int.from_bytes(image_bytes(image, at, 2), 'little')
    assert 0 < count < 256
    at += 2
    for _ in range(count):
        prop, end = short(at + 26)
        if prop == name:
            return ptr(image, at + {'set': 8, 'stored': 12}[role])
        at = end
    raise ValueError(f'Missing property {cls}.{name}')


def witness(image, vmt, spec):
    cls, slot, *role = spec
    if role:
        return static_property(image, vmt, cls, slot, role[0])
    return routing.dispatch(image, vmt, slot)


def ownership(index, manifest, classes, methods, module, report):
    ranges = {va: va + size for va, size, _ in methods.values()}
    ordered = sorted(ranges.items())
    assert all(end <= start for (_, end), (start, _) in zip(ordered, ordered[1:]))

    def overlaps(lo, hi):
        return any(lo < end and start < hi for start, end in ranges.items())

    assert not any(overlaps(c['start'], c['end']) for r in index['ranges'].values() for c in r['chunks'])
    for layer in [manifest['pascal'], *manifest['pascal_layers']]:
        if layer.get('module') != module:
            assert not any(overlaps(row['va'], row['va'] + row['size']) for row in layer.get('functions', []))
    for row in read(ROOT / 'recovery/accepted.json')['functions']:
        if row['va'] in ranges:
            assert report in row['proof_sources'] and row['ranges'] == [[row['va'], ranges[row['va']]]]
        else:
            assert not any(overlaps(lo, hi) for lo, hi in row['ranges'])
    for cls in classes.values():
        for item in cls['virtual_methods'] + cls['dynamic_methods']:
            assert all(not start < item['address'] < end for start, end in ranges.items()), item


def native_contract(native, index, manifest, classes):
    ownership(index, manifest, classes, METHODS, MODULE, REPORT)
    rows = {}
    for method, (va, size, entry) in METHODS.items():
        cls, slot, *role = entry
        owner = classes[cls]
        if role:
            info, = [item[role[0]] for item in owner['properties'] if item['name'] == slot]
            assert info == {'kind': 'Static', 'value': va}
        assert witness(native, owner['vmt'], entry) == va
        code, graph = vcl.prior.managed.bounded(native, va, va + size, shared.FINALLY)
        assert len(code) == size
        rows[method] = dict(va=va, size=size, native=code.hex(), native_sha256=sha(code),
                            native_graph=graph, entry_witness=entry)
    return rows


def prove(native, compiled, map_text, manifest, classes, native_rows):
    entries = vcl.base.b.b.b.map_entries(map_text, compiled)
    names = {row['symbol']: row['address'] for row in entries}

    def address(symbol):
        at, = {row['address'] for row in entries if row['symbol'] == symbol and row['segment'] == 1}
        return at

    vmts = {}
    for cls in ['TAction', 'TCustomAction', 'TContainedAction', 'TActionLink', 'TShortCutList', 'TList']:
        cv, nv = vcl.prior.class_identity(compiled, native, cls)
        assert nv == classes[cls]['vmt'] and vcl.prior.ptr(compiled, cv - 40) == classes[cls]['size']
        vmts[cls] = dict(compiled=cv, native=nv, size=classes[cls]['size'])

    pool, _ = vcl.terminals(compiled, native, names)
    bindings = {}
    for symbol, va in TERMINALS.items():
        at = address(symbol)
        assert pool[at] == va
        bindings[at] = va
    for cls in ('TActionLink', 'TShortCutList'):
        cv, nv = vmts[cls]['compiled'], vmts[cls]['native']
        assert pool[cv - 76] == nv - 76
        bindings[cv - 76] = nv - 76
    for symbol, va in INSTALLED.items():
        row, = [row for layer in manifest['pascal_layers'] for row in layer.get('functions', [])
                if row['va'] == va and row['map_symbol'] == symbol]
        assert row['baseline_sha256'] == sha(image_bytes(native, va, row['size']))
        bindings[address(symbol)] = va

    end_finally = address('System.@HandleFinally')
    symbols = code_symbols(map_text, compiled, 'ActnList', allow_methods=True)
    functions = []
    for method, row in native_rows.items():
        symbol = 'ActnList.' + method
        at = address(symbol)
        entry = row['entry_witness']
        assert witness(compiled, vmts[entry[0]]['compiled'], entry) == at
        code, graph = vcl.prior.managed.bounded(compiled, at, symbols[at]['upper_bound'], end_finally)
        raw = bytes.fromhex(row['native'])
        assert len(code) == len(raw), method
        va = row['va']
        patches = vcl.base.p.prove_body(code, at, compiled, raw, va, native, bindings,
                                       finally_handlers=(shared.FINALLY,))
        function = dict(row, name=method, symbol=symbol, map_symbol=symbol, compiled_va=at,
                        compiled_sha256=sha(code), code=code.hex(), graph=graph, patches=patches,
                        indexed_bytes=0, outside_index_bytes=row['size'], native_chunks=[],
                        instruction_sizes=[ins.size for ins in decode(code, at)],
                        compiled_finally_handlers=[end_finally], status='full_pascal_exact')
        assert replay_link(code, at, compiled, va, vcl.proof(function)) == raw
        functions.append(function)

    count = sum(r['size'] for r in functions)
    return dict(schema=1, module=MODULE, functions=functions, matched_count=len(functions),
                full_native_bytes=count, indexed_bytes=0, outside_index_bytes=count,
                abi=dict(convention='Delphi register', class_vmts=vmts, clients_offset=80,
                         category_offset=88, group_index_offset=108, help_type_offset=112,
                         on_hint_code_data=[136, 140], secondary_shortcuts_offset=144),
                source_edit_completed=False, runtime_tested=False)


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
    prior_pins = read(LIFETIME / 'inputs-sha256.json')
    paths = [HERE / 'verify.py', LIFETIME / 'inputs-sha256.json', ROUTING_VERIFY,
             routing.PARENT / 'verify.py']

    def pins():
        for relative, expected in prior_pins.items():
            assert sha((D / relative).read_bytes()) == expected, relative
        return {**prior_pins, **{path.relative_to(D).as_posix(): sha(path.read_bytes()) for path in paths}}

    before = pins()
    if not args.freeze_install:
        assert before == read(HERE / 'inputs-sha256.json')
    shared.source_contract(seed)
    unit = D / 'recovered' / vcl.UNIT
    source = (unit / 'ActnList.pas').read_text().split('implementation', 1)[1]
    for method in METHODS:
        match = re.search(rf'(?ms)^(?:procedure|function) {re.escape(method)}\b.*?(?=^end;)', source)
        assert match and not re.search(r'\b(?:asm|assembler)\b', match[0], re.I), method
    archives = ROOT / '.local' / MODULE
    archives.mkdir(exist_ok=True)
    out = Path(tempfile.mkdtemp(prefix='proof-', dir=archives))
    shutil.copytree(unit, out / vcl.UNIT, ignore=shutil.ignore_patterns('build', '__pycache__', '*.dcu', '*.drc'))
    compiled = vcl.base.carrier_compile.compile_carrier(out, vcl.settings(manifest))
    assert (out / vcl.UNIT / 'ActnList.dcu').stat().st_size > 1000
    map_text = (out / vcl.UNIT / 'build/RTLProbe117.map').read_text()
    report = prove(native, compiled, map_text, manifest, classes, native_rows)
    encoded = vcl.ENC(report)
    (out / 'proof.json').write_bytes(encoded)
    assert pins() == before
    layer = shared.layer_for(seed, native, manifest, report['functions'])
    layer.update(module=MODULE, claim='Eight exact ActnList property methods, 499 outside-index Pascal bytes')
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


ROUTING_VERIFY = lifetime.ROUTING / 'verify.py'

if __name__ == '__main__':
    main()
