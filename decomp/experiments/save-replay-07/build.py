import copy,json,shutil,sys,tempfile
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sys.path.insert(0,str(D/'toolchain/c3'))
import ghidra_rpc_pilot as p
from fixed_image import compile_pascal
from library_batch import map_entries
from graph_link import code_symbols,bounded_body
from rtl_catalog import canonical

def run():
 n,index,m,pins=p.inputs();settings=copy.deepcopy(m['pascal'])
 for k in ['compiler','library_directory']:settings[k]=str((D/'recovered'/settings[k]).resolve())
 for k in ['libraries','compiler_support']:
  for x in settings.get(k,[]):x['path']=str((D/'recovered'/x['path']).resolve())
 settings.update(source_directory='src',entry_point='SceneProbe.dpr',output_image='SceneProbe.dll')
 out=Path(tempfile.mkdtemp(prefix='c3scene-'));(out/'src').mkdir()
 for dirname in ['pascal-scene-state','pascal-environment-state','pascal-map-state','pascal-replay-codecs','pascal-save-replay']:
  for src in (D/'recovered'/dirname).iterdir():
   if src.suffix in ['.pas','.dpr','.inc']:shutil.copy2(src,out/'src'/src.name)
 try:c=compile_pascal(out,settings)
 except Exception:print(out,flush=True);raise
 text=(out/'src/build/SceneProbe.map').read_text();entries=map_entries(text,c);names={r['symbol']:r['address']for r in sorted(entries,key=lambda x:x['segment'],reverse=True)}
 targets=json.loads((EXP/'targets.json').read_bytes());bs=dict(targets);bs.update({k:v['native_entry']for k,v in json.loads((EXP/'retained-native.json').read_bytes()).items()})
 for stage in ['04','05','06']:bs.update(json.loads((D/f'experiments/save-replay-{stage}/proof.json').read_bytes())['binding_names'])
 bs.update({'C3SceneResources.FoldPath':0x40bd3c,'C3SceneResources.TProjectView.UIRoot':0x7101f0,'C3SceneResources.TFileView.FileName':0x8711c4})
 bs.update({'C3MachineState.'+k:v for k,v in {'TMachine.Count':0x863b54,'TMachine.Find':0x863c3c,'TMachine.Select':0x863af4,'TMachine.Remove':0x863c0c,'TState.GetOwner':0x8647a0,'TState.SetOwner':0x86479c,'TState.Create':0x864914,'TGlobals.Create':0x866154,'TGlobals.Count':0x866b88,'TGlobals.Save':0x8661b8,'TGlobals.Load':0x8661c0,'TStateList.Add':0x89dd90,'TStateList.Item':0x89df30,'TStateList.Remove':0x89e038,'TValues.Add':0x865534,'TValues.ClearParser':0x866140,'NativeStateClass':0x8625e4,'NativeGlobalsClass':0x8623fc,'NativeParserClass':0x894dbc,'TParserView.Create':0x8958c4,'TParserView.Count':0x8959b0,'TParserView.Load':0x8983a4,'TParserView.Save':0x8982d4,'PackWords':0x8484e4,'UnpackWord':0x8484f8,'PackFlags':0x848508,'UnpackFlag':0x84851c,'ReadValueText':0x8469d8}.items()})
 bs.update({'C3CompositeState.'+k:v for k,v in {'TCompositeEnvironment.GetEnabled':0x59e024,'TCompositeEnvironment.SetEnabled':0x59e038,'TCompositeView.SetA0':0x581fd0,'TCompositeView.SetAC':0x581fe0,'TCompositeView.SetB0':0x581ff0,'TCompositeView.SetB4':0x582024,'TCompositeView.SetB8':0x582034,'TCompositeView.SetC0':0x582080,'TCompositeView.SetC4':0x582090,'TCompositeView.SetMode':0x58219c,'TCompositeView.SetFlags':0x5821b4,'TSecondaryView.SetA4':0x58253c,'TSecondaryView.SetF0':0x58449c,'TSecondaryView.SetAC':0x582564,'TSecondaryView.SetB0':0x58257c}.items()})
 bs.update({'C3PlayerPayload.'+k:v for k,v in {'CurrentSide':0x8fcc08,'SetCapacity':0x89e0c8,'TBaseLibrary.Find':0x572df0,'TPlayerServicesView.Bases':0x78f8bc,'TObjectPayload.ClassName':0x7c7df4,'TObjectPayload.BaseName':0x7c7db8,'TObjectPayload.Save':0x7c965c,'TObjectPayload.Load':0x7c81a4,'TObjectSet.Count':0x78e100,'TObjectSet.Item':0x78dc3c,'SaveCommands':0x7c026c,'TCommands.Save':0x7c026c,'LoadCommands':0x7c01dc,'TCommands.Load':0x7c01dc,'TExtraItem.Save':0x789db4,'TExtraItem.Load':0x789e44,'TExtraList.Count':0x78a374,'TExtraList.Item':0x78a03c,'TExtraList.Add':0x78a27c,'TExtraList.Clear':0x78a368,'TPlayerPayload.FriendCount':0x78eb70,'TPlayerPayload.EnemyCount':0x78ebd0,'TPlayerPayload.SetBase':0x78e320,'TPlayerPayload.Clear':0x78edbc,'TPlayerPayload.DeleteObject':0x78edac,'TPlayerPayload.CreateObject':0x78ec3c}.items()})
 bs.update({'C3PlayerPayload.'+k:v for k,v in {'TPlayerPayload.SetStartName':0x78e470,'TPlayerPayload.SetEndName':0x78e484,'TPlayerPayload.SetValue34':0x78e498,'TPlayerPayload.SetValue38':0x78e4a0,'TScenario.Save':0x7a45e8,'TScenario.Load':0x7a46f4,'TScenarioList.Item':0x89df30,'TPlayerScenarios.Reset':0x7a4b50,'TPlayerScenarios.Clear':0x7a4e90,'TPlayerScenarios.Count':0x7a4e88,'TPlayerScenarios.Add':0x7a4e64,'TPlayerScenarios.Find':0x7a4ea8,'TPlayerScenarios.CurrentName':0x7a4bd0}.items()})
 bs.update({'C3StateWire.'+k:v for k,v in {'WriteString':0x846a88,'ReadString':0x846a44,'ReadTag':0x846c40,'ReadInteger':0x846c08,'FoldPath':0x40bd3c}.items()})
 cat=json.loads((D/'reference/library_matches.json').read_bytes());cn={canonical(k):v for k,v in names.items()};bindings={names[k]:v for k,v in bs.items()if k in names}
 for r in cat['matches']+cat['identities']:
  if canonical(r['symbol'])in cn:bindings[cn[canonical(r['symbol'])]]=int(r['address'],16)
 for name,target in bs.items():
  if name in names:bindings[names[name]]=target
 # Exact dynamic-array typeinfo slot used by native TValues.Clear; borrowed managed record shape is verified separately.
 clear=names.get('C3MachineState.TValues.Clear')
 if clear:
  slot=next(i.operands[1].mem.disp for i in p.decode(p.image_bytes(c,clear,19),clear)if i.mnemonic=='mov'and len(i.operands)>1 and i.operands[1].type==3);bindings[slot]=0x8622ec
 syms={}
 for unit in ['C3SceneResources','C3MachineState','C3PlayerPayload','C3CompositeState']:syms.update(code_symbols(text,c,unit,allow_methods=True))
 rows=[]
 for sym,va in targets.items():
  at=names[sym];row={'va':va,'map_symbol':sym,'compiled_va':at,'map_upper_bound':syms[at]['upper_bound'],'native_upper_bound':min(int(k)for k in index['ranges']if int(k)>va)}
  try:
   code,g=bounded_body(c,at,row['map_upper_bound'],profile='recovery',finally_handlers=(names['System.@HandleFinally'],));native,ng=bounded_body(n,va,row['native_upper_bound'],profile='recovery',finally_handlers=(0x404d1c,))
   row.update(size=len(code),native_size=len(native),code=code.hex(),native=native.hex(),graph=g,native_graph=ng)
   row['patches']=p.prove_body(code,at,c,native,va,n,bindings,finally_handlers=(0x404d1c,));row['status']='proved'
  except ValueError as error:row['status']=str(error)
  rows.append(row);print(f'{va:08X}',sym,row.get('size'),row.get('native_size'),row['status'],flush=True)
 assert sum(x['native_size']for x in rows if x['status']=='proved')<=15000
 return {'functions':rows,'pins':{k:v for k,v in pins.items()if k!='manifest_sha256'},'binding_names':bs,'hard_full_native_byte_limit':15000},c,n,index,names,bindings,out,settings,entries
if __name__=='__main__':
 r,c,n,index,names,bindings,out,settings,entries=run();(ROOT/'.local/scene-preview07.json').write_text(json.dumps(r|{'out':str(out),'names':names,'bindings':bindings},indent=2,default=vars))
