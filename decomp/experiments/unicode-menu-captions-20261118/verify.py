"""Fresh TNT caption synchronization proof, including managed cleanup."""

import argparse
import importlib.util
import json
from pathlib import Path
import shutil
import tempfile

HERE = Path(__file__).resolve().parent
LINKS = HERE.parent / 'unicode-action-links-20261118'
spec = importlib.util.spec_from_file_location('_unicode_action_links', LINKS / 'verify.py')
links = importlib.util.module_from_spec(spec)
spec.loader.exec_module(links)
from address_link import decode, image_bytes, readonly_literal, relocation_types, replay_link
from graph_link import code_symbols

D, ROOT, tnt, vcl, shared = links.D, links.ROOT, links.tnt, links.vcl, links.shared
sha, read = shared.sha, shared.read
MODULE = 'unicode-menu-captions'
REPORT = HERE.relative_to(ROOT).as_posix() + '/proof.json'
RTL = HERE.parent / 'fast-rtl-123'
LOCALE = RTL / 'typed_locale.py'
RUNTIME = HERE.parent / 'ds-array-support-20261117' / 'runtime_abi.py'
runtime_abi = vcl.load('_unicode_caption_runtime', RUNTIME)
WSTR_INSERT = HERE / 'wstr_insert.py'
wstr_insert = vcl.load('_unicode_caption_insert', WSTR_INSERT)
METHODS = {
    'TntMenus.SyncHotKeyPosition': (0x8E1188, 501, 487),
    'TntMenus.TTntMenuItem.GetCaption': (0x8E1528, 215, 202),
    'TntMenus.TTntMenuItem.SetCaption': (0x8E1600, 91, 91),
}
TERMINALS = {
    'System.@LStrFromWStr': 0x405688, 'System.@LStrCmp': 0x40580C,
    'System.@WStrFromLStr': 0x405CF8, 'System.@WStrAsg': 0x405B84,
    'System.@WStrLen': 0x405D84, 'System.@WStrCopy': 0x405F24,
    'System.@WStrClr': 0x405B48, 'System.@LStrClr': 0x405400,
    'System.@WStrArrayClr': 0x405B60, 'System.@LStrArrayClr': 0x405424,
    'System.@RaiseExcept': 0x404D54, 'System.@HandleFinally': shared.FINALLY,
    'SysUtils.Exception.CreateFmt': 0x410E10,
}
INSTALLED = {
    'TntMenus.WideSameCaptionStr': 0x8E10F0, 'TntMenus.WideStripHotkey': 0x8E1004,
    'TntClasses.GetSyncedWideString': 0x8D67F0, 'TntClasses.SetSyncedWideString': 0x8D6858,
    'Menus.TMenuItem.SetCaption': 0x483268,
}
WIDE_AMPERSAND = b'\x02\x00\x00\x00&\x00\x00\x00'


def caption_table(image, vmt):
    ptr = tnt.prior.ptr

    def short(at):
        size = image_bytes(image, at, 1)[0]
        return image_bytes(image, at + 1, size).decode('ascii'), at + size + 1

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
            assert image_bytes(image, ptr(image, ptr(image, at)), 1) == b'\x0b'
            return tuple(ptr(image, at + offset) for offset in (12, 4, 8))
        at = end
    raise ValueError('TTntMenuItem.Caption property absent')


def native_contract(native, index, manifest, classes):
    selected = {va: va + size for va, size, _ in METHODS.values()}
    spans = sorted(selected.items())
    assert all(end <= start for (_, end), (start, _) in zip(spans, spans[1:]))

    def collides(lo, hi, va):
        return lo < selected[va] and va < hi

    for row in read(ROOT / 'recovery/accepted.json')['functions']:
        if row['va'] in selected:
            assert REPORT in row['proof_sources'] and row['ranges'] == [[row['va'], selected[row['va']]]]
        else:
            assert not any(collides(lo, hi, va) for lo, hi in row['ranges'] for va in selected)
    for owner, body in index['ranges'].items():
        assert not any(collides(chunk['start'], chunk['end'], va)
                       for va in selected if va != int(owner) for chunk in body['chunks'])
    for layer in [manifest['pascal'], *manifest['pascal_layers']]:
        if layer.get('module') != MODULE:
            assert not any(collides(r['va'], r['va'] + r['size'], va)
                           for va in selected for r in layer.get('functions', []))
    for cls in classes.values():
        for item in cls['virtual_methods'] + cls['dynamic_methods']:
            assert all(not va < item['address'] < end for va, end in spans), item
    assert caption_table(native, classes['TTntMenuItem']['vmt']) == (0x8E1500, 0x8E1528, 0x8E1600)
    assert readonly_literal(native, 0x8E1384 - 4, 8) == WIDE_AMPERSAND
    rows = {}
    for symbol, (va, size, indexed) in METHODS.items():
        chunks = index['ranges'][str(va)]['chunks']
        assert chunks == [dict(start=va, end=va + indexed)]
        raw, graph = tnt.prior.managed.bounded(native, va, va + size, shared.FINALLY)
        assert len(raw) == size
        if indexed < size:
            frame, = graph['frames']
            assert frame['handler'] == va + indexed and frame['continuation'] < va + size
        rows[symbol] = dict(va=va, size=size, native=raw.hex(), native_sha256=sha(raw),
                            native_graph=graph, native_chunks=chunks,
                            indexed_bytes=indexed, outside_index_bytes=size-indexed)
    assert any(f['target'] == 0x8E1188 and f['kind'] == 'relative_branch'
               for f in rows['TntMenus.TTntMenuItem.GetCaption']['native_graph']['fields'])
    assert any(f['target'] == 0x8E1520 and f['kind'] == 'image_immediate'
               for f in rows['TntMenus.TTntMenuItem.SetCaption']['native_graph']['fields'])
    return rows


def locale_identity(compiled, native, names, index):
    locale = vcl.load('_wide_caption_locale', LOCALE)
    sysutils = D / 'recovered/pascal-fast-sysutils-106/SysUtils.pas'
    spans, _ = locale.pin(compiled, native, names, index, tnt.prior, sysutils.read_text(encoding='latin1'),
                          (RTL / 'native-identities.map').read_text(), vcl.EXP / 'proof.json')
    syslocale, = [row for row in spans if row['symbol'] == 'SysUtils.SysLocale']

    def cell(image, target):
        values = []
        for at, kind in relocation_types(image).items():
            if kind != 3 or tnt.prior.ptr(image, at) != target:
                continue
            section = image.get_section_by_rva(at - image.OPTIONAL_HEADER.ImageBase)
            if not section.Characteristics & 0x20000000:
                values.append(at)
        value, = values
        return value

    native_cell = cell(native, syslocale['native'])
    compiled_cell = cell(compiled, syslocale['rebuilt'])
    assert native_cell == 0x8FCDE0
    return dict(syslocale, native_cell=native_cell, compiled_cell=compiled_cell, far_east_offset=12)


def prove(native, compiled, index, manifest, text, classes, native_rows):
    entries = tnt.base.b.b.b.map_entries(text, compiled)
    names = {row['symbol']: row['address'] for row in entries}
    code_starts = {row['address'] for row in entries if row['segment'] == 1}

    def address(symbol):
        addresses = {row['address'] for row in entries if row['symbol'] == symbol and row['segment'] == 1}
        assert len(addresses) == 1, (symbol, sorted(addresses))
        return next(iter(addresses))

    catalog = read(D / 'reference/library_matches.json')
    assert catalog['input_sha256'] == sha(bytes(native.__data__))
    library = {(entry['symbol'], int(entry['address'], 16)) for entry in catalog['matches'] + catalog['identities']}
    history = {**tnt.read('historical-boundaries.json'), **vcl.read('historical-boundaries.json')}
    bindings = {}
    for symbol, va in TERMINALS.items():
        if (symbol, va) not in library:
            assert history[symbol]['va'] == va
            assert tnt.historical_pair(history[symbol]['file'], symbol, va)
        bindings[address(symbol)] = va
    for symbol, va in INSTALLED.items():
        row, = [r for layer in manifest['pascal_layers'] for r in layer.get('functions', [])
                if r['va'] == va and r['map_symbol'] == symbol]
        assert sha(image_bytes(native, va, row['size'])) == row['baseline_sha256']
        bindings[address(symbol)] = va
    ptr = tnt.prior.ptr
    vmts = {}
    for name in ('TTntMenuItem', 'TMenuItem', 'ETntInternalError', 'Exception'):
        cv, nv = tnt.prior.class_identity(compiled, native, name)
        assert nv == classes[name]['vmt'] and ptr(compiled, cv - 40) == classes[name]['size']
        vmts[name] = dict(compiled=cv, native=nv, size=classes[name]['size'])
    for image, side in [(compiled, 'compiled'), (native, 'native')]:
        assert ptr(image, ptr(image, vmts['TTntMenuItem'][side] - 36)) == vmts['TMenuItem'][side]
        assert ptr(image, ptr(image, vmts['ETntInternalError'][side] - 36)) == vmts['Exception'][side]
    assert caption_table(compiled, vmts['TTntMenuItem']['compiled']) == tuple(
        address('TntMenus.TTntMenuItem.' + method) for method in ('IsCaptionStored', 'GetCaption', 'SetCaption'))
    error_c, error_n = (vmts['ETntInternalError'][side] - 76 for side in ('compiled', 'native'))
    assert error_n == 0x8E535C
    assert ptr(compiled, error_c) == error_c + 76 and ptr(native, error_n) == error_n + 76
    assert relocation_types(compiled).get(error_c) == relocation_types(native).get(error_n) == 3
    bindings[error_c] = error_n

    locale = locale_identity(compiled, native, names, index)
    bindings[locale['compiled_cell']] = locale['native_cell']
    finally_c = address('System.@HandleFinally')
    assert ('System.Move', 0x403104) in library and ('System.@NewWideString', 0x405B20) in library
    insert_names = {symbol: address(symbol) for symbol in ('System.@WStrInsert', 'System.@WStrLen',
                                                           'System.@NewWideString', 'System.Move', 'System.WStrSet')}
    insert_identity = wstr_insert.verify(compiled, native, insert_names, code_starts,
                                          tnt.prior.managed.bounded, runtime_abi.unique, tnt.prior.imports,
                                          finally_c, shared.FINALLY)
    bindings[insert_identity['compiled_va']] = insert_identity['native_va']

    symbols = code_symbols(text, compiled, 'TntMenus', allow_methods=True)
    callback_c = address('TntMenus.TTntMenuItem.SetInheritedCaption')
    callback_size = 6
    callback_raw, cb_native_graph = tnt.prior.managed.bounded(native, 0x8E1520, 0x8E1528, shared.FINALLY)
    callback_code, cb_graph = tnt.prior.managed.bounded(compiled, callback_c,
                                                       symbols[callback_c]['upper_bound'], finally_c)
    assert len(callback_code) == len(callback_raw) == callback_size
    callback_patches = tnt.base.p.prove_body(callback_code, callback_c, compiled, callback_raw, 0x8E1520, native,
                                                bindings, finally_handlers=(shared.FINALLY,))
    callback_proof = dict(va=0x8E1520, size=callback_size, compiled_va=callback_c,
                          compiled_sha256=sha(callback_code), native_sha256=sha(callback_raw),
                          instruction_sizes=[i.size for i in decode(callback_code, callback_c)],
                          patches=callback_patches, compiled_finally_handlers=[finally_c])
    assert replay_link(callback_code, callback_c, compiled, 0x8E1520, tnt.proof(callback_proof)) == callback_raw
    bindings[callback_c] = 0x8E1520

    result = []
    for symbol, row in native_rows.items():
        at = address(symbol)
        code, graph = tnt.prior.managed.bounded(compiled, at, symbols[at]['upper_bound'], finally_c)
        if symbol == 'TntMenus.SyncHotKeyPosition':
            literal, = {f['target'] for f in graph['fields']
                        if f['kind'] == 'image_immediate' and f['target'] >= at + len(code)
                        and readonly_literal(compiled, f['target'] - 4, 8) == WIDE_AMPERSAND}
            assert literal < symbols[at]['upper_bound']
            bindings[literal] = 0x8E1384
        raw = bytes.fromhex(row['native'])
        assert len(code) == len(raw), symbol
        va = row['va']
        patches = tnt.base.p.prove_body(code, at, compiled, raw, va, native, bindings,
                                       finally_handlers=(shared.FINALLY,))
        proof = dict(row, name=symbol.split('.', 1)[1], symbol=symbol, map_symbol=symbol,
                     compiled_va=at, code=code.hex(), compiled_sha256=sha(code), graph=graph, patches=patches,
                     instruction_sizes=[i.size for i in decode(code, at)],
                     compiled_finally_handlers=[finally_c], status='full_pascal_exact')
        assert replay_link(code, at, compiled, va, tnt.proof(proof)) == raw
        bindings[at] = va
        result.append(proof)
    count = sum(row['size'] for row in result)
    indexed = sum(row['indexed_bytes'] for row in result)
    return dict(schema=1, module=MODULE, functions=result, matched_count=len(result),
                full_native_bytes=count, indexed_bytes=indexed, outside_index_bytes=count-indexed,
                abi=dict(convention='Delphi register', class_vmts=vmts, wide_result='managed caller result in EDX'),
                retained_locale=locale, wide_literal_va=0x8E1384,
                wstr_insert_runtime=insert_identity,
                retained_ansi_callback=dict(callback_proof, source_credit=0, code=callback_code.hex(),
                                            native=callback_raw.hex(), compiled_graph=cb_graph,
                                            native_graph=cb_native_graph),
                source_edit_completed=False, runtime_tested=False)


def main():
    parser = argparse.ArgumentParser()
    phase = parser.add_mutually_exclusive_group()
    phase.add_argument('--native-evidence', type=Path)
    phase.add_argument('--freeze-install', action='store_true')
    args = parser.parse_args()
    native, index, manifest, _ = tnt.base.p.inputs()
    classes = links.menu.routing.parent.metadata(native)
    native_rows = native_contract(native, index, manifest, classes)
    if args.native_evidence:
        with args.native_evidence.open('xb') as file:
            file.write(tnt.ENC(native_rows))
        return
    seed, = [row for row in manifest['pascal_layers'] if row.get('module') == tnt.MODULE]
    prior_pins = read(LINKS / 'inputs-sha256.json')
    paths = [HERE / 'verify.py', WSTR_INSERT, LINKS / 'inputs-sha256.json', LINKS / 'verify.py', LOCALE,
             RTL / 'native-identities.map', vcl.EXP / 'proof.json', RUNTIME,
             D / 'experiments/save-replay-01/runtime_identity.py']

    def pins():
        for relative, expected in prior_pins.items():
            assert sha((D / relative).read_bytes()) == expected, relative
        return {**prior_pins, **{p.relative_to(D).as_posix(): sha(p.read_bytes()) for p in paths}}

    before = pins()
    if not args.freeze_install:
        assert before == read(HERE / 'inputs-sha256.json')
    unit = D / 'recovered' / tnt.UNIT
    upstream = read(unit / 'upstream.json')
    source = unit / 'TntMenus.pas'
    assert source.relative_to(D).as_posix() in before
    assert 'SyncHotKeyPosition' in source.read_text(encoding='latin1') and upstream
    archives = ROOT / '.local' / MODULE
    archives.mkdir(exist_ok=True)
    out = Path(tempfile.mkdtemp(prefix='proof-', dir=archives))
    shutil.copytree(unit, out / tnt.UNIT, ignore=shutil.ignore_patterns('build', '__pycache__', '*.dcu', '*.drc'))
    compiled = tnt.base.carrier_compile.compile_carrier(out, tnt.settings(manifest))
    assert (out / tnt.UNIT / 'TntMenus.dcu').stat().st_size > 1024
    text = (out / tnt.UNIT / 'build/TntProbe112.map').read_text()
    report = prove(native, compiled, index, manifest, text, classes, native_rows)
    encoded = tnt.ENC(report)
    (out / 'proof.json').write_bytes(encoded)
    assert pins() == before
    layer = shared.layer_for(seed, native, manifest, report['functions'])
    layer.update(module=MODULE, claim='Three exact UTF-16 menu caption and hotkey routines')
    for row in layer['functions']:
        row['unit'] = 'TntMenus'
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
