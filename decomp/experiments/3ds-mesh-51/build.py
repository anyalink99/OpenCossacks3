"""Fresh D7 whole-body mesh utility compiler/link proof; old checkers unchanged."""
from pathlib import Path
import sys,copy,json,shutil,tempfile,importlib.util,struct
if sys.flags.optimize:raise RuntimeError('3DS51 requires enabled assertions')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
spec=importlib.util.spec_from_file_location('_parent51',D/'experiments/3ds-material-50/build.py');parent=importlib.util.module_from_spec(spec);spec.loader.exec_module(parent)
p=parent.p;carrier_compile=parent.carrier_compile;meta=parent.meta;scalar=parent.parent.parent.parent.scalar_result_bounds
from library_batch import map_entries
from graph_link import code_symbols,bounded_body
from rtl_catalog import canonical
from address_link import address_fields,resource_string_identity,relocation_types,image_bytes
import capstone
TARGETS={'ShowError': 5536404, 'ShowErrorFormatted': 5536488, 'AddChild': 5536580, 'AddChildOrdered': 5536608, 'FindChunk': 5536724, 'FindNextChunk': 5536784, 'InitChunk': 5537500, 'InitChunkList': 5537628, 'ReleaseChunk': 5537792, 'ReleaseChunkList': 5537840, 'UpdateMatEntryList': 5537908, 'UpdateNamedObjectList': 5538124, 'GetMaterialCount': 5538304, 'FindMatEntryByIndex': 5538332, 'ReleaseMaterial': 5538824, 'GetChunkValue': 5543220, 'GetMaterialByIndex': 5543912, 'GetMeshCount': 5544064, 'GetMeshMatCount': 5544132, 'RelMeshObjField': 5544172, 'InitMeshObjField': 5544468, 'InitMeshObj': 5545664, 'ReleaseMeshObj': 5545852, 'GetMeshEntryChunk': 5545888, 'GetMeshByIndex': 5547288, 'ReleaseLight': 5547540, 'ReleaseCamera': 5547596, 'ReleaseCameraMotion': 5547612, 'ReleaseAmbientLightMotion': 5547736, 'ReleaseObjectMotion': 5547788, 'ReleaseOmnilightMotion': 5547924, 'ReleaseSpotlightMotion': 5548000}
_cspec=importlib.util.spec_from_file_location('_mesh51_records',D/'experiments/3ds-support-47/contracts.py');record_contract=importlib.util.module_from_spec(_cspec);_cspec.loader.exec_module(record_contract)
def slot_binding(c,n,left,right,names):
 if left.kind!='image_memory'or right.kind!='image_memory'or left.width!=4 or right.width!=4:return None
 try:
  assert relocation_types(c).get(left.target)==relocation_types(n).get(right.target)==3
  a=struct.unpack('<I',image_bytes(c,left.target,4))[0];b=struct.unpack('<I',image_bytes(n,right.target,4))[0]
  ca=resource_string_identity(c,a);nb=resource_string_identity(n,b)
  if ca and nb and ca[1]==nb[1]:return {'kind':'resource','texts':ca[1],'compiled_descriptor':a,'native_descriptor':b,'compiled_module':ca[0],'native_module':nb[0]}
  try:
   ca=record_contract.record_schema(c,left.target);nb=record_contract.record_schema(n,right.target)
   if ca==nb:return {'kind':'managed_record','schema':ca}
  except(AssertionError,ValueError,struct.error):pass
  for key,width in [('DefTextVert3DS',8),('DefFace3DS',8),('DefObjMat3DS',12)]:
   if names.get('C3Const3DS.'+key)==a and image_bytes(c,a,width)==image_bytes(n,b,width):return {'kind':'imported_default','symbol':'C3Const3DS.'+key,'width':width,'hex':image_bytes(c,a,width).hex()}
 except(AssertionError,ValueError,struct.error):pass
 return None
def bound(pe,start,upper,runtime,short):
 if short=='GetChunkValue':return parent.plain_case.bounded(pe,start,upper)[0:2]
 raw=image_bytes(pe,start,min(80,upper-start))
 if raw.startswith(bytes.fromhex('558bec'))and bytes.fromhex('33c05568')in raw:return scalar.bounded(pe,start,upper,runtime,1)
 return bounded_body(pe,start,upper,profile='recovery')
def run():
 n,index,m,pins=p.inputs();cfg=copy.deepcopy(m['pascal'])
 for key in ['compiler','library_directory']:cfg[key]=str((D/'recovered'/cfg[key]).resolve())
 for key in ['libraries','compiler_support']:
  for row in cfg.get(key,[]):row['path']=str((D/'recovered'/row['path']).resolve())
 cfg.update(compiler_profile=carrier_compile.PROFILE,source_directory='pascal-3ds-mesh',entry_point='MeshPacketProbe.dpr',output_image='MeshPacketProbe.dll');out=Path(tempfile.mkdtemp(prefix='c3-3ds51-'))
 for name in ['pascal-3ds-mesh','pascal-3ds-material','pascal-3ds-payload','pascal-3ds-support']:shutil.copytree(D/'recovered'/name,out/name,ignore=shutil.ignore_patterns('build','__pycache__'))
 c=carrier_compile.compile_carrier(out,cfg);text=(out/'pascal-3ds-mesh/build/MeshPacketProbe.map').read_text();entries=map_entries(text,c);names={q['symbol']:q['address']for q in entries};syms=code_symbols(text,c,'C3MeshPacket',allow_methods=True)
 bs={}
 for module in ['3ds-support-47','3ds-payload-48','3ds-material-50']:bs.update(json.loads((D/'experiments'/module/'proof.json').read_bytes())['binding_names'])
 bs.update({'C3MeshPacket.'+k:v for k,v in TARGETS.items()})
 bs.update({'System.@HandleFinally':0x404d1c,'System.@RaiseExcept':0x404d54,'System.LoadResString':0x407ae0,'SysUtils.Exception.Create':0x410dd4,'SysUtils.Exception.CreateFmt':0x410e10,'System.@GetMem':0x402e7c,'System.@FreeMem':0x402eac,'System.@ReallocMem':0x402ecc,'SysUtils.AllocMem':0x40bc58})
 bindings={names[k]:v for k,v in bs.items()if k in names}
 cat=json.loads((D/'reference/library_matches.json').read_bytes());cn={canonical(k):v for k,v in names.items()}
 for q in cat['matches']+cat['identities']:
  if canonical(q['symbol'])in cn:bindings[cn[canonical(q['symbol'])]]=int(q['address'],16)
 v,=meta.vmts(c,'E3DSError');key='C3MeshPacket.ClassRef_E3DSError';names[key]=v-76;bs[key]=0x547a3c;bindings[v-76]=0x547a3c
 rows=[];slots={}
 for short,va in TARGETS.items():
  sym='C3MeshPacket.'+short;at=names[sym];upper=min(int(k)for k in index['ranges']if int(k)>va)
  try:
   code,g=bound(c,at,syms[at]['upper_bound'],names['System.@HandleFinally'],short);raw,ng=bound(n,va,upper,0x404d1c,short)
   q=dict(symbol=sym,va=va,compiled_va=at,size=len(code),native_size=len(raw),code=code.hex(),native=raw.hex(),graph=g,native_graph=ng)
   if len(code)==len(raw)and short!='GetChunkValue':
    a=p.decode(code,at);b=p.decode(raw,va)
    if [i.size for i in a]==[i.size for i in b]:
     af=address_fields(a,at,c);bf=address_fields(b,va,n)
     for l,rr in zip(af,bf):
      if(l.offset,l.width,l.kind)!=(rr.offset,rr.width,rr.kind):continue
      if bindings.get(l.target)==rr.target:continue
      evidence=slot_binding(c,n,l,rr,names)
      if evidence:
       label='C3MeshPacket.Slot_%08X'%rr.target
       names[label]=l.target;bs[label]=rr.target;bindings[l.target]=rr.target;slots[label]=dict(evidence,compiled_slot=l.target,native_slot=rr.target)
       if evidence['kind']=='resource':bindings[evidence['compiled_module']]=evidence['native_module'];bs['System.HInstance']=evidence['native_module']
   try:
    q['patches']=parent.plain_case.prove(code,at,c,raw,va,n,bindings)[0]if short=='GetChunkValue'else p.prove_body(code,at,c,raw,va,n,bindings,spans=[],finally_handlers=(0x404d1c,));q['status']='MATCH'
   except ValueError as e:q['status']=str(e)
   for side,start,blob in [('source',at,code),('native',va,raw)]:
    (out/(short+'.'+side+'.asm')).write_text('\n'.join('%08X %-22s %s %s'%(i.address,i.bytes.hex(),i.mnemonic,i.op_str)for i in capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32).disasm(blob,start))+'\n')
  except ValueError as e:q=dict(symbol=sym,va=va,status=str(e))
  rows.append(q);print(short,q.get('size'),q.get('native_size'),q['status'],flush=True)
 r=dict(functions=rows,binding_names=bs,slot_evidence=slots,pins={k:v for k,v in pins.items()if k!='manifest_sha256'})
 (ROOT/'.local/probe51.json').write_text(json.dumps(dict(r,out=str(out),names=names),indent=2,default=vars)+'\n',encoding='utf-8',newline='\n');print(out,flush=True)
 return r,c,n,index,names,bindings,out,cfg,entries
if __name__=='__main__':run()
