"""Verify Delphi property streaming case tables and Variant manager calls."""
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
for label,expected in stable['variant_aliases'].items():
    unit,member=label.split('.',1)
    assert unit=='c3stockvariants'
    native_names=['variants.'+member]
    if member.startswith('_'):
        native_names.append('variants.@'+member[1:])
    compatible=[idr[name] for name in native_names if idr.get(name)]
    helper.require(len(compatible)==1 and compatible[0]==set(expected),'Different native Variants MAP identity')
    idr[label].update(expected)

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

def verify_typed_witness(compiled,mapped,basis,a,b):
    """Rebuild text, typed stream constant, and cross-unit ABI witnesses."""
    require=helper.require
    kind=basis['kind']
    project=v.D/'recovered'
    relocations=(relocation_types(compiled),relocation_types(native))
    if kind=='source_pascal_nul_literal':
        source=(project/'pascal-vcl-142/Forms.pas').read_text(encoding='latin1')
        name,value=basis['symbol'],basis['value']
        literal=value.encode('ascii')+b'\0'
        require(f"{name} = '{value}';" in source and len(literal)==basis['width'],'Changed Forms literal')
        for image,at,rel in zip((compiled,native),(a,b),relocations):
            sec=image.get_section_by_rva(at-image.OPTIONAL_HEADER.ImageBase)
            require(not sec.Characteristics&0x80000000 and v.image_bytes(image,at,len(literal))==literal
                    and not any(at<=location<at+len(literal) for location in rel),
                    'Different read-only PChar literal')
    elif kind=='accepted_constructor_fresh_replay':
        path=basis['archive']
        report=read(root/path)
        named=basis['symbol']
        q,=(q for q in report['functions'] if q['va']==b and q['symbol']==named)
        require(q['source']['declaration']=='constructor TObjectList.Create(AOwnsObjects: Boolean);'
                and mapped[1,named.casefold()]=={a,a-60}
                and idr[named.casefold()]=={0x43A5F8,b},'Different Contnrs overload')
        require(any(row['va']==b and path in row['proof_sources'] for row in ledger['functions']),
                'Accepted object-list constructor witness missing')
        pairs={}
        for term in q['patches']:
            if term['evidence']!='pinned_symbol_binding':
                continue
            binding=report['bindings'][str(term['compiled_target'])]
            label=binding.get('symbol') or binding['map_idr_names'][0]
            at,=mapped[1,label.casefold()]
            pairs[at]=term['native_target']
        size=q['size']
        code,raw=v.image_bytes(compiled,a,size),v.image_bytes(native,b,size)
        require(size==basis['size'] and v.sha(raw)==q['native_sha256']==basis['native_sha256']
                and v.sha(code)==basis['compiled_sha256']
                and v.prove_body(code,a,compiled,raw,b,native,pairs)==basis['patches'],
                'Independent object-list constructor replay differs')
    elif kind=='paired_typed_dock_stream_sentinel':
        from capstone.x86_const import X86_OP_MEM
        source=(project/'pascal-vcl-142/Controls.pas').read_text(encoding='latin1')
        statements=('TreeStreamEndFlag: Integer = -1;', 'if Level = TreeStreamEndFlag then Break;',
                    'Stream.Write(TreeStreamEndFlag, SizeOf(TreeStreamEndFlag));')
        require(all(s in source for s in statements) and mapped[2,'controls.treestreamendflag']=={a},
                'Different typed dock tree stream constant')
        reader='controls.tdocktree.loadfromstream'
        require([next(iter(mapped[1,reader])),next(iter(idr[reader]))]==basis['readers']
                and len(mapped[1,reader])==len(idr[reader])==1,'Different named dock stream reader')
        for image,at,owner,obs,rel in zip((compiled,native),(a,b),basis['readers'],basis['observations'],relocations):
            witness,=obs
            start=owner+witness['offset']
            raw=v.image_bytes(image,start,6)
            ins,=v.decode(raw,start)
            require(ins.mnemonic=='cmp' and any(op.type==X86_OP_MEM and op.mem.disp==at and op.size==4 for op in ins.operands)
                    and rel.get(ins.address+ins.disp_offset)==3 and ins.bytes[:ins.disp_offset].hex()==witness['opcode']
                    and v.image_bytes(image,at,4)==bytes.fromhex(basis['data'])==b'\xff'*4,
                    'Different relocated reader comparison or sentinel bytes')
    elif kind=='accepted_exact_setter_abi':
        name=basis['symbol']
        source=(project/'pascal-fast-tnt-112/TntStdCtrls.pas').read_text(encoding='latin1')
        require(mapped[1,name.casefold()]=={a} and 'FListBox := TAccessCustomListBox(Value);' in source
                and 'TTntListBoxStrings(FItems).ListBox := Self;' in source, 'Different TNT setter source witness')
        baseline=[r for item in existing_layers for r in item['functions'] if r['va']==b]
        old,=baseline
        code,raw=v.image_bytes(compiled,a,4),v.image_bytes(native,b,4)
        require(any(q['va']==b and q['ranges']==[[b,b+4]] for q in ledger['functions'])
                and code==raw==bytes.fromhex('89501cc3') and v.sha(raw)==basis['sha256']==old['baseline_sha256'],
                'Different accepted TNT field setter')
    elif kind=='source_immortal_ansistring':
        name=basis['name']
        source=(project/'pascal-vcl-142/ExtDlgs.pas').read_text(encoding='latin1')
        require(f"Name := '{name}';" in source,'Changed component name literal')
        encoded=name.encode('ascii')
        data=b'\xff'*4+len(encoded).to_bytes(4,'little')+encoded+b'\0'
        for image,addr,rel in zip((compiled,native),(a,b),relocations):
            require(v.image_bytes(image,addr-8,len(data))==data
                    and not any(addr-8<=item<addr-8+len(data) for item in rel),
                    'Changed complete immortal AnsiString')
    elif kind=='accepted_classes_rect_fresh_replay':
        path=basis['archive']
        prior,=(q for q in read(root/path)['functions'] if q['va']==b and q['symbol']=='Classes.Rect')
        x,y,len_types=basis['fixture']
        require(mapped[1,'classes.rect']=={a} and mapped[1,'types.rect']=={x} and
                v.image_bytes(compiled,x,len_types)==v.image_bytes(native,y,len_types)
                and any(q['va']==y and q['ranges']==[[y,y+len_types]] for q in ledger['functions']),
                'Different complete Types.Rect ABI or owner')
        require(any(q['va']==b and path in q['proof_sources'] for q in ledger['functions'])
                and {q['native_target'] for q in prior['patches'] if q['evidence']=='pinned_symbol_binding'}=={y},
                'Different accepted Classes.Rect helper')
        size=prior['size']
        code,raw=v.image_bytes(compiled,a,size),v.image_bytes(native,b,size)
        require(v.sha(code)==basis['compiled_sha256'] and v.sha(raw)==basis['native_sha256']==prior['native_sha256']
                and v.prove_body(code,a,compiled,raw,b,native,{x:y})==basis['patches'],
                'Complete accepted Classes.Rect replay differs')
    else:
        raise ValueError('Unknown typed witness: '+kind)




def verify_variant_manager(compiled,mapped,entries):
    """Re-establish the accepted manager delegates in the current stock source carrier."""
    require=helper.require
    abi=v.load('_variant_native_abi',exp/'fast-script-98af/native_abi.py')
    old=read(exp/'fast-script-98af/proof.json')
    companion=read(exp/'fast-script-98ag/proof.json')
    names={r['symbol'].replace('C3StockVariants','VariantView98af'):r['address'] for r in entries}
    reverse={r['address']:r['symbol'].replace('C3StockVariants.','VariantView98af.') for r in entries}
    imports=v.s.imports(compiled),v.s.imports(native)
    known,state=abi.runtime_storage(compiled,native,names,reverse,*imports)
    value=names['VariantView98af.CInvalidCustomVariantType']
    require(v.image_bytes(compiled,value,4)==v.image_bytes(native,0x8F2FEC,4)==b'\xff'*4,
            'Different typed invalid CustomVariantType sentinel')
    known[value]=0x8F2FEC

    def close(ca,va,archive,pairs,handlers=()):
        row,=(r for r in archive['functions'] if r['va']==va)
        size=row['size']
        code,raw=v.image_bytes(compiled,ca,size),v.image_bytes(native,va,size)
        require(v.sha(raw)==row['native_sha256'] and any(
            q['va']==va and q['ranges']==[[va,va+size]] for q in ledger['functions']),
            'Accepted variant helper owner or native bytes differ')
        patches=v.prove_body(code,ca,compiled,raw,va,native,pairs,finally_handlers=handlers)
        h=[a for a,b in pairs.items() if b in handlers]
        link=v.proof(dict(va=va,compiled_va=ca,size=size,compiled_sha256=v.sha(code),native_sha256=v.sha(raw),
                          patches=patches,profile='ordinary',instruction_sizes=[i.size for i in v.decode(code,ca)],
                          compiled_finally_handlers=h))
        require(v.replay_link(code,ca,compiled,va,link)==raw, 'Variant helper replay differs')
        known[ca]=va

    selected=mapped[1,'c3stockvariants.findcustomvarianttype']
    require(len(selected)==2 and idr['variants.findcustomvarianttype']=={0x4207C4,0x42087C},
            f"FindCustomVariantType MAP: {sorted(selected)} and {sorted(idr['variants.findcustomvarianttype'])}")
    pairs=dict(known)
    for label,b in (('Windows.EnterCriticalSection',0x40818C),('Windows.LeaveCriticalSection',0x408364),
                    ('System.@DynArrayLength',0x406B74),('System.@HandleFinally',batch.FINALLY)):
        a,=mapped[1,label.casefold()]
        if label.startswith('Windows.'):
            require(abi.import_identity(compiled,a,imports[0])==abi.import_identity(native,b,imports[1]),
                    'Different Windows critical-section API')
        else:
            require(any(r['symbol']==label and int(r['address'],16)==b for r in stock['matches']+stock['identities']),
                    'Different pinned Delphi intrinsic')
        pairs[a]=b
    close(min(selected),0x4207C4,old,pairs,(batch.FINALLY,))
    ca,=mapped[1,'c3stockvariants._varclear']
    close(ca,0x419AEC,old,known)

    cv,=mapped[1,'c3stockvariants.tcustomvarianttype.raisecasterror']
    ci,=mapped[1,'c3stockvariants.c3stockvariants']
    ni=0x420A7C
    require(v.image_bytes(compiled,ci+0x38,1)==v.image_bytes(native,ni+0x38,1)==b'\xba'
            and known[names['VariantView98af.ChangeAnyProc']]==v.s.ptr(native,ni+0x3f),
            'Different registered ChangeAny callback')
    cc,nc=(v.s.ptr(image,at+0x39) for image,at in ((compiled,ci),(native,ni)))
    require(cc in mapped[1,'c3stockvariants.varcasterror'],'Different VarCastError overload')
    close(cv,0x420744,companion,{cc:nc})
    return known




def verify_extra_witnesses(compiled, mapped, selection, known):
    scene=helper.source_check.vcl.scene
    imports=helper.import_thunks(compiled),helper.import_thunks(native)
    cr,nr=relocation_types(compiled),relocation_types(native)
    reports={}
    manager=None
    for item in selection['address_witnesses']:
        a,b,basis=item['compiled'],item['native'],item['witness']
        kind=basis['kind']
        if kind=='verified_variant_manager_abi_witness':
            if manager is None:
                manager=verify_variant_manager(compiled,mapped,selection['entries'])
            helper.require(manager.get(a)==b,'Variant manager binding differs')
        elif kind=='native_class_reference_cell':
            detail=scene.class_cell(compiled,a,native,b)
            helper.require(cr.get(a)==nr.get(b)==3 and detail and dict(detail,width=4)==basis
                           and detail['compiled_class']['instance_size']==detail['native_class']['instance_size'],
                           'A retained class cell or layout changed')
        elif kind=='same_import_thunk':
            identity=(basis['dll'].encode('ascii'),basis['symbol'].encode('ascii'))
            helper.require(imports[0](a)==imports[1](b)==identity,'Imported Windows API identity changed')
        elif kind=='accepted_exact_body_replayed_on_current_carrier':
            path=basis['archive']
            if path not in reports:
                reports[path]=read(root/path)
            at,owner=basis['compiled_owner'],basis['owner']
            row,=(row for row in reports[path]['functions'] if row['va']==owner
                   and row['compiled_va']==at and row['symbol']==basis['symbol'])
            helper.require(at in mapped[1,row['symbol'].casefold()] and any(
                q['va']==owner and path in q['proof_sources']
                and any(lo<=owner and owner+row['size']<=hi for lo,hi in q['ranges'])
                for q in ledger['functions']), 'Accepted binding owner or MAP changed')
            code=v.image_bytes(compiled,at,row['size'])
            raw=v.image_bytes(native,owner,row['size'])
            helper.require(v.sha(code)==basis['compiled_sha256']==row['compiled_sha256']
                           and v.sha(raw)==basis['native_sha256']==row['native_sha256'],
                           'Changed exact archived caller')
            replay=v.cases.replay if row.get('profile')=='dense_case' else v.replay_link
            helper.require(replay(code,at,compiled,owner,v.proof(row))==raw,'Archived resident caller replay differs')
            if 'offset' in basis:
                original,=(q for q in row['patches'] if q['offset']==basis['offset'])
                helper.require(original['evidence']=='pinned_symbol_binding' and
                               (a,b,basis.get('width'))==(original['compiled_target'],original['native_target'],
                                                         original['access_width']), 'Different full relocation witness')
            else:
                helper.require((a,b)==(at,owner),'Direct accepted body entry differs')
        else:
            verify_typed_witness(compiled,mapped,basis,a,b)
        known[a][b].append(basis)




def check_vmt_owner(compiled,mapped,target):
    require=helper.require
    from runtime_slots import slot
    basis=target['metadata_owner']
    metadata=read(v.D/'reference/delphi_metadata.json')
    require(metadata['input_sha256']==pins['binary_sha256'],'Changed native metadata input')
    name,ca,va=basis['class_name'],target['compiled_entry'],target['va']
    classes=[q for q in metadata['classes'] if q['vmt']==basis['native_vmt'] and q['name']==name
             and q['unit']==basis['unit'] and q['size']==basis['instance_size']]
    owner,=classes
    require(basis['kind']=='paired_virtual_slot' and basis['offset']>=0
            and [r['address'] for r in owner['virtual_methods'] if r['offset']==basis['offset']]==[va],
            'Different recorded Delphi virtual slot')
    for image,vt,entry in ((compiled,basis['compiled_vmt'],ca),(native,basis['native_vmt'],va)):
        actual,=v.s.base.meta.vmts(image,name)
        identity=helper.source_check.vcl.scene.class_identity(image,actual)
        require(actual==vt and identity and identity['instance_size']==basis['instance_size']
                and slot(image,vt+basis['offset'])==entry,'Different native or compiled class instance/slot')
    symbol,=target['names']
    require(mapped[1,symbol]=={ca} and idr[symbol] in (set(),{va}),'VMT evidence conflicts with MAP or IDR')
    idr[symbol].add(va)




def prove_carrier(slug, build, producer):
    selected=stable['carriers'][slug]
    if 'variant_seed' in selected:
        seed=selected['variant_seed']
        original=helper.layer_seed(manifest)
        for k in ('compiler','compiler_profile','compiler_sha256','library_directory','libraries','compiler_support'):
            helper.require(seed[k]==original[k],'Different pinned Delphi carrier compiler or library')
        needle=b'unit Variants;'
        snapshot=v.D/'reference/delphi7/Source/Rtl/Sys/Variants.pas'
        actual=v.D/'recovered'/slug/'C3StockVariants.pas'
        helper.require(snapshot.read_bytes().replace(needle,b'unit C3StockVariants;',1)==actual.read_bytes(),
                       'Variant source differs beyond the unit header')
    else:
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
    for target in selected['candidates']:
        if 'metadata_owner' in target:
            check_vmt_owner(c,mapped,target)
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
    verify_extra_witnesses(c,mapped,dict(selected,entries=entries),known)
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
                    ctor=source['declaration'].casefold().startswith('constructor ')
                    profile=candidate.get('profile','ordinary')
                    if profile=='dense_case':
                        code,cg,instructions,left=v.cases.bounded(c,ca,top,(hc,))
                        raw,ng,_,right=v.cases.bounded(native,va,native_top,(native_handler,))
                    else:
                        code,cg=batch.graph(helper,c,ca,top,hc,runs[0],ctor,nested)
                        raw,ng=batch.graph(helper,native,va,native_top,native_handler,runs[1],ctor,nested)
                        instructions=v.decode(code,ca)
                        left=address_fields(instructions,ca,c)
                        right=address_fields(v.decode(raw,va),va,native)
                    if len(code)!=len(raw):
                        raise batch.Refused('code_mismatch',f'{len(code)}/{len(raw)}')
                    size=len(raw)
                    end=va+size
                    if chunks and (chunks[0]['start']!=va or any(ch['end']>end for ch in chunks)):
                        raise batch.Refused('ownership',f'CFG extent {size} excludes a frozen slice')
                    if any(x<end and va<y for x,y,_ in owners) or any(x<end and va<y for x,y in installed):
                        raise batch.Refused('ownership','ledger overlap')
                    if any(k!=va and x<end and va<y for x,y,k in indexed):
                        raise batch.Refused('ownership','native index overlap')
                    # A complete byte-identical CFG also needs an independent native identity.
                    if idr[name]!={va} and (len(idr[name])!=len(mapped[1,name]) or sorted(idr[name]).index(va)!=sorted(mapped[1,name]).index(ca)):
                        raise batch.Refused('ambiguous_symbol','overload identities')
                    helper.require(size==candidate['size'] and native_top==candidate['native_top']
                                   and v.sha(code)==candidate['compiled_sha256']
                                   and v.sha(raw)==candidate['native_sha256'], 'Frozen extent or producer code differs')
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
                    if profile=='dense_case':
                        pairs,basis={},{}
                        ci,ni=helper.import_thunks(c),helper.import_thunks(native)
                        for a,b in zip(left,right):
                            if va<=b.target<end:
                                continue
                            symbol=smap.get(a.target,'').casefold()
                            if ci(a.target) and ci(a.target)==ni(b.target):
                                pairs[a.target]=b.target
                                basis[a.target]=dict(import_entry=[part.decode('ascii') for part in ci(a.target)])
                            elif mapped[1,symbol]=={a.target} and idr[symbol]=={b.target}:
                                pairs[a.target]=b.target
                                basis[a.target]=dict(map_and_idr=symbol)
                    else:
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
                        if profile=='dense_case':
                            patches,cg,ng=v.cases.prove(code,ca,c,raw,va,native,pairs,finally_handlers=(native_handler,))
                        else:
                            patches=v.prove_body(code,ca,c,raw,va,native,pairs,finally_handlers=(native_handler,))
                    except LinkFailure as error:
                        if 'unresolved_address_identity' in str(error):
                            misses.append(dict(name=name,compiled_va=ca,size=size,why='open_address',fields=opened,
                                               detail=str(error),native_top=native_top))
                            continue
                        raise
                    row=dict(va=va,compiled_va=ca,symbol=smap[ca],profile=profile,
                             size=size,indexed_bytes=sum(ch['end']-ch['start'] for ch in chunks),native_chunks=chunks,
                             code=code.hex(),native=raw.hex(),compiled_sha256=v.sha(code),native_sha256=v.sha(raw),
                             graph=cg,native_graph=ng,instruction_sizes=[i.size for i in instructions],
                             patches=patches,source=dict(source,path=unit_names[unit].as_posix()),bindings=basis,
                             compiled_finally_handlers=[hc] if any(p['native_target']==native_handler for p in patches) else [],
                             native_top=native_top,map_unique=len(mapped[1,name])==1,
                             status='full_pascal_exact',outside_index_bytes=size-sum(ch['end']-ch['start'] for ch in chunks))
                    replay=v.cases.replay if profile=='dense_case' else v.replay_link
                    if replay(code,ca,c,va,v.proof(row))!=raw:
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
    helper.require(not failures and len(rows)==len(selected['candidates']), 'Selected proofs failed: '+str(failures))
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


def verify(work,install,producer_root=None):
    if producer_root:
        helper.require(install, 'An archived producer may only finish the initial installation')
        helper.require(sha256((root/'recovery/accepted.json').read_bytes()).hexdigest()==stable['ledger_sha256']
                       and sha256((v.D/'recovered/project-manifest.json').read_bytes()).hexdigest()==stable['manifest_sha256'],
                       'Offline ownership snapshot does not match installation base')
    layers,rows=[],[]
    files=set()
    for slug in stable['carriers']:
        folder=stable['carriers'][slug]['folder']
        layer,selected=prove_carrier(slug,work/folder,producer_root/folder if producer_root else None)
        layers.append(layer)
        rows.extend(selected)
        files.update(v.D/'recovered'/q['path'] for q in layer['sources'])
    intervals=sorted((r['va'],r['va']+r['size']) for r in rows)
    helper.require(all(b<=c for (_,b),(c,_) in zip(intervals,intervals[1:])), 'Duplicate installation credit')
    total=sum(r['size'] for r in rows)
    indexed_total=sum(r['indexed_bytes'] for r in rows)
    report=dict(module=home.name,accepted_count=len(rows),functions=rows,full_native_bytes=total,
                indexed_bytes=indexed_total,outside_index_bytes=total-indexed_total,
                sources={q['path']:q['sha256'] for layer in layers for q in layer['sources']},
                pins={key:value for key,value in pins.items() if key!='manifest_sha256'},
                source_edit_completed=False,runtime_tested=False)
    files.update((Path(__file__),home/'cases.json',home/'screening.json',exp/'delphi-file-dialog-20261120/verify.py',
                  exp/'rtl-probe123-batch-20261120/verify.py',exp/'synedit-module-20261120/finally_bounds.py',
                  v.D/'reference/library_matches.json',v.D/'reference/delphi_metadata.json',
                  v.D/'reference/delphi7/Source/Rtl/Sys/Variants.pas',exp/'fast-script-98af/native_abi.py',
                  exp/'fast-script-98af/proof.json',exp/'fast-script-98ag/proof.json',v.D/'toolchain/c3/d7_case_link.py',
                  Path(helper.source_check.vcl.scene.__file__),*maps))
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
    parser.add_argument('--install',action='store_true')
    parser.add_argument('--work',type=Path)
    parser.add_argument('--producer',type=Path)
    args=parser.parse_args()
    if args.work:
        verify(args.work.resolve(),args.install,args.producer)
    else:
        with tempfile.TemporaryDirectory(prefix='d7offline-') as work:
            verify(Path(work),args.install,args.producer)
