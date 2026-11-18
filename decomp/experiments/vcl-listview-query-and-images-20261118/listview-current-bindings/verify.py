"""Verify the ListView binding alongside the installed Pascal dependencies.

The proof retains the native overload, DMT and method identity checks that
produced the frozen report, and checks those three current manifest rows too.
"""
from pathlib import Path
import runpy
from types import FunctionType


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
    retained = {INVALID_POINT, WINCTRL, CREATE_IMAGE_LIST}
    for va in sorted(needs):
        if va in current:
            row = current[va]
            at = address(row['symbol'])
            evidence = dict(kind='verified_in_batch', symbol=row['symbol'])
        elif va in accepted and va not in retained:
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
        if va in retained:
            # Cross-check the currently installed Pascal dependency while
            # reproducing the ABI evidence that selected the original binding.
            row = accepted[va]
            link = row['link_proof']
            native_body = image_bytes(native, va, row['size'])
            assert link['native_va'] == va and link['size'] == row['size']
            assert sha(native_body) == row['baseline_sha256'] == link['native_sha256']
            assert row['map_symbol'] == evidence['symbol'] and at in entries[row['map_symbol']]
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
    experiment = Path(__file__).resolve().parents[1]
    original = runpy.run_path(str(experiment / 'verify.py'))
    entry = original['main']
    namespace = dict(entry.__globals__)
    namespace['prove'] = FunctionType(prove.__code__, namespace)
    FunctionType(entry.__code__, namespace)()


if __name__ == '__main__':
    main()
