"""Verify editable Delphi drag images and image-list handle lifecycle."""
import argparse
from collections import defaultdict
import importlib.util
import json
from pathlib import Path
import re
import shutil
import tempfile

HERE = Path(__file__).resolve().parent
WORKAREA = HERE.parent/'vcl-listview-workarea-paint-20261118'
QUERIES = HERE.parent/'vcl-listview-query-and-images-20261118'
spec = importlib.util.spec_from_file_location('_listview_gdi_boundaries',WORKAREA/'verify.py')
workarea = importlib.util.module_from_spec(spec)
spec.loader.exec_module(workarea)
from address_link import address_fields, decode, image_bytes, relocation_types, replay_link
from graph_link import code_symbols

D, ROOT, vcl, read, sha = workarea.D, workarea.ROOT, workarea.vcl, workarea.read, workarea.sha
MODULE = 'vcl-listview-drag-images'
REPORT = HERE.relative_to(ROOT).as_posix()+'/proof.json'
FINALLY = workarea.FINALLY
PROP = workarea.PROP
DMT = workarea.queries.dmt
CATALOG = D/'reference/library_matches.json'
INIT_BITMAP = 0x47E2B4
BITMAP_SETTER = 0x438350
BRUSH_SETTER = 0x432038
INIT_CALLERS = (
    (4352,0x47E2A0,0x47E27A,True), (4352,0x47E2A0,0x47E289,False),
    (4353,0x47E2A8,0x47E2A1,False), (4354,0x47E2B4,0x47E2A9,False),
    (4356,0x47E3AF,0x47E393,False), (4356,0x47E3AF,0x47E3A6,True),
    (4357,0x47E3F2,0x47E3E0,True), (4358,0x47E436,0x47E424,True),
)


def verify_init_extent(native, observations, reloc, row):
    va = row['va']
    end = va+row['size']
    next_root = observations[4356]
    frame, = row['native_graph']['frames']
    assert next_root['address']==end and next_root['name']=='ImgList.TCustomImageList.SetNewDimensions'
    assert row['native_chunks']==[dict(start=va,end=frame['handler'])]
    candidates = dict(workarea.queries.geometry.possible_incoming(native,[(va,end)])[va])
    assert candidates.keys()=={site for _,_,site,_ in INIT_CALLERS}
    witnesses = []
    for observation, high, site, real_entry in INIT_CALLERS:
        caller = observations[observation]
        assert caller['valid_name'] and caller['offset_consistent'] and caller['name'].startswith('ImgList.')
        start = caller['address']
        code, _ = vcl.prior.managed.bounded(native,start,high,FINALLY)
        assert len(code)==high-start
        ins, = [i for i in decode(code,start) if i.address<=site<i.address+i.size]
        if real_entry:
            assert ins.address==site and ins.mnemonic=='call' and ins.op_str==hex(va) and candidates[site]==va
        else:
            assert ins.address<site
        witnesses.append(dict(owner=caller['name'],site=site,target=candidates[site],
                              decoded_instruction=ins.address,real_call=real_entry))
    entries = {(at, target) for at,kind in reloc.items() if kind==3 and va<=(target:=PROP.ptr(native,at))<end}
    assert entries=={(frame['registration']+4,frame['handler']),
                     (frame['cleanup']-4,frame['continuation'])}
    return dict(next_entry=end, finally_entries=sorted(entries), incoming=witnesses)


def native_evidence(native,index,manifest,methods):
    spans = {r['va']:r['va']+r['size'] for r in methods}
    ordered = sorted(spans.items())
    assert len(spans)==len(methods)
    assert all(end<=va for (_,end),(va,_) in zip(ordered,ordered[1:]))

    def overlaps(lo,hi,owner=None):
        return any(lo<end and va<hi for va,end in ordered if va!=owner)

    for va,info in index['ranges'].items():
        assert not any(overlaps(c['start'],c['end'],int(va)) for c in info['chunks'])
    for layer in (manifest['pascal'],*manifest['pascal_layers']):
        if layer.get('module')!=MODULE:
            assert not any(overlaps(r['va'],r['va']+r['size']) for r in layer['functions'])
    for r in read(ROOT/'recovery/accepted.json')['functions']:
        va = r['va']
        if va in spans:
            assert REPORT in r['proof_sources'] and r['ranges']==[[va,spans[va]]]
        else:
            assert not any(overlaps(lo,hi) for lo,hi in r['ranges'])

    observations = {r['record_id']:r for r in read(workarea.queries.OBSERVATIONS)['records']}
    reloc = relocation_types(native)
    results = []
    for row in methods:
        va,end = row['va'],spans[row['va']]
        entry = observations[row['observation']]
        assert entry['source']=='idr' and entry['offset_consistent'] and entry['valid_name']
        assert (entry['address'],entry['name'])==(va,row['symbol'])
        assert not any(va<item['address']<end for item in observations.values())
        assert PROP.ptr(native,row['vmt']-40)==row['width']
        chunks = index['ranges'].get(str(va),{}).get('chunks',[])
        assert chunks==row['native_chunks']
        assert all(va<=c['start']<c['end']<=end for c in chunks)
        raw,graph = vcl.prior.managed.bounded(native,va,end,FINALLY)
        assert len(raw)==row['size']
        indexed = sum(c['end']-c['start'] for c in chunks)
        result = dict(row,native=raw.hex(),native_sha256=sha(raw),native_graph=graph,
                      indexed_bytes=indexed,outside_index_bytes=len(raw)-indexed)
        if row['dispatch']=='dmt':
            slot=DMT(native,row['vmt'],reloc)[row['selector']]
            assert slot['va']==va and not chunks
            result['native_dmt_cell']=slot['cell']
        elif va==INIT_BITMAP:
            result['extent_witness']=verify_init_extent(native,observations,reloc,result)
        else:
            assert chunks==[dict(start=va,end=end)] and entry['index_owners']==[va]
        results.append(result)
    return results


def bitmap_boundary(native,compiled,at,upper,native_class,compiled_class,object_import):
    """Prove the retained HBITMAP entry identity without assigning source credit."""
    size=194
    assert at+size<=upper and PROP.ptr(native,native_class-40)==PROP.ptr(compiled,compiled_class-40)==60
    assert PROP.idr_entries()['graphics.tbitmap.sethandle']=={BITMAP_SETTER}

    def mask(pe,start):
        code=image_bytes(pe,start,size)
        fields=address_fields(decode(code,start),start,pe)
        normalized=bytearray(code)
        for item in fields:
            normalized[item.offset:item.offset+item.width]=bytes(item.width)
        return bytes(normalized),fields

    compiled_bytes,left = mask(compiled,at)
    native_bytes,right = mask(native,BITMAP_SETTER)
    assert compiled_bytes==native_bytes
    assert [(r.offset,r.kind,r.width,r.read_width) for r in left]==[(r.offset,r.kind,r.width,r.read_width) for r in right]
    for c,n in zip(left,right):
        if BITMAP_SETTER<=n.target<BITMAP_SETTER+size:
            assert c.target-at==n.target-BITMAP_SETTER
    get_object, = [(c.target,n.target) for c,n in zip(left,right) if c.offset==0x3B]
    assert get_object==(object_import,0x408604)
    known,proof = vcl.prior.terminals(compiled,native,{'Windows.GetObject':object_import},dict(terminals=[
        dict(symbol='Windows.GetObject',va=0x408604,evidence=[
            dict(kind='complete6byte_import_thunk_identity',dll='gdi32.dll',entry='GetObjectA')])]))
    assert known=={object_import:0x408604}
    return dict(kind='retained_HBITMAP_boundary',shape_sha256=sha(native_bytes),size=size,
                parameter='HBITMAP',object_import=proof,native_cfg_recovered=False,source_credit=0)


def prove(native,compiled,map_text,manifest,rows):
    names = defaultdict(set)
    for item in vcl.base.b.b.b.map_entries(map_text,compiled):
        if item['segment']==1:
            names[item['symbol']].add(item['address'])

    def address(symbol):
        at, = names[symbol]
        return at

    bounds={}
    for unit in ('Graphics','ComCtrls','Controls','ImgList'):
        bounds.update(code_symbols(map_text,compiled,unit,allow_methods=True))
    finally_c=address('System.@HandleFinally')
    relc,reln=relocation_types(compiled),relocation_types(native)
    installed={r['va']:r for layer in [manifest['pascal'],*manifest['pascal_layers']]
               if layer.get('module')!=MODULE for r in layer['functions']}
    batch={r['va']:r['symbol'] for r in rows}
    catalog=read(CATALOG)
    assert catalog['input_sha256']==sha(native.__data__)
    library={(r['symbol'],int(r['address'],16)) for k in ('matches','identities') for r in catalog[k]}
    bindings={}
    results=[]
    for row in rows:
        va,at=row['va'],address(row['symbol'])
        cv,nv=vcl.prior.class_identity(compiled,native,row['cls'])
        assert nv==row['vmt'] and PROP.ptr(compiled,cv-40)==PROP.ptr(native,nv-40)==row['width']
        meta={}
        if row['dispatch']=='dmt':
            slot=DMT(compiled,cv,relc)[row['selector']]
            assert slot['va']==at
            meta['compiled_dmt_cell']=slot['cell']
        known={}
        for target,kind,symbol,*details in row['dependencies']:
            ca=address(symbol)
            if target in bindings:
                assert bindings[target]['binding_kind']==kind and bindings[target]['compiled_va']==ca
            else:
                if kind=='batch':
                    assert batch[target]==symbol
                    proof={}
                elif kind=='installed':
                    size,digest=details
                    item=installed[target]
                    assert (symbol,size,digest)==(item['map_symbol'],item['size'],item['baseline_sha256'])
                    assert sha(image_bytes(native,target,size))==digest
                    proof=dict(size=size,sha256=digest)
                elif kind=='catalog':
                    assert (symbol,target) in library
                    proof={}
                elif kind=='import_thunk':
                    dll,entry=details
                    match,proof=vcl.prior.terminals(compiled,native,{symbol:ca},dict(terminals=[
                        dict(symbol=symbol,va=target,evidence=[
                            dict(kind='complete6byte_import_thunk_identity',dll=dll,entry=entry)])]))
                    assert match=={ca:target}
                elif kind=='retained_class_boundary' and target==BITMAP_SETTER:
                    cb,nb=vcl.prior.class_identity(compiled,native,'TBitmap')
                    proof=bitmap_boundary(native,compiled,ca,bounds[ca]['upper_bound'],nb,cb,address('Windows.GetObject'))
                elif kind=='retained_class_boundary' and target==BRUSH_SETTER:
                    cb,nb=vcl.prior.class_identity(compiled,native,'TBrush')
                    role=dict(unit='Graphics',cls='TBrush',property='Color',accessor='set',property_type=[1,'TColor'])
                    assert PROP.ptr(native,nb-40)==PROP.ptr(compiled,cb-40)==24
                    na,ncell=PROP.property_slot(native,nb,role,reln)
                    ba,bcell=PROP.property_slot(compiled,cb,role,relc)
                    assert (na,ba)==(target,ca)
                    item=installed[target]
                    assert sha(image_bytes(native,target,item['size']))==item['baseline_sha256']
                    proof=dict(role=role,native_cell=ncell,compiled_cell=bcell,installed_symbol=item['map_symbol'])
                else:
                    raise ValueError(f'Unsupported dependency {kind} at {target:#x}')
                bindings[target]=dict(binding_kind=kind,symbol=symbol,native_va=target,compiled_va=ca,evidence=proof)
            known[ca]=target
        code,graph=vcl.prior.managed.bounded(compiled,at,bounds[at]['upper_bound'],finally_c)
        raw=bytes.fromhex(row['native'])
        patches=vcl.base.p.prove_body(code,at,compiled,raw,va,native,known,finally_handlers=(FINALLY,))
        assert {p['native_target'] for p in patches if p['evidence']=='pinned_symbol_binding'}==set(known.values())
        link=dict(row,name=row['method'],map_symbol=row['symbol'],compiled_va=at,code=code.hex(),
                  compiled_sha256=sha(code),graph=graph,patches=patches,**meta,
                  instruction_sizes=[i.size for i in decode(code,at)],
                  compiled_finally_handlers=[finally_c] if graph['frames'] else [],status='full_pascal_exact')
        assert replay_link(code,at,compiled,va,vcl.proof(link))==raw
        results.append(link)
    size,indexed=sum(r['size'] for r in results),sum(r['indexed_bytes'] for r in results)
    return dict(schema=1,module=MODULE,functions=results,matched_count=len(results),full_native_bytes=size,
                indexed_bytes=indexed,outside_index_bytes=size-indexed,abi=dict(bindings=list(bindings.values())),
                source_edit_completed=False,runtime_tested=False)


def main():
    parser=argparse.ArgumentParser()
    phase=parser.add_mutually_exclusive_group()
    phase.add_argument('--native-evidence',type=Path)
    phase.add_argument('--freeze-install',action='store_true')
    args=parser.parse_args()
    contract_file=HERE/'contract.json'
    contract=read(contract_file)
    native,index,manifest,_=vcl.base.p.inputs()
    rows=native_evidence(native,index,manifest,contract['methods'])
    if args.native_evidence:
        with args.native_evidence.open('xb') as output:
            output.write(vcl.ENC(rows))
        return

    recover=D/'recovered'
    imglist=recover/'pascal-fast-vcl-117/ImgList.pas'
    originals={unit:PROP.core.base.bodies_for_unit(unit) for unit in ('ComCtrls','Controls','Graphics')}
    graphics=originals['Graphics'][1]['TBitmap.SetHandle']
    assert len(graphics)==1 and 'TBitmap.SetHandle(Value: HBITMAP);' in graphics[0]
    data=imglist.read_text(encoding='latin1')
    for row in rows:
        if row['unit']=='ImgList':
            body,=re.findall(rf'(?ims)^procedure {re.escape(row["method"])}\b.*?(?=^end;)',data)
        else:
            body,=originals[row['unit']][1][row['method']]
        assert not re.search(r'(?im)^\s*(asm|assembler)\b',body)

    seed,=[r for r in manifest['pascal_layers'] if r.get('module')==workarea.queries.MODULE]
    assert seed['entry_point']=='ListViewOriginAndImagesProbe.dpr'
    inherited=read(WORKAREA/'inputs-sha256.json')
    sources=[recover/r['path'] for r in seed['sources']]
    paths={HERE/'verify.py',contract_file,WORKAREA/'inputs-sha256.json',CATALOG,
           *(source for source,_ in originals.values()),*sources}

    def pins():
        for key,digest in inherited.items():
            assert sha((D/key).read_bytes())==digest,key
        return {**inherited,**{p.relative_to(D).as_posix():sha(p.read_bytes()) for p in paths}}

    before=pins()
    if not args.freeze_install:
        assert before==read(HERE/'inputs-sha256.json')
    archives=ROOT/'.local'/MODULE
    archives.mkdir(exist_ok=True)
    out=Path(tempfile.mkdtemp(prefix='proof-',dir=archives))
    for source in sources:
        destination=out/source.relative_to(recover)
        destination.parent.mkdir(exist_ok=True)
        shutil.copyfile(source,destination)
    settings=vcl.settings(manifest)
    settings.update({key:seed[key] for key in ('source_directory','unit_directories','entry_point','output_image')})
    compiled=vcl.base.carrier_compile.compile_carrier(out,settings)
    for unit in {r['unit'] for r in rows}:
        assert any(p.stat().st_size>1024 for p in out.rglob(unit+'.dcu'))
    map_path=out/seed['source_directory']/'build'/Path(seed['entry_point']).with_suffix('.map')
    report=prove(native,compiled,map_path.read_text(),manifest,rows)
    encoded=vcl.ENC(report)
    (out/'proof.json').write_bytes(encoded)
    assert pins()==before
    layer=PROP.core.base.carrier.base.shared.layer_for(seed,native,manifest,report['functions'])
    layer.update(module=MODULE,claim=contract['claim'])
    for item,source in zip(layer['functions'],report['functions']):
        item['unit']=source['unit']
    installed=[r for r in manifest['pascal_layers'] if r.get('module')==MODULE]
    if args.freeze_install:
        assert not installed
        for filename,content in [('inputs-sha256.json',vcl.ENC(before)),('proof.json',encoded)]:
            with (HERE/filename).open('xb') as f:
                f.write(content)
        manifest['pascal_layers'].append(layer)
        (recover/'project.json').write_bytes((json.dumps(manifest,indent=2)+'\n').encode())
    else:
        assert installed==[json.loads(vcl.ENC(layer))]
        assert (HERE/'proof.json').read_bytes()==encoded
    print(json.dumps(dict(passed=True,bodies=len(rows),bytes=report['full_native_bytes'],archive=str(out))))


if __name__=='__main__':
    main()
