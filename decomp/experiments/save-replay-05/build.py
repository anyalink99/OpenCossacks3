import copy,json,sys,shutil,tempfile,struct
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];R=D.parent;sys.path.insert(0,str(D/'toolchain/c3'))
import ghidra_rpc_pilot as p
from fixed_image import compile_pascal
from library_batch import map_entries
from graph_link import code_symbols,bounded_body
from rtl_catalog import canonical
sys.path.insert(0,str(D/'experiments/save-replay-05'));from season_constructor_bounds import constructor_body

def run():
 n,index,manifest,pins=p.inputs();s=copy.deepcopy(manifest['pascal'])
 for k in ['compiler','library_directory']:s[k]=str((D/'recovered'/s[k]).resolve())
 for k in ['libraries','compiler_support']:
  for x in s.get(k,[]):x['path']=str((D/'recovered'/x['path']).resolve())
 s.update(source_directory='src',entry_point='StateProbe.dpr',output_image='StateProbe.dll')
 out=Path(tempfile.mkdtemp(prefix='c3mapstate-'));(out/'src').mkdir()
 for src in (D/'recovered/pascal-map-state').iterdir():
  if src.suffix in ['.pas','.inc','.dpr']:shutil.copy2(src,out/'src'/src.name)
 for dirname in ['pascal-replay-codecs','pascal-save-replay']:
  for src in (D/'recovered'/dirname).glob('*.pas'):shutil.copy2(src,out/'src'/src.name)
 c=compile_pascal(out,s);text=(out/'src/build/StateProbe.map').read_text();entries=map_entries(text,c);names={r['symbol']:r['address']for r in sorted(entries,key=lambda r:r['segment'],reverse=True)}
 targets={'TSeasonSet.Create':0x576d04,'TSeasonSet.SetActive':0x576e08,'TSeasonSet.Selected':0x576e34,'TSeasonSet.ReadFromStream':0x576e88,'TSeasonSet.WriteToStream':0x576e40,'TSeasonLibrary.Find':0x577068}
 targets={'C3SeasonState.'+k:v for k,v in targets.items()}; targets.update({'C3ScriptGlobals.TScriptContext.'+k:v for k,v in {'GetTypes':0x70ae50,'BeforeSave':0x70cdf0,'AfterSave':0x70cea0,'SaveScripts':0x70cf50,'BeforeLoad':0x70d000,'AfterLoad':0x70d0b0,'LoadScripts':0x70d160,'LoadGlobals':0x70d1f8,'SaveGlobals':0x70d2a4,'CollectLibrary':0x70bef0,'CollectVariables':0x70bf48,'CountVariables':0x70c834}.items()});targets.update({'C3MapState.'+k:v for k,v in {'WriteZeros':0x4c31d4,'WriteInteger':0x846c28,'TUpdateView.EndUpdate':0x4cfef8,'TSelectedIndex.SetIndex':0x5883e4,'TGUIStateView.Save':0x76f7f4,'TStateMap.BeforeSave':0x73a778,'TStateMap.AfterLoad':0x73a7ac,'TStateMap.Save':0x739d3c,'TStateMap.Load':0x73a0b8}.items()});targets.update({'C3PlayerState.'+k:v for k,v in {'TPlayer.Index':0x78e2b0,'TPlayer.FriendAt':0x78e380,'TPlayer.EnemyAt':0x78e3a8,'TPlayer.AddFriend':0x78eb44,'TPlayer.AddEnemy':0x78eba4,'TPlayers.Item':0x78f8e4,'TPlayers.Add':0x78fe38,'TPlayers.Clear':0x78ffb0,'TPlayers.Save':0x790320,'TPlayers.SavePartial':0x7905f0}.items()});bs=dict(targets);bs.update({'C3SeasonState.'+k:v for k,v in {'TSeasonSet.Refresh':0x576ca8,'TSeasonSet.Reset':0x576dc4,'TSeasonSet.BindOwner':0x576e30,'TSeasonCache.Invalidate':0x54446c,'TSeasonCache.Clear':0x8509c4,'DefaultVectorA':0x8fc880,'DefaultVectorB':0x8fbd00}.items()})
 bs.update({'C3ScriptGlobals.'+k:v for k,v in {'CallScript':0x7059f0,'ClearScriptCache':0x70eed4,'TSerialTypes.Create':0x51d888,'TSerialTypes.Count':0x52012c,'TScriptLibrary.Load':0x56abdc,'TScriptLibrary.Save':0x56ad00,'TScriptLibrary.Count':0x56a934,'TScriptLibrary.Item':0x56a8a0,'TScriptContext.LibraryObject':0x705e7c,'TScriptContext.ClearSerials':0x70aea0,'TScriptContext.LoadTypes':0x70c77c,'TScriptContext.SaveTypes':0x70c7f0,'TScriptContext.LoadVariables':0x70c8d0,'TScriptContext.SaveVariables':0x70cc0c,'TScriptContext.AddType':0x70bdd4,'TScriptContext.AddLibraryType':0x70be60,'SerialTypesClass':0x51d758,'SerialTypesDefault':0x70ae84,'TScriptContext.FindVariable':0x51fcc8}.items()});bs.update(json.loads((D/'experiments/save-replay-04/proof.json').read_bytes())['binding_names']);bs.update({'C3MapState.'+k:v for k,v in {'ClearCameraList':0x425d38,'TGridView.Reconnect':0x7d8a14,'TTerrainState.Reset':0x80ced8,'TTerrainState.Load':0x80faac,'TTerrainState.Save':0x80fb2c,'TTerrainState.SetBase':0x80cfcc,'TTerrainState.Rebuild':0x80d024,'TCameraExtra.Load':0x7a9710,'TCameraExtra.Save':0x7a9b4c,'TCameraOwner.Load':0x7aa8ac,'TCameraOwner.Save':0x7aa644,'TModuleState.Load':0x8349bc,'TModuleState.Save':0x8348d8,'TScriptValues.Load':0x865a2c,'TScriptValues.Save':0x8658dc,'TStateMachine.Clear':0x8628bc,'TStateMachine.Load':0x863780,'TStateMachine.Save':0x863620,'TStateMachine.FindState':0x863c3c,'TStateMachine.SelectState':0x863a38,'TStateMachine.Activate':0x863984,'TMapParser.Load':0x8983a4,'TMapParser.Save':0x8982d4,'TMapParser.Clear':0x895878,'TUpdateView.BeginUpdate':0x4cfef4,'TIndexList.Count':0x585a24,'TGUIStateView.BeforeSave':0x76cc14,'TGUIStateView.AfterSave':0x76cc44,'TGUIStateView.Load':0x76f784,'TStateMap.Services':0x739bd8,'TStateMap.ResetService':0x739be4,'TStateMap.Terrain':0x739bf8,'TStateMap.CameraOwner':0x739c0c,'TStateMap.ModuleState':0x739c28,'TStateMap.GUI':0x739c44,'TStateMap.Resize':0x739a04,'TStateMap.SetSeason':0x739268,'WriteString':0x846a88,'ReadString':0x846a44,'ReadTag':0x846c40,'ReadInteger':0x846c08}.items()});bs.update({'C3PlayerState.'+k:v for k,v in {'TPlayerList.Item':0x89df30,'TPlayerList.Add':0x89dd90,'TPlayerMachine.Save':0x7a4c50,'TPlayerMachine.Load':0x7a4d04,'TPlayer.Create':0x78e4c0,'TPlayer.FriendCount':0x78eb70,'TPlayer.EnemyCount':0x78ebd0,'TPlayer.HasFriend':0x78eb78,'TPlayer.HasEnemy':0x78ebd8,'TPlayer.Load':0x78ef74,'TPlayer.Save':0x78f2f0,'TPlayer.Enable':0x78e444,'TPlayerOwner.Clear':0x731e90,'TPlayerServices.Prepare':0x828254,'TPlayerServices.Clear':0x828750,'TProjectView.Viewer':0x710070,'TPlayers.ActiveList':0x78f8bc,'TPlayers.Count':0x78fff4,'TPlayers.IndexOf':0x78fec0,'TPlayers.Delete':0x78fecc,'TPlayers.FinishLoad':0x790d10,'TPlayers.Services':0x78f898,'PlayerClass':0x789980}.items()});cat=json.loads((D/'reference/library_matches.json').read_bytes());cn={canonical(k):v for k,v in names.items()};bindings={names[k]:v for k,v in bs.items()if k in names}
 for r in cat['matches']+cat['identities']:
  if canonical(r['symbol'])in cn:bindings[cn[canonical(r['symbol'])]]=int(r['address'],16)
 bs.update({'System.TObject.Create':0x404544,'System.@DynArraySetLength':0x406d50,'System.@DynArrayHigh':0x406b7c,'System.@DynArrayClear':0x406e7c,'System.@LStrFromString':0x405664,'System.@LStrToString':0x40569c,'Classes.TList.Get':0x424d50,'System.@ClassCreate':0x4048ec,'System.@AfterConstruction':0x404944})
 for k,v in bs.items():
  if k in names:bindings[names[k]]=v
 bs['System.@HandleFinally']=0x404d1c;bindings[names['System.@HandleFinally']]=0x404d1c
 for sym,va in targets.items():
  if sym.startswith('C3ScriptGlobals.')and sym.split('.')[-1]in ['BeforeSave','AfterSave','SaveScripts','BeforeLoad','AfterLoad','LoadScripts']:
   for pe,at,limit in [(c,names[sym],250),(n,va,250)]:
    size=(code_symbols(text,c,'C3ScriptGlobals',allow_methods=True)[at]['upper_bound']-at)if pe is c else sum(x['end']-x['start']for x in index['ranges'][str(va)]['chunks']); ins=p.decode(p.image_bytes(pe,at,size),at)
    hits=sorted({i.operands[1].mem.disp for i in ins if i.mnemonic=='mov' and i.op_str.startswith('edx, dword ptr [0x') and len(i.operands)==2 and i.operands[1].type==3})
    if pe is c:chits=hits
    else:nhits=hits
   if len(chits)==len(nhits)==1:bindings[chits[0]]=nhits[0]
 meta=json.loads((D/'reference/delphi_metadata.json').read_bytes());facts=[];sec=c.sections[0];data=sec.get_data();base=c.OPTIONAL_HEADER.ImageBase+sec.VirtualAddress
 for off in range(len(data)-76):
  vmt=base+off+76
  if struct.unpack_from('<I',data,off)[0]!=vmt:continue
  try:
   np,sz,parent=struct.unpack_from('<III',data,off+32);ln=p.image_bytes(c,np,1)[0];name=p.image_bytes(c,np+1,ln).decode('ascii')
  except Exception:continue
  if name not in ['TSeasonSet','TSeasonLibrary']:continue
  original=next(x for x in meta['classes']if x['name']=={'TSeasonSet':'TXSeasonSet','TSeasonLibrary':'TXSeasonSetLibrary'}[name]);assert sz==original['size'],(name,sz,original['size'])
  bindings[base+off]=original['vmt_header'];bindings[vmt]=original['vmt'];facts.append(dict(name=name,size=sz,native=original['name'],native_vmt=original['vmt'],compiled_vmt=vmt))
 syms=code_symbols(text,c,'C3SeasonState',allow_methods=True);syms.update(code_symbols(text,c,'C3ScriptGlobals',allow_methods=True));syms.update(code_symbols(text,c,'C3MapState',allow_methods=True));syms.update(code_symbols(text,c,'C3PlayerState',allow_methods=True));results=[]
 for sym,va in targets.items():
  at=names[sym];row={'va':va,'map_symbol':sym,'compiled_va':at}
  try:
   if sym.endswith('.Create'):
    code,g=constructor_body(c,at,syms[at]['upper_bound'],(names['System.@ClassCreate'],names['System.@AfterConstruction']));native,ng=constructor_body(n,va,min(int(k)for k in index['ranges']if int(k)>va),(0x4048ec,0x404944))
   else:
    code,g=bounded_body(c,at,syms[at]['upper_bound'],profile='recovery',finally_handlers=(names['System.@HandleFinally'],));native,ng=bounded_body(n,va,min(int(k)for k in index['ranges']if int(k)>va),profile='recovery',finally_handlers=(0x404d1c,))
   row.update(size=len(code),native_size=len(native),code=code.hex(),native=native.hex(),graph=g,native_graph=ng)
   localbindings=dict(bindings)
   if sym.startswith('C3ScriptGlobals.')and sym.split('.')[-1]in ['BeforeSave','AfterSave','SaveScripts','BeforeLoad','AfterLoad','LoadScripts']:
    ch=sorted({i.operands[1].mem.disp for i in p.decode(code,at)if i.mnemonic=='mov'and i.op_str.startswith('edx, dword ptr [0x')});nh=sorted({i.operands[1].mem.disp for i in p.decode(native,va)if i.mnemonic=='mov'and i.op_str.startswith('edx, dword ptr [0x')});assert len(ch)==len(nh)==1;localbindings[ch[0]]=nh[0]
   row['patches']=p.prove_body(code,at,c,native,va,n,localbindings,finally_handlers=(0x404d1c,));row['status']='proved'
  except ValueError as e:row['status']=str(e)
  results.append(row);print(f'{va:08X}',sym,row.get('size'),row.get('native_size'),row['status'],flush=True)
 return {'functions':results,'pins':{k:v for k,v in pins.items()if k!='manifest_sha256'},'classes':facts,'binding_names':bs},c,n,index,names,bindings,out,s,entries

if __name__=='__main__':
 r,c,n,index,names,bindings,out,s,entries=run()
 (R/'.local/state05-preview.json').write_text(json.dumps(r|{'out':str(out),'names':names,'bindings':bindings},indent=2,default=vars))
