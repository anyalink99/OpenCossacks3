"""Complete sector geometry proofs through unchanged accepted CFG/link machinery."""
from pathlib import Path
import json,shutil,tempfile,importlib.util,sys
if sys.flags.optimize:raise RuntimeError('Enabled assertions required')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
def load(name,path):
 s=importlib.util.spec_from_file_location(name,path);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
old=load('_sector94_existing91',D/'experiments/script-services-91/build.py');base=old.base;prior=old.prior
from address_link import image_bytes,sha,decode,replay_link
from graph_link import code_symbols
UNIT='pascal-sector-geometry-94';MODULE='sector-geometry-94';ENTRY='SectorProbe94'
ENC=lambda x:(json.dumps(x,indent=2,sort_keys=True)+'\n').encode()
read=lambda name:json.loads((EXP/name).read_bytes())
def settings(manifest):
 cfg=old.settings(manifest);cfg.update(source_directory=UNIT,entry_point=ENTRY+'.dpr',output_image=ENTRY+'.dll',unit_directories=read('unit-directories.json'));return cfg
def proof(row):return dict(schema=1,native_va=row['va'],**{k:row[k]for k in ['compiled_va','size','compiled_sha256','native_sha256','instruction_sizes','patches','compiled_finally_handlers']})
def cleanup(out):
 p=out.resolve();assert p.parent==Path(tempfile.gettempdir()).resolve()and p.name.startswith('c3-sector94-');shutil.rmtree(p)
def run():
 n,index,manifest,pins=base.p.inputs();cfg=settings(manifest);out=Path(tempfile.mkdtemp(prefix='c3-sector94-'))
 try:
  for name in [UNIT,*cfg['unit_directories']]:shutil.copytree(D/'recovered'/name,out/name,ignore=shutil.ignore_patterns('build','__pycache__'))
  c=base.carrier_compile.compile_carrier(out,cfg);text=(out/UNIT/('build/'+ENTRY+'.map')).read_text();names={q['symbol']:q['address']for q in base.b.b.b.map_entries(text,c)};symbols={}
  for unit in sorted({q['symbol'].split('.')[0]for q in read('api.json')}):symbols.update(code_symbols(text,c,unit,allow_methods=True))
  bindings={names[k]:v for k,v in read('targets.json').items()if k in names};bindings.update({names[q['symbol']]:q['va']for q in read('api.json')});import sector_contracts;arrays=sector_contracts.bind(sys.modules[__name__],c,n,names,bindings);globals=[];rows=[]
  ctor=load('_sector94_constructor',D/'experiments/glscene-lifecycle-20261025/constructor_bounds.py');pairs=ctor.runtime_pairs(text,c,n,D)
  for source,native in pairs.values():bindings[source]=native
  for spec in read('api.json'):
   va=spec['va'];at=names[spec['symbol']];chunks=index['ranges'][str(va)]['chunks'];assert not spec['native_has_finally']
   upper=max(q['end']for q in chunks)
   if spec['constructor']:
    code,cg=ctor.constructor_body(c,at,symbols[at]['upper_bound'],tuple(pairs[k][0]for k in ('System.@ClassCreate','System.@AfterConstruction')));raw,ng=ctor.constructor_body(n,va,upper,tuple(pairs[k][1]for k in ('System.@ClassCreate','System.@AfterConstruction')))
   else:
    code,cg=prior.bound(c,at,symbols[at]['upper_bound'],names['System.@HandleFinally']);raw,ng=prior.bound(n,va,upper,0x404d1c);assert not cg['frames']and not ng['frames']
   patches=base.p.prove_body(code,at,c,raw,va,n,bindings,spans=[],finally_handlers=(0x404d1c,));indexed=sum(max(0,min(va+len(raw),q['end'])-max(va,q['start']))for q in chunks);assert indexed==sum(q['end']-q['start']for q in chunks)
   row=dict(name=spec['symbol'].split('.',1)[1],symbol=spec['symbol'],map_symbol=spec['symbol'],va=va,compiled_va=at,size=len(code),indexed_bytes=indexed,outside_index_bytes=len(raw)-indexed,code=code.hex(),native=raw.hex(),graph=cg,native_graph=ng,patches=patches,status='full_pascal_exact',compiled_sha256=sha(code),native_sha256=sha(raw),instruction_sizes=[i.size for i in decode(code,at)],compiled_finally_handlers=[],native_chunks=chunks)
   assert replay_link(code,at,c,va,proof(row))==raw;rows.append(row)
  references={p['compiled_target']for q in rows for p in q['patches']}
  return dict(functions=rows,retained_native_globals=globals,cache_array_contracts=arrays,pins={k:v for k,v in pins.items()if k!='manifest_sha256'},native_boundaries=[dict(symbol=k,native_va=v,prefix_sha256=sha(image_bytes(n,v,24)),body_installed=False,source_credit=0)for k,v in sorted(read('targets.json').items())if names.get(k)in references and v not in {q['va']for q in rows}]),c,n,index,names,bindings,out,cfg
 except BaseException:print('Failed sector build preserved',out);raise
