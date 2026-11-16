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
    raise RuntimeError('Assertions required for exact effects153 proof')

EXP=Path(__file__).resolve().parent
D=EXP.parents[1]
ROOT=D.parent
MODULE='fast-effects-153'
UNIT='pascal-glscene-effects-153'
HISTORY='pascal-glscene-scene/svn-2004-06-30-GLScene'
ENTRY='EffectsProbe153'

def load(name,path):
    spec=importlib.util.spec_from_file_location(name,path)
    module=importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module

prior=load('_fx153_base',D/'experiments/synedit-78/build.py')
from address_link import decode, image_bytes, prove_body, relocation_types, replay_link, sha
from graph_link import code_symbols
from capstone.x86_const import X86_OP_MEM, X86_REG_ESI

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
    paths.update(D/p for p in ('experiments/synedit-78/build.py','experiments/3ds-import-49/contracts.py',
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
            assert 'decomp/experiments/fast-effects-153/proof.json' in q['proof_sources']
        else:
            assert not any(overlaps(a,b) for a,b in q['ranges'])

def bodies_from_original():
    root=D/'recovered'/UNIT
    for filename,info in read(root/'upstream.json')['files'].items():
        path=root/filename
        assert sha(path.read_bytes())==info['sha256'] and path.stat().st_size==info['size']
    return {name:(root/(name+'.pas')).read_text(encoding='latin1')
            for name in ('GLFireFX','GLParticleFX','GLSpaceText')}

def original_method(sources,symbol):
    unit,name=symbol.split('.',1)
    text=re.split(r'(?im)^implementation\s*$',sources[unit],maxsplit=1)[1]
    decl,=[m for m in re.finditer(r'(?im)^[ \t]*procedure\s+'+re.escape(name)+r'(?=[ (;])',text)]
    next_decl=re.search(r'(?im)^[ \t]*(?:procedure|function|constructor|destructor)\s+',text[decl.end():])
    end=decl.end()+next_decl.start() if next_decl else len(text)
    body=text[decl.start():end]
    assert not re.search(r'(?im)^\s*asm\s*$',body)
    assert re.search(r'\bbegin\b',body,re.I)
    return body

def gl_import(c,n,names,term):
    symbol=term['symbol']
    at=names[symbol]
    va=term['native_va']
    assert at==term['compiled_va'] and symbol.startswith('OpenGL1x.')
    identities=[]
    for pe,addr in ((c,at),(n,va)):
        code=image_bytes(pe,addr,6)
        assert code[:2]==b'\xff\x25' and relocation_types(pe).get(addr+2)==3
        identities.append(prior.imports(pe)[int.from_bytes(code[2:],'little')])
    assert identities==[('opengl32.dll',symbol.split('.')[1])]*2
    return at,va

def zero_vector(c,n,names,term):
    at,va=term['compiled_cell'],term['native_cell']
    assert va==0x8FC308 and relocation_types(c).get(at)==relocation_types(n).get(va)==3
    cv,nv=prior.ptr(c,at),prior.ptr(n,va)
    assert cv==names['VectorGeometry.NullVector'] and nv==0x8F4A98
    assert image_bytes(c,cv,12)==image_bytes(n,nv,12)==bytes(12)
    historical=D/'experiments/3ds-import-49/contracts.py'
    assert '0x8fc308,0x8f4a98,12' in historical.read_text()
    vector=(D/'recovered'/HISTORY/'VectorGeometry.pas').read_text(encoding='latin1')
    assert re.search(r'NullVector\s*:\s*TAffineVector\s*=\s*\(0, 0, 0\)',vector)
    return at,va

def fields(n,raw,va,symbol,source,metadata,compiled):
    instructions=decode(raw,va)
    if symbol.endswith('AffParticle3d'):
        owner,=[q for q in metadata if q['name']=='TOSWFireFXManager' and q['unit']=='OSWFireFX']
        assert owner['size']==152
        chosen={q['name']:q for q in owner['properties'] if q['name'] in ('ParticleSize','FireEvaporation')}
        assert {key:(x['get']['kind'],x['get']['value'],x['type']) for key,x in chosen.items()}=={
               'ParticleSize':('Field',0x4c,'Single'),'FireEvaporation':('Field',0x54,'Single')}
        assert 'FParticleSize' in source and 'FFireEvaporation' in source
        setup,=[i for i,q in enumerate(instructions) if q.bytes==b'\x8b\xf0']
        assert setup==11
        reads={(op.mem.disp,op.size) for q in instructions[setup+1:] for op in q.operands
               if op.type==X86_OP_MEM and op.mem.base==X86_REG_ESI}
        assert reads=={(0x4c,4),(0x54,4)}
        return dict(class_name=owner['name'],native_extent=owner['size'],fields=chosen,borrowed=True)
    if 'TGLTextAdjust.' in symbol:
        owner,=[q for q in metadata if q['name']=='TOSWTextAdjust' and q['unit']=='OSWSpaceText']
        assert owner['size']==16
        cv,=prior.base.meta.vmts(compiled,'TGLTextAdjust')
        assert prior.ptr(compiled,cv-40)==owner['size']
        suffix=symbol[-4:]
        prop,=[q for q in owner['properties'] if q['name']==suffix]
        offset=4 if suffix=='Horz' else 5
        assert prop['get']=={'kind':'Field','value':offset} and prop['set']=={'kind':'Static','value':va}
        widths={(op.mem.disp,op.size) for q in instructions for op in q.operands if op.type==X86_OP_MEM}
        assert widths=={(offset,1),(8,4),(10,2),(12,4)}
        assert 'FOnChange' in source
        return dict(class_name=owner['name'],native_extent=owner['size'],property=prop,
                    callback=dict(code_offset=8,data_offset=12),borrowed=True)
    assert symbol=='GLParticleFX.IssueVertices'
    return dict(arguments='Borrowed affined texture/vertex arrays used by original IssueVertices')

def link_proof(row):
    keys=('compiled_va','size','compiled_sha256','native_sha256','instruction_sizes','patches','compiled_finally_handlers')
    return dict(schema=1,native_va=row['va'],**{k:row[k] for k in keys})

def produce():
    n,index,manifest,pins=prior.base.p.inputs()
    cfg=prior.settings(manifest)
    cfg.update(source_directory=UNIT,unit_directories=[HISTORY],entry_point=ENTRY+'.dpr',output_image=ENTRY+'.dll')
    original=bodies_from_original()
    identities=(EXP/'native-identities.map').read_text()
    meta=read(D/'reference/delphi_metadata.json')
    assert meta['input_sha256']==sha(n.__data__)
    rows=[]
    with tempfile.TemporaryDirectory(prefix='c3-fx153-') as directory:
        out=Path(directory)
        for name in (UNIT,HISTORY):
            shutil.copytree(D/'recovered'/name,out/name,ignore=shutil.ignore_patterns('build','__pycache__','*.dcu','*.drc'))
        c=prior.base.carrier_compile.compile_carrier(out,cfg)
        work=out/UNIT
        txt=(work/'build'/f'{ENTRY}.map').read_text()
        entries=prior.base.b.b.b.map_entries(txt,c)
        names={q['symbol']:q['address'] for q in entries}
        for spec in read(EXP/'selection.json')['selected']:
            symbol,va=spec['symbol'],spec['va']
            assert f'_{va:08X}' in identities
            unit=symbol.split('.')[0]
            occurrences={x['address'] for x in entries if x['symbol']==symbol}
            at,=occurrences
            assert at==spec['compiled_va']
            symbols=code_symbols(txt,c,unit,allow_methods=True)
            assert symbols[at]['upper_bound']==spec['compiled_upper']
            body=original_method(original,symbol)
            bindings={}
            for term in spec['terminals']:
                left,right=gl_import(c,n,names,term) if term['symbol'].startswith('OpenGL1x.') else zero_vector(c,n,names,term)
                bindings[left]=right
            code,cg=prior.managed.bounded(c,at,spec['compiled_upper'],names['System.@HandleFinally'])
            raw,ng=prior.managed.bounded(n,va,spec['native_upper'],0x404D1C)
            assert len(raw)==len(code)==spec['size'] and not cg['frames'] and not ng['frames']
            layout=fields(n,raw,va,symbol,body,meta['classes'],c)
            patches=prove_body(code,at,c,raw,va,n,bindings)
            chunks=index['ranges'][str(va)]['chunks']
            assert chunks==[dict(start=va,end=va+len(raw))]
            row=dict(spec,name=symbol.split('.',1)[1],map_symbol=symbol,unit=unit,
                     code=code.hex(),native=raw.hex(),graph=cg,native_graph=ng,patches=patches,
                     indexed_bytes=len(raw),outside_index_bytes=0,compiled_sha256=sha(code),native_sha256=sha(raw),
                     instruction_sizes=[q.size for q in decode(code,at)],compiled_finally_handlers=[],
                     native_chunks=chunks,status='full_pascal_exact',borrowed_layout=layout)
            assert replay_link(code,at,c,va,link_proof(row))==raw
            rows.append(row)
        ownership(rows,index,manifest)
        assert len(rows)==4 and sum(q['indexed_bytes'] for q in rows)==701
        report=dict(schema=1,module=MODULE,functions=rows,sources=sources(),accepted_count=4,indexed_bytes=701,
                    full_native_bytes=701,outside_index_bytes=0,pins={k:v for k,v in pins.items() if k!='manifest_sha256'},
                    source_edit_completed=False,runtime_tested=False)
        saved=ROOT/'.local/fast-effects-153'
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
               functions=functions,claim='Four original GLScene Pascal effects methods with 701 indexed bytes')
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
    print(json.dumps(dict(passed=True,matched_count=4,indexed_bytes=701)),flush=True)

if __name__=='__main__':
    main()
