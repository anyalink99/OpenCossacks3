"""Menu shortcut format, parse, streaming and action-link proofs."""

import argparse
import importlib.util
import json
from pathlib import Path
import shutil
import struct
import tempfile

HERE = Path(__file__).resolve().parent
PROPERTIES = HERE.parent / 'action-properties-20261118'
spec = importlib.util.spec_from_file_location('_action_property_proofs', PROPERTIES / 'verify.py')
properties = importlib.util.module_from_spec(spec)
spec.loader.exec_module(properties)
from address_link import decode, image_bytes, relocation_types, replay_link, string_resources
from graph_link import code_symbols

D, ROOT, vcl, shared = properties.D, properties.ROOT, properties.vcl, properties.shared
runtime_abi = vcl.load('_shortcut_runtime_abi', HERE.parent / 'ds-array-support-20261117/runtime_abi.py')
read, sha = shared.read, shared.sha
MODULE = 'action-shortcuts'
CARRIER = 'pascal-action-shortcuts'
ENTRY = 'ShortCutProbe.dpr'
OUTPUT = 'ShortCutProbe.dll'
REPORT = HERE.relative_to(ROOT).as_posix() + '/proof.json'
MENU_CAPTIONS = ('BkSp', 'Tab', 'Esc', 'Enter', 'Space', 'PgUp', 'PgDn', 'End',
                 'Home', 'Left', 'Up', 'Right', 'Down', 'Ins', 'Del', 'Shift+', 'Ctrl+', 'Alt+')
CAPTION_BASE = 0x8F3D78
INIT_IMPORTS = 0x4050E4
METHODS = {
    # MAP symbol: VA, complete byte count, indexed count, class-slot witness.
    'Menus.ShortCutToKey': (0x480A1C, 49, 49, None),
    'Menus.ShortCutToText': (0x480AA8, 502, 489, None),
    'Menus.TextToShortCut': (0x480D08, 235, 219, None),
    'Menus.TMenuItem.ReadShortCutText': (0x481754, 86, 86, None),
    'Menus.TMenuActionLink.IsShortCutLinked': (0x481138, 52, 0, ('TMenuActionLink', 64)),
    'Menus.TMenuActionLink.SetShortCut': (0x4812A8, 30, 0, ('TMenuActionLink', 112)),
    'ActnList.TShortCutList.Add': (0x4709E0, 43, 0, ('TShortCutList', 56)),
}
TERMINALS = {
    'System.@LStrLAsg': 0x405498,
    'System.@LStrFromChar': 0x4055E8,
    'System.@LStrCat3': 0x40570C,
    'System.@LStrClr': 0x405400,
    'System.@LStrCat': 0x4056C8,
    'System.@LStrArrayClr': 0x405424,
    'System.@LStrAddRef': 0x4058B0,
    'System.@AsClass': 0x404730,
    'System.@HandleFinally': shared.FINALLY,
}
INSTALLED = {
    'Menus.GetSpecialName': 0x480A54,
    'Menus.CompareFront': 0x480CAC,
    'SysUtils.AnsiCompareText': 0x40BEF4,
    'Classes.TReader.ReadString': 0x42AD70,
    'Menus.TMenuItem.SetShortCut': 0x483434,
    'ActnList.TActionLink.IsShortCutLinked': 0x4701A8,
    'Classes.TStringList.Add': 0x427654,
}


def menu_table(image, base, finalizer, helper):
    ptr = vcl.prior.ptr
    relocations = relocation_types(image)
    span = 4 + 8 * len(MENU_CAPTIONS)
    table = finalizer - span
    values = struct.unpack('<37I', image_bytes(image, table, span))
    assert values[0] == len(MENU_CAPTIONS)
    assert image_bytes(image, base, 4 * len(MENU_CAPTIONS)) == bytes(4 * len(MENU_CAPTIONS))
    assert all(relocations.get(at) == 3 for at in range(table + 4, finalizer, 4))
    record = []
    for cell, indirect in sorted(zip(values[1::2], values[2::2])):
        assert cell == base + 4 * len(record)
        assert relocations.get(indirect) == 3
        descriptor = ptr(image, indirect)
        module, number = struct.unpack('<II', image_bytes(image, descriptor, 8))
        assert relocations.get(descriptor) == 3 and relocations.get(descriptor + 4) is None
        assert 0 < number <= 65535
        assert string_resources(image, number) == {0: MENU_CAPTIONS[len(record)]}
        record.append(dict(cell=cell, import_cell=indirect, descriptor=descriptor,
                           resource_id=number, module=module, text=MENU_CAPTIONS[len(record)]))
    assert len({row['module'] for row in record}) == 1
    prefix = bytes.fromhex('5331db57568b3c188d7418048b46048b168b041801da')
    suffix = bytes.fromhex('83c6084f75eb5e5f5bc3')
    assert image_bytes(image, helper, len(prefix)) == prefix
    assert image_bytes(image, helper + len(prefix), 1) == b'\xe8'
    assert image_bytes(image, helper + len(prefix) + 5, len(suffix)) == suffix
    # The unit initializer moves the table into EAX and calls the import-loader.
    calls = []
    for at in range(finalizer, finalizer + 128):
        if relocations.get(at + 1) != 3:
            continue
        data = image_bytes(image, at, 10)
        if data[:6] == b'\xb8' + table.to_bytes(4, 'little') + b'\xe8':
            assert at + 10 + int.from_bytes(data[6:], 'little', signed=True) == helper
            calls.append(at)
    call, = calls
    return dict(base=base, bytes=72, initializer_call=call, import_loader=helper,
                table=table, caption_cells=record)


def native_contract(native, index, manifest, classes):
    spans = {va: va + size for va, size, _, _ in METHODS.values()}

    def overlaps(lo, hi, va):
        return lo < spans[va] and va < hi

    ordered = sorted(spans.items())
    assert all(end <= start for (_, end), (start, _) in zip(ordered, ordered[1:]))
    for native_va, row in index['ranges'].items():
        assert not any(overlaps(c['start'], c['end'], va) for va in spans if va != int(native_va)
                       for c in row['chunks'])
    for layer in [manifest['pascal'], *manifest['pascal_layers']]:
        if layer.get('module') != MODULE:
            assert not any(overlaps(row['va'], row['va'] + row['size'], va)
                           for row in layer.get('functions', []) for va in spans)
    for row in read(ROOT / 'recovery/accepted.json')['functions']:
        if row['va'] in spans:
            assert row['ranges'] == [[row['va'], spans[row['va']]]] and REPORT in row['proof_sources']
        else:
            assert not any(overlaps(lo, hi, va) for lo, hi in row['ranges'] for va in spans)
    for cls in classes.values():
        for item in cls['virtual_methods'] + cls['dynamic_methods']:
            assert all(not va < item['address'] < end for va, end in spans.items()), item

    functions = {}
    for symbol, (va, size, indexed, slot) in METHODS.items():
        chunks = index['ranges'].get(str(va), {}).get('chunks', [])
        assert chunks == ([dict(start=va, end=va + indexed)] if indexed else [])
        if slot:
            cls, offset = slot
            assert vcl.prior.ptr(native, classes[cls]['vmt'] + offset) == va
            assert any(v['offset'] == offset and v['address'] == va for v in classes[cls]['virtual_methods'])
        raw, graph = vcl.prior.managed.bounded(native, va, va + size, shared.FINALLY)
        assert len(raw) == size
        if size > indexed and indexed:
            frame, = graph['frames']
            assert va < frame['handler'] < va + size and frame['continuation'] < va + size
        functions[symbol] = dict(va=va, size=size, indexed_bytes=indexed, outside_index_bytes=size - indexed,
                                 native_chunks=chunks, native=raw.hex(), native_graph=graph, native_sha256=sha(raw))
    return functions


def prove(native, compiled, map_text, manifest, classes, native_rows, native_table):
    entries = vcl.base.b.b.b.map_entries(map_text, compiled)
    names = {row['symbol']: row['address'] for row in entries}
    ptr = vcl.prior.ptr

    def address(symbol, segment=1):
        at, = {row['address'] for row in entries if row['symbol'] == symbol and row['segment'] == segment}
        return at

    vmts = {}
    for cls in ['TMenuActionLink', 'TActionLink', 'TCustomAction', 'TMenuItem', 'TReader', 'TShortCutList']:
        cv, nv = vcl.prior.class_identity(compiled, native, cls)
        assert nv == classes[cls]['vmt'] and ptr(compiled, cv - 40) == classes[cls]['size']
        vmts[cls] = dict(compiled=cv, native=nv, size=classes[cls]['size'])

    table_c = menu_table(compiled, address('Menus.MenuKeyCaps', 2),
                         address('Menus.Finalization'), address('System.@InitResStringImports'))
    # These are the precise biased-base operands used by the three guarded
    # key ranges, the two direct key loads and the three modifier loads.
    biases = [-180, -128, -32, 8, 12, 60, 64, 68]
    bindings = {table_c['base'] + offset: native_table['base'] + offset for offset in biases}

    all_bindings, _ = vcl.terminals(compiled, native, names)
    library = read(D / 'reference/library_matches.json')
    library_pairs = {(r['symbol'], int(r['address'], 16)) for r in library['matches'] + library['identities']}
    for symbol, va in TERMINALS.items():
        at = address(symbol)
        assert all_bindings.get(at) == va or (symbol, va) in library_pairs
        bindings[at] = va
    for symbol, va in INSTALLED.items():
        row, = [r for layer in manifest['pascal_layers'] for r in layer.get('functions', [])
                if r['va'] == va and r['map_symbol'] == symbol]
        assert sha(image_bytes(native, va, row['size'])) == row['baseline_sha256']
        bindings[address(symbol)] = va
    cls = vmts['TCustomAction']
    assert all_bindings[cls['compiled'] - 76] == cls['native'] - 76
    bindings[cls['compiled'] - 76] = cls['native'] - 76

    finally_c = address('System.@HandleFinally')
    int_to_str = []
    for at in {r['address'] for r in entries if r['symbol'] == 'SysUtils.IntToStr' and r['segment'] == 1}:
        upper = min(r['address'] for r in entries if r['segment'] == 1 and r['address'] > at)
        if upper - at != 32:
            continue
        code, graph = vcl.prior.managed.bounded(compiled, at, upper, finally_c)
        if len(code) == 29:
            identity = runtime_abi.unique(code, at, compiled, native, 0x40C758)
            int_to_str.append(dict(compiled_va=at, graph=graph, identity=identity))
    integer, = int_to_str
    bindings[integer['compiled_va']] = 0x40C758

    symbols = {unit: code_symbols(map_text, compiled, unit, allow_methods=True) for unit in ('ActnList', 'Menus')}
    functions = []
    for symbol, row in native_rows.items():
        unit, name = symbol.split('.', 1)
        at = address(symbol)
        slot = METHODS[symbol][3]
        if slot:
            cls, offset = slot
            assert ptr(compiled, vmts[cls]['compiled'] + offset) == at
        code, graph = vcl.prior.managed.bounded(compiled, at, symbols[unit][at]['upper_bound'], finally_c)
        raw = bytes.fromhex(row['native'])
        assert len(code) == len(raw), (symbol, len(code), len(raw))
        va = row['va']
        patches = vcl.base.p.prove_body(code, at, compiled, raw, va, native, bindings,
                                       finally_handlers=(shared.FINALLY,))
        function = dict(row, name=name, symbol=symbol, map_symbol=symbol, compiled_va=at,
                        compiled_sha256=sha(code), code=code.hex(), graph=graph, patches=patches,
                        instruction_sizes=[i.size for i in decode(code, at)],
                        compiled_finally_handlers=[finally_c], status='full_pascal_exact')
        assert replay_link(code, at, compiled, va, vcl.proof(function)) == raw
        bindings[at] = va
        functions.append(function)
    count = sum(row['size'] for row in functions)
    indexed = sum(row['indexed_bytes'] for row in functions)
    return dict(schema=1, module=MODULE, functions=functions, matched_count=len(functions),
                full_native_bytes=count, indexed_bytes=indexed, outside_index_bytes=count - indexed,
                menu_key_caps=dict(native=native_table, compiled=table_c, native_storage_retained=True),
                rtl_integer_conversion=integer,
                abi=dict(convention='Delphi register', class_vmts=vmts, shortcut_width=2,
                         managed_format_result='borrowed var pointer in EDX',
                         parse_argument='managed value string in EAX'),
                source_edit_completed=False, runtime_tested=False)


def main():
    parser = argparse.ArgumentParser()
    phase = parser.add_mutually_exclusive_group()
    phase.add_argument('--native-evidence', type=Path)
    phase.add_argument('--freeze-install', action='store_true')
    args = parser.parse_args()
    native, index, manifest, _ = vcl.base.p.inputs()
    classes = properties.routing.parent.metadata(native)
    native_rows = native_contract(native, index, manifest, classes)
    table = menu_table(native, CAPTION_BASE, 0x486078, INIT_IMPORTS)
    if args.native_evidence:
        with args.native_evidence.open('xb') as file:
            file.write(vcl.ENC(dict(functions=native_rows, menu_key_caps=table)))
        return
    seed, = [row for row in manifest['pascal_layers'] if row.get('module') == vcl.MODULE]
    prior_pins = read(PROPERTIES / 'inputs-sha256.json')
    carrier_source = D / 'recovered' / CARRIER / ENTRY
    paths = [HERE / 'verify.py', PROPERTIES / 'inputs-sha256.json', carrier_source,
             Path(runtime_abi.__file__), D / 'reference/delphi7/Source/Vcl/Menus.pas']

    def inputs():
        for relative, expected in prior_pins.items():
            assert sha((D / relative).read_bytes()) == expected, relative
        return {**prior_pins, **{path.relative_to(D).as_posix(): sha(path.read_bytes()) for path in paths}}

    before = inputs()
    if not args.freeze_install:
        assert before == read(HERE / 'inputs-sha256.json')
    shared.source_contract(seed)
    unit = D / 'recovered' / vcl.UNIT
    assert (unit / 'Menus.pas').read_bytes() == (D / 'reference/delphi7/Source/Vcl/Menus.pas').read_bytes()
    archives = ROOT / '.local' / MODULE
    archives.mkdir(exist_ok=True)
    out = Path(tempfile.mkdtemp(prefix='proof-', dir=archives))
    shutil.copytree(unit, out / vcl.UNIT, ignore=shutil.ignore_patterns('build', '__pycache__', '*.dcu', '*.drc'))
    (out / CARRIER).mkdir()
    shutil.copy2(carrier_source, out / CARRIER / ENTRY)
    settings = vcl.settings(manifest)
    settings.update(source_directory=CARRIER, entry_point=ENTRY, output_image=OUTPUT,
                    unit_directories=[vcl.UNIT])
    compiled = vcl.base.carrier_compile.compile_carrier(out, settings)
    for name in ('ActnList', 'Menus'):
        assert any(path.stat().st_size > 1000 for path in out.rglob(f'{name}.dcu'))
    map_text = (out / CARRIER / 'build/ShortCutProbe.map').read_text()
    report = prove(native, compiled, map_text, manifest, classes, native_rows, table)
    encoded = vcl.ENC(report)
    (out / 'proof.json').write_bytes(encoded)
    assert inputs() == before
    layer = shared.layer_for(seed, native, manifest, report['functions'])
    layer.update(module=MODULE, claim='Seven exact Menus and ActnList shortcut methods, 997 Pascal bytes',
                 source_directory=CARRIER, entry_point=ENTRY, output_image=OUTPUT, unit_directories=[vcl.UNIT],
                 sources=[*seed['sources'], dict(path=CARRIER + '/' + ENTRY, sha256=sha(carrier_source.read_bytes()))])
    for row, body in zip(layer['functions'], report['functions']):
        row['unit'] = body['symbol'].split('.', 1)[0]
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
