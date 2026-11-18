"""Recover ANSI caption comparison through the proved StripHotkey callable boundary."""

import argparse
import importlib.util
import json
from pathlib import Path
import shutil
import tempfile

HERE = Path(__file__).resolve().parent
MENU = HERE.parent / 'menu-action-links-20261118'
spec = importlib.util.spec_from_file_location('_menu_action_link', MENU / 'verify.py')
menu = importlib.util.module_from_spec(spec)
spec.loader.exec_module(menu)
from address_link import decode, image_bytes, relocation_types, replay_link
from graph_link import code_symbols

D, ROOT, vcl, shared = menu.D, menu.ROOT, menu.vcl, menu.shared
read, sha = shared.read, shared.sha
MODULE = 'ansi-menu-comparison'
REPORT = HERE.relative_to(ROOT).as_posix() + '/proof.json'
CARRIER = 'pascal-ansi-menu-comparison'
ENTRY = 'MenuCaptionProbe'
RTL = HERE.parent / 'fast-rtl-123'
LOCALE = RTL / 'typed_locale.py'
STRIP = HERE / 'strip_hotkey.py'
STRIP_NATIVE = 0x485E80
METHODS = {
    'Menus.AnsiSameCaption': (0x485F7C, 104, 89),
    'Menus.TMenuActionLink.IsCaptionLinked': (0x480FCC, 54, 54),
}
TERMINALS = {'System.@LStrAsg': 0x405454, 'System.@LStrLen': 0x4056C0,
             'System.@LStrDelete': 0x405960, 'System.@AsClass': 0x404730,
             'System.@LStrArrayClr': 0x405424, 'System.@HandleFinally': shared.FINALLY}
INSTALLED = {'ActnList.TActionLink.IsCaptionLinked': 0x470108,
             'SysUtils.AnsiSameText': 0x40BF2C}


def native_contract(native, index, manifest, classes):
    spans = {va: va + size for va, size, _ in METHODS.values()}

    def overlaps(lo, hi, va):
        return lo < spans[va] and va < hi

    ordered = sorted(spans.items())
    assert all(end <= start for (_, end), (start, _) in zip(ordered, ordered[1:]))
    for owner, row in index['ranges'].items():
        assert not any(overlaps(c['start'], c['end'], va) for va in spans if va != int(owner)
                       for c in row['chunks'])
    for layer in [manifest['pascal'], *manifest['pascal_layers']]:
        if layer.get('module') != MODULE:
            assert not any(overlaps(r['va'], r['va'] + r['size'], va)
                           for r in layer.get('functions', []) for va in spans)
    for row in read(ROOT / 'recovery/accepted.json')['functions']:
        if row['va'] in spans:
            assert REPORT in row['proof_sources'] and row['ranges'] == [[row['va'], spans[row['va']]]]
        else:
            assert not any(overlaps(lo, hi, va) for lo, hi in row['ranges'] for va in spans)
    for cls in classes.values():
        for item in cls['virtual_methods'] + cls['dynamic_methods']:
            assert all(not va < item['address'] < end for va, end in spans.items()), item
    assert vcl.prior.ptr(native, classes['TMenuActionLink']['vmt'] + 32) == 0x480FCC
    result = {}
    for symbol, (va, size, indexed) in METHODS.items():
        chunks = index['ranges'][str(va)]['chunks']
        assert chunks == [dict(start=va, end=va + indexed)]
        code, graph = vcl.prior.managed.bounded(native, va, va + size, shared.FINALLY)
        assert len(code) == size
        if indexed != size:
            frame, = graph['frames']
            assert frame['handler'] == va + indexed and frame['continuation'] < va + size
        result[symbol] = dict(va=va, size=size, indexed_bytes=indexed, outside_index_bytes=size-indexed,
                              native=code.hex(), native_sha256=sha(code), native_graph=graph,
                              native_chunks=chunks)
    return result


def imported_cell(image, variable):
    matches = []
    for va, kind in relocation_types(image).items():
        if kind != 3 or image_bytes(image, va, 4) != variable.to_bytes(4, 'little'):
            continue
        section = image.get_section_by_rva(va - image.OPTIONAL_HEADER.ImageBase)
        if not section.Characteristics & 0x20000000:
            matches.append(va)
    result, = matches
    return result


def prove(native, compiled, index, manifest, map_text, classes, native_rows):
    entries = vcl.base.b.b.b.map_entries(map_text, compiled)
    names = {r['symbol']: r['address'] for r in entries}

    def address(symbol):
        matches = {r['address'] for r in entries if r['symbol'] == symbol and r['segment'] == 1}
        assert len(matches) == 1, (symbol, sorted(matches))
        return next(iter(matches))

    pool, _ = vcl.terminals(compiled, native, names)
    historical = vcl.read('historical-boundaries.json')
    bindings = {}
    for symbol, va in TERMINALS.items():
        at = address(symbol)
        if pool.get(at) != va:
            evidence = historical[symbol]
            assert evidence['va'] == va and vcl.historical_pair(evidence['file'], symbol, va)
        bindings[at] = va
    for symbol, va in INSTALLED.items():
        row, = [r for layer in manifest['pascal_layers'] for r in layer.get('functions', [])
                if r['va'] == va and r['map_symbol'] == symbol]
        assert sha(image_bytes(native, va, row['size'])) == row['baseline_sha256']
        bindings[address(symbol)] = va
    ptr = vcl.prior.ptr
    vmts = {}
    for cls in ['TMenuActionLink', 'TMenuItem', 'TActionLink', 'TCustomAction']:
        cv, nv = vcl.prior.class_identity(compiled, native, cls)
        assert nv == classes[cls]['vmt'] and ptr(compiled, cv - 40) == classes[cls]['size']
        vmts[cls] = dict(compiled=cv, native=nv, size=classes[cls]['size'])
    assert ptr(compiled, vmts['TMenuActionLink']['compiled'] + 32) == address('Menus.TMenuActionLink.IsCaptionLinked')
    ca = vmts['TCustomAction']
    assert pool[ca['compiled'] - 76] == ca['native'] - 76
    bindings[ca['compiled'] - 76] = ca['native'] - 76

    locale = vcl.load('_menu_caption_locale', LOCALE)
    src = (D / 'recovered/pascal-fast-sysutils-106/SysUtils.pas').read_text(encoding='latin1')
    spans, globals_report = locale.pin(compiled, native, names, index, vcl.prior, src,
                (RTL / 'native-identities.map').read_text(), vcl.EXP / 'proof.json')
    for row in spans:
        ccell = imported_cell(compiled, row['rebuilt'])
        ncell = imported_cell(native, row['native'])
        assert ncell == {'SysUtils.LeadBytes': 0x8FCD8C, 'SysUtils.SysLocale': 0x8FCDE0}[row['symbol']]
        bindings[ccell] = ncell
        row.update(compiled_cell=ccell, native_cell=ncell)

    finally_c = address('System.@HandleFinally')
    symbols = code_symbols(map_text, compiled, 'Menus', allow_methods=True)
    strip_c = address('Menus.StripHotkey')
    strip_n, strip_ng = vcl.prior.managed.bounded(native, STRIP_NATIVE, STRIP_NATIVE + 150, shared.FINALLY)
    strip_code, strip_cg = vcl.prior.managed.bounded(compiled, strip_c, symbols[strip_c]['upper_bound'], finally_c)
    assert index['ranges'][str(STRIP_NATIVE)]['chunks'] == [dict(start=STRIP_NATIVE, end=STRIP_NATIVE + 150)]
    retained = vcl.load('_menu_strip_role_trace', STRIP).verify(
        strip_n, STRIP_NATIVE, strip_code, strip_c, bindings, relocation_types(native), relocation_types(compiled))
    retained.update(native_va=STRIP_NATIVE, compiled_va=strip_c, native_sha256=sha(strip_n),
                    compiled_sha256=sha(strip_code), native_graph=strip_ng, compiled_graph=strip_cg,
                    native=strip_n.hex(), compiled=strip_code.hex())
    bindings[strip_c] = STRIP_NATIVE
    rows = []
    for symbol, row in native_rows.items():
        at = address(symbol)
        code, graph = vcl.prior.managed.bounded(compiled, at, symbols[at]['upper_bound'], finally_c)
        raw = bytes.fromhex(row['native'])
        assert len(code) == len(raw), (symbol, len(code), len(raw))
        va = row['va']
        patches = vcl.base.p.prove_body(code, at, compiled, raw, va, native, bindings,
                                       finally_handlers=(shared.FINALLY,))
        proof = dict(row, name=symbol.split('.', 1)[1], symbol=symbol, map_symbol=symbol,
                     compiled_va=at, code=code.hex(), compiled_sha256=sha(code), graph=graph, patches=patches,
                     instruction_sizes=[i.size for i in decode(code, at)],
                     compiled_finally_handlers=[finally_c], status='full_pascal_exact')
        assert replay_link(code, at, compiled, va, vcl.proof(proof)) == raw
        bindings[at] = va
        rows.append(proof)
    count = sum(r['size'] for r in rows)
    indexed = sum(r['indexed_bytes'] for r in rows)
    return dict(schema=1, module=MODULE, functions=rows, matched_count=len(rows),
                full_native_bytes=count, indexed_bytes=indexed, outside_index_bytes=count-indexed,
                abi=dict(convention='Delphi register', class_vmts=vmts,
                         menu_caption_offset=48, link_client_offset=24,
                         managed_strip_result='Caller-owned string slot in EDX'),
                retained_strip_hotkey=retained, retained_locale_cells=spans, locale_initializers=globals_report,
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
    seed, = [row for row in manifest['pascal_layers'] if row.get('module') == vcl.MODULE]
    recovered = D / 'recovered'
    carrier_files = [recovered / CARRIER / (ENTRY + '.dpr')]
    prior_pins = read(MENU / 'inputs-sha256.json')
    paths = [HERE / 'verify.py', MENU / 'inputs-sha256.json', LOCALE,
             RTL / 'native-identities.map', vcl.EXP / 'proof.json',
             vcl.EXP / 'historical-boundaries.json', STRIP,
             D / 'reference/delphi7/Source/Vcl/Menus.pas', *carrier_files]

    def pins():
        for relative, expected in prior_pins.items():
            assert sha((D / relative).read_bytes()) == expected, relative
        return {**prior_pins, **{p.relative_to(D).as_posix(): sha(p.read_bytes()) for p in paths}}

    before = pins()
    if not args.freeze_install:
        assert before == read(HERE / 'inputs-sha256.json')
    original = recovered / vcl.UNIT / 'Menus.pas'
    assert original.read_bytes() == (D / 'reference/delphi7/Source/Vcl/Menus.pas').read_bytes()
    archives = ROOT / '.local' / MODULE
    archives.mkdir(exist_ok=True)
    out = Path(tempfile.mkdtemp(prefix='proof-', dir=archives))
    shutil.copytree(recovered / vcl.UNIT, out / vcl.UNIT,
                    ignore=shutil.ignore_patterns('build', '__pycache__', '*.dcu', '*.drc'))
    (out / CARRIER).mkdir()
    for path in carrier_files:
        shutil.copy2(path, out / CARRIER / path.name)
    settings = vcl.settings(manifest)
    settings.update(source_directory=CARRIER, entry_point=ENTRY + '.dpr',
                    output_image=ENTRY + '.dll', unit_directories=[vcl.UNIT])
    compiled = vcl.base.carrier_compile.compile_carrier(out, settings)
    assert any(p.stat().st_size > 1024 for p in out.rglob('Menus.dcu'))
    map_text = (out / CARRIER / 'build' / (ENTRY + '.map')).read_text()
    report = prove(native, compiled, index, manifest, map_text, classes, native_rows)
    encoded = vcl.ENC(report)
    (out / 'proof.json').write_bytes(encoded)
    assert pins() == before
    layer = shared.layer_for(seed, native, manifest, report['functions'])
    sources = [*seed['sources'], *(dict(path=p.relative_to(recovered).as_posix(),
                                       sha256=sha(p.read_bytes())) for p in carrier_files)]
    layer.update(module=MODULE, claim='Two exact ANSI menu caption methods with a proved retained StripHotkey ABI',
                 source_directory=CARRIER, entry_point=ENTRY + '.dpr', output_image=ENTRY + '.dll',
                 unit_directories=[vcl.UNIT], sources=sources)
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
        (recovered / 'project.json').write_bytes((json.dumps(manifest, indent=2) + '\n').encode())
    else:
        assert installed == [json.loads(vcl.ENC(layer))]
        assert (HERE / 'proof.json').read_bytes() == encoded
    print(json.dumps(dict(passed=True, bodies=len(METHODS), bytes=report['full_native_bytes'], archive=str(out))))


if __name__ == '__main__':
    main()
