import copy,json,shutil,sys,tempfile,struct
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sys.path.insert(0,str(D/'toolchain/c3'))
import ghidra_rpc_pilot as p
from fixed_image import compile_pascal
from library_batch import map_entries
from graph_link import code_symbols,bounded_body
from rtl_catalog import canonical

import d7_case_link as cases
sys.path.insert(0,str(EXP))

def run(group="core"):
 assert group in ("core","nodes","values","callbacks","lookup")
 n,index,m,pins=p.inputs();settings=copy.deepcopy(m['pascal'])
 for k in ['compiler','library_directory']:settings[k]=str((D/'recovered'/settings[k]).resolve())
 for k in ['libraries','compiler_support']:
  for x in settings.get(k,[]):x['path']=str((D/'recovered'/x['path']).resolve())
 settings.update(source_directory='src',entry_point='TypedStateProbe.dpr',output_image='TypedStateProbe.dll')
 if group=='nodes':settings.update(entry_point='TypedNodeProbe.dpr',output_image='TypedNodeProbe.dll')
 if group=='lookup':settings.update(entry_point='TypedLookupProbe.dpr',output_image='TypedLookupProbe.dll')
 if group=='callbacks':settings.update(entry_point='TypedCallbackProbe.dpr',output_image='TypedCallbackProbe.dll')
 if group=='values':settings.update(entry_point='TypedValueProbe.dpr',output_image='TypedValueProbe.dll')
 out=Path(tempfile.mkdtemp(prefix='c3scene-'));(out/'src').mkdir()
 for folder in ['pascal-typed-state','pascal-save-extensions','pascal-scene-state']:
  for src in (D/'recovered'/folder).iterdir():
   if src.suffix in ['.pas','.dpr','.inc']:shutil.copy2(src,out/'src'/src.name)
 try:c=compile_pascal(out,settings)
 except Exception:print(out,flush=True);raise
 text=(out/'src/build'/Path(settings['entry_point']).with_suffix('.map').name).read_text();entries=map_entries(text,c);names={r['symbol']:r['address']for r in sorted(entries,key=lambda x:x['segment'],reverse=True)}
 targets=json.loads((EXP/'targets.json').read_bytes());all_targets=dict(targets);nodes={'UsesType','SaveValueNode','LoadValueNode','SaveNodes','LoadNodes','DataByName'};values={'PrepareTypes','UntrackArrays','IsExternal','Filtered','ReadSerialized','LoadKnown','CopyValue','CollectArrays'};targets={k:v for k,v in targets.items()if ('lookup'if k.rsplit('.',1)[-1]in {'CallbackForName','CallbackFor','FindName','FindType'}else 'callbacks'if k.endswith('.PrepareCallbacks')else 'nodes'if k.rsplit('.',1)[-1]in nodes else 'values'if k.rsplit('.',1)[-1]in values else 'core')==group};bs=dict(all_targets)
 for stage in ['04','05','06','07','08','09','10','11','12','13','14','15']:bs.update(json.loads((D/f'experiments/save-replay-{stage}/proof.json').read_bytes())['binding_names'])
 bs={k.replace('C3ScriptArchive.','C3TypedState.'):v for k,v in bs.items()};bs.update(targets);bs.update(json.loads((EXP/'native-bindings.json').read_bytes()));bs.update({'System.@LStrAddRef':0x4058b0,'System.@LStrCmp':0x40580c,'System.@LStrCat3':0x40570c,'System.@LStrCat':0x4056c8})
 cat=json.loads((D/'reference/library_matches.json').read_bytes());cn={canonical(k):v for k,v in names.items()};bindings={names[k]:v for k,v in bs.items()if k in names}
 for r in cat['matches']+cat['identities']:
  if canonical(r['symbol'])in cn:bindings[cn[canonical(r['symbol'])]]=int(r['address'],16)
 for name,target in bs.items():
  if name in names:bindings[names[name]]=target
 syms={}
 for unit in ['C3TypedState']:syms.update(code_symbols(text,c,unit,allow_methods=True))
 classes=[]
 rows=[]
 for sym,va in targets.items():
  if sym not in names:
   rows.append({'va':va,'map_symbol':sym,'status':'missing_MAP_symbol'});print('%08X'%va,sym,'missing_MAP_symbol',flush=True);continue
  at=names[sym];row={'va':va,'map_symbol':sym,'compiled_va':at,'map_upper_bound':syms[at]['upper_bound'],'native_upper_bound':min(int(k)for k in index['ranges']if int(k)>va)}
  try:
   try:
    code,g=bounded_body(c,at,row['map_upper_bound'],profile='recovery',finally_handlers=(names['System.@HandleFinally'],));native,ng=bounded_body(n,va,row['native_upper_bound'],profile='recovery',finally_handlers=(0x404d1c,))
   except ValueError:
    code,g,_,_=cases.bounded(c,at,row['map_upper_bound'],(names['System.@HandleFinally'],));native,ng,_,_=cases.bounded(n,va,row['native_upper_bound'],(0x404d1c,))
   row.update(size=len(code),native_size=len(native),code=code.hex(),native=native.hex(),graph=g,native_graph=ng)
   if isinstance(g,dict)and g.get('profile')==cases.PROFILE:row['patches'],row['compiled_case_shape'],row['native_case_shape']=cases.prove(code,at,c,native,va,n,bindings,finally_handlers=(0x404d1c,))
   else:row['patches']=p.prove_body(code,at,c,native,va,n,bindings,spans=[],finally_handlers=(0x404d1c,))
   row['status']='proved'
  except ValueError as error:row['status']=str(error)
  rows.append(row);print(f'{va:08X}',sym,row.get('size'),row.get('native_size'),row['status'],flush=True)
 assert sum(x['native_size']for x in rows if x['status']=='proved')<=30000
 return {'functions':rows,'pins':{k:v for k,v in pins.items()if k!='manifest_sha256'},'binding_names':bs,'classes':classes,'hard_full_native_byte_limit':30000},c,n,index,names,bindings,out,settings,entries
if __name__=='__main__':
 r,c,n,index,names,bindings,out,settings,entries=run(sys.argv[1]if len(sys.argv)>1 else 'core');(ROOT/('.local/typed-preview16-'+(sys.argv[1]if len(sys.argv)>1 else 'core')+'.json')).write_text(json.dumps(r|{'out':str(out),'names':names,'bindings':bindings},indent=2,default=vars))
