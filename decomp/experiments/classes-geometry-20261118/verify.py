"""Verify Delphi Classes geometry helpers and independent overload identities."""
import argparse
import importlib.util
import json
from pathlib import Path
import re
import shutil
import tempfile

HERE = Path(__file__).resolve().parent
PARENT = HERE.parent / 'win32-geometry-and-query-20261118'
spec = importlib.util.spec_from_file_location('_win32_geometry_evidence', PARENT / 'verify.py')
parent = importlib.util.module_from_spec(spec)
spec.loader.exec_module(parent)
from address_link import decode, image_bytes, relocation_types, replay_link
from graph_link import code_symbols

D, ROOT, vcl, read, sha = parent.D, parent.ROOT, parent.vcl, parent.read, parent.sha
MODULE = 'classes-geometry'
REPORT = HERE.relative_to(ROOT).as_posix() + '/proof.json'
CARRIER = 'pascal-classes-geometry'
ENTRY = 'ClassesGeometryProbe.dpr'
UNIT = 'pascal-fast-classes-115'
ORIGINAL = D / 'reference/delphi7/Source/Rtl/Common/Classes.pas'
TYPES_PROOF = HERE.parent / 'win32-value-helpers-20261118/proof.json'
SIGNATURE_ANCHORS = {
    0x4236A8: 'RectangleFromEdges',
    0x4236F8: 'InvalidLongPoint',
    0x42370C: 'InvalidSmallPoint',
}


def native_evidence(native, index, manifest, methods):
    spans = [(m['va'], m['va']+m['size']) for m in methods]
    assert len({va for va, _ in spans}) == len(methods)
    assert all(high <= lo for (_, high), (lo, _) in zip(spans, spans[1:]))

    def overlap(lo, hi, owner=None):
        return any(lo < high and start < hi for start, high in spans if start != owner)

    for owner, r in index['ranges'].items():
        assert not any(overlap(c['start'], c['end'], int(owner)) for c in r['chunks'])
    for layer in [manifest['pascal'], *manifest['pascal_layers']]:
        if layer.get('module') != MODULE:
            assert not any(overlap(r['va'], r['va']+r['size']) for r in layer['functions'])
    sizes = dict(spans)
    for r in read(ROOT/'recovery/accepted.json')['functions']:
        va = r['va']
        if va in sizes:
            assert REPORT in r['proof_sources'] and r['ranges'] == [[va, sizes[va]]]
        else:
            assert not any(overlap(lo, hi) for lo, hi in r['ranges'])

    observations = {r['record_id']:r for r in read(parent.previous.OBSERVATIONS)['records']}
    outside = [(r['va'], sizes[r['va']]) for r in methods if not r['native_chunks']]
    incoming = parent.possible_incoming(native, outside)
    reloc = relocation_types(native)
    for at, kind in reloc.items():
        if kind == 3:
            dest = int.from_bytes(image_bytes(native, at, 4), 'little')
            assert all(not lo <= dest < hi for lo, hi in outside)

    def bounded(lo, hi):
        raw, graph = vcl.prior.managed.bounded(native, lo, hi, parent.FINALLY)
        assert len(raw) == hi-lo
        return raw, graph

    def class_name(vmt):
        cell = vmt-44
        assert reloc.get(cell) == 3
        name = int.from_bytes(image_bytes(native, cell, 4), 'little')
        size = image_bytes(native, name, 1)[0]
        return name, image_bytes(native, name+1, size)

    rows = []
    for method in methods:
        va, high = method['va'], sizes[method['va']]
        native_label = observations[method['observation']]
        assert native_label['source'] == 'idr' and native_label['address'] == va
        assert native_label['valid_name'] and native_label['offset_consistent']
        chunks = index['ranges'].get(str(va), {}).get('chunks', [])
        assert chunks == method['native_chunks']
        boundary = dict(observed_name=native_label['name'])
        if chunks:
            assert chunks == [dict(start=va, end=high)] and native_label['index_owners'] == [va]
            boundary['kind'] = 'frozen_owner_and_rect_construction_api'
        else:
            assert native_label['name'] == method['symbol']
            assert not any(va < entry['address'] < high for entry in observations.values())
            neighbor = method['next_entry']
            assert image_bytes(native, high, neighbor-high) in (b'\x90', b'\x8d\x40\x00')
            if neighbor == 0x423728:
                assert reloc.get(neighbor) == 3
                assert int.from_bytes(image_bytes(native, neighbor, 4), 'little') == neighbor+76
                assert class_name(neighbor+76)[1] == b'TRegGroup'
            else:
                assert any(r['address'] == neighbor and r['source'] == 'idr' and
                           r['offset_consistent'] and r['valid_name'] for r in observations.values())
            callers = []
            for entry_id, end, site in method['callers']:
                caller = observations[entry_id]
                start = caller['address']
                assert caller['source'] == 'idr' and caller['valid_name'] and caller['offset_consistent']
                raw, graph = bounded(start, end)
                ins, = [i for i in decode(raw, start) if i.address == site]
                assert ins.mnemonic == 'call' and ins.op_str == hex(va)
                callers.append(dict(site=site, owner=caller['name'], va=start, size=len(raw),
                                    sha256=sha(raw), graph=graph))
            sites = [(e['site'], va) for e in callers]
            assert callers and sorted(incoming[va]) == sorted(sites + [tuple(s) for s in method['embedded']])
            embedded = []
            for at, target in method['embedded']:
                assert target == va
                if at == 0x42362D:
                    name, text = class_name(0x4235D4)
                    assert name == 0x423624 and text == b'TBasicAction' and name < at <= name+len(text)
                    embedded.append(dict(site=at, owner='TBasicAction class name', address=name))
                else:
                    assert at == 0x4236C3
                    raw, _ = bounded(0x4236A8, 0x4236CE)
                    ins, = [i for i in decode(raw, 0x4236A8) if i.address < at < i.address+i.size]
                    assert ins.mnemonic == 'call' and ins.op_str == '0x407e40'
                    embedded.append(dict(site=at, owner='Classes.Rect call displacement', address=ins.address))
            boundary.update(kind='direct_calls_and_disjoint_cfg', callers=callers, next_entry=neighbor,
                            embedded=embedded)
        raw, graph = bounded(va, high)
        rows.append(dict(method, native=raw.hex(), native_sha256=sha(raw), native_graph=graph, boundary=boundary,
                         indexed_bytes=len(raw) if chunks else 0, outside_index_bytes=0 if chunks else len(raw)))
    return rows


def prove(native, compiled, map_text, rows):
    entries = vcl.base.b.b.b.map_entries(map_text, compiled)

    def addresses(symbol):
        return {r['address'] for r in entries if r['symbol'] == symbol and r['segment'] == 1}

    symbols = {}
    for unit in ('Classes', 'Types', 'ClassesGeometryProbe'):
        symbols.update(code_symbols(map_text, compiled, unit, allow_methods=True))

    def bounded(at):
        return vcl.prior.managed.bounded(compiled, at, symbols[at]['upper_bound'], 0)

    prior_types = {r['va']:r for r in read(TYPES_PROOF)['functions']}
    dependencies = {}
    for va in {dep for r in rows for dep in r['dependencies']}:
        accepted = prior_types[va]
        at, = addresses(accepted['map_symbol'])
        code, graph = bounded(at)
        raw = image_bytes(native, va, accepted['size'])
        assert code == raw and sha(raw) == accepted['native_sha256']
        assert not vcl.base.p.prove_body(code, at, compiled, raw, va, native, {})
        dependencies[va] = dict(compiled_va=at, native_va=va, symbol=accepted['map_symbol'], graph=graph,
                                sha256=sha(raw), size=len(raw), source_credit=0)

    results = []
    for row in rows:
        va, symbol = row['va'], row['symbol']
        options = addresses(symbol)
        abi = dict(parameters=row['args'], result=row['result'])
        if va in SIGNATURE_ANCHORS:
            anchor_name = 'ClassesGeometryProbe.' + SIGNATURE_ANCHORS[va]
            anchor, = addresses(anchor_name)
            anchor_code, anchor_graph = bounded(anchor)
            at, = {ins.operands[0].imm for ins in decode(anchor_code, anchor)
                   if ins.mnemonic in ('call','jmp') and ins.op_str.startswith('0x') and
                   ins.operands[0].imm in options}
            abi.update(anchor=anchor_name, anchor_va=anchor, anchor_graph=anchor_graph)
        else:
            at, = options
        code, graph = bounded(at)
        raw = bytes.fromhex(row['native'])
        known = {dependencies[dep]['compiled_va']:dep for dep in row['dependencies']}
        patches = vcl.base.p.prove_body(code, at, compiled, raw, va, native, known)
        assert {p['native_target'] for p in patches if p['evidence'] == 'pinned_symbol_binding'} == set(row['dependencies'])
        link = dict(row, name=row['method'], map_symbol=symbol, compiled_va=at, graph=graph, code=code.hex(),
                    compiled_sha256=sha(code), patches=patches, abi=abi,
                    instruction_sizes=[i.size for i in decode(code, at)], compiled_finally_handlers=[],
                    status='full_pascal_exact')
        assert replay_link(code, at, compiled, va, vcl.proof(link)) == raw
        results.append(link)
    assert len({r['compiled_va'] for r in results}) == len(results)
    size, indexed = sum(r['size'] for r in results), sum(r['indexed_bytes'] for r in results)
    return dict(schema=1,module=MODULE,functions=results,matched_count=len(results),full_native_bytes=size,
                indexed_bytes=indexed,outside_index_bytes=size-indexed,
                abi=dict(rect_bytes=16,point_bytes=8,smallpoint_bytes=4,retained_dependencies=list(dependencies.values())),
                source_edit_completed=False,runtime_tested=False)


def main():
    parser = argparse.ArgumentParser()
    phase = parser.add_mutually_exclusive_group()
    phase.add_argument('--native-evidence',type=Path)
    phase.add_argument('--freeze-install',action='store_true')
    args = parser.parse_args()
    contract_file = HERE/'contract.json'
    contract = read(contract_file)
    native, index, manifest, _ = vcl.base.p.inputs()
    rows = native_evidence(native, index, manifest, contract['methods'])
    if args.native_evidence:
        with args.native_evidence.open('xb') as output:
            output.write(vcl.ENC(rows))
        return

    recovered = D/'recovered'
    source = recovered/UNIT/'Classes.pas'
    assert source.read_bytes() == ORIGINAL.read_bytes()
    entry = recovered/CARRIER/ENTRY
    implementation = re.split(r'(?im)^implementation\s*$', source.read_text(encoding='latin1'), maxsplit=1)[1]
    for row in rows:
        signature = f'function {row["method"]}({row["args"]}): {row["result"]};'
        body, = re.findall(rf'(?ims)^{re.escape(signature)}.*?(?=^end;)', implementation)
        assert not re.search(r'(?im)^\s*(asm|assembler)\b',body)
    inherited = read(PARENT/'inputs-semantic-sha256.json')
    paths = {HERE/'verify.py',contract_file,PARENT/'inputs-semantic-sha256.json',ORIGINAL,TYPES_PROOF,source,entry}

    def pins():
        for key,digest in inherited.items():
            assert sha((D/key).read_bytes()) == digest, key
        return {**inherited, **{p.relative_to(D).as_posix(): sha(p.read_bytes()) for p in paths}}

    before = pins()
    if not args.freeze_install:
        assert before == read(HERE/'inputs-sha256.json')
    archives = ROOT/'.local'/MODULE
    archives.mkdir(exist_ok=True)
    out = Path(tempfile.mkdtemp(prefix='proof-',dir=archives))
    for item in (source,entry):
        destination = out/item.relative_to(recovered)
        destination.parent.mkdir(exist_ok=True)
        shutil.copyfile(item,destination)
    settings = vcl.settings(manifest)
    settings.update(source_directory=CARRIER,unit_directories=[CARRIER,UNIT],entry_point=ENTRY,
                    output_image='ClassesGeometryProbe.dll')
    compiled = vcl.base.carrier_compile.compile_carrier(out,settings)
    assert any(p.stat().st_size > 1024 for p in out.rglob('Classes.dcu'))
    report = prove(native,compiled,(out/CARRIER/'build/ClassesGeometryProbe.map').read_text(),rows)
    encoded = vcl.ENC(report)
    (out/'proof.json').write_bytes(encoded)
    assert pins() == before
    seed, = [r for r in manifest['pascal_layers'] if r.get('module') == parent.MODULE]
    layer = parent.previous.parent.prior.base.core.base.carrier.base.shared.layer_for(seed,native,manifest,report['functions'])
    layer.update(module=MODULE,claim=contract['claim'],source_directory=CARRIER,
                 unit_directories=[CARRIER,UNIT],entry_point=ENTRY,output_image='ClassesGeometryProbe.dll',
                 sources=[dict(path=p.relative_to(recovered).as_posix(),sha256=sha(p.read_bytes())) for p in (entry,source)])
    for row in layer['functions']:
        row['unit'] = 'Classes'
    installed = [r for r in manifest['pascal_layers'] if r.get('module') == MODULE]
    if args.freeze_install:
        assert not installed
        for name,data in [('inputs-sha256.json',vcl.ENC(before)),('proof.json',encoded)]:
            with (HERE/name).open('xb') as f:
                f.write(data)
        manifest['pascal_layers'].append(layer)
        (recovered/'project.json').write_bytes((json.dumps(manifest,indent=2)+'\n').encode())
    else:
        assert installed == [json.loads(vcl.ENC(layer))]
        assert (HERE/'proof.json').read_bytes() == encoded
    print(json.dumps(dict(passed=True,bodies=len(rows),bytes=report['full_native_bytes'],archive=str(out))))


if __name__ == '__main__':
    main()
