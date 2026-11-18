"""Exact stock Delphi list item, sorting and action-link proofs."""

import argparse
import importlib.util
import json
from pathlib import Path
import re
import shutil
import tempfile

HERE = Path(__file__).resolve().parent
MENU = HERE.parent / 'menu-action-links-20261118'
spec = importlib.util.spec_from_file_location('_list_menu_proof', MENU / 'verify.py')
menu = importlib.util.module_from_spec(spec)
spec.loader.exec_module(menu)
from address_link import decode, image_bytes, relocation_types, replay_link
from graph_link import code_symbols

D, ROOT, shared = menu.D, menu.ROOT, menu.shared
read, sha = shared.read, shared.sha
PRIOR = HERE.parent / 'fast-vcl-129'
vcl = menu.vcl.load('_list_action_vcl129', PRIOR / 'build.py')
MODULE = 'list-action-collections'
REPORT = HERE.relative_to(ROOT).as_posix() + '/proof.json'
METHODS = {
    # Symbol suffix: VA, size, indexed count, independently named owner entry.
    'TListControlItem.Assign': (0x44B4A4, 135, 0, ('TListControlItem', 8)),
    'TListControlItem.Create': (0x44B53C, 60, 0, ('TListControlItem', 28)),
    'TListControlItem.GetDisplayName': (0x44B578, 43, 0, ('TListControlItem', 12)),
    'ListItemsCompare': (0x44B5D8, 42, 0, ('TListControlItems', 'CompareCallback')),
    'TListControlItems.CompareItems': (0x44B644, 57, 0, ('TListControlItems', 40)),
    'TListControlItems.SetSortType': (0x44B784, 23, 0, ('TListControlItems', 'SortType')),
    'TListControlItems.Sort': (0x44B79C, 11, 11, ('TListControlItems', 'Frozen')),
    'TCustomListAction.ExecuteTarget': (0x44B848, 295, 0, ('TCustomListAction', 64)),
    'TCustomListAction.GetCount': (0x44B970, 43, 0, ('TCustomListAction', 84)),
    'TStaticListAction.Destroy': (0x44BFEC, 48, 0, ('TStaticListAction', -4)),
    'TStaticListAction.GetString': (0x44C094, 36, 0, ('TStaticListAction', 88)),
    'TStaticListAction.SetString': (0x44C0C8, 33, 0, ('TStaticListAction', 92)),
    'TListActionLink.SetActive': (0x44C170, 105, 0, ('TListActionLink', 128)),
    'TListActionLink.SetItemIndex': (0x44C364, 54, 0, ('TListActionLink', 140)),
}
INSTALLED = {
    'Classes.TCollectionItem.Create': 0x4259F0,
    'Classes.TCollectionItem.GetDisplayName': 0x425A94,
    'ListActns.TListControlItems.GetListItem': 0x44B770,
    'ListActns.TListControlItems.CustomSort': 0x44B614,
    'ListActns.TListActionLink.RefreshControl': 0x44C1E0,
    'SysUtils.AnsiCompareStr': 0x40BEBC,
    'SysUtils.AnsiCompareText': 0x40BEF4,
    'Classes.TList.Get': 0x424D50,
    'ActnList.TCustomAction.Destroy': 0x470254,
    'SysUtils.FreeAndNil': 0x412B18,
}
TERMINALS = {
    'System.@IsClass': 0x40470C, 'System.@AsClass': 0x404730,
    'System.@ClassCreate': 0x4048EC, 'System.@AfterConstruction': 0x404944,
    'System.@BeforeDestruction': 0x404954, 'System.@ClassDestroy': 0x40493C,
    'System.@LStrLen': 0x4056C0, 'System.@LStrAsg': 0x405454,
    'System.@HandleFinally': shared.FINALLY,
}
CLASS_DESTROY_EVIDENCE = D / 'experiments/3ds-payload-48/build.py'
CLASS_CELLS = {'TListControlItem': 0x44A790, 'TCustomListControl': 0x48857C,
               'TCustomListAction': 0x44AB2C, 'TListActionLink': 0x44B3B0, 'TControl': 0x4871B4}


def sort_setter(image, vmt):
    ptr = vcl.prior.ptr

    def short(at):
        size = image_bytes(image, at, 1)[0]
        return image_bytes(image, at + 1, size).decode('ascii'), at + 1 + size

    info = ptr(image, vmt - 60)
    assert image_bytes(image, info, 1) == b'\x07'
    cls, at = short(info + 1)
    assert cls == 'TListControlItems' and ptr(image, at) == vmt
    unit, at = short(at + 10)
    assert unit == 'ListActns'
    count = int.from_bytes(image_bytes(image, at, 2), 'little')
    assert 0 < count <= 64
    at += 2
    for _ in range(count):
        field, end = short(at + 26)
        if field == 'SortType':
            assert ptr(image, at + 4) == 0xFF00001D
            return ptr(image, at + 8)
        at = end
    raise ValueError('TListControlItems.SortType absent')


def sorted_callback(image, setter, size):
    matches = [ins for ins in decode(image_bytes(image, setter, size), setter)
               if ins.mnemonic == 'mov' and ins.bytes[0] == 0xBA]
    ins, = matches
    assert relocation_types(image).get(ins.address + 1) == 3
    return int.from_bytes(ins.bytes[1:], 'little')


def bounded(image, method, start, upper, runtime, finally_handler):
    if method.endswith('.Create'):
        return vcl.ctor.constructor_body(image, start, upper, runtime)
    return vcl.prior.managed.bounded(image, start, upper, finally_handler)


def native_contract(native, index, manifest, classes):
    spans = {va: va + size for va, size, _, _ in METHODS.values()}
    ordered = sorted(spans.items())
    assert all(end <= start for (_, end), (start, _) in zip(ordered, ordered[1:]))

    def overlap(lo, hi, va):
        return lo < spans[va] and va < hi

    for owner, row in index['ranges'].items():
        assert not any(overlap(c['start'], c['end'], va) for va in spans if va != int(owner)
                       for c in row['chunks'])
    for layer in [manifest['pascal'], *manifest['pascal_layers']]:
        if layer.get('module') != MODULE:
            assert not any(overlap(r['va'], r['va'] + r['size'], va)
                           for va in spans for r in layer.get('functions', []))
    for row in read(ROOT / 'recovery/accepted.json')['functions']:
        if row['va'] in spans:
            assert REPORT in row['proof_sources'] and row['ranges'] == [[row['va'], spans[row['va']]]]
        else:
            assert not any(overlap(lo, hi, va) for va in spans for lo, hi in row['ranges'])
    for cls in classes.values():
        for item in cls['virtual_methods'] + cls['dynamic_methods']:
            assert all(not va < item['address'] < end for va, end in ordered), item
    results = {}
    for method, (va, size, indexed, (owner, entry)) in METHODS.items():
        vmt = classes[owner]['vmt']
        chunks = index['ranges'].get(str(va), {}).get('chunks', [])
        assert chunks == ([dict(start=va, end=va + indexed)] if indexed else [])
        if isinstance(entry, int):
            assert vcl.prior.ptr(native, vmt + entry) == va
        elif entry == 'SortType':
            assert sort_setter(native, vmt) == va
        elif entry == 'CompareCallback':
            setter = sort_setter(native, vmt)
            assert sorted_callback(native, setter, 23) == sorted_callback(native, 0x44B79C, 11) == va
        else:
            assert entry == 'Frozen' and indexed == size
        code, graph = bounded(native, method, va, va + size, (0x4048EC, 0x404944), shared.FINALLY)
        assert len(code) == size, method
        results[method] = dict(va=va, size=size, native=code.hex(), native_sha256=sha(code),
                               native_graph=graph, native_chunks=chunks, entry_witness=(owner, entry),
                               indexed_bytes=indexed, outside_index_bytes=size-indexed)
    return results


def prove(native, compiled, map_text, manifest, classes, native_rows):
    entries = vcl.base.b.b.b.map_entries(map_text, compiled)
    names = {r['symbol']: r['address'] for r in entries}

    def address(symbol):
        matches = {r['address'] for r in entries if r['symbol'] == symbol and r['segment'] == 1}
        assert len(matches) == 1, (symbol, sorted(matches))
        return next(iter(matches))

    vmts = {}
    ptr = vcl.prior.ptr
    for name in sorted(set(CLASS_CELLS) | {spec[3][0] for spec in METHODS.values()}):
        cv, nv = vcl.prior.class_identity(compiled, native, name)
        assert nv == classes[name]['vmt'] and ptr(compiled, cv - 40) == classes[name]['size']
        vmts[name] = dict(compiled=cv, native=nv, size=classes[name]['size'])
    bindings = {}
    pool, _ = vcl.terminals(compiled, native, names)
    for symbol, va in TERMINALS.items():
        at = address(symbol)
        if symbol == 'System.@ClassDestroy':
            assert vcl.historical_pair(CLASS_DESTROY_EVIDENCE.relative_to(ROOT), symbol, va)
        else:
            assert pool[at] == va, (symbol, hex(pool.get(at, 0)), hex(va))
        bindings[at] = va
    for name, native_cell in CLASS_CELLS.items():
        cv, nv = vmts[name]['compiled'], vmts[name]['native']
        compiled_cell = cv - 76
        assert native_cell == nv - 76
        assert ptr(compiled, compiled_cell) == cv and ptr(native, native_cell) == nv
        assert relocation_types(compiled).get(compiled_cell) == relocation_types(native).get(native_cell) == 3
        bindings[compiled_cell] = native_cell
    for symbol, va in INSTALLED.items():
        row, = [r for layer in manifest['pascal_layers'] for r in layer.get('functions', [])
                if r['va'] == va and r['map_symbol'] == symbol]
        assert sha(image_bytes(native, va, row['size'])) == row['baseline_sha256']
        bindings[address(symbol)] = va
    finally_c = address('System.@HandleFinally')
    ctor = (address('System.@ClassCreate'), address('System.@AfterConstruction'))
    symbols = code_symbols(map_text, compiled, 'ListActns', allow_methods=True)
    results = []
    for method, row in native_rows.items():
        symbol = 'ListActns.' + method
        at = address(symbol)
        cls, entry = row['entry_witness']
        cv = vmts[cls]['compiled']
        if isinstance(entry, int):
            assert ptr(compiled, cv + entry) == at
        elif entry == 'SortType':
            assert sort_setter(compiled, cv) == at
        elif entry == 'CompareCallback':
            setter = sort_setter(compiled, cv)
            sort = address('ListActns.TListControlItems.Sort')
            assert sorted_callback(compiled, setter, 23) == sorted_callback(compiled, sort, 11) == at
        code, graph = bounded(compiled, method, at, symbols[at]['upper_bound'], ctor, finally_c)
        raw = bytes.fromhex(row['native'])
        assert len(code) == len(raw), method
        va = row['va']
        patches = vcl.base.p.prove_body(code, at, compiled, raw, va, native, bindings,
                                       finally_handlers=(shared.FINALLY,))
        link = dict(row, compiled_va=at, code=code.hex(), compiled_sha256=sha(code),
                    name=method, symbol=symbol, map_symbol=symbol, graph=graph, patches=patches,
                    instruction_sizes=[ins.size for ins in decode(code, at)],
                    compiled_finally_handlers=[finally_c], status='full_pascal_exact')
        assert replay_link(code, at, compiled, va, vcl.proof(link)) == raw
        bindings[at] = va
        results.append(link)
    count = sum(r['size'] for r in results)
    indexed = sum(r['indexed_bytes'] for r in results)
    return dict(schema=1, module=MODULE, functions=results, matched_count=len(results),
                full_native_bytes=count, indexed_bytes=indexed, outside_index_bytes=count-indexed,
                abi=dict(convention='Delphi register', class_vmts=vmts, sort_type_offset=29,
                         list_item_caption_offset=16, sort_callback='List in EAX, indexes EDX/ECX'),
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
            file.write(vcl.ENC(native_rows))
        return
    seed, = [r for r in manifest['pascal_layers'] if r.get('module') == vcl.MODULE]
    prior_pins = read(PRIOR / 'inputs-sha256.json')
    original = D / 'reference/delphi7/Source/Vcl/ListActns.pas'
    paths = [HERE / 'verify.py', PRIOR / 'inputs-sha256.json', MENU / 'verify.py',
             MENU / 'inputs-sha256.json', original, CLASS_DESTROY_EVIDENCE]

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
    for method in METHODS:
        body = re.search(rf'(?ms)^(?:procedure|function|constructor|destructor) {re.escape(method)}\b.*?(?=^end;)', source)
        assert body and not re.search(r'\b(?:asm|assembler)\b', body[0], re.I), method
    archives = ROOT / '.local' / MODULE
    archives.mkdir(exist_ok=True)
    out = Path(tempfile.mkdtemp(prefix='proof-', dir=archives))
    shutil.copytree(unit, out / vcl.UNIT, ignore=shutil.ignore_patterns('build', '__pycache__', '*.dcu', '*.drc'))
    compiled = vcl.base.carrier_compile.compile_carrier(out, vcl.settings(manifest))
    assert (out / vcl.UNIT / 'ListActns.dcu').stat().st_size > 1024
    text = (out / vcl.UNIT / 'build/RTLProbe129.map').read_text()
    report = prove(native, compiled, text, manifest, classes, native_rows)
    encoded = vcl.ENC(report)
    (out / 'proof.json').write_bytes(encoded)
    assert pins() == before
    layer = shared.layer_for(seed, native, manifest, report['functions'])
    layer.update(module=MODULE, claim='Fourteen exact Delphi list item and collection action methods')
    for row in layer['functions']:
        row['unit'] = 'ListActns'
    installed = [r for r in manifest['pascal_layers'] if r.get('module') == MODULE]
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
