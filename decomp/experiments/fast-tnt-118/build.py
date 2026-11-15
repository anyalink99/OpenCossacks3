"""Original Tnt Unicode 2.3.0 source, strict full bodies and checked ABI closure."""
from pathlib import Path
import ast,bisect,copy,importlib.util,json,shutil,sys,tempfile
if sys.flags.optimize:raise RuntimeError('Tnt112 requires enabled assertions')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
def load(name,path):
 spec=importlib.util.spec_from_file_location(name,path);m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m);return m
prior=load('_tnt112_syn78',D/'experiments/synedit-78/build.py');base=prior.base
ctor=load('_tnt112_ctor',D/'experiments/glscene-lifecycle-20261025/constructor_bounds.py')
from address_link import image_bytes,sha,decode,replay_link,relocation_types,resource_string_identity
from graph_link import code_symbols
UNIT='pascal-fast-tnt-112';MODULE='fast-tnt-118'
ENC=lambda x:(json.dumps(x,indent=2,sort_keys=True)+'\n').encode()
read=lambda f:json.loads((EXP/f).read_bytes())
def settings(m):
 cfg=copy.deepcopy(m['pascal'])
 for k in ['compiler','library_directory']:cfg[k]=str((D/'recovered'/cfg[k]).resolve())
 for k in ['libraries','compiler_support']:
  for q in cfg.get(k,[]):q['path']=str((D/'recovered'/q['path']).resolve())
 cfg.update(compiler_profile=base.carrier_compile.PROFILE,source_directory=UNIT,entry_point='TntProbe112.dpr',output_image='TntProbe112.dll')
 return cfg
def cleanup(out):
 p=out.resolve();assert p.parent==Path(tempfile.gettempdir()).resolve()and p.name.startswith('c3-tnt118-');shutil.rmtree(p)
def proof(q):
 return dict(schema=1,native_va=q['va'],**{k:q[k]for k in ['compiled_va','size','compiled_sha256','native_sha256','instruction_sizes','patches','compiled_finally_handlers']})
def historical_pair(path,symbol,va):
 p=ROOT/path
 if p.suffix=='.json':return json.loads(p.read_bytes()).get(symbol)==va
 for node in ast.walk(ast.parse(p.read_bytes())):
  if isinstance(node,ast.Dict)and any(isinstance(k,ast.Constant)and k.value==symbol and isinstance(v,ast.Constant)and v.value==va for k,v in zip(node.keys,node.values)):return True
 return False
helper=load('_tnt118_boundaries',D/'experiments/fast-tnt-112/boundaries.py')
scalar=load('_tnt118_scalar',D/'experiments/save-replay-10/scalar_result_bounds.py')
mixed=load('_tnt118_mixed',D/'experiments/3ds-import-49/import_bounds.py')

def run():
 n,index,m,pins=base.p.inputs();cfg=settings(m);out=Path(tempfile.mkdtemp(prefix='c3-tnt118-'))
 try:
  shutil.copytree(D/'recovered'/UNIT,out/UNIT,ignore=shutil.ignore_patterns('build','__pycache__','*.dcu','*.drc'))
  c=base.carrier_compile.compile_carrier(out,cfg);text=(out/UNIT/'build/TntProbe112.map').read_text()
  entries=base.b.b.b.map_entries(text,c);names={q['symbol']:q['address']for q in entries};starts=sorted({q['address']for q in entries if q['segment']==1})
  symbols={at:q for unit in sorted({k.split('.')[0]for k in names if k.startswith('Tnt')})for at,q in code_symbols(text,c,unit,allow_methods=True).items()};bindings,boundaries=helper.bind(c,n,index,names,entries,prior,D,EXP,UNIT,historical_pair);cells=[];rows=[]
  for spec in read('bodies.json'):
   candidates=sorted({q['address']for q in entries if q['symbol']==spec['symbol']});at=candidates[spec['map_ordinal']];va=spec['va'];cu=symbols[at]['upper_bound']if at in symbols else starts[bisect.bisect_right(starts,at)]
   if spec['selected']:assert len(candidates)==1
   try:nu=prior.native_bounds.upper(n,va,index,0x404d1c)
   except ValueError:nu=max(q['end']for q in index['ranges'][str(va)]['chunks'])
   if spec['profile'].startswith('scalar')or spec['profile']=='mixed2':
    frame_count=2 if spec['profile']=='mixed2'else int(spec['profile'][6:]);bounds=mixed if spec['profile']=='mixed2'else scalar
    native_starts=sorted(map(int,index['ranges']));nu=native_starts[bisect.bisect_right(native_starts,va)]
    code,cg=bounds.bounded(c,at,cu,names['System.@HandleFinally'],frame_count);raw,ng=bounds.bounded(n,va,nu,0x404d1c,frame_count)
   elif spec['profile']=='constructor':
    code,cg=ctor.constructor_body(c,at,cu,(names['System.@ClassCreate'],names['System.@AfterConstruction']));raw,ng=ctor.constructor_body(n,va,nu,(0x4048ec,0x404944))
   else:
    assert spec['profile']=='ordinary';code,cg=prior.managed.bounded(c,at,cu,names['System.@HandleFinally']);raw,ng=prior.managed.bounded(n,va,nu,0x404d1c)
   assert len(code)==len(raw)==spec['size'],spec['symbol']
   patches=base.p.prove_body(code,at,c,raw,va,n,bindings,finally_handlers=(0x404d1c,));bindings[at]=va
   indexed=sum(max(0,min(va+len(raw),q['end'])-max(va,q['start']))for q in index['ranges'][str(va)]['chunks'])
   row=dict(spec,name=spec['symbol'].split('.',1)[1],map_symbol=spec['symbol'],compiled_va=at,indexed_bytes=indexed,outside_index_bytes=len(raw)-indexed,code=code.hex(),native=raw.hex(),graph=cg,native_graph=ng,patches=patches,status='full_pascal_exact'if spec['selected']else'zero_credit_dependency',compiled_sha256=sha(code),native_sha256=sha(raw),instruction_sizes=[q.size for q in decode(code,at)],compiled_finally_handlers=[names['System.@HandleFinally']],native_chunks=[dict(start=va,end=va+len(raw))])
   assert replay_link(code,at,c,va,proof(row))==raw;rows.append(row)
  selected=[q for q in rows if q['selected']];assert(len(selected),sum(q['indexed_bytes']for q in selected),sum(q['size']for q in selected))==(8,973,1147)
  report=dict(functions=selected,zero_credit_dependencies=[q for q in rows if not q['selected']],native_boundaries=boundaries,retained_resource_cells=cells,pins={k:v for k,v in pins.items()if k!='manifest_sha256'})
  return json.loads(ENC(report)),c,n,index,names,bindings,out,cfg
 except BaseException:cleanup(out);raise
