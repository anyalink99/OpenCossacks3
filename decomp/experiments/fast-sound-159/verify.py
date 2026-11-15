"""Fresh original GLScene sound proof with typed fields and WinMM callback ABI."""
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
    raise RuntimeError('Assertions required for exact sound159 proof')

EXP=Path(__file__).resolve().parent
D=EXP.parents[1]
ROOT=D.parent
MODULE='fast-sound-159'
UNIT='pascal-glscene-sound-159'
HISTORY='pascal-glscene-scene/svn-2004-06-30-GLScene'
ENTRY='SoundProbe159'

def load(name,path):
    spec=importlib.util.spec_from_file_location(name,path)
    module=importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module

prior=load('_sound159_base',D/'experiments/synedit-78/build.py')
ctor=load('_sound159_ctor',D/'experiments/glscene-lifecycle-20261025/constructor_bounds.py')
from address_link import decode, image_bytes, prove_body, relocation_types, replay_link, sha
from graph_link import code_symbols
from capstone.x86_const import X86_OP_MEM, X86_REG_EBP, X86_REG_ESP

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
            assert 'decomp/experiments/fast-sound-159/proof.json' in q['proof_sources']
        else:
            assert not any(overlaps(a,b) for a,b in q['ranges'])

def bodies_from_original():
    root=D/'recovered'/UNIT
    for filename,info in read(root/'upstream.json')['files'].items():
        path=root/filename
        assert sha(path.read_bytes())==info['sha256'] and path.stat().st_size==info['size']
    return {name:(root/(name+'.pas')).read_text(encoding='latin1')
            for name in ('GLSound','GLSoundFileObjects')}

def original_method(sources,symbol):
    unit,name=symbol.split('.',1)
    text=re.split(r'(?im)^implementation\s*$',sources[unit],maxsplit=1)[1]
    declarations=[m for m in re.finditer(r'(?im)^[ \t]*(?:class\s+)?(?:procedure|function|constructor)\s+'+re.escape(name)+r'(?=[ (;])',text)]
    if symbol=='GLSoundFileObjects.PlayOnWaveOut':
        declarations=[m for m in declarations if m.group().lower().startswith('procedure ')]
    decl,=declarations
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


def property_field(entry,name,offset,type_name):
    prop,=[q for q in entry['properties'] if q['name']==name]
    assert prop['get']==dict(kind='Field',value=offset) and prop['type']==type_name
    return prop


def slot(image,vmt,offset):
    assert relocation_types(image)[vmt+offset]==3
    return prior.ptr(image,vmt+offset)


def winmm(c,n,names,symbol,right):
    left=names[symbol]
    for image,addr in ((c,left),(n,right)):
        thunk=image_bytes(image,addr,6)
        assert thunk[:2]==b'\xff\x25' and relocation_types(image)[addr+2]==3
        assert prior.imports(image)[int.from_bytes(thunk[2:],'little')]==('winmm.dll',symbol.split('.')[1])
    return left,right


def bindings_for(c,n,names,identities,catalog,owners,symbol,source):
    result={}
    def named(*terms):
        for label,addr in terms:
            assert label.lower() in identities[addr]
            result[names[label]]=addr
    def selected_body(addr):
        result[names[owners[addr]]]=addr
    method=symbol.split('.')[-1]
    if method=='Create':
        named(('System.@ClassCreate',0x4048ec),('System.@AfterConstruction',0x404944))
    if 'TGLSoundSampling.Create' in symbol:
        named(('System.TObject.Create',0x404544))
    if 'TGLSoundSamples.Create' in symbol:
        named(('Classes.TCollection.Create',0x425bd4))
        cv,nv,entry,extent=class_pair(c,n,catalog,'TGLSoundSample','TOSWSoundSample',same_extent=False)
        assert entry['parent_name']=='TCollectionItem' and extent==20 and entry['size']==72
        assert 'inherited Create(TGLSoundSample)' in source
        for image,vmt in ((c,cv),(n,nv)):
            assert relocation_types(image)[vmt-76]==3 and prior.ptr(image,vmt-76)==vmt
        result[cv-76]=nv-76
    if method=='GetItems':
        named(('Classes.TCollection.GetItem',0x425de4))
    if method=='GetByName':
        named(('Classes.TCollection.GetCount',0x425ddc),('SysUtils.CompareText',0x40bddc))
        selected_body(0x514ce0)
    if method in ('FriendlyName','FriendlyDescription'):
        named(('System.@LStrAsg',0x405454))
    if method=='WaveFormat':
        selected_body(0x513120)
    if method=='PlayOnWaveOut':
        selected_body(0x51313c)
        for label,addr in (('waveOutOpen',0x512978),('waveOutPrepareHeader',0x512980),('waveOutWrite',0x512988)):
            left,right=winmm(c,n,names,'MMSystem.'+label,addr)
            result[left]=right
        callback=names['GLSoundFileObjects._waveOutCallBack']
        native_callback=0x512fcc
        imports=dict([winmm(c,n,names,'MMSystem.waveOutClose',0x512970)])
        cc,cg=prior.managed.bounded(c,callback,names['GLSoundFileObjects.PlayOnWaveOut'],names['System.@HandleFinally'])
        nc,ng=prior.managed.bounded(n,native_callback,0x512fe8,0x404d1c)
        assert cc.endswith(b'\xc2\x14\x00') and nc.endswith(b'\xc2\x14\x00')
        assert not cg['frames'] and not ng['frames'] and len(nc)==25
        prove_body(cc,callback,c,nc,native_callback,n,imports)
        result[callback]=native_callback
    if 'TGLSoundFile.Create' in symbol:
        cv,nv,_,extent=class_pair(c,n,catalog,'TDataFile','TDataFile')
        parent='ApplicationFileIO.TDataFile.Create'
        assert extent==12 and slot(c,cv,12)==names[parent] and slot(n,nv,12)==0x4c3d2c
        assert '_unit' not in identities[0x4c3d2c] and 'oswapplicationfileio.sub_004c3d2c' in identities[0x4c3d2c]
        result[names[parent]]=0x4c3d2c
        cv,nv,_,extent=class_pair(c,n,catalog,'TGLSoundSampling','TOSWSoundSampling')
        assert extent==20 and 'FSampling:=TGLSoundSampling.Create(Self)' in source
        for image,vmt in ((c,cv),(n,nv)):
            assert relocation_types(image)[vmt-76]==3 and prior.ptr(image,vmt-76)==vmt
        result[cv-76]=nv-76
        selected_body(0x513064)
    return result


def fields(n,raw,va,symbol,source,catalog,c):
    if symbol=='GLSoundFileObjects.PlayOnWaveOut':
        assert all(x in source for x in ('wfx : TWaveFormatEx','wh : wavehdr','CALLBACK_FUNCTION'))
        return dict(parameters='PCM pointer, byte length, sampling object',callback='WinMM stdcall with five DWORD arguments')
    _,owner,method=symbol.split('.')
    native_owner=owner.replace('TGL','TOSW',1)
    cv,nv,entry,extent=class_pair(c,n,catalog,owner,native_owner,same_extent=owner!='TGLBSoundEmitter')
    inst=decode(raw,va)
    accesses={(o.mem.disp,o.size) for q in inst for o in q.operands
              if o.type==X86_OP_MEM and o.mem.base and o.mem.base not in (X86_REG_EBP,X86_REG_ESP)}
    evidence=dict(class_name=native_owner,native_extent=entry['size'],compiled_extent=extent,field_accesses=sorted(accesses))
    if owner=='TGLSoundSampling':
        assert entry['parent_name']=='TPersistent' and extent==20
        props=[property_field(entry,p,o,'Integer') for p,o in (('Frequency',8),('NbChannels',12),('BitsPerSample',16))]
        assert all((p['get']['value'],4) in accesses or (p['get']['value'],2) in accesses
                   for p in props if p['name'] in source)
        evidence['sampling_fields']=props
    elif owner=='TGLSoundSamples' and method=='GetByName':
        _,_,item,_=class_pair(c,n,catalog,'TGLSoundSample','TOSWSoundSample',same_extent=False)
        evidence['name_field']=property_field(item,'Name',12,'String')
        assert (12,4) in accesses and 'Items[i].Name' in source
    elif owner=='TGLSoundLibrary':
        prop=property_field(entry,'Samples',48,'TOSWSoundSamples')
        assert prop['set']==dict(kind='Static',value=va)
        assert (48,4) in accesses and 'FSamples.Assign(val)' in source
        evidence['samples_field']=prop
    elif owner=='TGLBSoundEmitter':
        pos={'FriendlyName':32,'FriendlyDescription':36}[method]
        assert slot(n,nv,pos)==va and not accesses
        evidence['native_virtual_slot']=pos
    elif owner=='TGLSoundFile':
        assert extent==16 and entry['parent_name']=='TDataFile'
        assert (12,4) in accesses and slot(n,nv,12)==va
    return evidence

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
    with tempfile.TemporaryDirectory(prefix='c3-sound159-') as directory:
        out=Path(directory)
        for name in (UNIT,HISTORY):
            shutil.copytree(D/'recovered'/name,out/name,ignore=shutil.ignore_patterns('build','__pycache__','*.dcu','*.drc'))
        c=prior.base.carrier_compile.compile_carrier(out,cfg)
        work=out/UNIT
        txt=(work/'build'/f'{ENTRY}.map').read_text()
        entries=prior.base.b.b.b.map_entries(txt,c)
        names={q['symbol']:q['address'] for q in entries}
        for spec in selected:
            symbol,va=spec['symbol'],spec['va']
            owner,=identities[va]
            native_unit={'GLSound':'OSWSound','GLSoundFileObjects':'OSWSoundFileObjects'}[symbol.split('.')[0]]
            assert owner.startswith(native_unit.lower()+'.')
            if '.sub_' not in owner:
                assert owner==(native_unit+'.'+symbol.split('.',1)[1].replace('TGL','TOSW',1)).lower()
            unit=symbol.split('.')[0]
            occurrences={x['address'] for x in entries if x['symbol']==symbol}
            at,=occurrences
            symbols=code_symbols(txt,c,unit,allow_methods=True)
            compiled_upper=symbols[at]['upper_bound']
            body=original_method(original,symbol)
            bindings=bindings_for(c,n,names,identities,meta['classes'],selected_owners,symbol,body)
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
            assert chunks==[dict(start=va,end=va+len(raw))]
            row=dict(spec,compiled_va=at,compiled_upper=compiled_upper,name=symbol.split('.',1)[1],map_symbol=symbol,unit=unit,
                     code=code.hex(),native=raw.hex(),graph=cg,native_graph=ng,patches=patches,
                     indexed_bytes=len(raw),outside_index_bytes=0,compiled_sha256=sha(code),native_sha256=sha(raw),
                     instruction_sizes=[q.size for q in decode(code,at)],compiled_finally_handlers=[],
                     native_chunks=chunks,status='full_pascal_exact',borrowed_layout=layout)
            assert replay_link(code,at,c,va,link_proof(row))==raw
            rows.append(row)
        ownership(rows,index,manifest)
        assert len(rows)==12 and sum(q['indexed_bytes'] for q in rows)==562
        report=dict(schema=1,module=MODULE,functions=rows,sources=sources(),accepted_count=12,indexed_bytes=562,
                    full_native_bytes=562,outside_index_bytes=0,pins={k:v for k,v in pins.items() if k!='manifest_sha256'},
                    source_edit_completed=False,runtime_tested=False)
        saved=ROOT/'.local/fast-sound-159'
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
               functions=functions,claim='12 original GLScene sound Pascal methods with 562 indexed bytes')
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
    print(json.dumps(dict(passed=True,matched_count=12,indexed_bytes=562)),flush=True)

if __name__=='__main__':
    main()
