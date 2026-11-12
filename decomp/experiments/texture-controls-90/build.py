"""Complete asset bodies through unchanged Pascal/MAP/CFG/replay checkers."""
from pathlib import Path
import bisect,copy,importlib.util,json,shutil,sys,tempfile
if sys.flags.optimize:raise RuntimeError('Assets88 requires enabled assertions')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
def load(name,path):
 spec=importlib.util.spec_from_file_location(name,path);m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m);return m
prior=load('_assets88_prior65',D/'experiments/script-object-api-65/build.py');base=prior.base
from address_link import image_bytes,sha,decode,replay_link,relocation_types
from graph_link import code_symbols
UNIT='pascal-texture-controls-90';MODULE='texture-controls-90';ENTRY='TextureProbe90'
ENC=lambda value:(json.dumps(value,indent=2,sort_keys=True)+'\n').encode()
read=lambda name:json.loads((EXP/name).read_bytes())
def settings(manifest):
 cfg=copy.deepcopy(manifest['pascal'])
 for key in ['compiler','library_directory']:cfg[key]=str((D/'recovered'/cfg[key]).resolve())
 for key in ['libraries','compiler_support']:
  for row in cfg.get(key,[]):row['path']=str((D/'recovered'/row['path']).resolve())
 cfg.update(compiler_profile=base.carrier_compile.PROFILE,source_directory=UNIT,entry_point=ENTRY+'.dpr',output_image=ENTRY+'.dll')
 if(EXP/'unit-directories.json').exists():cfg['unit_directories']=read('unit-directories.json')
 return cfg

def stage_sources(project,out,cfg):
 for name in[UNIT,*cfg.get('unit_directories',[])]:
  shutil.copytree(project/name,out/name,ignore=shutil.ignore_patterns('build','__pycache__'))
def cleanup(out):
 target=out.resolve();assert target.parent==Path(tempfile.gettempdir()).resolve()and target.name.startswith('c3-texture90-');shutil.rmtree(target)
def proof(q):
 return dict(schema=1,native_va=q['va'],**{k:q[k]for k in ['compiled_va','size','compiled_sha256','native_sha256','instruction_sizes','patches','compiled_finally_handlers']})

def native_upper(n,va,index,spec):
 upper=max(q['end']for q in index['ranges'][str(va)]['chunks'])
 if spec.get('native_has_finally'):
  if spec.get('owner_bound')!='indexed_chunks':upper=prior.native_bounds.upper(n,va,index,0x404d1c)
  assert upper==spec['owned_upper'],'Independent finally owner extent changed'
 return upper

def bind_tables(c,n,index,names,bindings,config):
 facts=[]
 for spec in config:
  width=spec['width'];raw=bytes.fromhex(spec['hex']);assert width==len(raw)and width in(4,16,72)
  at=names[spec['symbol']];va=spec['native_va']
  assert image_bytes(c,at,width)==image_bytes(n,va,width)==raw,'Whole typed table payload differs'
  assert not any(q['start']<va+width and va<q['end']for row in index['ranges'].values()for q in row['chunks'])
  for pe,a in[(c,at),(n,va)]:
   section=pe.get_section_by_rva(a-pe.OPTIONAL_HEADER.ImageBase)
   assert section and not section.Characteristics&0x20000000
   assert a+width<=pe.OPTIONAL_HEADER.ImageBase+section.VirtualAddress+section.Misc_VirtualSize
  assert at not in bindings;bindings[at]=va
  cell_facts=bind_import_cell(c,n,at,va,spec['native_cell'],bindings)if'native_cell'in spec else{}
  facts.append(dict(spec,compiled_va=at,payload_sha256=sha(raw),source_data_installed=False,native_storage_retained=True,source_credit=0,**cell_facts))
 return facts

def bind_import_cell(c,n,compiled_variable,native_variable,native_cell,bindings):
 assert native_cell%4==0
 def cells(pe,target):
  candidates=[]
  for address,kind in relocation_types(pe).items():
   if kind!=3:continue
   section=pe.get_section_by_rva(address-pe.OPTIONAL_HEADER.ImageBase)
   if section and not section.Characteristics&0x20000000 and image_bytes(pe,address,4)==target.to_bytes(4,'little'):candidates.append(address)
  return candidates
 assert native_cell in cells(n,native_variable),'Native imported cell target/relocation differs'
 compiled=cells(c,compiled_variable);assert len(compiled)==1,'Source imported cell is not unique'
 cell=compiled[0];assert cell not in bindings;bindings[cell]=native_cell
 return dict(compiled_cell=cell,native_cell=native_cell,cell_width=4)

def bind_enum_tables(c,n,names,bindings,config):
 facts=[]
 for spec in config:
  width=spec['width'];values=spec['strings'];assert width==4*len(values)and 1<=len(values)<=32
  at=names[spec['symbol']];va=spec['native_variable']
  for pe,address in[(c,at),(n,va)]:
   section=pe.get_section_by_rva(address-pe.OPTIONAL_HEADER.ImageBase)
   assert section and not section.Characteristics&0x20000000
   assert address+width<=pe.OPTIONAL_HEADER.ImageBase+section.VirtualAddress+section.Misc_VirtualSize
  for i,value in enumerate(values):
   ptr=int.from_bytes(image_bytes(n,va+4*i,4),'little')
   assert int.from_bytes(image_bytes(n,ptr-8,4),'little')==0xffffffff
   expected=value.encode('ascii');assert int.from_bytes(image_bytes(n,ptr-4,4),'little')==len(expected)
   assert image_bytes(n,ptr,len(expected)+1)==expected+b'\0'
  source_section=c.get_section_by_rva(at-c.OPTIONAL_HEADER.ImageBase)
  assert source_section.get_data(at-c.OPTIONAL_HEADER.ImageBase,width).ljust(width,b'\0')==bytes(width),'Source enum table unexpectedly initialized'
  assert at not in bindings;bindings[at]=va
  cell_facts={}
  if 'native_cell'in spec:
   cell_facts=bind_import_cell(c,n,at,va,spec['native_cell'],bindings)
  facts.append(dict(spec,compiled_variable=at,source_variable_installed=False,retained_native_storage=True,source_credit=0,**cell_facts))
 return facts


def bind_globals(c,n,names,bindings,config):
 globals=[]
 for spec in config:
  at=names[spec['symbol']];target=spec['native_variable'];width=spec['width']
  assert width in(1,4)
  for pe,address in[(c,at),(n,target)]:
   section=pe.get_section_by_rva(address-pe.OPTIONAL_HEADER.ImageBase)
   assert section and not section.Characteristics&0x20000000
   assert address+width<=pe.OPTIONAL_HEADER.ImageBase+section.VirtualAddress+section.Misc_VirtualSize
  source=c.get_section_by_rva(at-c.OPTIONAL_HEADER.ImageBase)
  assert source.get_data(at-c.OPTIONAL_HEADER.ImageBase,width).ljust(width,b'\0')==bytes(width),'Source retained variable must be zero initialized'
  if'hex'in spec:assert image_bytes(n,target,width)==bytes.fromhex(spec['hex'])
  assert at not in bindings;bindings[at]=target
  cell_facts=bind_import_cell(c,n,at,target,spec['native_cell'],bindings)if'native_cell'in spec else{}
  globals.append(dict(spec,compiled_variable=at,source_variable_installed=False,retained_native_storage=True,**cell_facts))
 return globals

def run():
 n,index,manifest,pins=base.p.inputs();cfg=settings(manifest);out=Path(tempfile.mkdtemp(prefix='c3-texture90-'))
 try:
  stage_sources(D/'recovered',out,cfg)
  c=base.carrier_compile.compile_carrier(out,cfg);text=(out/UNIT/('build/'+ENTRY+'.map')).read_text()
  names={q['symbol']:q['address']for q in base.b.b.b.map_entries(text,c)}
  api=read('api.json');symbols={}
  for unit in sorted({q['symbol'].split('.')[0]for q in api}):symbols.update(code_symbols(text,c,unit,allow_methods=True))
  targets=read('targets.json')if(EXP/'targets.json').exists()else{}
  bindings={names[k]:v for k,v in targets.items()if k in names};bindings.update({names[q['symbol']]:q['va']for q in api})
  classes=[prior.class_reference(c,n,q,bindings)for q in(read('class-refs.json')if(EXP/'class-refs.json').exists()else[])]
  tables=bind_tables(c,n,index,names,bindings,read('retained-tables.json')if(EXP/'retained-tables.json').exists()else[])
  globals=[]
  enum_tables=bind_enum_tables(c,n,names,bindings,read('enum-tables.json')if(EXP/'enum-tables.json').exists()else[])
  globals=bind_globals(c,n,names,bindings,read('direct-globals.json')if(EXP/'direct-globals.json').exists()else[])
  starts=sorted(map(int,index['ranges']));rows=[]
  for spec in api:
   symbol=spec['symbol'];va=spec['va'];at=names[symbol]
   chunks=index['ranges'][str(va)]['chunks']
   # Ordinary indexed bodies use their independently recorded extent. A later
   # unindexed initializer must not become part of this function's SEH input.
   upper=native_upper(n,va,index,spec)
   code,cg=prior.bound(c,at,symbols[at]['upper_bound'],names['System.@HandleFinally'])
   raw,ng=prior.bound(n,va,upper,0x404d1c)
   assert bool(cg['frames'])==bool(ng['frames'])==bool(spec.get('native_has_finally'))
   assert len(code)==len(raw),(symbol,'body_size_differs',len(code),len(raw))
   patches=base.p.prove_body(code,at,c,raw,va,n,bindings,spans=[],finally_handlers=(0x404d1c,))
   indexed=sum(max(0,min(va+len(raw),q['end'])-max(va,q['start']))for q in chunks)
   assert indexed==sum(q['end']-q['start']for q in chunks),(symbol,'incomplete_indexed_body')
   row=dict(name=symbol.split('.',1)[1],symbol=symbol,map_symbol=symbol,va=va,compiled_va=at,size=len(code),indexed_bytes=indexed,outside_index_bytes=len(raw)-indexed,
     code=code.hex(),native=raw.hex(),graph=cg,native_graph=ng,patches=patches,status='full_pascal_exact',compiled_sha256=sha(code),native_sha256=sha(raw),
     instruction_sizes=[i.size for i in decode(code,at)],compiled_finally_handlers=[names['System.@HandleFinally']]if cg['frames']else[],native_chunks=chunks)
   assert replay_link(code,at,c,va,proof(row))==raw
   rows.append(row)
  installed={q['va']for q in rows}
  boundaries=[dict(symbol=k,native_va=v,prefix_sha256=sha(image_bytes(n,v,24)),body_installed=False,source_credit=0)for k,v in sorted(targets.items())if k in names and v not in installed]
  return dict(functions=rows,native_boundaries=boundaries,globals=globals,classes=classes,tables=tables,enum_tables=enum_tables,pins={k:v for k,v in pins.items()if k!='manifest_sha256'}),c,n,index,names,bindings,out,cfg
 except BaseException:
  # Preserve failed compiler/proof evidence in private storage, never Git.
  failure=ROOT/'.local/probe90';failure.mkdir(parents=True,exist_ok=True)
  (failure/'last-failed-probe.json').write_bytes(ENC(dict(directory=str(out))))
  raise
if __name__=='__main__':
 result,*rest=run()
 try:
  folder=ROOT/'.local/probe90';folder.mkdir(exist_ok=True);(folder/'initial-proof.json').write_bytes(ENC(result))
  print(json.dumps(dict(matched=len(result['functions']),indexed_bytes=sum(q['indexed_bytes']for q in result['functions']),full_native_bytes=sum(q['size']for q in result['functions']))))
 finally:cleanup(rest[-2])
