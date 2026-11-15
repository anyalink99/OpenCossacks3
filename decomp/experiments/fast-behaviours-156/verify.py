"""Fresh original GLScene method proof with typed native fields and import ABI."""
import argparse
import copy
import importlib.util
import json
from pathlib import Path
import re
import shutil
import sys
import tempfile

if sys.flags.optimize:
    raise RuntimeError('Assertions required for exact behaviours156 proof')

EXP=Path(__file__).resolve().parent
D=EXP.parents[1]
ROOT=D.parent
MODULE='fast-behaviours-156'
UNIT='pascal-glscene-behaviours-156'
HISTORY='pascal-glscene-scene/svn-2004-06-30-GLScene'
ENTRY='BehaviourProbe156'

def load(name,path):
    spec=importlib.util.spec_from_file_location(name,path)
    module=importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module

prior=load('_behaviour156_base',D/'experiments/synedit-78/build.py')
ctor=load('_behaviour156_ctor',D/'experiments/glscene-lifecycle-20261025/constructor_bounds.py')
from address_link import decode, image_bytes, prove_body, relocation_types, replay_link, sha
from graph_link import code_symbols
from capstone.x86_const import X86_OP_MEM, X86_REG_EBP

def read(path):
    return json.loads(path.read_bytes())

def encode(value):
    return (json.dumps(value,indent=2,sort_keys=True)+'\n').encode()

def sources():
    recovered=D/'recovered'
    roots=[recovered/UNIT,recovered/HISTORY]
    return {p.relative_to(recovered).as_posix():sha(p.read_bytes()) for root in roots
            for p in sorted(root.iterdir()) if p.suffix.lower() in ('.pas','.inc','.res','.dpr')}

def input_hashes():
    old=read(D/'experiments/synedit-78/inputs-sha256.json')
    paths={D/q for q in old if q.startswith(('toolchain/','experiments/'))}
    paths.update(D/'recovered'/p for p in sources())
    paths.update({EXP/q for q in ('verify.py','selection.json','native-identities.map','.gitattributes')})
    paths.update(D/p for p in ('experiments/synedit-78/build.py','experiments/glscene-lifecycle-20261025/constructor_bounds.py',
                             'reference/delphi_metadata.json',f'recovered/{UNIT}/upstream.json'))
    return {p.relative_to(D).as_posix():sha(p.read_bytes()) for p in sorted(paths)}

def ownership(rows,index,manifest):
    ranges=sorted((q['va'],q['va']+q['size']) for q in rows)
    assert all(b<=c for (a,b),(c,d) in zip(ranges,ranges[1:]))
    vas={a for a,b in ranges}
    def overlaps(a,b):
        return any(a<hi and lo<b for lo,hi in ranges)
    for va,owner in index['ranges'].items():
        if int(va) not in vas:
            assert not any(overlaps(q['start'],q['end']) for q in owner['chunks'])
    for layer in [manifest['pascal'],*manifest['pascal_layers']]:
        if layer.get('module')!=MODULE:
            assert not any(overlaps(q['va'],q['va']+q['size']) for q in layer.get('functions',[]))
    for q in read(ROOT/'recovery/accepted.json')['functions']:
        if q['va'] in vas:
            assert 'decomp/experiments/fast-behaviours-156/proof.json' in q['proof_sources']
        else:
            assert not any(overlaps(a,b) for a,b in q['ranges'])

def bodies_from_original():
    root=D/'recovered'/UNIT
    for filename,info in read(root/'upstream.json')['files'].items():
        path=root/filename
        assert sha(path.read_bytes())==info['sha256'] and path.stat().st_size==info['size']
    return {name:(root/(name+'.pas')).read_text(encoding='latin1')
            for name in ('GLImposter','GLBehaviours')}

def original_method(sources,symbol):
    unit,name=symbol.split('.',1)
    text=re.split(r'(?im)^implementation\s*$',sources[unit],maxsplit=1)[1]
    decl,=[m for m in re.finditer(r'(?im)^[ \t]*(?:class\s+)?(?:procedure|function|constructor)\s+'+re.escape(name)+r'(?=[ (;])',text)]
    next_decl=re.search(r'(?im)^[ \t]*(?:procedure|function|constructor|destructor)\s+',text[decl.end():])
    end=decl.end()+next_decl.start() if next_decl else len(text)
    body=text[decl.start():end]
    assert not re.search(r'(?im)^\s*asm\s*$',body)
    assert re.search(r'\bbegin\b',body,re.I)
    return body

def class_pair(c,n,catalog,compiled_name,native_name,*,same_extent=True):
    cv,=prior.base.meta.vmts(c,compiled_name)
    nv,=prior.base.meta.vmts(n,native_name)
    entry,=[q for q in catalog if q['name']==native_name]
    assert entry['vmt']==nv and prior.ptr(n,nv-40)==entry['size']
    extent=prior.ptr(c,cv-40)
    if same_extent:
        assert extent==entry['size']
    return cv,nv,entry,extent


def edge(c,n,names,identities,catalog,owners,term):
    kind=term['kind']
    right=term['native_va']
    if kind=='vmt_self_cell':
        left_vmt,right_vmt,_,_=class_pair(c,n,catalog,term['compiled_class'],term['native_class'],same_extent=False)
        left=left_vmt-76
        assert right==right_vmt-76
        for image,cell,vmt in ((c,left,left_vmt),(n,right,right_vmt)):
            assert relocation_types(image)[cell]==3 and prior.ptr(image,cell)==vmt
        return left,right
    symbol=term['symbol']
    left=names[symbol]
    if kind=='named':
        assert symbol.lower() in identities[right]
    else:
        assert kind=='selected_body' and owners[right]==symbol
    return left,right


def property_field(entry,name,offset,type_name):
    prop,=[q for q in entry['properties'] if q['name']==name]
    assert prop['get']==dict(kind='Field',value=offset) and prop['type']==type_name
    return prop


def slot(image,vmt,offset):
    assert relocation_types(image)[vmt+offset]==3
    return prior.ptr(image,vmt+offset)


def fields(n,raw,va,symbol,source,catalog,c):
    unit,owner,method=symbol.split('.')
    native_owner=owner.replace('TGL','TOSW',1)
    cv,nv,entry,extent=class_pair(c,n,catalog,owner,native_owner)
    inst=decode(raw,va)
    accesses={(o.mem.disp,o.size) for q in inst for o in q.operands
              if o.type==X86_OP_MEM and o.mem.base and o.mem.base!=X86_REG_EBP}
    proof=dict(class_name=native_owner,native_extent=extent,field_accesses=sorted(accesses))
    if owner=='TGLDamping':
        assert entry['parent_name']=='TOSWUpdateAbleObject' and extent==36
        for prop,offset in (('Constant',24),('Linear',28),('Quadratic',32)):
            assert 'F'+prop in source
            property_field(entry,prop,offset,'Single')
        actual={(o.mem.disp,o.size) for q in inst for o in q.operands if o.type==X86_OP_MEM}
        assert {(24,4),(28,4),(32,4)}<=actual
        return proof
    if owner=='TGLBInertia':
        pos={'FriendlyName':32,'FriendlyDescription':36}[method]
        assert slot(n,nv,pos)==va and accesses==set()
        return dict(proof,native_virtual_slot=pos)
    if owner=='TGLStaticImposterBuilderCorona':
        assert extent==24 and entry['parent_name']=='TCollectionItem'
        sample=property_field(entry,'Samples',12,'Integer')
        assert sample['set']==dict(kind='Static',value=va)
        assert accesses=={(0,4),(4,4),(12,4),(40,4)} and 'FSamples' in source
        return dict(proof,property=sample,collection_owner_offset=4)
    assert owner=='TGLStaticImposterBuilderCoronas' and extent==32 and entry['parent_name']=='TOwnedCollection'
    if method in ('Update','NotifyChange','EndUpdate'):
        pos={'Update':28,'NotifyChange':40,'EndUpdate':36}[method]
        assert slot(n,nv,pos)==va
        proof['native_virtual_slot']=pos
    if method=='CoronaForElevationTangent':
        managed,=entry['managed_fields']
        assert managed['offset']==28
        t=prior.ptr(n,managed['type_ref'])
        header=image_bytes(n,t,2)
        assert header[0]==17 and prior.ptr(n,t+2+header[1])==12
        assert (28,4) in accesses and 'FCoronaTangentLookup' in source
        proof['dynamic_array']=dict(offset=28,element_stride=12,native_type_info=t)
    if method in ('SampleCount','PrepareSampleBaseIndices'):
        _,_,sample_owner,_=class_pair(c,n,catalog,'TGLStaticImposterBuilderCorona','TOSWStaticImposterBuilderCorona')
        property_field(sample_owner,'Samples',12,'Integer')
        assert (12,4) in accesses
        if method=='PrepareSampleBaseIndices':
            assert (20,4) in accesses and 'FSampleBaseIndex' in source
    return proof

def link_proof(row):
    keys=('compiled_va','size','compiled_sha256','native_sha256','instruction_sizes','patches','compiled_finally_handlers')
    return dict(schema=1,native_va=row['va'],**{k:row[k] for k in keys})

def produce():
    n,index,manifest,pins=prior.base.p.inputs()
    cfg=prior.settings(manifest)
    cfg.update(source_directory=UNIT,unit_directories=[HISTORY],entry_point=ENTRY+'.dpr',output_image=ENTRY+'.dll')
    original=bodies_from_original()
    identities={}
    for name,va in re.findall(r'^ 0001:[0-9A-Fa-f]{8} (.*?)_([0-9A-Fa-f]{8})$',(EXP/'native-identities.map').read_text(),re.M):
        identities.setdefault(int(va,16),set()).add(name.lower())
    selected=read(EXP/'selection.json')['selected']
    selected_owners={q['va']:q['symbol'] for q in selected}
    meta=read(D/'reference/delphi_metadata.json')
    assert meta['input_sha256']==sha(n.__data__)
    rows=[]
    with tempfile.TemporaryDirectory(prefix='c3-behaviours156-') as directory:
        out=Path(directory)
        for name in (UNIT,HISTORY):
            shutil.copytree(D/'recovered'/name,out/name,ignore=shutil.ignore_patterns('build','__pycache__','*.dcu','*.drc'))
        c=prior.base.carrier_compile.compile_carrier(out,cfg)
        work=out/UNIT
        txt=(work/'build'/f'{ENTRY}.map').read_text()
        entries=prior.base.b.b.b.map_entries(txt,c)
        names={q['symbol']:q['address'] for q in entries}
        # Integer argument is in EDX for this Longint overload. The Int64
        # overload instead loads its argument from the stack.
        writer='Classes.TWriter.WriteInteger'
        longint_prefix=bytes.fromhex('53518914248bd8833c24807c20833c247f7f1ab2')
        overloads={q['address'] for q in entries if q['symbol']==writer}
        assert len(overloads)==2
        names[writer],=[addr for addr in overloads if image_bytes(c,addr,len(longint_prefix))==longint_prefix]
        assert image_bytes(n,0x42C238,len(longint_prefix))==longint_prefix
        for spec in selected:
            symbol,va=spec['symbol'],spec['va']
            owner,=identities[va]
            native_unit={'GLImposter':'OSWImposter','GLBehaviours':'OSWBehaviours'}[symbol.split('.')[0]]
            assert owner.startswith(native_unit.lower()+'.')
            if '.sub_' not in owner:
                assert owner==(native_unit+'.'+symbol.split('.',1)[1].replace('TGL','TOSW',1)).lower()
            unit=symbol.split('.')[0]
            occurrences={x['address'] for x in entries if x['symbol']==symbol}
            at,=occurrences
            symbols=code_symbols(txt,c,unit,allow_methods=True)
            compiled_upper=symbols[at]['upper_bound']
            body=original_method(original,symbol)
            bindings={}
            for term in spec['edges']:
                left,right=edge(c,n,names,identities,meta['classes'],selected_owners,term)
                assert left not in bindings or bindings[left]==right
                bindings[left]=right
            if spec['profile']=='constructor':
                pairs=ctor.runtime_pairs(txt,c,n,D)
                code,cg=ctor.constructor_body(c,at,compiled_upper,tuple(v[0] for v in pairs.values()))
                raw,ng=ctor.constructor_body(n,va,spec['native_upper'],tuple(v[1] for v in pairs.values()))
            else:
                assert spec['profile']=='ordinary'
                code,cg=prior.managed.bounded(c,at,compiled_upper,names['System.@HandleFinally'])
                raw,ng=prior.managed.bounded(n,va,spec['native_upper'],0x404D1C)
                assert not cg['frames'] and not ng['frames']
            assert len(raw)==len(code)==spec['size']
            layout=fields(n,raw,va,symbol,body,meta['classes'],c)
            patches=prove_body(code,at,c,raw,va,n,bindings)
            chunks=index['ranges'][str(va)]['chunks']
            assert chunks==spec['chunks']==[dict(start=va,end=va+len(raw))]
            row=dict(spec,compiled_va=at,compiled_upper=compiled_upper,name=symbol.split('.',1)[1],map_symbol=symbol,unit=unit,
                     code=code.hex(),native=raw.hex(),graph=cg,native_graph=ng,patches=patches,
                     indexed_bytes=len(raw),outside_index_bytes=0,compiled_sha256=sha(code),native_sha256=sha(raw),
                     instruction_sizes=[q.size for q in decode(code,at)],compiled_finally_handlers=[],
                     native_chunks=chunks,status='full_pascal_exact',borrowed_layout=layout)
            assert replay_link(code,at,c,va,link_proof(row))==raw
            rows.append(row)
        ownership(rows,index,manifest)
        assert len(rows)==14 and sum(q['indexed_bytes'] for q in rows)==856
        report=dict(schema=1,module=MODULE,functions=rows,sources=sources(),accepted_count=14,indexed_bytes=856,
                    full_native_bytes=856,outside_index_bytes=0,pins={k:v for k,v in pins.items() if k!='manifest_sha256'},
                    source_edit_completed=False,runtime_tested=False)
        saved=ROOT/'.local/fast-behaviours-156'
        saved.mkdir(exist_ok=True)
        archive=Path(tempfile.mkdtemp(prefix='proof-',dir=saved))
        shutil.copytree(work,archive/UNIT)
        (archive/'proof.json').write_bytes(encode(report))
        return read(archive/'proof.json'),n,manifest

def install(report,n,manifest,write):
    functions=[dict(name=q['name'],map_symbol=q['symbol'],unit=q['unit'],va=q['va'],size=q['size'],
                    indexed_bytes=q['indexed_bytes'],file_offset=n.get_offset_from_rva(q['va']-manifest['image_base']),
                    baseline_sha256=q['native_sha256'],instructions=len(q['instruction_sizes']),link_proof=link_proof(q))
               for q in report['functions']]
    layer=dict(copy.deepcopy(manifest['pascal']),module=MODULE,origin='recovered_pascal',
               compiler_profile=prior.base.carrier_compile.PROFILE,source_directory=UNIT,unit_directories=[HISTORY],
               entry_point=ENTRY+'.dpr',output_image=ENTRY+'.dll',
               sources=[dict(path=path,sha256=hash) for path,hash in sorted(report['sources'].items())],
               functions=functions,claim='14 original GLScene imposter corona and damping Pascal methods with 856 indexed bytes')
    layer.pop('skipped',None)
    old=[q for q in manifest['pascal_layers'] if q.get('module')==MODULE]
    if write:
        assert not old
        manifest['pascal_layers'].append(layer)
        (D/'recovered/project.json').write_bytes((json.dumps(manifest,indent=2)+'\n').encode())
    else:
        assert old==[layer]

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--freeze',action='store_true')
    parser.add_argument('--install',action='store_true')
    args=parser.parse_args()
    hashes=input_hashes()
    if not args.freeze:
        assert read(EXP/'inputs-sha256.json')==hashes
    report,n,manifest=produce()
    assert input_hashes()==hashes
    install(report,n,manifest,args.install)
    if args.freeze:
        assert not (EXP/'proof.json').exists()
        (EXP/'proof.json').write_bytes(encode(report))
        (EXP/'inputs-sha256.json').write_bytes(encode(hashes))
    else:
        assert read(EXP/'proof.json')==report
    print(json.dumps(dict(passed=True,matched_count=14,indexed_bytes=856)),flush=True)

if __name__=='__main__':
    main()
