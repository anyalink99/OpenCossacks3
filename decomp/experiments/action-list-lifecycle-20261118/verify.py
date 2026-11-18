"""Delphi 7 proof for the action list's lifetime, streaming and state."""

import argparse
import importlib.util
import json
from pathlib import Path
import re
import shutil
import tempfile

HERE = Path(__file__).resolve().parent
ROUTING = HERE.parent / 'action-routing-20261118'
spec = importlib.util.spec_from_file_location('_action_routing_proof', ROUTING / 'verify.py')
routing = importlib.util.module_from_spec(spec)
spec.loader.exec_module(routing)
from address_link import decode, image_bytes, relocation_types, replay_link
from graph_link import code_symbols

D, ROOT, vcl, shared = routing.D, routing.ROOT, routing.vcl, routing.shared
sha, read = shared.sha, shared.read
MODULE = 'action-list-lifecycle'
REPORT = HERE.relative_to(ROOT).as_posix() + '/proof.json'
NATIVE_CTOR_RUNTIME = (0x4048EC, 0x404944)
OWNER = 'TCustomActionList'
METHODS = {
    'ImageListChange': (0x46FEA4, 11, 'ctor callback'),
    'Create': (0x46FD20, 108, 'vmt constructor'),
    'Destroy': (0x46FD8C, 78, 'vmt destructor'),
    'GetChildren': (0x46FDDC, 71, 'dmt'),
    'SetImages': (0x46FE70, 51, 'vmt setter'),
    'SetState': (0x470068, 158, 'rtti setter'),
}
TERMINALS = {
    'System.TObject.Create': 0x404544,
    'System.TObject.Free': 0x404574,
    'System.@ClassCreate': 0x4048EC,
    'System.@AfterConstruction': 0x404944,
    'System.@ClassDestroy': 0x40493C,
    'System.@BeforeDestruction': 0x404954,
    'Classes.TComponent.Create': 0x42E3C0,
    'Classes.TComponent.Destroy': 0x42E40C,
    'Classes.TList.Last': 0x424E38,
}
INSTALLED = {
    'Classes.TComponent.FreeNotification': 0x42E490,
    'ImgList.TCustomImageList.UnRegisterChanges': 0x47F148,
    'ImgList.TCustomImageList.RegisterChanges': 0x47F18C,
    'ActnList.TCustomAction.SetEnabled': 0x470518,
}


def property_setter(image, vmt, name, offset):
    ptr = vcl.prior.ptr

    def read_u16(at):
        return int.from_bytes(image_bytes(image, at, 2), 'little')

    def short(at):
        count = image_bytes(image, at, 1)[0]
        return image_bytes(image, at + 1, count).decode('ascii'), at + 1 + count

    info = ptr(image, vmt - 60)
    assert image_bytes(image, info, 1) == b'\x07'
    class_name, at = short(info + 1)
    assert class_name == 'TActionList' and ptr(image, at) == vmt
    unit, at = short(at + 10)
    assert unit == 'ActnList'
    count = read_u16(at)
    assert 0 < count <= 32
    at += 2
    for _ in range(count):
        prop, next_at = short(at + 26)
        if prop == name:
            assert ptr(image, at + 4) == 0xFF000000 | offset
            return ptr(image, at + 8)
        at = next_at
    raise ValueError(f'Missing TActionList.{name} property')


def callback_address(image, constructor, code):
    for ins in decode(code, constructor):
        if bytes(ins.bytes[:3]) == bytes.fromhex('c74608'):
            assert relocation_types(image).get(ins.address + 3) == 3
            assert image_bytes(image, ins.address - 3, 3) == bytes.fromhex('895e0c')
            return int.from_bytes(ins.bytes[3:], 'little')
    raise ValueError('Constructor does not store an image change callback')


def witnesses(image, owner, published, ctor, ctor_code):
    ptr = vcl.prior.ptr
    return {
        'Create': ptr(image, owner + 44),
        'Destroy': ptr(image, owner - 4),
        'GetChildren': routing.parent.dynamic_slots(image, owner)[-3],
        'SetImages': ptr(image, owner + 52),
        'ImageListChange': callback_address(image, ctor, ctor_code),
        'SetState': property_setter(image, published, 'State', 88),
    }


def native_contract(image, index, manifest, classes):
    spans = {va: va + size for va, size, _ in METHODS.values()}
    ordered = sorted(spans.items())
    assert all(end <= start for (_, end), (start, _) in zip(ordered, ordered[1:]))

    def collides(lo, hi):
        return any(lo < end and start < hi for start, end in spans.items())

    assert not any(collides(c['start'], c['end']) for row in index['ranges'].values() for c in row['chunks'])
    for layer in [manifest['pascal'], *manifest['pascal_layers']]:
        if layer.get('module') != MODULE:
            assert not any(collides(row['va'], row['va'] + row['size']) for row in layer.get('functions', []))
    for row in read(ROOT / 'recovery/accepted.json')['functions']:
        if row['va'] in spans:
            assert row['ranges'] == [[row['va'], spans[row['va']]]] and REPORT in row['proof_sources']
        else:
            assert not any(collides(lo, hi) for lo, hi in row['ranges'])
    for cls in classes.values():
        for item in cls['virtual_methods'] + cls['dynamic_methods']:
            assert all(not start < item['address'] < end for start, end in spans.items()), item
    result = {}
    for method, (va, size, basis) in METHODS.items():
        if method == 'Create':
            raw, graph = vcl.ctor.constructor_body(image, va, va + size, NATIVE_CTOR_RUNTIME)
        else:
            raw, graph = vcl.prior.managed.bounded(image, va, va + size, shared.FINALLY)
        assert len(raw) == size, method
        result[method] = dict(va=va, size=size, native=raw.hex(), native_sha256=sha(raw),
                              native_graph=graph, entry_basis=basis)
    ctor = result['Create']
    entries = witnesses(image, classes[OWNER]['vmt'], classes['TActionList']['vmt'],
                        ctor['va'], bytes.fromhex(ctor['native']))
    assert entries == {key: row['va'] for key, row in result.items()}
    return result


def prove(native, compiled, map_text, manifest, classes, native_rows):
    entries = vcl.base.b.b.b.map_entries(map_text, compiled)
    names = {row['symbol']: row['address'] for row in entries}

    def address(symbol):
        at, = {row['address'] for row in entries if row['symbol'] == symbol and row['segment'] == 1}
        return at

    ptr = vcl.prior.ptr
    vmts = {}
    for name in [OWNER, 'TActionList', 'TComponent', 'TList', 'TChangeLink', 'TCustomImageList', 'TCustomAction']:
        cv, nv = vcl.prior.class_identity(compiled, native, name)
        assert nv == classes[name]['vmt'] and ptr(compiled, cv - 40) == classes[name]['size']
        vmts[name] = dict(compiled=cv, native=nv, size=classes[name]['size'])

    pool, _ = vcl.terminals(compiled, native, names)
    bindings = {}
    for symbol, va in TERMINALS.items():
        at = address(symbol)
        assert pool[at] == va
        bindings[at] = va
    for name in ('TList', 'TChangeLink'):
        cv, nv = vmts[name]['compiled'], vmts[name]['native']
        assert pool[cv - 76] == nv - 76
        bindings[cv - 76] = nv - 76
    for symbol, va in INSTALLED.items():
        row, = [row for layer in manifest['pascal_layers'] for row in layer.get('functions', [])
                if row['va'] == va and row['map_symbol'] == symbol]
        assert sha(image_bytes(native, va, row['size'])) == row['baseline_sha256']
        bindings[address(symbol)] = va

    end_finally = address('System.@HandleFinally')
    ctor_helpers = tuple(address(name) for name in ('System.@ClassCreate', 'System.@AfterConstruction'))
    symbols = code_symbols(map_text, compiled, 'ActnList', allow_methods=True)
    functions = []
    compiled_entries = {}
    for method, row in native_rows.items():
        name = f'{OWNER}.{method}'
        symbol = 'ActnList.' + name
        at = address(symbol)
        upper = symbols[at]['upper_bound']
        if method == 'Create':
            code, graph = vcl.ctor.constructor_body(compiled, at, upper, ctor_helpers)
        else:
            code, graph = vcl.prior.managed.bounded(compiled, at, upper, end_finally)
        raw = bytes.fromhex(row['native'])
        assert len(code) == len(raw), (method, len(code), len(raw))
        va = row['va']
        patches = vcl.base.p.prove_body(code, at, compiled, raw, va, native, bindings,
                                       finally_handlers=(shared.FINALLY,))
        function = dict(row, name=name, symbol=symbol, map_symbol=symbol, compiled_va=at,
                        compiled_sha256=sha(code), code=code.hex(), graph=graph, patches=patches,
                        indexed_bytes=0, outside_index_bytes=row['size'], native_chunks=[],
                        instruction_sizes=[ins.size for ins in decode(code, at)],
                        compiled_finally_handlers=[end_finally], status='full_pascal_exact')
        assert replay_link(code, at, compiled, va, vcl.proof(function)) == raw
        bindings[at] = va
        compiled_entries[method] = at
        functions.append(function)

    ctor = functions[1]
    assert ctor['name'] == f'{OWNER}.Create'
    assert compiled_entries == witnesses(compiled, vmts[OWNER]['compiled'], vmts['TActionList']['compiled'],
                                         ctor['compiled_va'], bytes.fromhex(ctor['code']))
    count = sum(r['size'] for r in functions)
    return dict(schema=1, module=MODULE, functions=functions, matched_count=len(functions),
                full_native_bytes=count, indexed_bytes=0, outside_index_bytes=count,
                abi=dict(convention='Delphi register', class_vmts=vmts, actions_offset=48,
                         image_change_link_offset=52, images_offset=56, state_offset=88,
                         state_change_event=[96, 100], change_link_event=[8, 12],
                         get_children_proc='Code/Data on stack, Root in EDX, callee pops 8 bytes'),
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
    vcl_pins = read(routing.VCL / 'inputs-sha256.json')
    paths = [HERE / 'verify.py', ROUTING / 'verify.py', ROUTING / 'inputs-sha256.json',
             routing.PARENT / 'verify.py', routing.VCL / 'inputs-sha256.json']

    def pins():
        for relative, expected in vcl_pins.items():
            assert sha((D / relative).read_bytes()) == expected, relative
        return {**vcl_pins, **{p.relative_to(D).as_posix(): sha(p.read_bytes()) for p in paths}}

    before = pins()
    if not args.freeze_install:
        assert before == read(HERE / 'inputs-sha256.json')
    shared.source_contract(seed)
    unit = D / 'recovered' / vcl.UNIT
    source = (unit / 'ActnList.pas').read_text().split('implementation', 1)[1]
    for method in METHODS:
        match = re.search(rf'(?ms)^(?:procedure|constructor|destructor) {OWNER}\.{method}\b.*?(?=^end;)', source)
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
    layer.update(module=MODULE, claim='Six exact TCustomActionList methods, 477 outside-index Pascal bytes')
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
