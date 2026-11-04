import sys,json,copy,shutil,tempfile,struct,importlib.util
if sys.flags.optimize:raise RuntimeError('Mesh46 requires enabled assertions')
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sys.path[:0]=[str(D/'toolchain/c3'),str(D/'experiments/save-replay-38'),str(D/'experiments/save-replay-13')]
import ghidra_rpc_pilot as p,carrier_compile,scalar_result_bounds,capstone,d7_case_link
from library_batch import map_entries
from graph_link import code_symbols,bounded_body
from rtl_catalog import canonical
from address_link import relocation_types
sys.path.insert(0,str(D/'experiments/glscene-lifecycle-20261025'))
from constructor_bounds import constructor_body
spec=importlib.util.spec_from_file_location('_mesh46_metadata',D/'experiments/save-replay-18/metadata_contract.py');meta=importlib.util.module_from_spec(spec);spec.loader.exec_module(meta)
TARGETS={'TMeshObjectList.FastMorphRender':0x4fae10,'TMeshObjectList.MorphTo':0x4fb024,'TMeshObjectList.Lerp':0x4fb068,'TMeshObjectList.MorphTargetCount':0x4fb0c0,'TMeshObjectList.SetSecondaryUV':0x4fb1a4,'TMeshObjectList.SetSkinVertexCount':0x4fb1d0,'TMeshObjectList.SetSkinBoneCount':0x4fb214,'TMeshObjectList.SkinVertexCount':0x4fb258,'TMeshObject.DeclareArraysToOpenGL':0x4fa3e4,'TMeshObject.DisableOpenGLArrays':0x4fa650,'TMeshObject.EnableLightMapArray':0x4fa768,'TMeshObject.DisableLightMapArray':0x4fa7b0,'TranslateNewNormal':0x4f7554,'TMeshObject.GetTriangleTexCoords':0x4f9408,'TMeshObject.GetTriangleNormals':0x4f9568,'TMeshObject.GetTriangleData':0x4f96c8,'TMeshObject.AccumulateTriangleData':0x4f9b34,'SortVertexData':0x4f9e78,'TMeshObject.BuildTangentSpace':0x4fa014,
 'TBaseMeshObject.Create':0x4f7318,'TBaseMeshObject.Destroy':0x4f739c,'TBaseMeshObject.WriteToFiler':0x4f73d4,'TBaseMeshObject.ReadFromFiler':0x4f741c,
 'TBaseMeshObject.Clear':0x4f74bc,'TBaseMeshObject.GetExtents':0x4f74d4,'TBaseMeshObject.EnsureExtents':0x4f74e0,'TBaseMeshObject.ContributeToBarycenter':0x4f7514,
 'TBaseMeshObject.Translate':0x4f7544,'TBaseMeshObject.BuildNormals':0x4f75bc,'TBaseMeshObject.ExtractTriangles':0x4f7a74,'TBaseMeshObject.SetVertices':0x4f7abc,'TBaseMeshObject.SetNormals':0x4f7ac8,
 'TMeshObject.CreateOwned':0x4f8e8c,'TMeshObject.Create':0x4f8edc,'TMeshObject.Destroy':0x4f8f74,'TMeshObject.WriteToFiler':0x4f8ff4,'TMeshObject.ReadFromFiler':0x4f90a8,
 'TMeshObject.Clear':0x4f9180,'TMeshObject.ExtractTriangles':0x4f91d0,'TMeshObject.TriangleCount':0x4f9280,'TMeshObject.PrepareMaterialLibraryCache':0x4f92e8,'TMeshObject.DropMaterialLibraryCache':0x4f92f4,
 'TMeshObject.PointInObject':0x4f9328,'TMeshObject.SetColors':0x4f938c,'TMeshObject.ExtraTexCoords':0x4f9398,'TMeshObject.GetPrimaryTexCoords':0x4f93d8,'TMeshObject.SetPrimaryUV':0x4f93e4,'TMeshObject.GetSecondaryTexCoords':0x4f93f0,'TMeshObject.SetSecondaryUV':0x4f93fc,
 'TMeshObject.PrepareBuildList':0x4fa7f0,
 'TMeshObjectList.CreateOwned':0x4fac98,'TMeshObjectList.ReadFromFiler':0x4fad10,'TMeshObjectList.PrepareMaterialLibraryCache':0x4fad58,'TMeshObjectList.DropMaterialLibraryCache':0x4fad84,
 'TMeshObjectList.PrepareBuildList':0x4fada8,'TMeshObjectList.BuildList':0x4faddc,'TMeshObjectList.GetMeshObject':0x4fb2f0,'TMeshObjectList.GetExtents':0x4fb2f8,'TMeshObjectList.Translate':0x4fb3c4,'TMeshObjectList.ExtractTriangles':0x4fb3f0,'TMeshObjectList.TriangleCount':0x4fb530}
DEFERRED={'TBaseMeshObject.Translate':0x4f7544,'TranslateNewNormal':0x4f7554,'TMeshObjectList.ExtractTriangles':0x4fb3f0,'TMeshObjectList.PrepareBuildList':0x4fada8,'TMeshObjectList.BuildList':0x4faddc}
ALL_TARGETS=dict(TARGETS);TARGETS={k:v for k,v in TARGETS.items()if k not in DEFERRED}
def run():
 n,index,m,pins=p.inputs();cfg=copy.deepcopy(m['pascal'])
 for k in ['compiler','library_directory']:cfg[k]=str((D/'recovered'/cfg[k]).resolve())
 for k in ['libraries','compiler_support']:
  for q in cfg.get(k,[]):q['path']=str((D/'recovered'/q['path']).resolve())
 cfg.update(compiler_profile=carrier_compile.PROFILE,source_directory='src',entry_point='MeshProbe.dpr',output_image='MeshProbe.dll');out=Path(tempfile.mkdtemp(prefix='c3-mesh46-'));shutil.copytree(D/'recovered/pascal-mesh-geometry',out/'src');c=carrier_compile.compile_carrier(out,cfg)
 text=(out/'src/build/MeshProbe.map').read_text();entries=map_entries(text,c);names={q['symbol']:q['address']for q in entries};syms=code_symbols(text,c,'C3MeshGeometry',allow_methods=True)
 bs={'C3MeshGeometry.'+k:v for k,v in ALL_TARGETS.items()}
 boundary={'TPersistentObject.Create':0x89d73c,'TPersistentObject.Destroy':0x89d774,'TPersistentObject.WriteToFiler':0x89d868,'TPersistentObject.ReadFromFiler':0x89d86c,'TPersistentObject.RaiseFilerException':0x89d870,
 'TPersistentObjectList.Add':0x89dd90,'TPersistentObjectList.Remove':0x89e038,'TPersistentObjectList.ReadFromFiler':0x89e544,'TPersistentObjectList.Clear':0x89e1a0,
 'TBaseList.SetCount':0x4a95b4,'TBaseList.Clear':0x4a96c4,'TAffineVectorList.Create':0x4a9b84,'TAffineVectorList.Add':0x4a9c10,
 'TAffineVectorList.Get':0x4a9d98,'TAffineVectorList.TranslateItem':0x4a9ef0,'TAffineVectorList.Translate':0x4a9ee0,'TAffineVectorList.Normalize':0x4a9ff8,
 'TIntegerList.Create':0x4aa4e4,'TIntegerList.Get':0x4aa618,'TIntegerList.Put':0x4aa664,'TIntegerList.Add':0x4aa56c,'TIntegerList.AddSerie':0x4aa6a8,
 'TTexPointList.Create':0x4aa3f8,'TVectorList.Create':0x4aa0e0,'TFaceGroups.CreateOwned':0x508fac,'TFaceGroups.Get':0x509074,
 'TFaceGroups.PrepareMaterialLibraryCache':0x50907c,'TFaceGroups.DropMaterialLibraryCache':0x5090a8,'TFaceGroups.AddToTriangles':0x5090cc,
 'AddVector':0x4a23f8,'CalcPlaneNormal':0x4a569c,'NormalizeVector':0x4a328c,'ConvertStripToList':0x4f4fb8,'VectorEquals':0x4a3858,'VectorLerp':0x4a2c00,'VectorSubtract':0x4a2504,'VectorNegate':0x4a3564,'VectorDotProduct':0x4a29d0,'VectorNormalize':0x4a3308,'TMeshMaterial.PrepareBuildList':0x4f00b0,'SetVector':0x4a2188}
 bs.update({'C3MeshNative.'+k:v for k,v in boundary.items()})
 bs.update({'System.TObject.Create':0x404544,'Classes.TList.Get':0x424d50,'Classes.TList.Add':0x424ba4, 'System.@HandleFinally':0x404d1c,'System.@ClassCreate':0x4048ec,'System.@AfterConstruction':0x404944,'System.@BeforeDestruction':0x404954,'System.@ClassDestroy':0x40493c})
 bindings={names[k]:v for k,v in bs.items()if k in names}
 cat=json.loads((D/'reference/library_matches.json').read_bytes());cn={canonical(k):v for k,v in names.items()}
 for q in cat['matches']+cat['identities']:
  if canonical(q['symbol'])in cn:bindings[cn[canonical(q['symbol'])]]=int(q['address'],16)
 for name,native in [('TAffineVectorList',0x4a89f8),('TTexPointList',0x4a8cd8),('TVectorList',0x4a8af8),('TFaceGroups',0x4f6a4c),('TList',0x4223a0),('TIntegerList',0x4a8da8)]:
  v,=meta.vmts(c,name);key='C3MeshNative.ClassRef_'+name;names[key]=v-76;bs[key]=native-76;bindings[v-76]=native-76
 # Separate-unit variable accesses deliberately reproduce imported native slots.
 if 'C3MeshSlots.NullVector'in names:
  at=names['C3MeshGeometry.TBaseMeshObject.Create'];raw=p.image_bytes(c,at,140);loads=[i for i in capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32).disasm(raw,at)if i.mnemonic=='mov'and ((len(i.bytes)==6 and bytes(i.bytes)[:2]in[b'\x8b\x15',b'\x8b\x05'])or(len(i.bytes)==5 and bytes(i.bytes)[:1]==b'\xa1'))]
  if loads:
   slot=struct.unpack('<I',bytes(loads[-1].bytes)[-4:])[0];names['C3MeshGeometry.ImportNullVector']=slot;bs['C3MeshGeometry.ImportNullVector']=0x8fc308;bindings[slot]=0x8fc308
 # Native typed constants are separately pinned by the metadata contract.
 for name,va in [('C3MeshGeometry.Big',0x8f5c90),('C3MeshGeometry.Small',0x8f5c94)]:
  if name in names:bs[name]=va;bindings[names[name]]=va
 glfunctions={'glDrawArrays':0x4afb74,'glDrawElements':0x4afb84,'glEnableClientState':0x4afccc,'glDisableClientState':0x4afcc4,'glVertexPointer':0x4afeb4,'glNormalPointer':0x4afd9c,'glColorPointer':0x4afcb4,'glTexCoordPointer':0x4afe2c,'glEnable':0x4afb8c,'glDisable':0x4afb6c,'xglGetBitWiseMapping':0x4bef60}
 for key,va in glfunctions.items():
  name='C3MeshGL.'+key
  if name in names:bs[name]=va;bindings[names[name]]=va
 glslots={'GL_ARB_multitexture':0x8fc6b8,'GL_EXT_compiled_vertex_array':0x8fbbec,'xglEnableClientState':0x8fc7f8,'xglDisableClientState':0x8fc864,'xglTexCoordPointer':0x8fbc68,'glClientActiveTextureARB':0x8fca5c,'glActiveTextureARB':0x8fc87c,'glLockArraysEXT':0x8fc854,'glUnlockArraysEXT':0x8fc240}
 relocs=relocation_types(c)
 for key,va in glslots.items():
  name='C3MeshGL.'+key
  if name not in names:continue
  destination=names[name];slots=[at for at,kind in relocs.items()if kind==3 and struct.unpack('<I',p.image_bytes(c,at,4))[0]==destination]
  # Exclude ordinary instruction fields; imported data cells live outside CODE.
  slots=[at for at in slots if any(sec.VirtualAddress+c.OPTIONAL_HEADER.ImageBase<=at<sec.VirtualAddress+c.OPTIONAL_HEADER.ImageBase+sec.Misc_VirtualSize and not(sec.Characteristics&0x20) for sec in c.sections)]
  assert len(slots)==1,(key,slots)
  label='C3MeshGeometry.Import_'+key;names[label]=slots[0];bs[label]=va;bindings[slots[0]]=va
 derived={'TExternalSkeletonMesh.Prepare':0x505ee4,'TMorphTargetListView.Item':0x4fb73c,'TMorphableMeshView.MorphTo':0x4fb848,'TMorphableMeshView.Lerp':0x4fb88c,'TSkinnedMeshView.SetVertexCount':0x4fb938,'TSkinnedMeshView.SetBoneCount':0x4fb9b8,'TSkinnedMeshView.GetVertexCount':0x4fb930,'PrepareSkeletonMesh':0x505ee4,'NativeIsClass':0x40470c}
 for key,va in derived.items():
  name='C3MeshDerived.'+key
  if name in names:bs[name]=va;bindings[names[name]]=va
 v,=meta.vmts(c,'TExternalSkeletonMesh');name='C3MeshDerived.ExternalSkeletonClassSlot';names[name]=v-76;bs[name]=0x8f20b8;bindings[v-76]=0x8f20b8
 for cls,va in [('TMorphableMeshView',0x4f63b4),('TSkinnedMeshView',0x4f64cc)]:
  v,=meta.vmts(c,cls);name='C3MeshDerived.ClassRef_'+cls;names[name]=v-76;bs[name]=va-76;bindings[v-76]=va-76
 name='C3MeshGeometry.SkeletonMeshClass'
 if name in names:bs[name]=0x8f20b8;bindings[names[name]]=0x8f20b8
 rows=[]
 for short,va in TARGETS.items():
  sym='C3MeshGeometry.'+short;at=names.get(sym)
  if at is None:rows.append(dict(symbol=sym,va=va,status='not_retained'));continue
  upper=min(int(k)for k in index['ranges']if int(k)>va)
  def bound(pe,start,end,rt):
   raw=p.image_bytes(pe,start,min(128,end-start))
   if short=='TMeshObjectList.ExtractTriangles':return scalar_result_bounds.bounded(pe,start,end,rt,2)
   if short in ['TMeshObject.GetTriangleData','TMeshObject.AccumulateTriangleData']:
    code,graph,_,_=d7_case_link.bounded(pe,start,end);return code,graph
   if '.Create' in sym:
    return constructor_body(pe,start,end,(names['System.@ClassCreate'],names['System.@AfterConstruction'])if pe is c else(0x4048ec,0x404944))
   if raw.startswith(bytes.fromhex('558bec'))and bytes.fromhex('64ff30')in raw:return scalar_result_bounds.bounded(pe,start,end,rt,1)
   return bounded_body(pe,start,end,profile='recovery')
  try:
   code,g=bound(c,at,syms[at]['upper_bound'],names['System.@HandleFinally']);native,ng=bound(n,va,upper,0x404d1c)
   q=dict(symbol=sym,va=va,compiled_va=at,size=len(code),native_size=len(native),code=code.hex(),native=native.hex(),graph=g,native_graph=ng)
   try:
    checker=d7_case_link.prove if isinstance(g,dict)and g.get('profile')==d7_case_link.PROFILE else p.prove_body
    proved=checker(code,at,c,native,va,n,bindings,spans=[],finally_handlers=(0x404d1c,))
    q['patches']=proved[0]if checker is d7_case_link.prove else proved;q['status']='MATCH'
   except ValueError as e:q['status']=str(e)
   (out/(short+'.asm')).write_text('\n'.join('%08X %-22s %s %s'%(i.address,i.bytes.hex(),i.mnemonic,i.op_str)for i in capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32).disasm(code,at)))
  except ValueError as e:q=dict(symbol=sym,va=va,status=str(e))
  print(short,q.get('size'),q.get('native_size'),q['status'],flush=True);rows.append(q)
 result=dict(functions=rows,binding_names=bs,pins={k:v for k,v in pins.items()if k!='manifest_sha256'})
 (ROOT/'.local/probe46.json').write_text(json.dumps(dict(result,out=str(out),names=names),indent=2,default=vars));print(out,flush=True)
 return result,c,n,index,names,bindings,out,cfg,entries
if __name__=='__main__':run()
