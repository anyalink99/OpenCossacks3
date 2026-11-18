"""Complete wide caption and hint adapter proofs in the pinned TNT carrier."""

import argparse
import importlib.util
import json
from pathlib import Path
import re
import shutil
import tempfile

HERE = Path(__file__).resolve().parent
MENU = HERE.parent / 'menu-action-links-20261118'
spec = importlib.util.spec_from_file_location('_unicode_menu_actions', MENU / 'verify.py')
menu = importlib.util.module_from_spec(spec)
spec.loader.exec_module(menu)
from address_link import decode, image_bytes, relocation_types, replay_link
from graph_link import code_symbols

D, ROOT, vcl, shared = menu.D, menu.ROOT, menu.vcl, menu.shared
sha, read = shared.sha, shared.read
TNT = HERE.parent / 'fast-tnt-112'
tnt = vcl.load('_unicode_links_tnt112', TNT / 'build.py')
MODULE = 'unicode-action-links'
REPORT = HERE.relative_to(ROOT).as_posix() + '/proof.json'

# Source name, native VA, complete size, indexed bytes, compiled/native VMT slot.
METHODS = [
    ('TntActionLink_SetCaption', 0x8D9168, 120, 105, None),
    ('TntActionLink_SetHint', 0x8D91E0, 120, 105, None),
    ('TTntMenuActionLink.IsCaptionLinked', 0x8D92C8, 145, 0, 32),
    ('TTntMenuActionLink.IsHintLinked', 0x8D935C, 143, 0, 56),
    ('TTntMenuActionLink.SetCaption', 0x8D93EC, 139, 139, 76),
    ('TTntMenuActionLink.SetHint', 0x8D9478, 139, 139, 104),
]
for cls, caption, hint in [
    ('TTntListViewActionLink', 0x8D9534, 0x8D9550),
    ('TTntComboBoxExActionLink', 0x8D959C, 0x8D95B8),
    ('TTntSpeedButtonActionLink', 0x8D9604, 0x8D9620),
    ('TTntToolButtonActionLink', 0x8D966C, 0x8D9688),
    ('TTntButtonActionLink', 0x8D96D4, 0x8D96F0),
    ('TTntWinControlActionLink', 0x8D973C, 0x8D9758),
    ('TTntControlActionLink', 0x8D97A4, 0x8D97C0),
]:
    METHODS.extend([(f'{cls}.SetCaption', caption, 28, 28, 76), (f'{cls}.SetHint', hint, 28, 28, 104)])

TERMINALS = {
    'System.@AsClass': 0x404730,
    'System.@WStrFromLStr': 0x405CF8,
    'System.@WStrArrayClr': 0x405B60,
    'System.@WStrCmp': 0x405EA0,
    'System.@HandleFinally': shared.FINALLY,
}
INSTALLED = {
    'Menus.TMenuActionLink.IsHintLinked': 0x481094,
    'TntActnList.TntAction_GetCaption': 0x8D8BAC,
    'TntActnList.TntAction_GetNewCaption': 0x8D8BF4,
    'TntActnList.TntAction_GetHint': 0x8D8CC8,
    'TntActnList.TntAction_GetNewHint': 0x8D8D10,
    'TntMenus.WideSameCaption': 0x8E1088,
    'TntMenus.TTntMenuItem.GetHint': 0x8E165C,
    'TntMenus.TTntMenuItem.SetHint': 0x8E168C,
    'TntControls.TntControl_SetText': 0x8E2BD8,
    'TntControls.TntControl_SetHint': 0x8E2D80,
}


def caption_accessors(image, vmt):
    ptr = tnt.prior.ptr

    def short(at):
        size = image_bytes(image, at, 1)[0]
        return image_bytes(image, at + 1, size).decode('ascii'), at + 1 + size

    info = ptr(image, vmt - 60)
    assert image_bytes(image, info, 1) == b'\x07'
    cls, at = short(info + 1)
    assert cls == 'TTntMenuItem' and ptr(image, at) == vmt
    unit, at = short(at + 10)
    assert unit == 'TntMenus'
    count = int.from_bytes(image_bytes(image, at, 2), 'little')
    assert 0 < count <= 256
    at += 2
    for _ in range(count):
        name, end = short(at + 26)
        if name == 'Caption':
            # tkWString establishes inherited ANSI adapter versus actual wide getter/setter.
            assert image_bytes(image, ptr(image, ptr(image, at)), 1) == b'\x0b'
            return ptr(image, at + 4), ptr(image, at + 8)
        at = end
    raise ValueError('TTntMenuItem.Caption property absent')


def native_contract(native, index, manifest, classes):
    spans = {va: va + size for _, va, size, _, _ in METHODS}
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
        for entry in cls['virtual_methods'] + cls['dynamic_methods']:
            assert all(not va < entry['address'] < end for va, end in spans.items()), entry

    result = {}
    for method, va, size, indexed, slot in METHODS:
        chunks = index['ranges'].get(str(va), {}).get('chunks', [])
        assert chunks == ([dict(start=va, end=va + indexed)] if indexed else [])
        if slot is not None:
            cls = classes[method.split('.')[0]]
            assert tnt.prior.ptr(native, cls['vmt'] + slot) == va
            assert any(v['offset'] == slot and v['address'] == va for v in cls['virtual_methods'])
        raw, graph = tnt.prior.managed.bounded(native, va, va + size, shared.FINALLY)
        assert len(raw) == size
        if indexed and size > indexed:
            frame, = graph['frames']
            assert frame['handler'] == va + indexed and frame['continuation'] < va + size
        result[method] = dict(va=va, size=size, indexed_bytes=indexed, outside_index_bytes=size - indexed,
                              native=raw.hex(), native_sha256=sha(raw), native_graph=graph,
                              native_chunks=chunks, vmt_slot=slot)
    for name, va in [('SetCaption', 0x8D9168), ('SetHint', 0x8D91E0)]:
        callers = [row for method, row in result.items()
                   if method.endswith('.' + name) and method.startswith('TTnt') and row['size'] == 28]
        assert len(callers) == 7
        assert all(any(f['target'] == va and f['kind'] == 'relative_branch'
                       for f in row['native_graph']['fields']) for row in callers)
    return result


def prove(native, compiled, map_text, manifest, classes, native_rows):
    entries = tnt.base.b.b.b.map_entries(map_text, compiled)

    def address(symbol):
        matches = {r['address'] for r in entries if r['symbol'] == symbol and r['segment'] == 1}
        assert len(matches) == 1, (symbol, sorted(matches))
        return next(iter(matches))

    ptr = tnt.prior.ptr
    names = {method.split('.')[0] for method, _, _, _, slot in METHODS if slot is not None}
    names.update(('TTntMenuItem', 'TMenuItem', 'TMenuActionLink', 'TCustomAction'))
    vmts = {}
    for name in sorted(names):
        cv, nv = tnt.prior.class_identity(compiled, native, name)
        assert nv == classes[name]['vmt'] and ptr(compiled, cv - 40) == classes[name]['size']
        vmts[name] = dict(compiled=cv, native=nv, size=classes[name]['size'])
    for image, side in [(compiled, 'compiled'), (native, 'native')]:
        for child, parent in [('TTntMenuActionLink', 'TMenuActionLink'), ('TTntMenuItem', 'TMenuItem')]:
            assert ptr(image, ptr(image, vmts[child][side] - 36)) == vmts[parent][side]

    library = read(D / 'reference/library_matches.json')
    assert library['input_sha256'] == sha(bytes(native.__data__))
    terminals = {(r['symbol'], int(r['address'], 16)) for r in library['matches'] + library['identities']}
    histor = {**tnt.read('historical-boundaries.json'), **vcl.read('historical-boundaries.json')}
    bindings = {}
    for symbol, va in TERMINALS.items():
        if (symbol, va) not in terminals:
            assert histor[symbol]['va'] == va and tnt.historical_pair(histor[symbol]['file'], symbol, va)
        bindings[address(symbol)] = va
    for cls in ('TTntMenuItem', 'TCustomAction'):
        cv, nv = (vmts[cls][side] for side in ('compiled', 'native'))
        assert ptr(compiled, cv - 76) == cv and ptr(native, nv - 76) == nv
        assert relocation_types(compiled).get(cv - 76) == relocation_types(native).get(nv - 76) == 3
        bindings[cv - 76] = nv - 76
    for symbol, va in INSTALLED.items():
        row, = [r for layer in manifest['pascal_layers'] for r in layer.get('functions', [])
                if r['va'] == va and r['map_symbol'] == symbol]
        assert sha(image_bytes(native, va, row['size'])) == row['baseline_sha256']
        bindings[address(symbol)] = va

    retained_caption_c = caption_accessors(compiled, vmts['TTntMenuItem']['compiled'])
    retained_caption_n = caption_accessors(native, vmts['TTntMenuItem']['native'])
    assert retained_caption_c == tuple(address('TntMenus.TTntMenuItem.' + action)
                                       for action in ('GetCaption', 'SetCaption'))
    assert retained_caption_n == (0x8E1528, 0x8E1600)
    bindings.update(zip(retained_caption_c, retained_caption_n))
    ancestor = address('Menus.TMenuActionLink.IsCaptionLinked')
    assert ptr(compiled, vmts['TMenuActionLink']['compiled'] + 32) == ancestor
    assert ptr(native, vmts['TMenuActionLink']['native'] + 32) == 0x480FCC
    bindings[ancestor] = 0x480FCC

    finally_c = address('System.@HandleFinally')
    symbols = code_symbols(map_text, compiled, 'TntActnList', allow_methods=True)
    result = []
    for method, row in native_rows.items():
        symbol = 'TntActnList.' + method
        at = address(symbol)
        slot = row['vmt_slot']
        if slot is not None:
            assert ptr(compiled, vmts[method.split('.')[0]]['compiled'] + slot) == at
        code, graph = tnt.prior.managed.bounded(compiled, at, symbols[at]['upper_bound'], finally_c)
        raw = bytes.fromhex(row['native'])
        assert len(code) == len(raw), method
        va = row['va']
        patches = tnt.base.p.prove_body(code, at, compiled, raw, va, native, bindings,
                                       finally_handlers=(shared.FINALLY,))
        proof = dict(row, name=method, symbol=symbol, map_symbol=symbol, compiled_va=at,
                     code=code.hex(), compiled_sha256=sha(code), graph=graph, patches=patches,
                     instruction_sizes=[i.size for i in decode(code, at)],
                     compiled_finally_handlers=[finally_c], status='full_pascal_exact')
        assert replay_link(code, at, compiled, va, tnt.proof(proof)) == raw
        bindings[at] = va
        result.append(proof)
    count = sum(row['size'] for row in result)
    indexed = sum(row['indexed_bytes'] for row in result)
    return dict(schema=1, module=MODULE, functions=result, matched_count=len(result),
                full_native_bytes=count, indexed_bytes=indexed, outside_index_bytes=count - indexed,
                abi=dict(convention='Delphi register', class_vmts=vmts, wide_caption=retained_caption_n,
                         retained_ansi_caption_predicate=0x480FCC),
                source_edit_completed=False, runtime_tested=False)


def main():
    parser = argparse.ArgumentParser()
    phase = parser.add_mutually_exclusive_group()
    phase.add_argument('--native-evidence', type=Path)
    phase.add_argument('--freeze-install', action='store_true')
    args = parser.parse_args()
    native, index, manifest, _ = tnt.base.p.inputs()
    classes = menu.routing.parent.metadata(native)
    native_rows = native_contract(native, index, manifest, classes)
    if args.native_evidence:
        with args.native_evidence.open('xb') as file:
            file.write(tnt.ENC(native_rows))
        return
    seed, = [row for row in manifest['pascal_layers'] if row.get('module') == tnt.MODULE]
    prior_pins = read(TNT / 'inputs-sha256.json')
    hist = vcl.read('historical-boundaries.json')['System.@AsClass']['file']
    paths = [HERE / 'verify.py', TNT / 'inputs-sha256.json', vcl.EXP / 'historical-boundaries.json',
             ROOT / hist, MENU / 'verify.py', MENU / 'inputs-sha256.json']

    def inputs():
        for relative, expected in prior_pins.items():
            assert sha((D / relative).read_bytes()) == expected, relative
        return {**prior_pins, **{p.relative_to(D).as_posix(): sha(p.read_bytes()) for p in paths}}

    before = inputs()
    if not args.freeze_install:
        assert before == read(HERE / 'inputs-sha256.json')
    unit = D / 'recovered' / tnt.UNIT
    source = (unit / 'TntActnList.pas').read_text(encoding='latin1')
    for method, *_ in METHODS:
        body = re.search(rf'(?ms)^(?:procedure|function) {re.escape(method)}\b.*?(?=^end;)', source)
        assert body and not re.search(r'\b(?:asm|assembler)\b', body[0], re.I), method
    archives = ROOT / '.local' / MODULE
    archives.mkdir(exist_ok=True)
    out = Path(tempfile.mkdtemp(prefix='proof-', dir=archives))
    shutil.copytree(unit, out / tnt.UNIT, ignore=shutil.ignore_patterns('build', '__pycache__', '*.dcu', '*.drc'))
    compiled = tnt.base.carrier_compile.compile_carrier(out, tnt.settings(manifest))
    assert (out / tnt.UNIT / 'TntActnList.dcu').stat().st_size > 1024
    map_text = (out / tnt.UNIT / 'build/TntProbe112.map').read_text()
    report = prove(native, compiled, map_text, manifest, classes, native_rows)
    encoded = tnt.ENC(report)
    (out / 'proof.json').write_bytes(encoded)
    assert inputs() == before
    layer = shared.layer_for(seed, native, manifest, report['functions'])
    layer.update(module=MODULE, claim='Pinned TNT wide caption and hint link paths, 20 exact Pascal bodies')
    for row in layer['functions']:
        row['unit'] = 'TntActnList'
    installed = [row for row in manifest['pascal_layers'] if row.get('module') == MODULE]
    if args.freeze_install:
        assert not installed
        with (HERE / 'inputs-sha256.json').open('xb') as file:
            file.write(tnt.ENC(before))
        with (HERE / 'proof.json').open('xb') as file:
            file.write(encoded)
        manifest['pascal_layers'].append(layer)
        (D / 'recovered/project.json').write_bytes((json.dumps(manifest, indent=2) + '\n').encode())
    else:
        assert installed == [json.loads(tnt.ENC(layer))]
        assert (HERE / 'proof.json').read_bytes() == encoded
    print(json.dumps(dict(passed=True, bodies=len(METHODS), bytes=report['full_native_bytes'], archive=str(out))))


if __name__ == '__main__':
    main()
