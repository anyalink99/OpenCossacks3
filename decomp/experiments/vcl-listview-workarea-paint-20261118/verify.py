"""Verify ListView work-area geometry and the typed TCanvas rectangle method."""
import argparse
from collections import defaultdict
import importlib.util
import json
from pathlib import Path
import re
import shutil
import tempfile

HERE = Path(__file__).resolve().parent
QUERIES = HERE.parent / 'vcl-listview-query-and-images-20261118'
spec = importlib.util.spec_from_file_location('_listview_workareas', QUERIES/'verify.py')
queries = importlib.util.module_from_spec(spec)
spec.loader.exec_module(queries)
from address_link import decode, image_bytes, relocation_types, replay_link
from graph_link import code_symbols

D, ROOT, vcl, read, sha = queries.D, queries.ROOT, queries.vcl, queries.read, queries.sha
MODULE = 'vcl-listview-workarea-paint'
REPORT = HERE.relative_to(ROOT).as_posix()+'/proof.json'
RECTANGLE, DRAW, PAINT = 0x43285C, 0x459660, 0x4597C8
PROP = queries.layout.base
FINALLY = queries.geometry.FINALLY
COLLECTION_ITEM = 0x454AC4
SETTERS = {
    0x43184C: ('TFont','Color',1,'TColor',36),
    0x431D38: ('TPen','Color',1,'TColor',28),
    0x431E34: ('TPen','Style',3,'TPenStyle',28),
    0x432154: ('TBrush','Style',3,'TBrushStyle',24),
}


def native_evidence(native, index, manifest, methods):
    spans = {r['va']:r['va']+r['size'] for r in methods}
    ordered = sorted(spans.items())
    assert len(spans) == len(methods)
    assert all(end <= lo for (_, end), (lo, _) in zip(ordered, ordered[1:]))

    def overlaps(lo, hi, owner=None):
        return any(lo < end and va < hi for va, end in ordered if va != owner)

    for owner, info in index['ranges'].items():
        assert not any(overlaps(c['start'],c['end'],int(owner)) for c in info['chunks'])
    for layer in [manifest['pascal'], *manifest['pascal_layers']]:
        if layer.get('module') != MODULE:
            assert not any(overlaps(r['va'],r['va']+r['size']) for r in layer['functions'])
    for r in read(ROOT/'recovery/accepted.json')['functions']:
        va = r['va']
        if va in spans:
            assert REPORT in r['proof_sources'] and r['ranges'] == [[va,spans[va]]]
        else:
            assert not any(overlaps(lo,hi) for lo,hi in r['ranges'])

    observations = {r['record_id']:r for r in read(queries.OBSERVATIONS)['records']}
    relocation = relocation_types(native)
    compiled_ranges = []
    for row in methods:
        va = row['va']
        entry = observations[row['observation']]
        assert entry['source'] == 'idr' and entry['valid_name'] and entry['offset_consistent']
        assert (entry['address'],entry['name']) == (va,row['symbol'])
        assert PROP.ptr(native,row['vmt']-40) == row['width']
        chunks = index['ranges'].get(str(va),{}).get('chunks',[])
        assert chunks == row['native_chunks']
        assert not any(va < r['address'] < spans[va] for r in observations.values())
        raw, graph = vcl.prior.managed.bounded(native,va,spans[va],FINALLY)
        assert len(raw) == row['size']
        if chunks:
            assert chunks == [dict(start=va,end=spans[va])] and entry['index_owners'] == [va]
        compiled_ranges.append(dict(row,native=raw.hex(),native_sha256=sha(raw),native_graph=graph,
                                    indexed_bytes=len(raw) if chunks else 0,outside_index_bytes=0 if chunks else len(raw)))

    paint = next(r for r in compiled_ranges if r['va']==PAINT)
    draw = next(r for r in compiled_ranges if r['va']==DRAW)
    slot = queries.dmt(native,paint['vmt'],relocation)[paint['selector']]
    assert slot['va'] == PAINT
    paint['native_dmt_cell'] = slot['cell']
    caller, = [i for i in decode(bytes.fromhex(paint['native']),PAINT)
               if i.mnemonic == 'call' and i.op_str == hex(DRAW)]
    assert queries.geometry.possible_incoming(native,[(DRAW,spans[DRAW])])[DRAW] == [(caller.address,DRAW)]
    frame, = draw['native_graph']['frames']
    internal_entries = {(at, target) for at,kind in relocation.items() if kind == 3 and
                        DRAW <= (target := PROP.ptr(native,at)) < spans[DRAW]}
    assert internal_entries == {(frame['registration']+4, frame['handler']),
                                (frame['cleanup']-4, frame['continuation'])}
    assert image_bytes(native,spans[DRAW],PAINT-spans[DRAW]) == b'\x8d\x40\x00'
    draw['boundary'] = dict(caller=PAINT,site=caller.address,paint_dmt_cell=slot['cell'],
                            internal_finally_entries=sorted(internal_entries))
    return compiled_ranges


def prove(native, compiled, map_text, manifest, rows):
    names = defaultdict(set)
    for item in vcl.base.b.b.b.map_entries(map_text,compiled):
        if item['segment'] == 1:
            names[item['symbol']].add(item['address'])

    def address(symbol):
        at, = names[symbol]
        return at

    owners = {}
    for unit in ('Graphics','ComCtrls'):
        owners.update(code_symbols(map_text,compiled,unit,allow_methods=True))
    compiled_finally = address('System.@HandleFinally')

    def body(at):
        return vcl.prior.managed.bounded(compiled,at,owners[at]['upper_bound'],compiled_finally)

    def class_pair(name,width):
        cv,nv = vcl.prior.class_identity(compiled,native,name)
        assert PROP.ptr(compiled,cv-40)==PROP.ptr(native,nv-40)==width
        return cv,nv

    installed = {r['va']:r for layer in [manifest['pascal'],*manifest['pascal_layers']]
                 if layer.get('module')!=MODULE for r in layer['functions']}
    relc,reln = relocation_types(compiled),relocation_types(native)
    by_va = {r['va']:r for r in rows}
    roots = {va:address(r['symbol']) for va,r in by_va.items() if va!=RECTANGLE}
    draw = by_va[DRAW]
    native_call, = [i for i in decode(bytes.fromhex(draw['native']),DRAW)
                    if i.mnemonic=='call' and i.op_str==hex(RECTANGLE)]
    offset = native_call.address-DRAW
    draw_code,_ = body(roots[DRAW])
    emitted, = [i for i in decode(draw_code,roots[DRAW]) if i.address==roots[DRAW]+offset]
    assert emitted.mnemonic=='call' and emitted.operands[0].imm in names[by_va[RECTANGLE]['symbol']]
    roots[RECTANGLE] = emitted.operands[0].imm
    assert len(body(roots[RECTANGLE])[0])==by_va[RECTANGLE]['size']
    rectangle_abi = dict(caller=roots[DRAW],offset=offset,parameters=['X1','Y1','X2','Y2'],integer_bytes=4)
    assert len(roots)==len(rows)
    needs = {}
    for row in rows:
        for va,symbol in row['dependencies']:
            assert va not in needs or needs[va] == symbol
            needs[va] = symbol
    boundaries = {}
    for va,symbol in sorted(needs.items()):
        if va in roots:
            assert by_va[va]['symbol']==symbol
            at = roots[va]
            evidence = dict(kind='batch')
        elif va==0x4086C4:
            at = address(symbol)
            known, proof = vcl.prior.terminals(compiled,native,{symbol:at},dict(terminals=[
                dict(symbol=symbol,va=va,evidence=[
                    dict(kind='complete6byte_import_thunk_identity',dll='gdi32.dll',entry='Rectangle')])]))
            assert known == {at:va}
            evidence = dict(kind='import',proof=proof)
        else:
            accepted = installed[va]
            baseline = image_bytes(native,va,accepted['size'])
            assert sha(baseline)==accepted['baseline_sha256']
            at = address(symbol)
            evidence = dict(kind='accepted',installed_symbol=accepted['map_symbol'],sha256=sha(baseline))
            if va in SETTERS:
                cls,prop,kind,name,width = SETTERS[va]
                cv,nv = class_pair(cls,width)
                role = dict(cls=cls,unit='Graphics',property=prop,accessor='set',property_type=[kind,name])
                a,compiled_slot = PROP.property_slot(compiled,cv,role,relc)
                b,native_slot = PROP.property_slot(native,nv,role,reln)
                assert (a,b)==(at,va)
                evidence.update(kind='accepted_typed_rtti_boundary',property=role,compiled_slot=compiled_slot,native_slot=native_slot)
            elif va==COLLECTION_ITEM:
                assert accepted['map_symbol']=='ComCtrls.TCoolBands.GetItem'
                class_pair('TWorkAreas',28)
                compiled_item = address('Classes.TCollection.GetItem')
                target = installed[0x425DE4]
                assert target['map_symbol']=='Classes.TCollection.GetItem'
                code, graph = body(at)
                patches = vcl.base.p.prove_body(code,at,compiled,baseline,va,native,{compiled_item:target['va']})
                assert {p['native_target'] for p in patches}=={0x425DE4}
                evidence.update(kind='accepted_collection_accessor_alias',graph=graph,patches=patches)
            else:
                assert accepted['map_symbol']==symbol
        boundaries[va] = dict(evidence,symbol=symbol,native_va=va,compiled_va=at)

    results = []
    for row in rows:
        va = row['va']
        at = roots[va]
        cv,nv = class_pair(row['cls'],row['width'])
        assert nv == row['vmt']
        metadata = dict()
        if va==PAINT:
            slot = queries.dmt(compiled,cv,relc)[row['selector']]
            assert slot['va']==at
            metadata['compiled_dmt_cell'] = slot['cell']
        if va==RECTANGLE:
            metadata['overload'] = rectangle_abi
        code,graph = body(at)
        raw = bytes.fromhex(row['native'])
        known = {boundaries[dep]['compiled_va']:dep for dep,_ in row['dependencies']}
        patches = vcl.base.p.prove_body(code,at,compiled,raw,va,native,known,finally_handlers=(FINALLY,))
        assert {p['native_target'] for p in patches if p['evidence']=='pinned_symbol_binding'}==set(known.values())
        link = dict(row,name=row['method'],map_symbol=row['symbol'],compiled_va=at,code=code.hex(),
                    compiled_sha256=sha(code),graph=graph,patches=patches,**metadata,
                    instruction_sizes=[i.size for i in decode(code,at)],
                    compiled_finally_handlers=[compiled_finally] if graph['frames'] else [],status='full_pascal_exact')
        assert replay_link(code,at,compiled,va,vcl.proof(link)) == raw
        results.append(link)
    size,indexed = sum(r['size'] for r in results),sum(r['indexed_bytes'] for r in results)
    return dict(schema=1,module=MODULE,functions=results,matched_count=len(results),full_native_bytes=size,
                indexed_bytes=indexed,outside_index_bytes=size-indexed,abi=dict(boundaries=list(boundaries.values())),
                source_edit_completed=False,runtime_tested=False)


def main():
    parser = argparse.ArgumentParser()
    phase = parser.add_mutually_exclusive_group()
    phase.add_argument('--native-evidence',type=Path)
    phase.add_argument('--freeze-install',action='store_true')
    args = parser.parse_args()
    contract_file = HERE/'contract.json'
    contract = read(contract_file)
    native,index,manifest,_ = vcl.base.p.inputs()
    rows = native_evidence(native,index,manifest,contract['methods'])
    if args.native_evidence:
        with args.native_evidence.open('xb') as output:
            output.write(vcl.ENC(rows))
        return

    source_catalog = {unit:PROP.core.base.bodies_for_unit(unit) for unit in ('Graphics','ComCtrls')}
    for row in rows:
        _,definitions = source_catalog[row['unit']]
        matches = definitions[row['method']]
        if row['va']==RECTANGLE:
            body, = [s for s in matches if 'X1, Y1, X2, Y2: Integer' in s]
        else:
            body, = matches
        assert not re.search(r'(?im)^\s*(asm|assembler)\b',body)
        if row['va']==DRAW:
            assert 'Rectangle(R.Left, R.Top, R.Right, R.Bottom);' in body
            assert 'GetViewOrigin.X' in body and 'GetViewOrigin.Y' in body
    inherited = read(QUERIES/'inputs-semantic-sha256.json')
    paths = {HERE/'verify.py',contract_file,QUERIES/'inputs-semantic-sha256.json',QUERIES/'proof-semantic.json',
             *(source for source,_ in source_catalog.values())}

    def pins():
        for key,digest in inherited.items():
            assert sha((D/key).read_bytes())==digest,key
        return {**inherited,**{p.relative_to(D).as_posix():sha(p.read_bytes()) for p in paths}}

    before = pins()
    if not args.freeze_install:
        assert before == read(HERE/'inputs-sha256.json')
    seed, = [r for r in manifest['pascal_layers'] if r.get('module')=='official-vcl-142']
    archive = ROOT/'.local'/MODULE
    archive.mkdir(exist_ok=True)
    out = Path(tempfile.mkdtemp(prefix='proof-',dir=archive))
    source = seed['source_directory']
    for directory in sorted({source,*seed['unit_directories']}):
        shutil.copytree(D/'recovered'/directory,out/directory,
                        ignore=shutil.ignore_patterns('build','__pycache__','*.dcu','*.drc'))
    settings = vcl.settings(manifest)
    settings.update({key:seed[key] for key in ('source_directory','unit_directories','entry_point','output_image')})
    compiled = vcl.base.carrier_compile.compile_carrier(out,settings)
    for unit in source_catalog:
        assert any(path.stat().st_size>1024 for path in out.rglob(unit+'.dcu'))
    map_path = out/source/'build'/Path(seed['entry_point']).with_suffix('.map')
    report = prove(native,compiled,map_path.read_text(),manifest,rows)
    encoded = vcl.ENC(report)
    (out/'proof.json').write_bytes(encoded)
    assert pins()==before
    layer = PROP.core.base.carrier.base.shared.layer_for(seed,native,manifest,report['functions'])
    layer.update(module=MODULE,claim=contract['claim'])
    for item,result in zip(layer['functions'],report['functions']):
        item['unit'] = result['unit']
    installed = [r for r in manifest['pascal_layers'] if r.get('module')==MODULE]
    if args.freeze_install:
        assert not installed
        for filename,data in [('inputs-sha256.json',vcl.ENC(before)),('proof.json',encoded)]:
            with (HERE/filename).open('xb') as output:
                output.write(data)
        manifest['pascal_layers'].append(layer)
        (D/'recovered/project.json').write_bytes((json.dumps(manifest,indent=2)+'\n').encode())
    else:
        assert installed == [json.loads(vcl.ENC(layer))]
        assert (HERE/'proof.json').read_bytes()==encoded
    print(json.dumps(dict(passed=True,bodies=len(rows),bytes=report['full_native_bytes'],archive=str(out))))


if __name__=='__main__':
    main()
