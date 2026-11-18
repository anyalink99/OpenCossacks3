"""Verify ListView queries and the image-list handle and change-link path."""
import argparse
from collections import defaultdict
import importlib.util
import json
from pathlib import Path
import re
import shutil
import tempfile

HERE = Path(__file__).resolve().parent
GEOMETRY = HERE.parent / 'win32-geometry-and-query-20261118'
LAYOUT = HERE.parent / 'vcl-listview-layout-20261118'


def load(path, name):
    spec = importlib.util.spec_from_file_location(name, path / 'verify.py')
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


geometry = load(GEOMETRY, '_win32_query_contract')
layout = load(LAYOUT, '_vcl_layout_tables')
from address_link import decode, image_bytes, relocation_types, replay_link
from graph_link import code_symbols

D, ROOT, vcl, read, sha = geometry.D, geometry.ROOT, geometry.vcl, geometry.read, geometry.sha
MODULE = 'vcl-listview-query-and-images'
REPORT = HERE.relative_to(ROOT).as_posix() + '/proof-semantic.json'
HISTORICAL_REPORT = HERE.relative_to(ROOT).as_posix() + '/proof.json'
CARRIER = 'pascal-vcl-listview-query-and-images'
ENTRY = 'ListViewOriginAndImagesProbe.dpr'
OBSERVATIONS = geometry.previous.OBSERVATIONS
CLASSES = D / 'reference/delphi7/Source/Rtl/Common/Classes.pas'
WINCTRL = 0x493424
INVALID_POINT = 0x42370C
CREATE_IMAGE_LIST = 0x47E510
DISPLAY_RECT = 0x4553EC
VIEW_ORIGIN = 0x458908
SELECTED_COUNT = 0x457560
SELECTED_COUNT_SLOT = 240
dmt = layout.base.core.winapi.dynamic.dmt


def native_evidence(native, index, manifest, contract, replacing=False):
    methods = contract['methods']
    spans = [(r['va'], r['va']+r['size']) for r in methods]
    assert len({a for a, _ in spans}) == len(spans)
    assert all(end <= start for (_, end), (start, _) in zip(spans, spans[1:]))

    def conflicts(lo, hi, owner=None):
        return any(lo < end and start < hi for start, end in spans if start != owner)

    for owner, row in index['ranges'].items():
        assert not any(conflicts(c['start'], c['end'], int(owner)) for c in row['chunks'])
    for layer in [manifest['pascal'], *manifest['pascal_layers']]:
        if layer.get('module') != MODULE:
            assert not any(conflicts(r['va'], r['va']+r['size']) for r in layer['functions'])
    observed = {r['record_id']: r for r in read(OBSERVATIONS)['records']}
    covered = dict(spans)
    for row in read(ROOT / 'recovery/accepted.json')['functions']:
        va = row['va']
        if va in covered:
            expected_report = HISTORICAL_REPORT if replacing else REPORT
            assert expected_report in row['proof_sources'] and row['ranges'] == [[va, covered[va]]]
        else:
            assert not any(conflicts(lo, hi) for lo, hi in row['ranges'])

    extras = [(r['va'], covered[r['va']]) for r in methods if not r['native_chunks']]
    branches = geometry.possible_incoming(native, extras)
    reloc = relocation_types(native)
    references = defaultdict(list)
    for at, kind in reloc.items():
        if kind == 3:
            target = int.from_bytes(image_bytes(native, at, 4), 'little')
            for low, high in extras:
                if low <= target < high:
                    assert target == low
                    references[low].append(at)

    results = []
    for row in methods:
        va, high = row['va'], covered[row['va']]
        entry = observed[row['observation']]
        assert entry['source'] == 'idr' and entry['valid_name'] and entry['offset_consistent']
        assert (entry['address'], entry['name']) == (va, row.get('retired_idr_name', row['symbol']))
        assert layout.base.ptr(native, row['vmt']-40) == row['width']
        chunks = index['ranges'].get(str(va), {}).get('chunks', [])
        assert chunks == row['native_chunks']
        boundary = dict(kind='frozen_owner')
        if chunks:
            assert entry['index_owners'] == [va] and chunks == [dict(start=va, end=high)]
            if va == SELECTED_COUNT:
                cell = row['vmt'] + SELECTED_COUNT_SLOT
                assert reloc.get(cell) == 3 and layout.base.ptr(native, cell) == va
                boundary.update(vmt_offset=SELECTED_COUNT_SLOT, vmt_cell=cell)
        else:
            assert not any(va < r['address'] < high for r in observed.values())
            if row.get('dispatch') == 'dmt':
                slot = dmt(native, row['vmt'], reloc)[row['selector']]
                assert slot['va'] == va and slot['cell'] in references[va] and not branches[va]
                boundary = dict(kind='dmt_entry', **slot)
            else:
                assert not references[va]
                evidence = []
                for entry_id, end, site in row['callers']:
                    caller = observed[entry_id]
                    assert caller['name'].startswith('ComCtrls.TCustomListView.') and caller['offset_consistent']
                    start = caller['address']
                    raw, graph = vcl.prior.managed.bounded(native, start, end, geometry.FINALLY)
                    ins, = [i for i in decode(raw, start) if i.address == site]
                    assert len(raw) == end-start and ins.mnemonic == 'call' and ins.operands[0].imm == va
                    evidence.append(dict(caller=caller['name'], address=start, site=site,
                                         code_sha256=sha(raw), graph=graph))
                assert sorted(branches[va]) == sorted((e['site'], va) for e in evidence)
                boundary = dict(kind='direct_call_and_idr_roots', callers=evidence)
        raw, graph = vcl.prior.managed.bounded(native, va, high, geometry.FINALLY)
        assert len(raw) == row['size']
        results.append(dict(row, native=raw.hex(), native_sha256=sha(raw), native_graph=graph,
                            boundary=boundary, indexed_bytes=len(raw) if chunks else 0,
                            outside_index_bytes=0 if chunks else len(raw)))
    return results


def prove(native, compiled, map_text, manifest, rows):
    entries = defaultdict(set)
    for entry in vcl.base.b.b.b.map_entries(map_text, compiled):
        if entry['segment'] == 1:
            entries[entry['symbol']].add(entry['address'])

    def address(symbol):
        at, = entries[symbol]
        return at

    symbols = {}
    for unit in ('ComCtrls', 'ImgList', 'Classes', 'Controls', 'CommCtrl'):
        symbols.update(code_symbols(map_text, compiled, unit, allow_methods=True))
    classes = {}
    for row in rows:
        if row['cls'] not in classes:
            cv, nv = vcl.prior.class_identity(compiled, native, row['cls'])
            assert (nv, layout.base.ptr(native, nv-40), layout.base.ptr(compiled, cv-40)) == (
                row['vmt'], row['width'], row['width'])
            classes[row['cls']] = (cv, nv)

    def body(at):
        return vcl.prior.managed.bounded(compiled, at, symbols[at]['upper_bound'], 0)

    needs = {va for row in rows for va in row['dependencies']}
    current = {row['va']: row for row in rows}
    accepted = {r['va']: r for layer in [manifest['pascal'], *manifest['pascal_layers']]
                if layer.get('module') != MODULE for r in layer['functions']}
    idr = layout.base.idr_entries()
    relc, reln = relocation_types(compiled), relocation_types(native)
    boundaries = {}
    for va in sorted(needs):
        if va in current:
            row = current[va]
            at = address(row['symbol'])
            evidence = dict(kind='verified_in_batch', symbol=row['symbol'])
        elif va in accepted:
            row = accepted[va]
            symbol = row['map_symbol']
            raw = image_bytes(native, va, row['size'])
            assert sha(raw) == row['baseline_sha256']
            at = address(symbol)
            evidence = dict(kind='accepted_pascal', symbol=symbol, size=row['size'], sha256=row['baseline_sha256'])
        elif va == 0x408CA4:
            symbol = 'Windows.PostMessage'
            at = address(symbol)
            identity, import_proof = vcl.prior.terminals(compiled, native, {symbol:at}, dict(terminals=[
                dict(symbol=symbol, va=va, evidence=[
                    dict(kind='complete6byte_import_thunk_identity', dll='user32.dll', entry='PostMessageA')])]))
            assert identity == {at:va}
            evidence = dict(kind='import_thunk', symbol=symbol, proof=import_proof)
        elif va == INVALID_POINT:
            symbol, size = 'Classes.InvalidPoint', 27
            assert re.search(r'function InvalidPoint\(const At: TSmallPoint\): Boolean;',
                             CLASSES.read_text(encoding='latin1'))
            raw, graph = vcl.prior.managed.bounded(native, va, va+size, 0)
            assert len(raw) == size
            at, = [a for a in entries[symbol] if body(a)[0] == raw]
            assert all(p['evidence'] == 'same_internal_instruction' for p in
                       vcl.base.p.prove_body(body(at)[0], at, compiled, raw, va, native, {}))
            evidence = dict(kind='exact_retained_overload', symbol=symbol, argument='TSmallPoint', graph=graph)
        elif va == WINCTRL:
            symbol = 'Controls.TWinControl.WMContextMenu'
            at = address(symbol)
            cv, nv = vcl.prior.class_identity(compiled, native, 'TWinControl')
            dmt_c, dmt_n = dmt(compiled, cv, relc)[123], dmt(native, nv, reln)[123]
            assert (dmt_c['va'], dmt_n['va']) == (at, va)
            evidence = dict(kind='inherited_dmt', symbol=symbol, selector=123, compiled=dmt_c, native=dmt_n)
        elif va == CREATE_IMAGE_LIST:
            symbol = 'ImgList.TCustomImageList.CreateImageList'
            assert idr[symbol.lower()] == {va}
            at = address(symbol)
            native_code, graph = vcl.prior.managed.bounded(native, va, va+159, geometry.FINALLY)
            assert len(native_code) == 159
            evidence = dict(kind='retained_named_method', symbol=symbol, native_graph=graph,
                            native_size=len(native_code), native_sha256=sha(native_code))
        else:
            raise ValueError(f'Missing boundary for {va:#x}')
        boundaries[va] = dict(evidence, native_va=va, compiled_va=at)

    results = []
    for row in rows:
        va, symbol = row['va'], row['symbol']
        at = address(symbol)
        code, graph = body(at)
        raw = bytes.fromhex(row['native'])
        cv, nv = classes[row['cls']]
        if row.get('dispatch') == 'dmt':
            assert dmt(compiled, cv, relc)[row['selector']]['va'] == at
        semantic_evidence = {}
        if va == SELECTED_COUNT:
            cell = cv + SELECTED_COUNT_SLOT
            assert relc.get(cell) == 3 and layout.base.ptr(compiled, cell) == at
            assert boundaries[0x43AEB4]['symbol'] == 'CommCtrl.ListView_GetSelectedCount'
            semantic_evidence.update(compiled_vmt_cell=cell, width=4)
        if va == VIEW_ORIGIN:
            assert boundaries[0x43AD84]['symbol'] == 'CommCtrl.ListView_GetOrigin'
            caller = address('ComCtrls.TCustomListView.DrawWorkAreas')
            raw_caller, _ = vcl.prior.managed.bounded(compiled, caller, symbols[caller]['upper_bound'],
                                                       address('System.@HandleFinally'))
            compiled_sites = [ins.address-caller for ins in decode(raw_caller, caller)
                              if ins.mnemonic == 'call' and ins.op_str == hex(at)]
            native_sites = [r['site']-r['address'] for r in row['boundary']['callers']]
            assert compiled_sites == native_sites and len(compiled_sites) == 2
            semantic_evidence.update(compiled_caller=caller, call_offsets=compiled_sites, point_bytes=8)
        dependencies = {boundaries[dep]['compiled_va']:dep for dep in row['dependencies']}
        data = []
        if va == DISPLAY_RECT:
            a = layout.table(compiled, code, at, [0, 1, 2, 3])
            b = layout.table(native, raw, va, [0, 1, 2, 3], target=0x8F3918)
            assert a['width'] == b['width'] == 16
            data.append(dict(rebuilt=a['address'], native=b['address'], size=16, compiled_table=a, native_table=b))
        patches = vcl.base.p.prove_body(code, at, compiled, raw, va, native, dependencies, spans=data)
        assert {p['native_target'] for p in patches if p['evidence'] == 'pinned_symbol_binding'} == set(row['dependencies'])
        assert {p['native_target'] for p in patches if p['evidence'] == 'typed_symbol_span_16'} == {r['native'] for r in data}
        link = dict(row, name=row['method'], map_symbol=symbol, compiled_va=at, graph=graph, code=code.hex(),
                    compiled_sha256=sha(code), patches=patches, data_spans=data, semantic_evidence=semantic_evidence,
                    instruction_sizes=[i.size for i in decode(code, at)], compiled_finally_handlers=[],
                    status='full_pascal_exact')
        assert replay_link(code, at, compiled, va, vcl.proof(link)) == raw
        results.append(link)
    size, indexed = sum(r['size'] for r in results), sum(r['indexed_bytes'] for r in results)
    return dict(schema=1, module=MODULE, functions=results, matched_count=len(results), full_native_bytes=size,
                indexed_bytes=indexed, outside_index_bytes=size-indexed,
                abi=dict(classes=classes, boundaries=list(boundaries.values()), display_rect_bytes=16),
                source_edit_completed=False, runtime_tested=False)


def main():
    parser = argparse.ArgumentParser()
    phase = parser.add_mutually_exclusive_group()
    phase.add_argument('--native-evidence', type=Path)
    phase.add_argument('--freeze-install', action='store_true')
    args = parser.parse_args()
    contract_file = HERE / 'contract-semantic.json'
    contract = read(contract_file)
    native, index, manifest, _ = vcl.base.p.inputs()
    rows = native_evidence(native, index, manifest, contract, replacing=args.freeze_install)
    if args.native_evidence:
        with args.native_evidence.open('xb') as out:
            out.write(vcl.ENC(rows))
        return

    recovered = D / 'recovered'
    entry = recovered / CARRIER / ENTRY
    stock = recovered / 'pascal-vcl-142'
    imglist = recovered / 'pascal-fast-vcl-117/ImgList.pas'
    constants = geometry.previous.ORIGINAL['CommCtrl'].read_text(encoding='latin1')
    declarations = {'ImgList': imglist.read_text(encoding='latin1'),
                    'ComCtrls': (stock/'ComCtrls.pas').read_text(encoding='latin1')}
    for row in rows:
        body, = re.findall(rf'(?ims)^(?:procedure|function) {re.escape(row["method"])}\b.*?(?=^end;)',
                           declarations[row['unit']])
        assert not re.search(r'(?im)^\s*(asm|assembler)\b', body)
        if row['va'] == VIEW_ORIGIN:
            assert 'GetViewOrigin: TPoint;' in body and 'ListView_GetOrigin(Handle, Result)' in body
        if row['va'] == SELECTED_COUNT:
            assert 'GetSelCount: Integer;' in body and 'ListView_GetSelectedCount(Handle)' in body
            assert 'function GetSelCount: Integer; override;' in declarations['ComCtrls']
        if row['va'] == DISPLAY_RECT:
            assert 'array[TDisplayCode] of Longint' in body
            for value, suffix in enumerate(('BOUNDS','ICON','LABEL','SELECTBOUNDS')):
                constant = 'LVIR_'+suffix
                assert constant in body and re.search(rf'(?m)^\s*{constant}\s*=\s*{value};', constants)
    seed, = [r for r in manifest['pascal_layers'] if r.get('module') == 'official-vcl-142']
    original_sources = [recovered/r['path'] for r in seed['sources']]
    sources = [*original_sources, imglist, entry]
    paths = {HERE/'verify.py', contract_file, GEOMETRY/'inputs-semantic-sha256.json', GEOMETRY/'proof-semantic.json',
             LAYOUT/'inputs-sha256.json', CLASSES, *sources}
    ancestor = {}
    for pin_file in (GEOMETRY/'inputs-semantic-sha256.json', LAYOUT/'inputs-sha256.json'):
        for key, digest in read(pin_file).items():
            assert key not in ancestor or ancestor[key] == digest, key
            ancestor[key] = digest

    def pins():
        for key, digest in ancestor.items():
            assert sha((D/key).read_bytes()) == digest, key
        return {**ancestor, **{p.relative_to(D).as_posix():sha(p.read_bytes()) for p in paths}}

    before = pins()
    if not args.freeze_install:
        assert before == read(HERE/'inputs-semantic-sha256.json')
    archives = ROOT / '.local' / MODULE
    archives.mkdir(exist_ok=True)
    out = Path(tempfile.mkdtemp(prefix='proof-', dir=archives))
    for source in sources:
        destination = out/source.relative_to(recovered)
        destination.parent.mkdir(exist_ok=True)
        shutil.copyfile(source, destination)
    directories = [CARRIER, stock.name, imglist.parent.name]
    settings = vcl.settings(manifest)
    settings.update(source_directory=CARRIER, unit_directories=directories, entry_point=ENTRY,
                    output_image='ListViewOriginAndImagesProbe.dll')
    compiled = vcl.base.carrier_compile.compile_carrier(out, settings)
    for unit in declarations:
        assert any(p.stat().st_size > 1024 for p in out.rglob(unit+'.dcu'))
    report = prove(native, compiled, (out/CARRIER/'build/ListViewOriginAndImagesProbe.map').read_text(), manifest, rows)
    encoded = vcl.ENC(report)
    (out/'proof.json').write_bytes(encoded)
    assert pins() == before
    layer = layout.base.core.base.carrier.base.shared.layer_for(seed, native, manifest, report['functions'])
    layer.update(module=MODULE, claim=contract['claim'], source_directory=CARRIER, unit_directories=directories,
                 entry_point=ENTRY, output_image='ListViewOriginAndImagesProbe.dll',
                 sources=[dict(path=p.relative_to(recovered).as_posix(), sha256=sha(p.read_bytes())) for p in sources])
    for item, result in zip(layer['functions'], report['functions']):
        item['unit'] = result['unit']
    installed = [r for r in manifest['pascal_layers'] if r.get('module') == MODULE]
    if args.freeze_install:
        old, = installed
        assert old['entry_point'] == 'ListViewQueryAndImagesProbe.dpr'
        assert {(r['va'], r['size']) for r in old['functions']} == {(r['va'], r['size']) for r in layer['functions']}
        for filename, data in [('inputs-semantic-sha256.json', vcl.ENC(before)), ('proof-semantic.json', encoded)]:
            with (HERE/filename).open('xb') as out_file:
                out_file.write(data)
        manifest['pascal_layers'][manifest['pascal_layers'].index(old)] = layer
        (recovered/'project.json').write_bytes((json.dumps(manifest, indent=2)+'\n').encode())
    else:
        assert installed == [json.loads(vcl.ENC(layer))]
        assert (HERE/'proof-semantic.json').read_bytes() == encoded
    print(json.dumps(dict(passed=True, bodies=len(rows), bytes=report['full_native_bytes'], archive=str(out))))


if __name__ == '__main__':
    main()
