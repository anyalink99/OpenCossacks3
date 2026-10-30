import copy,json,sys,shutil,tempfile,struct
from pathlib import Path
EXP=Path(__file__).resolve().parent; D=EXP.parents[1]; ROOT=D.parent; R=ROOT
sys.path.insert(0,str(D/'toolchain/c3'))
import ghidra_rpc_pilot as p
from fixed_image import compile_pascal
from library_batch import map_entries
from graph_link import code_symbols,bounded_body
from rtl_catalog import canonical
sys.path.insert(0,str(D/'experiments/object-graph-05'));from result_bounds import bounded
sys.path.insert(0,str(D/'experiments/glscene-lifecycle-20261025'));from constructor_bounds import constructor_body
sys.path.insert(0,str(EXP))

def run():
 n,index,manifest,pins=p.inputs();s=copy.deepcopy(manifest['pascal'])
 for k in ['compiler','library_directory']:s[k]=str((D/'recovered'/s[k]).resolve())
 for k in ['libraries','compiler_support']:
  for x in s.get(k,[]):x['path']=str((D/'recovered'/x['path']).resolve())
 s.update(source_directory='src',entry_point='CodecsProbe.dpr',output_image='CodecsProbe.dll',unit_directories=['pascal-save-replay'])
 out=Path(tempfile.mkdtemp(prefix='c3wire-'));(out/'src').mkdir();(out/'pascal-save-replay').mkdir()
 for src in (D/'recovered/pascal-replay-codecs').iterdir():
  if src.suffix in ['.pas','.inc','.dpr']:shutil.copy2(src,out/'src'/src.name)
 shutil.copy2(D/'recovered/pascal-save-replay/C3ReplayPackages.pas',out/'pascal-save-replay/C3ReplayPackages.pas')
 print(out,flush=True)
 c=compile_pascal(out,s);text=(out/'src/build/CodecsProbe.map').read_text();entries=map_entries(text,c);names={r['symbol']:r['address']for r in sorted(entries,key=lambda r:r['segment'],reverse=True)}
 simple={'Kind':0x5b3de8,'RouteA':0x5b3df8,'RouteB':0x5b3e14,'SetRouteB':0x5b3e24,'Payload':0x5b3e40,'BeginReadBits':0x5b3e6c,'EndReadBits':0x5b3e78,'ReadTo':0x5b3e84,'ReadBitTo':0x5b3ed8,'ReadPackedFloatTo':0x5b3f08,'ReadVectorTo':0x5b3f4c,'ReadPackedVectorTo':0x5b3f58,'ReadIntegerTo':0x5b3fa4,'ReadInt24To':0x5b3fb0,'ReadStringTo':0x5b3fc8,'ReadShortStringTo':0x5b4014,'ReadByteTo':0x5b4060,'ReadBooleanTo':0x5b406c,'ReadCharTo':0x5b4078,'SetReadPosition':0x5b4084,'ReadBoolean':0x5b40a8,'ReadByte':0x5b40bc,'ReadChar':0x5b40d0,'ReadBit':0x5b40e4,'ReadPackedFloat':0x5b4110,'ReadVector':0x5b412c,'ReadPackedVector':0x5b4134,'ReadFloat':0x5b4148,'ReadInteger':0x5b415c,'ReadSmallInt':0x5b4180,'ReadString':0x5b4194,'ReadShortString':0x5b419c,'ReadWord':0x5b41a4,'SaveToStream':0x5b42f4,'LoadFromStream':0x5b4368,'ResetPacket':0x5b4544,'WriteAt':0x5b4594,'WriteVector':0x5b46a0,'WritePackedVector':0x5b46ac,'WriteSmallInt':0x5b479c,'WriteString':0x5b47b0,'WriteShortString':0x5b47f4,'WriteChar':0x5b484c,'WriteWord':0x5b4860,'ResetRead':0x5b48b4,'AssignPacket':0x5b48d8,'WritePacket':0x5b4948}
 simple['DataSize']=0x5b3e30
 simple.update(Capacity=0x5b3dd4,CanWrite=0x5b3e48,Reserve=0x5b4334)
 bs={'C3PacketCodecs.TPacketWire.'+k:v for k,v in simple.items()}
 bs.update({'C3PacketCodecs.UnpackVector':0x4a870c,'C3PacketCodecs.PackVector':0x4a86c8,'C3PacketCodecs.PacketAssert':0x8ce250})
 bs.update({'C3PacketCodecs.TPacketWire.WriteBytes':0x5b4620,'C3PacketCodecs.TPacketWire.WriteByte':0x5b4838})
 bs['C3PacketCodecs.UniqueBuffer']=0x405918
 bs.update({'System.@DynArraySetLength':0x406d50,'System.@DynArrayClear':0x406e7c})
 bs.update({'C3ReplayPackages.TXPackageView.'+k:v for k,v in {'Capacity':0x5b3dd4,'DataSize':0x5b3e30,'CanWrite':0x5b3e48,'Reserve':0x5b4334,'WriteBytes':0x5b4620,'WriteByte':0x5b4838}.items()})
 readers={'TMapAccess.Services':0x739bd8,'TMapAccess.ServiceB0':0x739be4,'TMapAccess.ServiceB4':0x739bf8,'TMapAccess.ServiceBC':0x739c0c,'TMapAccess.ServiceD4':0x739c28,'TMapAccess.ServiceCC':0x739c44,'TWaterFields.Clear':0x73b8ac,'TWaterFields.Load':0x73ba74,'TTrackList.Load':0x7e4da8,'TTrackLists.SafeItem':0x7e5f5c,'TTrackLists.Load':0x7e5fb4,'TDecals.Clear':0x80c5c4,'TDecals.Load':0x80ca1c,'TCountValue.Load':0x5d62e8,'TIndexValue.Load':0x852068,'TBinaryItems.Load':0x861290,'TNamedItems.Load':0x8363a8,'TItemCollection.Load':0x599b3c,'TCameraState.Load':0x769158,'TReplayState.Finish':0x735be0,'TReplayState.AddPending':0x735e68,'TReplayState.PackageAt':0x736774,'TReplayState.TotalPayloadBytes':0x7367a0,'ReadStreamInteger':0x846c08}
 readers.update({'TItemCollection.Save':0x599b94,'TCountValue.Save':0x5d62d0,'TWaterFields.Save':0x73ba20,'TTrackList.Save':0x7e4e0c,'TTrackLists.Save':0x7e6010,'TDecals.Save':0x80ca70,'TNamedItems.Save':0x83643c,'TIndexValue.Save':0x85203c,'TBinaryItems.Save':0x861234,'TCameraState.Save':0x769128,'TWaterFields.Count':0x73b8dc,'TWaterFields.Item':0x73b9f8,'TItemCollection.Count':0x599b04,'TItemCollection.Item':0x599988,'TBinaryItems.Count':0x86122c,'TBinaryItems.Item':0x860fb4,'TNamedItems.Count':0x8364a4,'TDecals.Count':0x80ca14,'TDecals.Item':0x80c858,'TTrackList.ItemNode':0x7e4a40,'TTrackLists.Current':0x7e5fa8,'TItemCollection.Clear':0x599acc,'TBinaryItems.Clear':0x861204,'TNamedItems.Clear':0x83616c})
 bs.update({'C3SaveReaders.'+k:v for k,v in readers.items()})
 readers.update({'TScriptState.LibraryObject':0x705e7c,'TScriptState.ClearSerials':0x70aea0,'TProjectAccess.Map':0x710070,'TGUIState.Load':0x76f784})
 bs.update({'C3SaveReaders.'+k:v for k,v in readers.items()})
 bs.update({'C3SaveReaders.NativeProjectRoot':0x7101ec,'C3SaveReaders.NativeReadString':0x846a44,'C3SaveReaders.TSerialCache.ClearFirst':0x5203e8,'C3SaveReaders.TSerialCache.ClearSecond':0x5203f4,'C3SaveReaders.TSerialCache.ClearThird':0x520400,'C3SaveReaders.TSerialCache.ClearFourth':0x52040c,'C3SaveReaders.TGUIState.BeforeLoad':0x76cb84,'C3SaveReaders.TGUIState.AfterLoad':0x76cbb4,'C3SaveReaders.TGUIState.SetName':0x76ebe8})
 readers.update({'TReplayState.Reset':0x735b6c,'TReplayState.Clear':0x735bf0,'TReplayState.Load':0x735c04,'TReplayState.Append':0x735e30,'AcquirePacket':0x5b3d08,'ReleasePacket':0x5b3d2c})
 bs.update({'C3SaveReaders.'+k:v for k,v in readers.items()})
 bs.update({'C3SaveReaders.TReplayMetadata.Clear':0x895878,'C3SaveReaders.TReplayMetadata.Load':0x8983a4,'C3SaveReaders.TSaveList.Pop':0x89e560,'C3SaveReaders.PacketPool':0x90435c,'C3SaveReaders.DefaultVersion':0x8fa514,'C3SaveReaders.DefaultMin':0x8fa518,'C3SaveReaders.DefaultMax':0x8fa51c,'C3PacketCodecs.TPacketWriter.Create':0x5b3d50,'System.@ClassCreate':0x4048ec,'System.@AfterConstruction':0x404944})
 facades={'TSaveList.Item':0x89df30,'TSaveList.Add':0x89e558,'NativeServices':0x7101f0,'NativePacketBytes':0x5b3e30,'TWaterFields.Add':0x73b8e4,'TWaterItem.Load':0x73b734,'TTrackList.Add':0x7e4b18,'TTrackList.Finish':0x7e4e68,'TTrackNode.Load':0x7e4794,'TTrackLists.AddList':0x7e5f80,'TDecals.Add':0x80c5d0,'TDecal.Load':0x80b358,'TCountValue.SetCount':0x5d61b0,'TIndexValue.SetIndex':0x851c5c,'TBinaryItems.Clear':0x861204,'TBinaryItems.Add':0x8610e0,'TBinaryItem.Load':0x85ffec,'TNamedItems.Clear':0x83616c,'TNamedItems.Add':0x8360e0,'TNamedItem.Load':0x8365b0,'TItemCollection.Clear':0x599acc,'TItemCollection.Add':0x599930,'TCollectionItem.Load':0x599588,'TCameraCollection.Load':0x768ef4}
 bs.update({'C3SaveReaders.'+k:v for k,v in facades.items()})
 extra={'TCollectionItem.Destroy':0x597dc4,'TCollectionItem.Save':0x5996e8,'TBinaryItem.Save':0x85ff94,'TNamedItem.Save':0x8369ec,'TNamedItems.Item':0x836280,'TNamedItems.Delete':0x83619c,'TBinaryItems.Delete':0x861184,'TWaterItem.Save':0x73b6bc,'TTrackNode.Save':0x7e487c,'TDecal.Save':0x80b5c0,'TCameraCollection.Save':0x768e94,'WriteZeros':0x4c31d4,'EncodeIndex':0x8534d8}
 bs.update({'C3SaveReaders.'+k:v for k,v in extra.items()})
 cat=json.loads((D/'reference/library_matches.json').read_bytes());cn={canonical(k):v for k,v in names.items()}
 bindings={names[k]:v for k,v in bs.items()if k in names}
 for r in cat['matches']+cat['identities']:
  if canonical(r['symbol'])in cn:bindings[cn[canonical(r['symbol'])]]=int(r['address'],16)
 syms=code_symbols(text,c,'C3PacketCodecs',allow_methods=True);syms.update(code_symbols(text,c,'C3ReplayPackages',allow_methods=True));syms.update(code_symbols(text,c,'C3SaveReaders',allow_methods=True))
 bs.update({'System.@DynArrayHigh':0x406b7c,'System.@LStrToPChar':0x4058c0,'System.@UniqueStringA':0x405918})
 bs['Classes.TList.Get']=0x424d50
 for k,v in bs.items():
  if k in names:bindings[names[k]]=v
 # The native LStrToPChar thunk at 405918 and the canonical entry are independently checked later.
 bindings[names['System.@LStrToPChar']]=0x4058c0
 # Same inherited dynamic byte-array holder; validate its descriptor before freezing.
 for at,info in syms.items():
  if info['name'].endswith('Reserve'):
   for i in p.decode(p.image_bytes(c,at,50),at):
    if i.mnemonic in ['mov','lea'] and i.op_str.startswith('edx, '):
     for op in i.operands:
      if op.type==2:bindings[op.imm]=0x5b3c1c
      if op.type==3 and op.mem.disp:bindings[op.mem.disp]=0x5b3c1c
 fc=names['System.@HandleFinally'];bindings[fc]=0x404d1c
 metadata=json.loads((D/'reference/delphi_metadata.json').read_bytes());classfacts=[]
 sec=c.sections[0];data=sec.get_data();base=c.OPTIONAL_HEADER.ImageBase+sec.VirtualAddress
 for off in range(len(data)-76):
  vmt=base+off+76
  if struct.unpack_from('<I',data,off)[0]!=vmt:continue
  try:
   np,sz,parent=struct.unpack_from('<III',data,off+32);ln=p.image_bytes(c,np,1)[0];name=p.image_bytes(c,np+1,ln).decode('ascii')
  except Exception:continue
  if name not in ['TPacketWire','TPacketWriter']:continue
  original=next(x for x in metadata['classes']if x['name']=={'TPacketWire':'TXPackage','TPacketWriter':'TXPackageWriter'}[name]);assert sz==original['size']==24
  pv=struct.unpack('<I',p.image_bytes(c,parent,4))[0];pnptr=struct.unpack('<I',p.image_bytes(c,pv-44,4))[0];pnlen=p.image_bytes(c,pnptr,1)[0];pn=p.image_bytes(c,pnptr+1,pnlen).decode('ascii')
  assert pn==('TObject'if name=='TPacketWire'else'TPacketWire')
  bindings[base+off]=original['vmt_header'];bindings[vmt]=original['vmt'];classfacts.append(dict(name=name,native=original['name'],size=sz,parent=pn,native_vmt=original['vmt'],compiled_vmt=vmt))
 def body(pe,at,upper,finally_at,ctor=None):
  try:return bounded_body(pe,at,upper,profile='recovery',finally_handlers=(finally_at,))
  except ValueError:
   if ctor:return constructor_body(pe,at,upper,ctor)
   for count in [1,2,3]:
    try:return bounded(pe,at,upper,finally_at,count)
    except ValueError:pass
   raise
 results=[]
 for sym,va in bs.items():
  if sym.removeprefix('C3PacketCodecs.TPacketWire.')in simple or sym.removeprefix('C3SaveReaders.')in readers or sym=='C3PacketCodecs.TPacketWriter.Create':
   at=names[sym];row={'map_symbol':sym,'va':va,'compiled_va':at}
   try:
    ctor=sym=='C3PacketCodecs.TPacketWriter.Create'
    native,ng=body(n,va,min(int(k)for k in index['ranges']if int(k)>va),0x404d1c,(0x4048ec,0x404944)if ctor else None);code,g=body(c,at,syms[at]['upper_bound'],fc,(names['System.@ClassCreate'],names['System.@AfterConstruction'])if ctor else None)
    row.update(size=len(code),native_size=len(native),code=code.hex(),native=native.hex(),graph=g,native_graph=ng)
    localbindings=dict(bindings)
    if sym.endswith(('.WriteString','.WriteShortString')):localbindings[names['System.@LStrToPChar']]=0x4058c0
    row['patches']=p.prove_body(code,at,c,native,va,n,localbindings,finally_handlers=(0x404d1c,));row['status']='proved'
   except ValueError as e:row['status']=str(e)
   results.append(row);print(f'{va:08X}',sym.split('.')[-1],row.get('size'),row.get('native_size'),row['status'],flush=True)
 return {'functions':results,'pins':{k:v for k,v in pins.items()if k!='manifest_sha256'},'binding_names':bs,'classes':classfacts},c,n,index,names,bindings,out,s,entries
