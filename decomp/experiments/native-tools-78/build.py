"""Fresh complete Pascal/MAP/CFG proofs for the bounded native-tools increment.

The source carrier's native boundary implementations are never installed or
credited. Historical build modules are imported for their pinned compiler/input
APIs only; their build/verify entry points are not called.
"""
from pathlib import Path
import copy,importlib.util,json,shutil,sys,tempfile
if sys.flags.optimize:raise RuntimeError('Native tools78 requires enabled assertions')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
def load(label,path):
    spec=importlib.util.spec_from_file_location(label,path);m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m);return m
base=load('_native78_base58',D/'experiments/script-api-58/build.py')
ordinary=load('_native78_bounds59',D/'experiments/script-gameplay-59/bounds.py')
managed=load('_native78_finally62',D/'experiments/regex-62/bitset_finally.py')
from address_link import image_bytes,sha,relocation_types
from graph_link import code_symbols
from rtl_catalog import canonical
UNIT='pascal-native-tools78';MODULE='native-tools-78'
read=lambda name:json.loads((EXP/name).read_bytes())

def settings(manifest):
    cfg=copy.deepcopy(manifest['pascal'])
    for key in ['compiler','library_directory']:cfg[key]=str((D/'recovered'/cfg[key]).resolve())
    for key in ['libraries','compiler_support']:
        for item in cfg.get(key,[]):item['path']=str((D/'recovered'/item['path']).resolve())
    cfg.update(compiler_profile=base.carrier_compile.PROFILE,source_directory=UNIT,entry_point='PluginProbe.dpr',output_image='PluginProbe.dll')
    return cfg

def bound(pe,at,upper,handler,large=False):
    if large:
        code,graph=ordinary.bounded(pe,at,upper,0,registration=True)
        return code,graph
    return managed.bounded(pe,at,upper,handler)

def registry_contract(c,n,names):
    # A pointer TO a live variable, not the registry itself, a factory or IAT.
    outer,inner=0x8fbfa0,0x8f4d4c
    assert relocation_types(n).get(outer)==3
    assert image_bytes(n,outer,4)==inner.to_bytes(4,'little')
    assert image_bytes(n,inner,4)==bytes(4)
    publication=bytes.fromhex('a1a0bf8f008930')
    assert image_bytes(n,0x760790,len(publication))==publication
    assert relocation_types(n).get(0x760791)==3
    source=names['LiveManagerReaders78.RegistryReference']
    assert image_bytes(c,source,4)==bytes.fromhex('78005953')
    return dict(kind='retained_pointer_to_live_registry_slot',compiled_variable=source,
                native_reference=outer,native_live_variable=inner,initial_inner_hex='00000000',
                constructor=0x76072c,publication=0x760790,publication_hex=publication.hex(),
                source_variable_installed=False,source_credit=0,
                contract='Constructor publishes ESI(Self) through [outer]. Registry lifetime/destruction remains native; caller requires a live registry.')

def layout_contracts(c,n):
    layouts=[]
    for name,extent,native_class,native_extent in [
        ('TPostEffectView',16,'TOSWObjectPostEffect',16),('TFireEffectView',24,'TOSWBFireFX',48),
        ('TFountainEffectView',260,'TOSWBFountainFX',296),('TLibraryEntryView',20,None,None),('TRegistryView',4,None,None)]:
        cv,=base.meta.vmts(c,name);assert int.from_bytes(image_bytes(c,cv-40,4),'little')==extent
        row=dict(name=name,compiled_vmt=cv,borrowed_prefix=extent,source_vmt_installed=False,owning_allocation_copy_free_supported=False)
        if native_class:
            nv,=base.meta.vmts(n,native_class);actual=int.from_bytes(image_bytes(n,nv-40,4),'little');assert extent<=actual==native_extent,(native_class,extent,actual,native_extent)
            row.update(native_class=native_class,native_vmt=nv,native_extent=actual)
        layouts.append(row)
    return layouts

def run():
    n,index,manifest,pins=base.p.inputs();cfg=settings(manifest);out=Path(tempfile.mkdtemp(prefix='c3-native78-'))
    try:
        shutil.copytree(D/'recovered'/UNIT,out/UNIT,ignore=shutil.ignore_patterns('build','__pycache__'))
        c=base.carrier_compile.compile_carrier(out,cfg);text=(out/UNIT/'build/PluginProbe.map').read_text()
        entries=base.b.b.b.map_entries(text,c);names={q['symbol']:q['address']for q in entries};symbols={}
        for unit in ['NativePairMappings78','LiveManagerReaders78']:symbols.update(code_symbols(text,c,unit,allow_methods=True))
        targets=read('targets.json');bindings={names[k]:v for k,v in targets.items()if k in names}
        catalog=json.loads((D/'reference/library_matches.json').read_bytes());canon={canonical(k):v for k,v in names.items()}
        for q in catalog['matches']+catalog['identities']:
            if canonical(q['symbol'])in canon:
                at=canon[canonical(q['symbol'])];va=int(q['address'],16)
                assert at not in bindings or bindings[at]==va;bindings[at]=va
        registry=registry_contract(c,n,names);rows=[]
        for spec in read('api.json'):
            symbol=spec['symbol'];va=spec['va'];at=names[symbol];large=spec['large_ordinary']
            native=index['ranges'][str(va)];upper=max(x['end']for x in native['chunks'])
            code,cg=bound(c,at,symbols[at]['upper_bound'],names['System.@HandleFinally'],large)
            raw,ng=bound(n,va,upper,0x404d1c,large)
            patches=base.p.prove_body(code,at,c,raw,va,n,bindings,finally_handlers=(0x404d1c,))
            indexed=sum(max(0,min(va+len(raw),x['end'])-max(va,x['start']))for x in native['chunks'])
            assert indexed==len(raw)==spec['indexed_bytes']
            rows.append(dict(symbol=symbol,va=va,compiled_va=at,size=len(code),indexed_bytes=indexed,outside_index_bytes=0,
                             code=code.hex(),native=raw.hex(),graph=cg,native_graph=ng,patches=patches,status='MATCH',bounds='ordinary'))
        layouts=layout_contracts(c,n)
        boundaries=[dict(symbol=k,native_va=v,prefix_sha256=sha(image_bytes(n,v,16)),body_installed=False,source_credit=0)
                    for k,v in sorted(targets.items())if k in names and v not in{q['va']for q in rows}and k!='LiveManagerReaders78.RegistryReference']
        report=dict(functions=rows,registry=registry,borrowed_layouts=layouts,native_boundaries=boundaries,
                    pins={k:v for k,v in pins.items()if k!='manifest_sha256'})
        print('native-tools78',len(rows),'indexed',sum(q['indexed_bytes']for q in rows),flush=True)
        return report,c,n,index,names,bindings,out,cfg
    except BaseException:
        shutil.rmtree(out);raise
