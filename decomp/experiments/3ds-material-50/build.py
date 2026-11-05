from pathlib import Path
import sys,copy,json,shutil,tempfile,importlib.util
if sys.flags.optimize:raise RuntimeError('3DS50 requires enabled assertions')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
spec=importlib.util.spec_from_file_location('_parent50',D/'experiments/3ds-import-49/build.py');parent=importlib.util.module_from_spec(spec);spec.loader.exec_module(parent)
p=parent.p;carrier_compile=parent.carrier_compile;meta=parent.meta
from library_batch import map_entries
from graph_link import code_symbols
from rtl_catalog import canonical
import d7_material_typed_link as typed
import d7_case_link as plain_case
sys.path.insert(0,str(D/'experiments/save-replay-19'))
_cspec=importlib.util.spec_from_file_location('_material50_case19',D/'experiments/save-replay-19/case_finally.py');case=importlib.util.module_from_spec(_cspec);_cspec.loader.exec_module(case)
import capstone
RUNTIMES=[0x404d1c,0x404b94,0x404d7c,0x404dd0,0x405400]
TARGETS={'C3Material3DS.GetOrAllocateMaterial':0x54efe4}
ORDINARY={
 'TMaterialColor.SetColor':0x4e9a90,'TMaterialColor.SetVector':0x4e9bf0,
 'TMaterialFace.SetAmbient':0x4ea008,'TMaterialFace.SetDiffuse':0x4ea01c,'TMaterialFace.SetEmission':0x4ea030,'TMaterialFace.SetSpecular':0x4ea044,'TMaterialFace.SetPolygonMode':0x4ea058,'TMaterialFace.SetShininess':0x4ea064,
 'TMaterialTexture.NotifyImageChange':0x4ebd54,'TMaterialTexture.NotifyParamsChange':0x4ebd60,
 'TMaterialTexture.MipmapControlEnabledStored':0x4ebd6c,'TMaterialTexture.SetMipmapControlEnabled':0x4ebd78,'TMaterialTexture.GetMipmapControlEnabled':0x4ebdd0,
 'TMaterialTexture.SetMipmapControlBaseLevel':0x4ebdd8,'TMaterialTexture.GetMipmapControlBaseLevel':0x4ebdfc,'TMaterialTexture.SetMipmapControlMaxLevel':0x4ebe24,'TMaterialTexture.GetMipmapControlMaxLevel':0x4ebe48,
 'TMaterialTexture.SetMipmapControlMinLOD':0x4ebe70,'TMaterialTexture.GetMipmapControlMinLOD':0x4ebe94,'TMaterialTexture.SetMipmapControlMaxLOD':0x4ebec8,'TMaterialTexture.GetMipmapControlMaxLOD':0x4ebeec,
 'TMaterialTexture.SetMagFilter':0x4ec0f4,'TMaterialTexture.GetEnabled':0x4ec1a4,'TMaterialTexture.SetEnvColor':0x4ec1ac,'TMaterialTexture.SetNormalMapScale':0x4ec1c4,'TMaterialTexture.SetFilteringQuality':0x4ec240,
 'TMaterialTexture.SetMappingSCoordinates':0x4ec2c8,'TMaterialTexture.SetMappingTCoordinates':0x4ec308,'TMaterialTexture.SetMappingRCoordinates':0x4ec348,'TMaterialTexture.SetMappingQCoordinates':0x4ec388,
 'TSurfaceMaterial.GetTexture':0x4ef158,'TSurfaceMaterial.SetFrontProperties':0x4ef128,'TSurfaceMaterial.SetBlendingMode':0x4ef134,'TSurfaceMaterial.SetFaceCulling':0x4ef2a0,
 'TLibraryMaterials.Add':0x4f0c24,'TLibraryMaterial.ComputeNameHashKey':0x4f076c,'TLibraryMaterial.SetRequested':0x4f08f8,
 'TLibraryMaterials.GetLibMaterialByName':0x4f0d48,'TLibraryMaterials.GetLibMaterialIndexByName':0x4f0db4}
TARGETS.update({'C3MaterialNative.'+k:v for k,v in ORDINARY.items()})
TARGETS['C3MaterialPacket.ReadMatEntryChunk']=0x548a18
TARGETS.update({'C3MaterialPacket.InitBitmap':0x5482d8,'C3MaterialPacket.InitMaterial':0x548324,'C3MaterialPacket.ReadPercentageChunk':0x5484c8,'C3MaterialPacket.GetBitmapChunk':0x54855c})
from graph_link import bounded_body
from address_link import address_fields,resource_string_identity
import struct

def run():
 n,index,m,pins=p.inputs();cfg=copy.deepcopy(m['pascal'])
 for key in ['compiler','library_directory']:cfg[key]=str((D/'recovered'/cfg[key]).resolve())
 for key in ['libraries','compiler_support']:
  for row in cfg.get(key,[]):row['path']=str((D/'recovered'/row['path']).resolve())
 cfg.update(compiler_profile=carrier_compile.PROFILE,source_directory='pascal-3ds-material',entry_point='MaterialProbe.dpr',output_image='MaterialProbe.dll');out=Path(tempfile.mkdtemp(prefix='c3-3ds50-'))
 for name in ['pascal-3ds-material','pascal-3ds-import','pascal-3ds-support','pascal-mesh-geometry']:shutil.copytree(D/'recovered'/name,out/name,ignore=shutil.ignore_patterns('build','__pycache__'))
 c=carrier_compile.compile_carrier(out,cfg);text=(out/'pascal-3ds-material/build/MaterialProbe.map').read_text();(ROOT/'.local/map50.txt').write_text(text)
 entries=map_entries(text,c);names={q['symbol']:q['address']for q in entries};syms=code_symbols(text,c,'C3Material3DS',allow_methods=True)
 for unit in ['C3MaterialNative','C3MaterialPacket']:syms.update(code_symbols(text,c,unit,allow_methods=True))
 bs={}
 for module in ['3ds-support-47','3ds-import-49']:bs.update(json.loads((D/'experiments'/module/'proof.json').read_bytes())['binding_names'])
 bs.update(TARGETS)
 bs.update({'C3MaterialPacket.ShowError':0x547a94,'System.LoadResString':0x407ae0})
 bs.update({'SysUtils.Trim':0x40c138,'Classes.TCollection.Add':0x425c6c,'Classes.TCollection.GetCount':0x425ddc,'Classes.TCollection.GetItem':0x425de4,'Classes.TCollectionItem.GetIndex':0x425a7c,'System.@AsClass':0x404730,'C3MaterialNative.TShaderTexturesView.SetRequested':0x4eeb40,'C3MaterialNative.CopyVector':0x4a229c,
 'C3MaterialNative.TMaterialTexture.Create':0x4eb9c0,'C3MaterialNative.TMaterialFace.Create':0x4e9ca4,
 'C3MaterialNative.TSurfaceMaterial.NotifyTexMapChange':0x4efcd4,'C3MaterialNative.TTextureItemView.NotifyTexMapChange':0x4ee5f0,
 'C3MaterialNative.TMaterialTexture.GetMappingSCoordinates':0x4ec2a0,'C3MaterialNative.TMaterialTexture.GetMappingTCoordinates':0x4ec2e0,'C3MaterialNative.TMaterialTexture.GetMappingRCoordinates':0x4ec320,'C3MaterialNative.TMaterialTexture.GetMappingQCoordinates':0x4ec360,
 'C3MaterialNative.TMipmapView.Create':0x4eb960,'C3MaterialNative.TMipmapView.SetBaseLevel':0x4eb844,'C3MaterialNative.TMipmapView.SetMaxLevel':0x4eb858,
 'C3MaterialNative.TMipmapView.SetMinLOD':0x4eb86c,'C3MaterialNative.TMipmapView.SetMaxLOD':0x4eb890,
 'C3MaterialNative.TMipmapView.DefaultBaseLevel':0x4eb8e4,'C3MaterialNative.TMipmapView.DefaultMaxLevel':0x4eb8e8,'C3MaterialNative.TMipmapView.DefaultMinLOD':0x4eb8f0,'C3MaterialNative.TMipmapView.DefaultMaxLOD':0x4eb900,'SysUtils.FreeAndNil':0x89151c})
 bs.update({'C3MaterialNative.VectorMake':0x4a21e8,'C3MaterialNative.ScaleVector':0x4a35f4,'C3MaterialNative.RoundSingle':0x4a6a5c,
 'C3MaterialNative.TMaterialColor.SetColor':0x4e9a90,'C3MaterialNative.TMaterialFace.SetShininess':0x4ea064,
 'C3MaterialNative.TMaterialTexture.SetDisabled':0x4ec124,'C3MaterialNative.TMaterialTexture.SetTextureMode':0x4ec114,
 'C3MaterialNative.TSurfaceMaterial.GetTexture':0x4ef158,'C3MaterialNative.TLibraryMaterial.SetName':0x4f0798,
 'C3MaterialNative.TLibraryMaterials.Add':0x4f0c24,'C3MaterialNative.TLibraryMaterials.GetLibMaterialByName':0x4f0d48,
 'System.@HandleFinally':0x404d1c,'System.@HandleOnException':0x404b94,'System.@RaiseAgain':0x404d7c,'System.@DoneExcept':0x404dd0,'System.@LStrClr':0x405400})
 bindings={names[k]:v for k,v in bs.items()if k in names}
 cat=json.loads((D/'reference/library_matches.json').read_bytes());cn={canonical(k):v for k,v in names.items()}
 for q in cat['matches']+cat['identities']:
  if canonical(q['symbol'])in cn:bindings[cn[canonical(q['symbol'])]]=int(q['address'],16)
 for cls,va in [('TMaterialMeshView',0x4f6c38),('ETexture',0x4e9230),('TMaterialTexture',0x4e7ea8),('TSurfaceMaterial',0x4e8ac4),('TTextureItemView',0x4e8374),('TMipmapView',0x4e7d90),('TLibraryMaterial',0x4e8dcc)]:
  vs=meta.vmts(c,cls);assert len(vs)==1,(cls,vs)
  v,=vs;key='C3Material3DS.ClassRef_'+cls;names[key]=v-76;bs[key]=va-76;bindings[v-76]=va-76
 at=names['C3MaterialPacket.ReadMatEntryChunk'];_,_,ins,fields=case.bounded(c,at,syms[at]['upper_bound'],[names['System.@HandleFinally']])
 native_descriptor=struct.unpack('<I',p.image_bytes(n,0x8fcb60,4))[0];native_resource=resource_string_identity(n,native_descriptor);assert native_resource
 slots=[]
 for f in fields:
  if f.kind=='image_memory'and f.width==4:
   pointer=struct.unpack('<I',p.image_bytes(c,f.target,4))[0]
   identity=resource_string_identity(c,pointer)
   if identity and identity[1]==native_resource[1]:slots.append((f.target,pointer,identity[0]))
 assert slots and len(set(slots))==1,slots
 slot,descriptor,module=slots[0];key='C3MaterialPacket.Import_InvalidChunk';names[key]=slot;bs[key]=0x8fcb60;bindings[slot]=0x8fcb60
 bs['System.HInstance']=native_resource[0];names['System.HInstance']=module;bindings[module]=native_resource[0]
 rows=[]
 for sym,va in TARGETS.items():
  if sym not in names:print('NOT RETAINED',sym);continue
  at=names[sym]
  try:
   if sym.startswith('C3Material3DS.'):
    code,g,_,_=typed.bounded(c,at,syms[at]['upper_bound'],[k for k,v in bindings.items()if v in RUNTIMES]);raw,ng,_,_=typed.bounded(n,va,va+517,RUNTIMES)
   elif sym.endswith('ReadMatEntryChunk'):
    code,g,_,_=case.bounded(c,at,syms[at]['upper_bound'],[names['System.@HandleFinally']]);raw,ng,_,_=case.bounded(n,va,min(int(k)for k in index['ranges']if int(k)>va),[0x404d1c])
   elif sym.endswith('GetBitmapChunk'):
    code,g,_,_=plain_case.bounded(c,at,syms[at]['upper_bound']);raw,ng,_,_=plain_case.bounded(n,va,min(int(k)for k in index['ranges']if int(k)>va))
   else:
    code,g=bounded_body(c,at,syms[at]['upper_bound'],profile='recovery');raw,ng=bounded_body(n,va,min(int(k)for k in index['ranges']if int(k)>va),profile='recovery')
  except ValueError as e:rows.append(dict(symbol=sym,va=va,status=str(e)));print(sym,str(e));continue
  q=dict(symbol=sym,va=va,compiled_va=at,size=len(code),native_size=len(raw),code=code.hex(),native=raw.hex(),graph=g,native_graph=ng)
  try:
   q['patches']=typed.prove(code,at,c,raw,va,n,bindings,spans=[],finally_handlers=RUNTIMES)[0]if sym.startswith('C3Material3DS.')else case.prove(code,at,c,raw,va,n,bindings,finally_handlers=[0x404d1c])[0]if sym.endswith('ReadMatEntryChunk')else plain_case.prove(code,at,c,raw,va,n,bindings)[0]if sym.endswith('GetBitmapChunk')else p.prove_body(code,at,c,raw,va,n,bindings,spans=[]);q['status']='MATCH'
  except ValueError as e:q['status']=str(e)
  rows.append(q);print(sym,q['size'],q['native_size'],q['status'],flush=True)
 for sym,at in names.items():
  if sym.startswith(('C3Material3DS.','C3MaterialNative.','C3MaterialPacket.'))and at in syms:
   size=syms[at]['upper_bound']-at;code=p.image_bytes(c,at,size)
   (out/(sym+'.asm')).write_text('\n'.join('%08X %-22s %s %s'%(i.address,i.bytes.hex(),i.mnemonic,i.op_str)for i in capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32).disasm(code,at))+'\n')
 r=dict(functions=rows,binding_names=bs,pins={k:v for k,v in pins.items()if k!='manifest_sha256'})
 (ROOT/'.local/probe50.json').write_text(json.dumps(dict(r,out=str(out),names=names),indent=2,default=vars)+'\n')
 print(out,flush=True)
 return r,c,n,index,names,bindings,out,cfg,entries
if __name__=='__main__':run()
