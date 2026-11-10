"""Fresh complete Script API bodies, using the existing strict checkers.

No historical build/verify entry point runs here. Native boundary implementations,
carrier globals, initializers and VMTs are never installed or counted.
"""
from pathlib import Path
import bisect,copy,importlib.util,json,shutil,sys,tempfile
if sys.flags.optimize:raise RuntimeError('Assets83 requires enabled assertions')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
def load(name,path):
    spec=importlib.util.spec_from_file_location(name,path);m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m);return m
prior=load('_assets83_prior65',D/'experiments/script-object-api-65/build.py')
globals62=load('_assets83_globals62',D/'experiments/scene-resource-parameters-62/build.py')
base=prior.base
from address_link import image_bytes,sha,decode,relocation_types
from graph_link import code_symbols
UNIT='pascal-asset-libraries-83';MODULE='asset-libraries-83'
COUNT=44;INDEXED=3559;FULL=3559;OUTSIDE=0
read=lambda name:json.loads((EXP/name).read_bytes())

def settings(manifest):
    cfg=copy.deepcopy(manifest['pascal'])
    for key in ['compiler','library_directory']:cfg[key]=str((D/'recovered'/cfg[key]).resolve())
    for key in ['libraries','compiler_support']:
        for row in cfg.get(key,[]):row['path']=str((D/'recovered'/row['path']).resolve())
    cfg.update(compiler_profile=base.carrier_compile.PROFILE,source_directory=UNIT,entry_point='AssetProbe83.dpr',output_image='AssetProbe83.dll')
    return cfg

def global_contracts(c,n,names,bindings):
    old=prior.EXP;old62=globals62.EXP
    try:
        prior.EXP=EXP;globals62.EXP=EXP
        vectors=[]
        unused_spans,other,extra=globals62.pin_globals(c,n,names)
        for at,target in extra.items():assert at not in bindings or bindings[at]==target;bindings[at]=target
    finally:prior.EXP=old;globals62.EXP=old62
    # pin_globals' returned data spans are deliberately not supplied to prove_body.
    # Every value stays in original native storage with its native lifetime.
    for row in other:
        for pe,at in [(c,row['compiled_variable']),(n,row['native_variable'])]:
            section=pe.get_section_by_rva(at-pe.OPTIONAL_HEADER.ImageBase)
            assert section and not section.Characteristics&0x20000000
            assert at+row['width']<=pe.OPTIONAL_HEADER.ImageBase+section.VirtualAddress+section.Misc_VirtualSize
        row['source_data_installed']=False
    return vectors+other


def run():
    n,index,manifest,pins=base.p.inputs();cfg=settings(manifest);out=Path(tempfile.mkdtemp(prefix='c3-assets83-proof-'))
    try:
        shutil.copytree(D/'recovered'/UNIT,out/UNIT,ignore=shutil.ignore_patterns('build','__pycache__'))
        c=base.carrier_compile.compile_carrier(out,cfg);text=(out/UNIT/'build/AssetProbe83.map').read_text()
        entries=base.b.b.b.map_entries(text,c);names={q['symbol']:q['address']for q in entries};symbols={}
        for unit in read('units.json'):symbols.update(code_symbols(text,c,unit,allow_methods=True))
        api=read('api.json');targets=read('targets.json');bindings={names[k]:v for k,v in targets.items()if k in names}
        for q in api:
            at=names[q['symbol']];assert at not in bindings or bindings[at]==q['va'];bindings[at]=q['va']
        classes=[prior.class_reference(c,n,ref,bindings)for ref in read('class-refs.json')]
        scalars=load('_assets83_scalars',EXP/'scalar_contracts.py').pin(c,n,names,index,bindings,read('scalar-constants.json'));globals=global_contracts(c,n,names,bindings);native_starts=sorted(map(int,index['ranges']));rows=[]
        for q in api:
            at=names[q['symbol']];upper=native_starts[bisect.bisect_right(native_starts,q['va'])]
            code,cg=prior.bound(c,at,symbols[at]['upper_bound'],names['System.@HandleFinally'])
            raw,ng=prior.bound(n,q['va'],upper,0x404d1c)
            assert len(code)==len(raw)==q['size'],q['symbol']
            patches=base.p.prove_body(code,at,c,raw,q['va'],n,bindings,spans=[],finally_handlers=(0x404d1c,))
            indexed=sum(max(0,min(q['va']+len(raw),x['end'])-max(q['va'],x['start']))for x in index['ranges'][str(q['va'])]['chunks'])
            assert indexed==q['indexed_bytes'],q['symbol']
            rows.append(dict(symbol=q['symbol'],va=q['va'],compiled_va=at,size=len(code),indexed_bytes=indexed,outside_index_bytes=len(raw)-indexed,
                             code=code.hex(),native=raw.hex(),graph=cg,native_graph=ng,patches=patches,status='MATCH',bounds='ordinary'))
        assert len(rows)==COUNT and sum(q['indexed_bytes']for q in rows)==INDEXED and sum(q['size']for q in rows)==FULL
        boundaries=[dict(symbol=k,native_va=v,prefix_sha256=sha(image_bytes(n,v,16)),source_credit=0,body_installed=False)
                    for k,v in sorted(targets.items())if k in names and v not in{q['va']for q in rows}]
        report=dict(functions=rows,class_refs=classes,scalars=scalars,globals=globals,native_boundaries=boundaries,
                    pins={k:v for k,v in pins.items()if k!='manifest_sha256'})
        return report,c,n,index,names,bindings,out,cfg
    except BaseException:
        shutil.rmtree(out);raise
