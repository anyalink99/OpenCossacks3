"""Fresh pinned D7 carrier and full native/compiled CFG comparison."""
import sys,json,copy,shutil,tempfile,struct,importlib.util
from pathlib import Path
if sys.flags.optimize:raise RuntimeError('3DS47 requires enabled assertions')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sys.path[:0]=[str(D/'toolchain/c3'),str(D/'experiments/save-replay-38'),str(D/'experiments/save-replay-13'),str(D/'experiments/glscene-lifecycle-20261025')]
import ghidra_rpc_pilot as p,carrier_compile,scalar_result_bounds,capstone,d7_case_link
from library_batch import map_entries
from graph_link import code_symbols,bounded_body
from rtl_catalog import canonical
from address_link import relocation_types
from constructor_bounds import constructor_body
spec=importlib.util.spec_from_file_location('_3ds47_metadata',D/'experiments/save-replay-18/metadata_contract.py');meta=importlib.util.module_from_spec(spec);spec.loader.exec_module(meta)
TARGETS={
'TMaterialList.Create':0x54aa50,'TMaterialList.ClearList':0x54aac0,'TMaterialList.GetCount':0x54ab04,'TMaterialList.GetMaterial':0x54ab3c,'TMaterialList.GetMaterialByName':0x54ac10,
'TObjectList.Create':0x54ac68,'TObjectList.ClearLists':0x54ad20,'TObjectList.GetMeshObjectCount':0x54add0,'TObjectList.GetMesh':0x54ae00,
'TKeyFramer.Create':0x54aed0,'TKeyFramer.ClearLists':0x54af88,
'TFile3DS.Create':0x54b048,'TFile3DS.CreateFromFile':0x54b0a8,'TFile3DS.AddToNodeList':0x54b154,'TFile3DS.AssignParentNames':0x54b248,'TFile3DS.CheckListNodeIDs':0x54b408,'TFile3DS.FindNodeByID':0x54b434,'TFile3DS.GetChunkNodeID':0x54b448,'TFile3DS.IsNode':0x54b48c,'TFile3DS.KFAddParentName':0x54b4b0,'TFile3DS.MakeNode':0x54b528,'TFile3DS.ParseDatabase':0x54b560,'TFile3DS.ReadXDataEntryChildren':0x54b5a4,'TFile3DS.ReleaseNodeList':0x54b64c,'TFile3DS.ReleaseStream':0x54b670,'TFile3DS.CreateDatabase':0x54b690,'TFile3DS.InitDatabase':0x54b708,'TFile3DS.ClearLists':0x54b72c,'TFile3DS.LoadFromStream':0x54b750,'TFile3DS.ReadChildren':0x54b780,'TFile3DS.ReleaseDatabase':0x54b838,'TFile3DS.InitChunkData':0x54b874,
'TFile3DS.ReadByte':0x54c5a0,'TFile3DS.ReadShort':0x54c5b8,'TFile3DS.ReadCardinal':0x54c5d0,'TFile3DS.ReadInteger':0x54c5e8,'TFile3DS.ReadSingle':0x54c600,'TFile3DS.ReadWord':0x54c618,'TFile3DS.ReadData':0x54c630,'TFile3DS.ReadString':0x54c63c,'TFile3DS.ReadHeader':0x54c67c,'TFile3DS.ReadPoint':0x54c69c,'TFile3DS.ReadTrackHeader':0x54c6c4,'TFile3DS.ReadKeyHeader':0x54c708,'TFile3DS.SeekChild':0x54e838}
BOUNDARIES={'AddChildOrdered':0x547b60,'AddChild':0x547b44,'CreateFileStream':0x4c32fc,'FindChunk':0x547bd4,'FindNextChunk':0x547c10,'FreeChunkData':0x547c2c,'GetMaterialByIndex':0x5497e8,'GetMaterialCount':0x548200,'GetMeshByIndex':0x54a518,'GetMeshCount':0x549880,'InitChunk':0x547edc,'ReleaseCamera':0x54a64c,'ReleaseChunk':0x548000,'ReleaseChunkList':0x548030,'ReleaseLight':0x54a614,'ReleaseMaterial':0x548408,'ReleaseMeshObj':0x549f7c,'ReleaseCameraMotion':0x54a65c,'ReleaseAmbientLightMotion':0x54a6d8,'ReleaseObjectMotion':0x54a70c,'ReleaseOmnilightMotion':0x54a794,'ReleaseSpotlightMotion':0x54a7e0}

def run():
 n,index,m,pins=p.inputs();cfg=copy.deepcopy(m['pascal'])
 for k in ['compiler','library_directory']:cfg[k]=str((D/'recovered'/cfg[k]).resolve())
 for k in ['libraries','compiler_support']:
  for q in cfg.get(k,[]):q['path']=str((D/'recovered'/q['path']).resolve())
 cfg.update(compiler_profile=carrier_compile.PROFILE,source_directory='src',entry_point='ThreeDSProbe.dpr',output_image='ThreeDSProbe.dll')
 out=Path(tempfile.mkdtemp(prefix='c3-3ds47-'));shutil.copytree(D/'recovered/pascal-3ds-support',out/'src');c=carrier_compile.compile_carrier(out,cfg)
 text=(out/'src/build/ThreeDSProbe.map').read_text();entries=map_entries(text,c);names={q['symbol']:q['address']for q in entries};syms=code_symbols(text,c,'C3File3DS',allow_methods=True)
 bs={'C3File3DS.'+k:v for k,v in TARGETS.items()};bs['C3File3DS.TFile3DS.ReadChunkData']=0x54c79c
 bs.update({'C3Utils3DS.'+k:v for k,v in BOUNDARIES.items()})
 bs.update({'System.TObject.Create':0x404544,'System.TObject.Destroy':0x404564,'System.TObject.Free':0x404574,'Classes.TList.Get':0x424d50,'Classes.TList.SetCount':0x424f74,'Classes.TList.Put':0x424e9c,'Classes.TStream.GetPosition':0x427c64,'Classes.TStream.SetPosition':0x427c84,'Classes.TStream.ReadBuffer':0x427e90,'SysUtils.AllocMem':0x40bc58,'SysUtils.FreeAndNil':0x412b18,'System.@LStrAddRef':0x4058b0,'System.@New':0x406698,'System.@CopyRecord':0x406488,'System.@FinalizeRecord':0x406224,'System.@Dispose':0x4066ac})
 bindings={names[k]:v for k,v in bs.items()if k in names}
 cat=json.loads((D/'reference/library_matches.json').read_bytes());cn={canonical(k):v for k,v in names.items()}
 for q in cat['matches']+cat['identities']:
  if canonical(q['symbol'])in cn:bindings[cn[canonical(q['symbol'])]]=int(q['address'],16)
 for key,va in {'System.@HandleFinally':0x404d1c,'System.@ClassCreate':0x4048ec,'System.@AfterConstruction':0x404944,'System.@BeforeDestruction':0x404954,'System.@ClassDestroy':0x40493c}.items():
  if key in names:bs[key]=va;bindings[names[key]]=va
 for cls,va in [('TMaterialList',0x54a914),('TObjectList',0x54a974),('TKeyFramer',0x54a9d0),('TList',0x4223a0)]:
  v,=meta.vmts(c,cls);key='C3File3DS.ClassRef_'+cls;names[key]=v-76;bs[key]=va-76;bindings[v-76]=va-76
 # Imported constant and typeinfo cells: their pointed data is checked separately.
 relocs=relocation_types(c)
 for label,va in [('DefPoint3DS',0x8fccb8),('DefTrackHeader3DS',0x8fccb4),('DefKeyHeader3DS',0x8fc1b4),('NodeTags',0x8fc708)]:
  dest=names['C3Const3DS.'+label]
  slots=[at for at,kind in relocs.items()if kind==3 and struct.unpack('<I',p.image_bytes(c,at,4))[0]==dest and any(s.VirtualAddress+c.OPTIONAL_HEADER.ImageBase<=at<s.VirtualAddress+c.OPTIONAL_HEADER.ImageBase+s.Misc_VirtualSize and not(s.Characteristics&0x20)for s in c.sections)]
  assert len(slots)==1,(label,slots)
  key='C3File3DS.Import_'+label;names[key]=slots[0];bs[key]=va;bindings[slots[0]]=va
 for label,short,va in [('MaterialRecord','TMaterialList.GetMaterial',0x5477c8),('MeshRecord','TObjectList.GetMesh',0x547860),('NodeRecord','TFile3DS.ReleaseNodeList',0x54772c)]:
  at=names['C3File3DS.'+short];raw=p.image_bytes(c,at,128)
  cells=[struct.unpack('<I',bytes(i.bytes)[2:])[0]for i in capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32).disasm(raw,at)if len(i.bytes)==6 and bytes(i.bytes)[:2]==bytes.fromhex('8b15')]
  assert cells,(label,cells)
  key='C3File3DS.TypeInfo_'+label;names[key]=cells[0];bs[key]=va;bindings[cells[0]]=va
 rows=[]
 for short,va in TARGETS.items():
  sym='C3File3DS.'+short;at=names[sym];upper=min(int(k)for k in index['ranges']if int(k)>va)
  def bound(pe,start,end,rt):
   raw=p.image_bytes(pe,start,min(128,end-start))
   if short in ['TFile3DS.InitChunkData','TFile3DS.SeekChild']:
    code,graph,_,_=d7_case_link.bounded(pe,start,end,[rt]);return code,graph
   if '.Create' in sym and short!='TFile3DS.CreateDatabase':return constructor_body(pe,start,end,(names['System.@ClassCreate'],names['System.@AfterConstruction'])if pe is c else(0x4048ec,0x404944))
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
 (ROOT/'.local/probe47.json').write_text(json.dumps(dict(result,out=str(out),names=names),indent=2,default=vars));print(out,flush=True)
 return result,c,n,index,names,bindings,out,cfg,entries
if __name__=='__main__':run()
