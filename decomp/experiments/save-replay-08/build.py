import copy,json,shutil,sys,tempfile
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sys.path.insert(0,str(D/'toolchain/c3'))
import ghidra_rpc_pilot as p
from fixed_image import compile_pascal
from library_batch import map_entries
from graph_link import code_symbols,bounded_body
from rtl_catalog import canonical

sys.path.insert(0,str(D/'experiments/object-graph-05'))
from result_bounds import bounded as result_body
sys.path.insert(0,str(EXP))

def run():
 n,index,m,pins=p.inputs();settings=copy.deepcopy(m['pascal'])
 for k in ['compiler','library_directory']:settings[k]=str((D/'recovered'/settings[k]).resolve())
 for k in ['libraries','compiler_support']:
  for x in settings.get(k,[]):x['path']=str((D/'recovered'/x['path']).resolve())
 settings.update(source_directory='src',entry_point='ExtensionProbe.dpr',output_image='ExtensionProbe.dll')
 out=Path(tempfile.mkdtemp(prefix='c3scene-'));(out/'src').mkdir()
 for dirname in ['pascal-camera-presets','pascal-save-extensions','pascal-scene-state','pascal-environment-state','pascal-map-state','pascal-replay-codecs','pascal-save-replay']:
  for src in (D/'recovered'/dirname).iterdir():
   if src.suffix in ['.pas','.dpr','.inc']:shutil.copy2(src,out/'src'/src.name)
 try:c=compile_pascal(out,settings)
 except Exception:print(out,flush=True);raise
 text=(out/'src/build/ExtensionProbe.map').read_text();entries=map_entries(text,c);names={r['symbol']:r['address']for r in sorted(entries,key=lambda x:x['segment'],reverse=True)}
 targets=json.loads((EXP/'targets.json').read_bytes());bs=dict(targets);bs.update({x['map_symbol']:x['va']for x in json.loads((EXP/'retained-native.json').read_bytes())})
 for stage in ['04','05','06','07']:bs.update(json.loads((D/f'experiments/save-replay-{stage}/proof.json').read_bytes())['binding_names'])
 bs.update({'C3StateHelpers.ClampScalar':0x4a6e64,'System.@PStrNCpy':0x4038dc,'System.@LStrCat3':0x40570c,'System.@New':0x406698,'System.@Dispose':0x4066ac,'Classes.TCollection.Clear':0x425d38})
 bs.update({'C3CameraArchive.'+k:v for k,v in {'TCoordinates.SetComponent':0x890d34,'TCoordinates.AsVector3':0x890d28,'TCameraArchive.SetFocalLength':0x4ce8bc,'TCameraArchive.SetDepthOfView':0x4ce890,'TCameraArchive.SetMode1CA':0x7a8d6c,'TCameraArchive.SetMode1CB':0x7a8d94,'TCameraArchive.SetMoving':0x7a5d44,'TCameraArchive.SetFlag114':0x7a60b8}.items()})
 bs.update({'C3ModuleArchive.TSceneNode.ChildCount': 5021072, 'C3ModuleArchive.TSceneNode.Child': 5021040, 'C3ModuleArchive.TModuleArchive.LibraryObject': 8602980, 'C3ModuleArchive.NativeSoundClass': 8596460, 'C3ModuleArchive.TSoundItem.LibraryObject': 8600132, 'C3ModuleArchive.TSoundItem.SoundName': 8600296, 'C3ModuleArchive.TSoundItem.Playing': 8600380, 'C3ModuleArchive.TSoundItem.Priority': 8600428, 'C3ModuleArchive.TSoundItem.Volume': 8600468, 'C3ModuleArchive.TSoundItem.MinDistance': 8600520, 'C3ModuleArchive.TSoundItem.MaxDistance': 8600572, 'C3ModuleArchive.TSoundItem.InnerAngle': 8600624, 'C3ModuleArchive.TSoundItem.OuterAngle': 8600676, 'C3ModuleArchive.TSoundItem.OuterVolume': 8600728, 'C3ModuleArchive.TSoundItem.Frequency': 8600780, 'C3ModuleArchive.TSoundItem.LoopCount': 8600820, 'C3ModuleArchive.TSoundItem.Muted': 8600896, 'C3ModuleArchive.TSoundItem.Looping': 8600984, 'C3ModuleArchive.TSoundItem.Radius': 8600176, 'C3ModuleArchive.TSoundItem.ValueDC0': 8601024, 'C3ModuleArchive.TSoundItem.Enabled': 8600936, 'C3ModuleArchive.TSoundItem.Radius2': 8600236, 'C3ModuleArchive.TSoundItem.UniqueId': 5027632, 'C3ModuleArchive.TSoundItem.SetLibrary': 8600152, 'C3ModuleArchive.TSoundItem.SetSoundName': 8600324, 'C3ModuleArchive.TSoundItem.SetPlaying': 8600400, 'C3ModuleArchive.TSoundItem.SetPriority': 8600444, 'C3ModuleArchive.TSoundItem.SetVolume': 8600492, 'C3ModuleArchive.TSoundItem.SetMinDistance': 8600544, 'C3ModuleArchive.TSoundItem.SetMaxDistance': 8600596, 'C3ModuleArchive.TSoundItem.SetInnerAngle': 8600648, 'C3ModuleArchive.TSoundItem.SetOuterAngle': 8600700, 'C3ModuleArchive.TSoundItem.SetOuterVolume': 8600752, 'C3ModuleArchive.TSoundItem.SetFrequency': 8600796, 'C3ModuleArchive.TSoundItem.SetLoopCount': 8600836, 'C3ModuleArchive.TSoundItem.SetMuted': 8600912, 'C3ModuleArchive.TSoundItem.SetLooping': 8601000, 'C3ModuleArchive.TSoundItem.SetRadius': 8600200, 'C3ModuleArchive.TSoundItem.SetValueDC0': 8601044, 'C3ModuleArchive.TSoundItem.SetEnabled': 8600956, 'C3ModuleArchive.TSoundItem.SetRadius2': 8600260})
 bs.update({'C3ScriptArchive.TTypeView.MemberCount': 5372288, 'C3ScriptArchive.TTypeView.Member': 5372248, 'C3ScriptArchive.TTypeView.ArrayName': 5341140, 'C3ScriptArchive.TSerialTypes.Count': 5374252, 'C3ScriptArchive.TSerialTypes.Item': 5374212, 'C3ScriptArchive.TParserNode.Count': 9001392, 'C3ScriptArchive.TParserNode.Item': 9001192, 'C3ScriptArchive.TParserNode.Add': 8999984, 'C3ScriptArchive.TParserNode.Clear': 9001080, 'C3ScriptArchive.TParserDocument.Create': 9012928, 'C3ScriptArchive.TParserDocument.Count': 9015452, 'C3ScriptArchive.TParserDocument.Item': 9015460, 'C3ScriptArchive.TParserDocument.Add': 9018812, 'C3ScriptArchive.TParserDocument.ReadBinary': 9019132, 'C3ScriptArchive.TParserDocument.ReadText': 9015676, 'C3ScriptArchive.TParserDocument.WriteBinary': 9019020, 'C3ScriptArchive.TParserDocument.WriteText': 9018076, 'C3ScriptArchive.DocumentClass': 8998504, 'C3ScriptArchive.TContext.EnsureTypes': 7384656, 'C3ScriptArchive.TContext.ClearTypes': 7384736, 'C3ScriptArchive.TContext.FindArray': 7384792, 'C3ScriptArchive.TContext.FindClass': 7384888, 'C3ScriptArchive.TContext.AddType': 7385072, 'C3ScriptArchive.TContext.IsArrayFormat': 7369092, 'C3ScriptArchive.TContext.CreateArray': 7390068, 'C3ScriptArchive.TContext.CreateClass': 7385124, 'C3ScriptArchive.TContext.FindClassName': 7384936, 'C3ScriptArchive.TContext.LoadClass': 7389160, 'C3ScriptArchive.TContext.PrepareTypes': 7394180, 'C3ScriptArchive.TContext.SaveArray': 7390276, 'C3ScriptArchive.TContext.SaveClass': 7389876, 'C3ScriptArchive.TContext.ValueSize': 7385632, 'C3ScriptArchive.TContext.WriteValue': 7386036, 'C3ScriptArchive.TContext.ReadValue': 7386444, 'C3ScriptArchive.TContext.FindVariable': 5373128, 'C3ScriptArchive.LogText': 9235632, 'C3ScriptArchive.TCacheEntry.ReleaseItem': 7400632, 'C3ScriptArchive.TCacheEntry.Finish': 7400768, 'C3ScriptArchive.Builtin0': 9449400, 'C3ScriptArchive.Builtin1': 9449404, 'C3ScriptArchive.Builtin2': 9449392, 'C3ScriptArchive.Builtin3': 9449396, 'C3ScriptArchive.Builtin4': 9449412, 'C3ScriptArchive.Builtin5': 9449380, 'C3ScriptArchive.Builtin6': 9449376, 'C3ScriptArchive.Builtin7': 9449388, 'C3ScriptArchive.Builtin8': 9449384, 'C3ScriptArchive.Builtin9': 9449408})
 bs.update({'C3ScriptArchive.NameEquals':0x40be30})
 bs.update({'C3TerrainArchive.TTerrainData.Resize': 8582352, 'C3TerrainArchive.TTerrainData.SetFlag': 8581728, 'C3TerrainArchive.TTerrainData.Cell': 8580352, 'C3TerrainArchive.TTerrainData.SetCell': 8580428, 'C3TerrainArchive.TTerrainData.Load': 8585904, 'C3TerrainArchive.TTerrainData.Save': 8586656, 'C3TerrainArchive.TTerrainPosition.SetVector': 8981712, 'C3TerrainArchive.TTerrainMaterial.Reload': 8486332, 'C3TerrainArchive.TTerrainRender.SetDimensions': 7836484, 'C3TerrainArchive.TTerrainRender.SetFlag': 7836528, 'C3TerrainArchive.TTerrainRender.Reset': 7835876, 'C3TerrainArchive.TTerrainRender.Load': 7901792, 'C3TerrainArchive.TTerrainRender.Save': 7902000, 'C3TerrainArchive.TTerrainRender.RebuildMesh': 7845604, 'C3TerrainArchive.TTerrainRender.Update': 7842348, 'C3TerrainArchive.TTerrainArchive.UpdateCell': 8442080, 'C3TerrainArchive.TTerrainArchive.UpdateNormals': 8443436, 'C3TerrainArchive.VectorMake': 4858404, 'C3TerrainArchive.MaxInteger': 4432372})
 bs.update({'C3CameraArchive.TPresetArchive.InitializePreset':0x7a9ed8,'C3CameraArchive.TPresetArchive.Apply':0x7aa23c})
 bs.update({'C3CameraArchive.TListView.GetItem':0x424d50,'C3CameraArchive.TListView.Delete':0x424bf0,'C3CameraArchive.TListView.Add':0x424ba4})
 bs.update({'C3ScriptArchive.TParserNode.Section':0x895d5c})
 bs.update({'C3SkyArchive.TSkyItem.Load': 5812604, 'C3SkyArchive.TSkyItem.Save': 5812788, 'C3SkyArchive.TSkyArchive.SetFlag0': 5813888, 'C3SkyArchive.TSkyArchive.SetFlag1': 5813892, 'C3SkyArchive.TSkyArchive.SetFlag2': 5813896, 'C3SkyArchive.TSkyArchive.SetScalar': 5813900, 'C3SkyArchive.TSkyArchive.SetValue20': 5813916, 'C3SkyArchive.TSkyArchive.SetValue24': 5813920, 'C3SkyArchive.TSkyArchive.SetValue28': 5813924, 'C3SkyArchive.TSkyArchive.AddItem': 5813848, 'C3SkyArchive.TSkyArchive.Item': 5813808})
 bs.update({'C3ScriptArchive.TContext.BaseType':0x70b20c,'C3ScriptArchive.TContext.SizeCallback':0x70bd14,'C3ScriptArchive.TContext.PrepareWrite':0x70bd44,'C3ScriptArchive.TSizeCallback.Measure':0x70ec10,'C3ScriptArchive.TSizeCallback.WriteData':0x70eb44})
 bs.update({'C3TerrainArchive.TTerrainLayer.Load':0x59c17c,'C3TerrainArchive.TTerrainLayer.Save':0x59c32c,'C3TerrainArchive.TTerrainData.UpdateArea':0x83276c,'C3TerrainArchive.DefaultCell':0x8fc820,'C3TerrainArchive.DefaultTile':0x8fc33c})
 bs.update({'C3LibraryArchive.TGlobalsArchive.Reset': 8809156, 'C3LibraryArchive.TGlobalsArchive.ReadParser': 8808568, 'C3LibraryArchive.TGlobalsArchive.WriteParser': 8808892, 'C3LibraryArchive.TGlobalsArchive.Count': 8809732, 'C3LibraryArchive.TGlobalsArchive.WriteCore': 8806856, 'C3LibraryArchive.TGlobalsArchive.ReadCore': 8807220, 'C3LibraryArchive.TLibraryArchive.ObjectAt': 5679264, 'C3LibraryArchive.TLibraryArchive.Count': 5679412, 'C3LibraryArchive.TLibraryArchive.IndexOf': 5679420, 'C3ScriptArchive.TParserNode.Child': 9001464, 'C3ScriptArchive.TParserNode.GetString': 9005996, 'C3ScriptArchive.TParserNode.GetInteger': 9005708, 'C3ScriptArchive.TParserNode.PutString': 9007556, 'C3ScriptArchive.TParserNode.PutInteger': 9007280, 'C3FileArchive.ExistsCallback': 9391424, 'C3FileArchive.FileArchive': 9391432, 'C3FileArchive.TFileArchive.Exists': 4995496, 'C3FileArchive.DiskExists': 4855560, 'C3FileArchive.OpenFile': 4993788, 'C3FileArchive.TLensArchive.Load': 5892820})
 bs.update({'C3LibraryArchive.LibraryDocumentClass':0x894e68})
 bs.update({'C3ScenarioArchive.TScenarioArchive.Count':0x7a4b0c,'C3ScenarioArchive.TScenarioArchive.Item':0x7a45d4,'C3ScenarioArchive.TScenarioArchive.AddAction':0x7a4aec,'C3ScenarioArchive.TScenarioArchive.Clear':0x7a4b14,'C3ScenarioArchive.TPoolItem.Load':0x7b0598,'C3ScenarioArchive.TPoolItem.Save':0x7b0e38,'C3ScenarioArchive.TPoolArchive.Item':0x7c00f0,'C3ScenarioArchive.TPoolArchive.AddItem':0x7c0190})
 bs.update({'C3ArchiveLookup.TNameLookup.FindCore':0x572f90,'C3ArchiveLookup.TResetItem.Reset':0x8501f0,'C3ArchiveLookup.TTextureItem.AddUser':0x4f051c,'C3ArchiveLookup.TTextureItem.RemoveUser':0x4f0528,'C3ArchiveLookup.TTextureLibrary.Find':0x4f0d48,'C3ArchiveLookup.TMaterialArchive.Changed':0x4efcd4,'System.@LStrAddRef':0x4058b0})
 bs.update({'Classes.TCollection.GetItem':0x425de4})
 cat=json.loads((D/'reference/library_matches.json').read_bytes());cn={canonical(k):v for k,v in names.items()};bindings={names[k]:v for k,v in bs.items()if k in names}
 for r in cat['matches']+cat['identities']:
  if canonical(r['symbol'])in cn:bindings[cn[canonical(r['symbol'])]]=int(r['address'],16)
 for name,target in bs.items():
  if name in names:bindings[names[name]]=target
 # Reuse complete MAP span ABI matching to identify the Integer overload.
 sys.path.insert(0,str(D/'experiments/save-replay-01'));from runtime_identity import normalized
 integer_overloads=[]
 for e in entries:
  if e['segment']!=1 or e['symbol']!='SysUtils.IntToStr':continue
  at=e['address'];upper=min(x['address']for x in entries if x['segment']==1 and x['address']>at)
  try:
   code,_=bounded_body(c,at,upper,profile='recovery');original,_=bounded_body(n,0x40c758,0x40c778,profile='recovery')
   if len(code)==len(original)==29 and normalized(c,code,at)==normalized(n,original,0x40c758):integer_overloads.append(at)
  except ValueError:continue
 assert len(set(integer_overloads))==1
 at=integer_overloads[0];names['SysUtils.IntToStr.Integer']=at;bs['SysUtils.IntToStr.Integer']=0x40c758;bindings[at]=0x40c758
 import struct
 sec=c.sections[0];data=sec.get_data();base=c.OPTIONAL_HEADER.ImageBase+sec.VirtualAddress;classes=[]
 for off in range(len(data)-76):
  vmt=base+off+76
  if struct.unpack_from('<I',data,off)[0]!=vmt:continue
  try:
   ptr,size,parent=struct.unpack_from('<III',data,off+32);ln=p.image_bytes(c,ptr,1)[0];name=p.image_bytes(c,ptr+1,ln).decode()
  except Exception:continue
  identities={'TSoundItem':(204,0x832c38),'TActionView':(24,0x7a2418),'TCameraActionView':(28,0x7a249c),'TTrackActionView':(28,0x7a2528),'TGroupActionView':(152,0x7a25b8)}
  if name not in identities:continue
  length,target=identities[name];assert size==length;bindings[vmt]=target;bindings[base+off]=target-76;classes.append({'name':name,'size':size,'native_vmt':target,'compiled_vmt':vmt,'role':'borrowed_class_identity_only_no_source_allocation'})

 # Owning preset uses the existing 120-byte record, never the117-byte motion view.
 marker=bytes([14,len('TCameraPreset')])+b'TCameraPreset';off=data.find(marker);assert off>=4 and data.find(marker,off+1)==-1
 ptr=base+off;holder=ptr-4;assert struct.unpack('<I',p.image_bytes(c,holder,4))[0]==ptr
 assert struct.unpack('<II',p.image_bytes(c,ptr+len(marker),8))==(120,2)
 bindings[holder]=0x7a4f2c
 syms={}
 for unit in ['C3StateHelpers','C3CameraArchive','C3TerrainArchive','C3ModuleArchive','C3ScriptArchive','C3GridArchive','C3FileArchive','C3SkyArchive','C3LibraryArchive','C3ScenarioArchive','C3ArchiveLookup']:syms.update(code_symbols(text,c,unit,allow_methods=True))
 rows=[]
 for sym,va in targets.items():
  at=names[sym];row={'va':va,'map_symbol':sym,'compiled_va':at,'map_upper_bound':syms[at]['upper_bound'],'native_upper_bound':min(int(k)for k in index['ranges']if int(k)>va)}
  try:
   if sym in ['C3ModuleArchive.TModuleArchive.Add','C3FileArchive.FileExists','C3ScenarioArchive.TPoolArchive.Find','C3ArchiveLookup.TNameLookup.Find','C3ArchiveLookup.TNamePalette.Find']:
    code,g=result_body(c,at,row['map_upper_bound'],names['System.@HandleFinally'],1);native,ng=result_body(n,va,row['native_upper_bound'],0x404d1c,1)
   else:
    code,g=bounded_body(c,at,row['map_upper_bound'],profile='recovery',finally_handlers=(names['System.@HandleFinally'],));native,ng=bounded_body(n,va,row['native_upper_bound'],profile='recovery',finally_handlers=(0x404d1c,))
   row.update(size=len(code),native_size=len(native),code=code.hex(),native=native.hex(),graph=g,native_graph=ng)
   row['patches']=p.prove_body(code,at,c,native,va,n,bindings,finally_handlers=(0x404d1c,));row['status']='proved'
  except ValueError as error:row['status']=str(error)
  rows.append(row);print(f'{va:08X}',sym,row.get('size'),row.get('native_size'),row['status'],flush=True)
 assert sum(x['native_size']for x in rows if x['status']=='proved')<=15000
 return {'functions':rows,'pins':{k:v for k,v in pins.items()if k!='manifest_sha256'},'binding_names':bs,'classes':classes,'hard_full_native_byte_limit':15000},c,n,index,names,bindings,out,settings,entries
if __name__=='__main__':
 r,c,n,index,names,bindings,out,settings,entries=run();(ROOT/'.local/extensions-preview08.json').write_text(json.dumps(r|{'out':str(out),'names':names,'bindings':bindings},indent=2,default=vars))
