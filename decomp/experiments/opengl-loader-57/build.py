"""Fresh named ABI, complete Pascal/MAP/CFG and relocation proof for GL57."""
import sys,json,copy,shutil,tempfile,importlib.util,struct
from pathlib import Path
if sys.flags.optimize:raise RuntimeError('GL57 requires enabled assertions')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sp=importlib.util.spec_from_file_location('_gl57_base55',D/'experiments/model-assets-55/build.py');b=importlib.util.module_from_spec(sp);sp.loader.exec_module(b)
p=b.p;carrier_compile=b.carrier_compile;meta=b.meta;rtti53=b.rtti53
sys.path.insert(0,str(EXP));import named_loader_bounds as loader
from address_link import image_bytes,decode,address_fields,relocation_types,resource_string_identity
UNIT='pascal-opengl';TARGETS=json.loads((EXP/'targets.json').read_bytes())
u32=lambda pe,a:int.from_bytes(image_bytes(pe,a,4),'little')

def bounded(pe,at,upper,names,symbol,native=False):
 try:return b.bound(pe,at,upper,names,symbol.replace('.CreateAndAllocate','.Create'),native)
 except ValueError as error:
  if not str(error).startswith('map_finally_upper_invalid'):raise
  limit=min(upper,at+8192);code,g=b.bound(pe,at,limit,names,symbol,native)
  return code,dict(kind='unchanged_finally_parser_narrower_MAP_bound',original_map_upper=upper,conservative_upper=limit,complete_proof=g)

def array_schema(pe,slot):
 rel=relocation_types(pe);assert rel.get(slot)==3;ti=u32(pe,slot);assert image_bytes(pe,ti,1)==b'\x11'
 at=ti+2+image_bytes(pe,ti+1,1)[0];width,managed,variant,element=struct.unpack('<IIII',image_bytes(pe,at,16));assert width in [1,4,16]and managed==0
 result=dict(width=width,managed=managed,variant=variant,element=None)
 if element:
  assert rel.get(at+12)==rel.get(element)==3;et=u32(pe,element);kind=image_bytes(pe,et,1)[0];assert kind in [1,3]
  payload=et+2+image_bytes(pe,et+1,1)[0];ordinal,lo,hi=struct.unpack('<Bii',image_bytes(pe,payload,9));result['element']=dict(kind=kind,ordinal=ordinal,lo=lo,hi=hi)
 if width==16:assert result==dict(width=16,managed=0,variant=0xffffffff,element=None)
 return result

def run():
 n,index,m,pins=p.inputs();cfg=copy.deepcopy(m['pascal'])
 for k in ['compiler','library_directory']:cfg[k]=str((D/'recovered'/cfg[k]).resolve())
 for k in ['libraries','compiler_support']:
  for q in cfg.get(k,[]):q['path']=str((D/'recovered'/q['path']).resolve())
 cfg.update(compiler_profile=carrier_compile.PROFILE,source_directory=UNIT,entry_point='GLProbe.dpr',output_image='GLProbe.dll')
 out=Path(tempfile.mkdtemp(prefix='c3-gl57-'));shutil.copytree(D/'recovered'/UNIT,out/UNIT,ignore=shutil.ignore_patterns('build','__pycache__'))
 c=carrier_compile.compile_carrier(out,cfg);text=(out/UNIT/'build/GLProbe.map').read_text();entries=b.b.b.map_entries(text,c);names={}
 for e in entries:names.setdefault(e['symbol'],e['address'])
 bindings={};evidence=[];relc=relocation_types(c);reln=relocation_types(n)
 def bind(at,target):
  assert at not in bindings or bindings[at]==target,(hex(at),hex(target),hex(bindings.get(at,0)))
  bindings[at]=target
 for q in json.loads((EXP/'bindings.json').read_bytes()):
  kind,name,nt=q['kind'],q['name'],q['native']
  if kind=='class':
   cv,=meta.vmts(c,name);at=cv-76;assert u32(c,at+36)==u32(n,nt+36);bind(at,nt);evidence.append(q|dict(compiled_va=at,size=u32(c,at+36)));continue
  if name not in names:raise ValueError('Missing named binding '+name)
  at=names[name]
  if kind=='slot':
   cells=[a for a,k in relc.items()if k==3 and not c.get_section_by_rva(a-c.OPTIONAL_HEADER.ImageBase).Characteristics&0x20000000 and u32(c,a)==at]
   cell,=cells;assert reln.get(nt)==3;target=u32(n,nt);assert bindings.get(at,target)==target
   bind(cell,nt);bind(at,target);evidence.append(q|dict(compiled_va=cell,compiled_pointee=at,native_pointee=target));continue
  if name.startswith('C3GLImports.'):
   assert image_bytes(n,nt,2)==b'\xff\x25';iat=u32(n,nt+2)
   imported,= [(lib.dll.decode().lower(),z.name.decode())for lib in n.DIRECTORY_ENTRY_IMPORT for z in lib.imports if z.address==iat]
   assert imported[1]==name.split('.')[-1] and imported[0]in ['opengl32.dll','glu32.dll']
   evidence.append(q|dict(kind='original_named_DLL_import',DLL=imported[0],export=imported[1]))
  section=c.get_section_by_rva(at-c.OPTIONAL_HEADER.ImageBase)
  if not section.Characteristics&0x20000000:
   width=1 if name in ['C3GLInfo.CachedVendor','C3XOpenGL.xglMapTexCoordMode','C3XOpenGL.vUpdNewMode','C3XOpenGL.vSecondTextureUnitForbidden','C3GLContext.vIgnoreContextActivationFailures']or name.startswith('C3GLProcedures.GL_')or name.startswith('C3GLProcedures.WGL_')or name.startswith('C3GLProcedures.GLU_')else 4
   assert b.initial(c,at,width)==b.initial(n,nt,width),(name,hex(at),hex(nt))
   evidence.append(q|dict(kind='named_initial_state',compiled_va=at,width=width,hex=b.initial(c,at,width).hex()))
  bind(at,nt)
 # All public proc slots/capabilities have a named ABI and pinned initial state.
 registry=json.loads((EXP/'procedures.json').read_bytes())
 for q in registry['exports']:
  at=names['C3GLProcedures.'+q['symbol']];assert b.initial(c,at,4)==b.initial(n,q['slot'],4)==bytes(4);bind(at,q['slot'])
 for q in json.loads((EXP/'capabilities.json').read_bytes())['flags']:
  at=names['C3GLProcedures.'+q['symbol']];assert b.initial(c,at,1)==b.initial(n,q['slot'],1)==bytes(1);bind(at,q['slot'])
 bind(names['SysInit.HInstance'],resource_string_identity(n,0x4bf9fc)[0])
 for name,va in TARGETS.items():bind(names[name],va)
 syms={}
 for unit in ['C3GLProcedures','C3GLInfo','C3GLContextState','C3GLContext','C3XOpenGL']:syms.update(b.b.b.code_symbols(text,c,unit,allow_methods=True))
 # Anonymous RTTI is identified by a named consumer and exact operand role, then
 # compared structurally. It is never accepted as an unnamed code boundary.
 for q in json.loads((EXP/'array-roles.json').read_bytes()):
  at=names[q['symbol']];va=TARGETS[q['symbol']];offset=q['offset'];role_code,_=bounded(c,at,syms[at]['upper_bound'],names,q['symbol']);field,=[f for f in address_fields(decode(role_code,at),at,c)if f.offset==offset]
  assert field.width==4 and array_schema(c,field.target)==array_schema(n,q['native'])
  bind(field.target,q['native']);evidence.append(q|dict(kind='typed_array_operand',compiled_va=field.target,schema=array_schema(c,field.target)))
 starts=sorted(set(int(k)for k in index['ranges'])|set(TARGETS.values()));rows=[]
 for symbol,va in TARGETS.items():
  at=names[symbol];upper=syms[at]['upper_bound'];end=min(x for x in starts if x>va)
  if symbol in ['C3GLProcedures.ReadExtensions','C3GLProcedures.ReadWGLExtensions']:
   records=[q for q in registry['lookups']if q['loader']==symbol.split('.')[-1]];fallback=dict(registry['fallback'],after=982)if va==0x4b03d0 else None
   tails=['C3GLProcedures.ReadWGLExtensions','C3GLInfo.GetGLVendor','C3GLInfo.GetGLVersionDigits','C3GLInfo.GetRendererDigits']if fallback else[]
   code,g=loader.bounded(c,at,upper,records,{q['symbol']:names['C3GLProcedures.'+q['symbol']]for q in registry['exports']},names['C3GLNative.GLGetProcAddress'],[names[x]for x in tails],fallback)
   raw,ng=loader.bounded(n,va,end,records,{q['symbol']:q['slot']for q in registry['exports']},0x4b02fc,[TARGETS[x]for x in tails],fallback)
   for a,z in zip(g['registry'],ng['registry']):bind(a['literal'],z['literal'])
  else:code,g=bounded(c,at,upper,names,symbol);raw,ng=bounded(n,va,end,names,symbol,True)
  row=dict(symbol=symbol,va=va,compiled_va=at,size=len(code),native_size=len(raw),code=code.hex(),native=raw.hex(),graph=g,native_graph=ng)
  try:row['patches']=p.prove_body(code,at,c,raw,va,n,bindings,spans=[],finally_handlers=(0x404d1c,));row['status']='MATCH'
  except ValueError as error:row['status']=str(error);print(symbol,len(code),len(raw),row['status'],flush=True)
  rows.append(row)
 print('gl57',sum(q['status']=='MATCH'for q in rows),'full',sum(q['size']for q in rows if q['status']=='MATCH'),flush=True)
 return dict(functions=rows,boundaries=evidence,pins={k:v for k,v in pins.items()if k!='manifest_sha256'}),c,n,index,names,bindings,out,cfg,entries
if __name__=='__main__':
 r,*_=run();(ROOT/'.local/prod-proof57.json').write_bytes((json.dumps(r,indent=2,default=vars)+'\n').encode())
