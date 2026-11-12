"""Complete Pascal/MAP/native proofs through existing unchanged checkers."""
from pathlib import Path
import copy,importlib.util,json,shutil,sys,tempfile
if sys.flags.optimize:raise RuntimeError('Services91 requires enabled assertions')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
def load(name,path):
 spec=importlib.util.spec_from_file_location(name,path);module=importlib.util.module_from_spec(spec);spec.loader.exec_module(module);return module
prior=load('_services91_prior65',D/'experiments/script-object-api-65/build.py');base=prior.base
globals62=load('_services91_live_globals62',D/'experiments/scene-resource-parameters-62/build.py')
from address_link import image_bytes,sha,decode,replay_link
from graph_link import code_symbols
UNIT='pascal-script-services-91';MODULE='script-services-91';ENTRY='ServicesProbe91'
ENC=lambda value:(json.dumps(value,indent=2,sort_keys=True)+'\n').encode()
read=lambda name:json.loads((EXP/name).read_bytes())
def settings(manifest):
 cfg=prior.settings(manifest)
 cfg.update(source_directory=UNIT,entry_point=ENTRY+'.dpr',output_image=ENTRY+'.dll',unit_directories=read('unit-directories.json'))
 return cfg
def proof(row):
 return dict(schema=1,native_va=row['va'],**{k:row[k]for k in ['compiled_va','size','compiled_sha256','native_sha256','instruction_sizes','patches','compiled_finally_handlers']})
def cleanup(out):
 target=out.resolve();assert target.parent==Path(tempfile.gettempdir()).resolve()and target.name.startswith('c3-services91-');shutil.rmtree(target)
def scalar_globals(c,n,names,bindings):
 rows=[]
 for spec in read('scalar-globals.json'):
  at=names[spec['symbol']];native=spec['native_va'];assert spec['width']==4
  expected=(spec['initial']&0xffffffff).to_bytes(4,'little')
  for pe,where in [(c,at),(n,native)]:
   section=pe.get_section_by_rva(where-pe.OPTIONAL_HEADER.ImageBase)
   assert section is not None and not section.Characteristics&0x20000000
   assert where+4<=pe.OPTIONAL_HEADER.ImageBase+section.VirtualAddress+section.Misc_VirtualSize
   assert image_bytes(pe,where,4)==expected
   assert not any(where<=a<where+4 for a,t in prior.relocation_types(pe).items()if t==3)
  bindings[at]=native;rows.append(dict(spec,kind=spec.get('kind','retained_live_packed_grid_tag'),compiled_variable=at,native_initial_sha256=sha(expected),source_data_installed=False))
 return rows

def array_metadata(c,n,bindings):
 contract=load('_services91_array40',D/'experiments/save-replay-40/contracts.py')
 u32=lambda pe,at:int.from_bytes(image_bytes(pe,at,4),'little')
 cv,=base.meta.vmts(c,'TGridLayout91');init=u32(c,cv-64)
 assert image_bytes(c,init,2)==bytes([14,0]) and u32(c,init+6)==1 and u32(c,init+14)==4
 slot=u32(c,init+10);source=contract.array_shape(c,slot);native=contract.array_shape(n,0x7c0358)
 shape=lambda rows:[{k:v for k,v in q.items()if k not in ('slot','type_info')}for q in rows]
 assert shape(source)==shape(native);bindings[slot]=0x7c0358
 return dict(source=source,native=native,managed_offset=4,source_typeinfo_installed=False,source_credit=0)

def reference_globals(c,n,names,bindings):
 # Reuse the unchanged accepted live-reference checker, including real HIGHLOW
 # cells and unique compiled variable references. Its data spans are not used.
 specs=read('global-abi.json');scalars={q['symbol']:q for q in read('scalar-globals.json')}
 for spec in specs:
  assert spec['kind']=='retained_live_global' and spec['width']==4
  scalar=scalars[spec['symbol']]
  assert scalar['width']==4 and scalar['source_type']=='Single'
  assert scalar['native_va']==spec['native_variable']
 old=globals62.EXP
 try:globals62.EXP=EXP;unused,evidence,extra=globals62.pin_globals(c,n,names)
 finally:globals62.EXP=old
 for row in evidence:
  for pe,at in [(c,row['compiled_variable']),(n,row['native_variable'])]:
   sec=pe.get_section_by_rva(at-pe.OPTIONAL_HEADER.ImageBase)
   assert sec and not sec.Characteristics&0x20000000
   assert at+row['width']<=pe.OPTIONAL_HEADER.ImageBase+sec.VirtualAddress+sec.Misc_VirtualSize
  row['source_data_installed']=False
 for at,target in extra.items():
  assert at not in bindings or bindings[at]==target
  bindings[at]=target
 return evidence

def run():
 n,index,manifest,pins=base.p.inputs();cfg=settings(manifest);out=Path(tempfile.mkdtemp(prefix='c3-services91-'))
 try:
  for name in [UNIT,*cfg['unit_directories']]:shutil.copytree(D/'recovered'/name,out/name,ignore=shutil.ignore_patterns('build','__pycache__'))
  c=base.carrier_compile.compile_carrier(out,cfg);text=(out/UNIT/('build/'+ENTRY+'.map')).read_text()
  names={q['symbol']:q['address']for q in base.b.b.b.map_entries(text,c)};symbols={}
  for unit in sorted({q['symbol'].split('.')[0]for q in read('api.json')}):symbols.update(code_symbols(text,c,unit,allow_methods=True))
  api=read('api.json');bindings={names[k]:v for k,v in read('targets.json').items()if k in names}
  bindings.update({names[q['symbol']]:q['va']for q in api})
  classes=[prior.class_reference(c,n,q,bindings)for q in read('class-refs.json')]
  old=prior.EXP
  try:prior.EXP=EXP;globals=prior.globals_proof(c,n,names,bindings)
  finally:prior.EXP=old
  globals.extend(scalar_globals(c,n,names,bindings))
  globals.extend(reference_globals(c,n,names,bindings))
  arrays=array_metadata(c,n,bindings)
  rows=[]
  for spec in api:
   symbol=spec['symbol'];va=spec['va'];at=names[symbol];chunks=index['ranges'][str(va)]['chunks']
   assert not spec['native_has_finally'],'A new profile requires explicit independently owned bounds'
   code,cg=prior.bound(c,at,symbols[at]['upper_bound'],names['System.@HandleFinally'])
   raw,ng=prior.bound(n,va,max(q['end']for q in chunks),0x404d1c)
   assert not cg['frames']and not ng['frames']
   patches=base.p.prove_body(code,at,c,raw,va,n,bindings,spans=[],finally_handlers=(0x404d1c,))
   indexed=sum(max(0,min(va+len(raw),q['end'])-max(va,q['start']))for q in chunks)
   assert indexed==sum(q['end']-q['start']for q in chunks),'Incomplete native index body'
   row=dict(name=symbol.split('.',1)[1],symbol=symbol,map_symbol=symbol,va=va,compiled_va=at,size=len(code),indexed_bytes=indexed,outside_index_bytes=len(raw)-indexed,
    code=code.hex(),native=raw.hex(),graph=cg,native_graph=ng,patches=patches,status='full_pascal_exact',compiled_sha256=sha(code),native_sha256=sha(raw),
    instruction_sizes=[i.size for i in decode(code,at)],compiled_finally_handlers=[],native_chunks=chunks)
   assert replay_link(code,at,c,va,proof(row))==raw;rows.append(row)
  installed={q['va']for q in rows}
  boundaries=[dict(symbol=k,native_va=v,prefix_sha256=sha(image_bytes(n,v,24)),body_installed=False,source_credit=0)for k,v in sorted(read('targets.json').items())if k in names and v not in installed]
  return dict(functions=rows,classes=classes,globals=globals,retained_array_types=arrays,native_boundaries=boundaries,pins={k:v for k,v in pins.items()if k!='manifest_sha256'}),c,n,index,names,bindings,out,cfg
 except BaseException:
  folder=ROOT/'.local/batch91';folder.mkdir(parents=True,exist_ok=True);(folder/'last-failed-build.json').write_bytes(ENC(dict(directory=str(out))));raise
if __name__=='__main__':
 report,*rest=run()
 try:
  folder=ROOT/'.local/batch91';folder.mkdir(parents=True,exist_ok=True);(folder/'module-proof-draft.json').write_bytes(ENC(report))
  print(json.dumps(dict(functions=len(report['functions']),indexed_bytes=sum(q['indexed_bytes']for q in report['functions']),full_bytes=sum(q['size']for q in report['functions']))))
 finally:cleanup(rest[-2])
