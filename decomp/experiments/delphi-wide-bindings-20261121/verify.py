"""Prove complete editor entries through accepted dispatch and typed interface slots."""
from bisect import bisect_right
from collections import Counter, defaultdict
from hashlib import sha256
import argparse
import importlib.util
import json
from pathlib import Path
import re
import tempfile

home=Path(__file__).resolve().parent
root=home.parents[2]
exp=root/'decomp/experiments'
spec=importlib.util.spec_from_file_location('_offline_shared',exp/'delphi-file-dialog-20261120/verify.py')
shared=importlib.util.module_from_spec(spec)
spec.loader.exec_module(shared)
helper=shared.load(shared.RTL,'_offline_rtl')
v=helper.v
batch=v.load('_offline_batch',exp/'rtl-probe123-batch-20261120/verify.py')
nested=v.load('_offline_finally',exp/'synedit-module-20261120/finally_bounds.py')
from address_link import address_fields, LinkFailure, closed_cfg, resource_string_identity, relocation_types

def read(p):return json.loads(p.read_bytes())
native,index,manifest,pins=v.s.base.p.inputs()
stable=read(home/'cases.json')
maps=[root/path for path in stable['native_maps']]
idr=defaultdict(set)
for path in maps:
    for name,at in shared.IDR_LINE.findall(path.read_text(encoding='latin1')):
        idr[name.casefold()].add(int(at,16))
starts=sorted({at for vals in idr.values() for at in vals}|{int(va) for va in index['ranges']})
stock=read(v.D/'reference/library_matches.json')
ledger=read(root/'recovery/accepted.json')
proof_path=home/'proof.json'
proof_ref=proof_path.relative_to(root).as_posix()
new_modules={f'{home.name}-{q["serial"]:02}' for q in stable['carriers'].values()}
owners=sorted((a,b,row['va']) for row in ledger['functions'] for a,b in row['ranges']
              if proof_ref not in row['proof_sources'])
existing_layers=[manifest['pascal'],*manifest['pascal_layers']]
installed=sorted((row['va'],row['va']+row['size']) for item in existing_layers
                 if item.get('module') not in new_modules for row in item['functions'])
indexed=sorted((ch['start'],ch['end'],int(key)) for key,row in index['ranges'].items() for ch in row['chunks'])

def binding_witnesses(c,n,mapped,entries,arch):
    proposed=defaultdict(lambda:defaultdict(list))
    def add(ca,va,basis):
        proposed[ca][va].append(basis)
    for row in stock['matches']+stock['identities']:
        name=row['symbol'].casefold()
        if len(mapped[1,name])==1:
            add(next(iter(mapped[1,name])),int(row['address'],16),dict(kind='pinned_runtime_catalog',symbol=row['symbol']))
    for archive in arch:
        for row in [*archive['functions'],*archive.get('zero_credit_dependencies',[])]:
            if not all(k in row for k in ('symbol','code','native','compiled_va','patches')):continue
            ca=row['compiled_va']
            va=row.get('va') or (row.get('hits') or [{}])[0].get('va')
            if not va or ca not in mapped[1,row['symbol'].casefold()] or row.get('profile')=='dense_case':continue
            code=bytes.fromhex(row['code'])
            raw=bytes.fromhex(row['native'])
            if len(code)!=len(raw) or not code:continue
            try:
                if v.image_bytes(c,ca,len(code))!=code or v.image_bytes(n,va,len(raw))!=raw:continue
                fields=address_fields(v.decode(code,ca),ca,c)
                finally_handlers=[p['compiled_target'] for p in row['patches']
                                  if p['native_target']==batch.FINALLY and p['kind']=='relative_branch']
                receipt=dict(va=va,compiled_va=ca,size=len(code),compiled_sha256=v.sha(code),native_sha256=v.sha(raw),
                             patches=row['patches'],profile='ordinary',instruction_sizes=[i.size for i in v.decode(code,ca)],
                             compiled_finally_handlers=finally_handlers)
                if v.replay_link(code,ca,c,va,v.proof(receipt))!=raw:continue
            except (ValueError,KeyError):continue
            source=dict(kind='replayed_archival_body',module=archive.get('module'),symbol=row['symbol'],compiled_owner=ca,
                        native_owner=va,compiled_sha256=v.sha(code),native_sha256=v.sha(raw))
            add(ca,va,source)
            for p in row['patches']:
                if p['evidence']=='pinned_symbol_binding':
                    add(p['compiled_target'],p['native_target'],dict(source,offset=p['offset'],width=p.get('access_width')))
    return proposed

def verify_extra_witnesses(compiled, entries, text, selection, known):
    witnesses=v.load('_editor_installed_dispatch',home/'witnesses.py')
    mapped,_=helper.symbols(entries)
    return witnesses.recover(v,compiled,native,mapped,known,selection,helper.require)


def prove_carrier(slug, build, producer, selecting=False):
    selected=stable['carriers'][slug]
    seed=next(row for row in manifest['pascal_layers'] if row.get('module')==selected['seed'])
    layer={k:b for k,b in seed.items() if k not in ('functions','module','claim','skipped')}
    native_handler=batch.FINALLY
    if producer:
        build=producer
        p=build/slug/'build'/Path(layer['output_image']).stem
        require=helper.require
        for suffix,digest in selected['producer'].items():
            require(sha256(p.with_suffix(suffix).read_bytes()).hexdigest()==digest, 'Fresh producer output differs')
        for item in layer['sources']:
            require(sha256((build/item['path']).read_bytes()).hexdigest()==item['sha256']
                    ==sha256((v.D/'recovered'/item['path']).read_bytes()).hexdigest(), 'Producer Pascal inputs differ')
        c=v.load_pe(p.with_suffix('.dll').read_bytes())
        text=p.with_suffix('.map').read_text()
    else:
        c,text=shared.compile_owned(helper,build,layer)
    project=build
    entries=v.s.base.b.b.b.map_entries(text,c)
    mapped,_=helper.symbols(entries)
    runtime=v.ctor.runtime_pairs(text,c,native,v.D)
    runs=tuple(zip(*(runtime[name] for name in ('System.@ClassCreate','System.@AfterConstruction'))))
    hc,=mapped[1,'system.@handlefinally']
    unit_names={Path(q['path']).stem.casefold():Path(q['path']) for q in seed['sources'] if q['path'].lower().endswith('.pas')}
    sources={}
    lines={}
    bounds={}
    for unit,path in unit_names.items():
        if unit not in selected['units']:continue
        try:
            bounds.update(v.code_symbols(text,c,path.stem,allow_methods=True))
            sources[unit]=batch.source_index(project/path)
            lines[unit]=helper.source_check.vcl.scene.line_table(text,c,path.stem)
        except (ValueError,AttributeError) as error:
            print('unit excluded',unit,str(error))
    archives=tuple(read(root/path) for path in selected['archives'])
    # Start with the runtime and independently replayed exact archival witnesses.
    known=binding_witnesses(c,native,mapped,entries,archives)
    owner_map=verify_extra_witnesses(c,entries,text,selected,known)
    extents=v.load('_verified_finally_extents',exp/'delphi-vcl-drawing-and-window-finally-20261121/finally_extents.py')
    smap={r['address']:r['symbol'] for r in entries if r['segment']==1}
    crel,nrel=relocation_types(c),relocation_types(native)
    cb={q['address'] for q in entries if q['symbol'].casefold()=='sysinit.hinstance'}
    rows,failures=[],[]
    for candidate in selected['candidates']:
        va=candidate['va']
        native_top=starts[bisect_right(starts,va)]
        chunks=index['ranges'].get(str(va),{}).get('chunks',[])
        if chunks and chunks[-1]['end']>native_top and chunks[-1]['end']<native_top+4:
            native_top=chunks[-1]['end']
        misses=[]
        hits=[]
        for name in candidate['names']:
            unit=name.split('.')[0]
            if unit not in sources:continue
            for ca in sorted(mapped[1,name]):
                if ca not in bounds:continue
                top=bounds[ca]['upper_bound']
                if min(top-ca,native_top-va)<5:continue
                try:
                    source=batch.source_owner(sources[unit],lines[unit],name,ca,top-ca)
                    if 'declaration' in candidate:
                        helper.require((source['declaration'],source['parent'])==(candidate['declaration'],candidate['parent']),
                                       'Different verified Pascal signature or lexical parent')
                    ctor=source['declaration'].casefold().startswith('constructor ')
                    if candidate.get('extended_finally'):
                        code,cg=extents.bounded(c,ca,top,hc)
                        raw,ng=extents.bounded(native,va,native_top,native_handler)
                    else:
                        code,cg=batch.graph(helper,c,ca,top,hc,runs[0],ctor,nested)
                        raw,ng=batch.graph(helper,native,va,native_top,native_handler,runs[1],ctor,nested)
                    if len(code)!=len(raw):
                        raise batch.Refused('code_mismatch',f'{len(code)}/{len(raw)}')
                    size=len(raw)
                    end=va+size
                    helper.require(size==candidate['size'] and [va,end] in stable['checked_intervals'],
                                   'Different pinned body size or ownership scope')
                    if chunks and (chunks[0]['start']!=va or any(ch['end']>end for ch in chunks)):
                        raise batch.Refused('ownership',f'CFG extent {size} excludes a frozen slice')
                    if any(x<end and va<y for x,y,_ in owners) or any(x<end and va<y for x,y in installed):
                        raise batch.Refused('ownership','ledger overlap')
                    if any(x<end and va<y for x,y in stable['active_intervals']):
                        raise batch.Refused('ownership','overlap with saved active claim')
                    if any(k!=va and x<end and va<y for x,y,k in indexed):
                        raise batch.Refused('ownership','native index overlap')
                    # A complete byte-identical CFG also needs an independent native identity.
                    actual=owner_map.get(va)
                    if actual is None:
                        raise batch.Refused('ownership','No independently scoped editor owner')
                    entry,owner_basis=actual
                    if entry!=ca or owner_basis['symbol'].casefold()!=name:
                        raise batch.Refused('ownership','Different Delphi declaration in paired VMT owner')
                    left=address_fields(v.decode(code,ca),ca,c)
                    right=address_fields(v.decode(raw,va),va,native)
                    if len(left)!=len(right):
                        raise batch.Refused('code_mismatch','address vector length')
                    def shape(body,fields,base):
                        out=bytearray(body)
                        for f in fields:
                            if not f.relative or not base<=f.target<base+len(body):
                                out[f.offset:f.offset+f.width]=bytes(f.width)
                        return out
                    if shape(code,left,ca)!=shape(raw,right,va):
                        raise batch.Refused('code_mismatch','relocation-masked bytes differ')
                    pairs,basis=batch.candidate_targets(helper,shared,entries,mapped,idr,c,native,(name,ca,va,code,raw),{})
                    opened=[]
                    for a,b in zip(left,right):
                        if a.target in pairs or va<=b.target<end:continue
                        observed=known.get(a.target,{})
                        supported=[w for w in observed.get(b.target,[]) if a.relative or (w.get('width') or 0)>=a.read_width]
                        if set(observed)=={b.target} and supported:
                            pairs[a.target]=b.target
                            basis[a.target]=supported[0]
                            continue
                        if a.kind==b.kind=='image_memory' and crel.get(a.target)==nrel.get(b.target)==3:
                            try:
                                cp,np=v.s.ptr(c,a.target),v.s.ptr(native,b.target)
                                one,two=resource_string_identity(c,cp),resource_string_identity(native,np)
                                if one and two and one[0] in cb and two[0]==0x8FD668 and one[1]==two[1]:
                                    pairs[a.target]=b.target
                                    basis[a.target]=dict(kind='same_resource_table_and_module',texts=one[1])
                                    continue
                            except (ValueError,IndexError):pass
                        opened.append((a.offset,a.kind,a.target,b.target,smap.get(a.target)))
                    try:
                        patches=v.prove_body(code,ca,c,raw,va,native,pairs,finally_handlers=(native_handler,))
                    except LinkFailure as error:
                        if 'unresolved_address_identity' in str(error):
                            misses.append(dict(name=name,compiled_va=ca,size=size,why='open_address',fields=opened,
                                               detail=str(error),native_top=native_top))
                            continue
                        raise
                    row=dict(va=va,compiled_va=ca,symbol=smap[ca],profile='ordinary',
                             size=size,indexed_bytes=sum(ch['end']-ch['start'] for ch in chunks),native_chunks=chunks,
                             code=code.hex(),native=raw.hex(),compiled_sha256=v.sha(code),native_sha256=v.sha(raw),
                             graph=cg,native_graph=ng,instruction_sizes=[i.size for i in v.decode(code,ca)],
                             patches=patches,source=dict(source,path=unit_names[unit].as_posix()),bindings=basis,
                             compiled_finally_handlers=[hc] if any(p['native_target']==native_handler for p in patches) else [],
                             native_top=native_top,map_unique=len(mapped[1,name])==1,
                             owner=owner_basis,status='full_pascal_exact',outside_index_bytes=size-sum(ch['end']-ch['start'] for ch in chunks))
                    if v.replay_link(code,ca,c,va,v.proof(row))!=raw:
                        raise batch.Refused('replay','replay differs')
                    hits.append(row)
                except (batch.Refused,LinkFailure,ValueError) as error:
                    misses.append(dict(name=name,compiled_va=ca,why=getattr(error,'category','code_mismatch'),detail=str(error)))
        if len(hits)==1:
            row=hits[0]
            rows.append(row)
            known[row['compiled_va']][va].append(dict(kind='fresh_exact_body',symbol=row['symbol']))
        else:
            failures.append(dict(va=va,names=candidate['names'],tries=misses,ambiguous=len(hits)>1))
    if selecting:
        for failure in failures:
            print('DEFER',hex(failure['va']),failure['names'],failure['tries'],flush=True)
        passed={row['va']:row for row in rows}
        selected['candidates']=[dict(q,declaration=passed[q['va']]['source']['declaration'],
                                     parent=passed[q['va']]['source']['parent'])
                                for q in selected['candidates'] if q['va'] in passed]
    else:
        helper.require(not failures and len(rows)==len(selected['candidates']), 'Selected proofs failed: '+str(failures))
    for q in rows:
        print('PASS',hex(q['va']),q['size'],q['symbol'],flush=True)
    functions=[]
    for row in rows:
        unit,name=row['symbol'].split('.',1)
        entry=dict(unit=unit,name=name,va=row['va'],size=row['size'],indexed_bytes=row['indexed_bytes'],
                   instructions=len(row['instruction_sizes']),baseline_sha256=row['native_sha256'],
                   file_offset=native.get_offset_from_rva(row['va']-manifest['image_base']),link_proof=v.proof(row))
        if row['map_unique']:
            entry['map_symbol']=row['symbol']
        functions.append(entry)
    layer.update(module=f'{home.name}-{selected["serial"]:02}',
                 claim='Complete locally bounded Delphi 7 bodies with strict linker replay.', functions=functions)
    return layer,rows


def verify(work,install,producer_root=None,selecting=False):
    if install:
        helper.require(install, 'An archived producer may only finish the initial installation')
        helper.require(sha256((root/'recovery/accepted.json').read_bytes()).hexdigest()==stable['ledger_sha256']
                       and sha256((v.D/'recovered/project-manifest.json').read_bytes()).hexdigest()==stable['manifest_sha256'],
                       'Offline ownership snapshot does not match installation base')
    layers,rows=[],[]
    files=set()
    for slug in list(stable['carriers']):
        folder=stable['carriers'][slug]['folder']
        layer,selected=prove_carrier(slug,work/folder,producer_root/folder if producer_root else None,selecting)
        if not selected:
            del stable['carriers'][slug]
            continue
        layers.append(layer)
        rows.extend(selected)
        files.update(v.D/'recovered'/q['path'] for q in layer['sources'])
    helper.require(bool(rows),'No complete editor bodies')
    if selecting:
        (home/'cases.json').write_bytes(v.ENC(stable))
    intervals=sorted((r['va'],r['va']+r['size']) for r in rows)
    helper.require(all(b<=c for (_,b),(c,_) in zip(intervals,intervals[1:])), 'Duplicate installation credit')
    total=sum(r['size'] for r in rows)
    indexed_total=sum(r['indexed_bytes'] for r in rows)
    report=dict(module=home.name,accepted_count=len(rows),functions=rows,full_native_bytes=total,
                indexed_bytes=indexed_total,outside_index_bytes=total-indexed_total,
                sources={q['path']:q['sha256'] for layer in layers for q in layer['sources']},
                pins={key:value for key,value in pins.items() if key!='manifest_sha256'},
                source_edit_completed=False,runtime_tested=False)
    files.update((Path(__file__),home/'cases.json',exp/'delphi-file-dialog-20261120/verify.py',
                  exp/'rtl-probe123-batch-20261120/verify.py',exp/'synedit-module-20261120/finally_bounds.py',
                  v.D/'reference/library_matches.json',v.D/'reference/delphi_metadata.json',
                  Path(helper.source_check.vcl.scene.__file__),*maps))
    files.update((home/'witnesses.py',
                  exp/'delphi-editor-marks-and-socket-lists-20261121/witnesses.py',
exp/'delphi-vcl-drawing-and-window-finally-20261121/finally_extents.py'))
    for details in stable['carriers'].values():
        files.update(root/path for path in details['archives'])
        files.update(root/entry['witness']['archive'] for entry in details['address_witnesses']
                     if 'archive' in entry['witness'])
    hashes={'decomp/'+key:value for key,value in helper.inventory().items()}
    hashes.update({p.relative_to(root).as_posix():sha256(p.read_bytes()).hexdigest() for p in sorted(files)})
    pin_path=home/'inputs-sha256.json'
    present=[item for item in existing_layers if item.get('module') in new_modules]
    if install:
        helper.require(not present and not proof_path.exists() and not pin_path.exists(), 'Batch already installed')
        manifest['pascal_layers'].extend(layers)
        (v.D/'recovered/project.json').write_bytes(v.ENC(manifest))
        proof_path.write_bytes(v.ENC(report))
        pin_path.write_bytes(v.ENC(hashes))
    else:
        helper.require(present==layers and proof_path.read_bytes()==v.ENC(report)
                       and read(pin_path)==hashes, 'Frozen recovery proof differs')
    print(f'{len(rows)} verified Delphi bodies / {total} source bytes / {total-indexed_total} outside the frozen index')


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    mode=parser.add_mutually_exclusive_group()
    mode.add_argument('--install',action='store_true')
    mode.add_argument('--select-install',action='store_true')
    parser.add_argument('--work',type=Path)
    parser.add_argument('--producer',type=Path)
    args=parser.parse_args()
    if args.work:
        verify(args.work.resolve(),args.install or args.select_install,args.producer,args.select_install)
    else:
        with tempfile.TemporaryDirectory(prefix='d7offline-') as work:
            verify(Path(work),args.install or args.select_install,args.producer,args.select_install)
