"""Five list sorting and movement bodies through unchanged Pascal/MAP/CFG/link checkers."""
from pathlib import Path
import bisect,copy,importlib.util,json,shutil,sys,tempfile
if sys.flags.optimize:raise RuntimeError('Library97 requires enabled assertions')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
def load(name,path):
 spec=importlib.util.spec_from_file_location(name,path);m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m);return m
prior=load('_library97_prior65',D/'experiments/script-object-api-65/build.py')
base=prior.base
from address_link import image_bytes,sha,decode,replay_link
from graph_link import code_symbols
UNIT='pascal-fast-library-97';MODULE='fast-library-97'
API=[('VectorLists97.'+s,int(v,16))for s,v in [('FastSortA','4a9254'),('FastSortB','4a9348'),('TListView97.DeleteRange','4a9728'),('TListView97.Exchange','4a9770'),('TListView97.Transform','4a9f98')]]
SIZES=[241,241,72,121,82]
TARGETS={'VectorLists97.TListView97.BufferItemNative':0x4a9688,'VectorLists97.TransformNative':0x4a4a50,'System.Move':0x403104}
ENC=lambda value:(json.dumps(value,indent=2,sort_keys=True)+'\n').encode()
def settings(manifest):
 cfg=copy.deepcopy(manifest['pascal'])
 for key in ['compiler','library_directory']:cfg[key]=str((D/'recovered'/cfg[key]).resolve())
 for key in ['libraries','compiler_support']:
  for row in cfg.get(key,[]):row['path']=str((D/'recovered'/row['path']).resolve())
 cfg.update(compiler_profile=base.carrier_compile.PROFILE,source_directory=UNIT,entry_point='LibraryProbe97.dpr',output_image='LibraryProbe97.dll')
 return cfg
def cleanup(out):
 target=out.resolve();assert target.parent==Path(tempfile.gettempdir()).resolve() and target.name.startswith('c3-fast-library-97-');shutil.rmtree(target)
def proof(q):
 return dict(schema=1,native_va=q['va'],**{k:q[k]for k in ['compiled_va','size','compiled_sha256','native_sha256','instruction_sizes','patches','compiled_finally_handlers']})
def run():
 n,index,manifest,pins=base.p.inputs();cfg=settings(manifest);out=Path(tempfile.mkdtemp(prefix='c3-fast-library-97-'))
 try:
  shutil.copytree(D/'recovered'/UNIT,out/UNIT,ignore=shutil.ignore_patterns('build','__pycache__'))
  c=base.carrier_compile.compile_carrier(out,cfg);text=(out/UNIT/'build/LibraryProbe97.map').read_text()
  names={q['symbol']:q['address']for q in base.b.b.b.map_entries(text,c)}
  symbols=code_symbols(text,c,'VectorLists97',allow_methods=True)
  bindings={names[symbol]:target for symbol,target in TARGETS.items()}
  bindings.update({names[symbol]:target for symbol,target in API})
  starts=sorted(map(int,index['ranges']));rows=[]
  for (symbol,va),size in zip(API,SIZES):
   at=names[symbol];upper=starts[bisect.bisect_right(starts,va)]
   code,cg=prior.bound(c,at,symbols[at]['upper_bound'],names['System.@HandleFinally'])
   raw,ng=prior.bound(n,va,upper,0x404d1c)
   assert len(code)==len(raw)==size
   assert index['ranges'][str(va)]['chunks']==[dict(start=va,end=va+len(raw))]
   patches=base.p.prove_body(code,at,c,raw,va,n,bindings,spans=[],finally_handlers=(0x404d1c,))
   row=dict(name=symbol.split('.',1)[1],symbol=symbol,map_symbol=symbol,va=va,compiled_va=at,size=len(raw),indexed_bytes=len(raw),outside_index_bytes=0,
            code=code.hex(),native=raw.hex(),graph=cg,native_graph=ng,patches=patches,status='full_pascal_exact',
            compiled_sha256=sha(code),native_sha256=sha(raw),instruction_sizes=[i.size for i in decode(code,at)],compiled_finally_handlers=[],
            native_chunks=[dict(start=va,end=va+len(raw))])
   assert replay_link(code,at,c,va,proof(row))==raw
   rows.append(row)
  assert sum(q['size']for q in rows)==sum(q['indexed_bytes']for q in rows)==757
  boundaries=[dict(symbol=symbol,native_va=target,prefix_sha256=sha(image_bytes(n,target,24)),body_installed=False,source_credit=0)for symbol,target in TARGETS.items()]
  return dict(functions=rows,native_boundaries=boundaries,pins={k:v for k,v in pins.items()if k!='manifest_sha256'}),c,n,index,names,bindings,out,cfg
 except BaseException:
  cleanup(out);raise
if __name__=='__main__':
 result,*rest=run()
 try:
  folder=ROOT/'.local/gui-fast-library-97';folder.mkdir(exist_ok=True)
  (folder/'initial-proof.json').write_bytes(ENC(result))
  print(json.dumps(dict(matched=len(result['functions']),full_native_bytes=sum(q['size']for q in result['functions']))))
 finally:cleanup(rest[-2])
