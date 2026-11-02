import copy,json,shutil,sys,tempfile,struct
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sys.path.insert(0,str(D/'toolchain/c3'))
import ghidra_rpc_pilot as p
from fixed_image import compile_pascal
from library_batch import map_entries
from graph_link import code_symbols,bounded_body
from rtl_catalog import canonical

import capstone
from address_link import image_bytes
sys.path.insert(0,str(D/'experiments/glscene-lifecycle-20261025'))
from constructor_bounds import constructor_body,runtime_pairs
sys.path.insert(0,str(D/'experiments/save-replay-13'))
import scalar_result_bounds
from framed_constructor import constructor_body as framed_constructor_body
sys.path.insert(0,str(EXP))

def run(group="kernels"):
 assert group in ['kernels','core','profiles','map','topology','players','mode','render','tags']
 n,index,m,pins=p.inputs();settings=copy.deepcopy(m['pascal'])
 for k in ['compiler','library_directory']:settings[k]=str((D/'recovered'/settings[k]).resolve())
 for k in ['libraries','compiler_support']:
  for x in settings.get(k,[]):x['path']=str((D/'recovered'/x['path']).resolve())
 settings.update(source_directory='src',entry_point='KernelProbe.dpr',output_image='KernelProbe.dll')
 if group=='profiles':settings.update(entry_point='ProfileFilesProbe.dpr',output_image='ProfileFilesProbe.dll')
 if group=='map':settings.update(entry_point='MapRestoreProbe.dpr',output_image='MapRestoreProbe.dll')
 if group=='topology':settings.update(entry_point='TopologyRestoreProbe.dpr',output_image='TopologyRestoreProbe.dll')
 if group=='tags':settings.update(entry_point='TagBeginProbe.dpr',output_image='TagBeginProbe.dll')
 if group=='render':settings.update(entry_point='MapRenderRestoreProbe.dpr',output_image='MapRenderRestoreProbe.dll')
 if group=='mode':settings.update(entry_point='ProjectModeProbe.dpr',output_image='ProjectModeProbe.dll')
 if group=='players':settings.update(entry_point='PlayerRestoreProbe.dpr',output_image='PlayerRestoreProbe.dll')
 if group=='core':settings.update(entry_point='DescriptorCoreProbe.dpr',output_image='DescriptorCoreProbe.dll')
 out=Path(tempfile.mkdtemp(prefix='c3scene-'));(out/'src').mkdir()
 for folder in ['pascal-serialization-kernels','pascal-schema-state','pascal-typed-lifecycle','pascal-typed-state','pascal-save-extensions','pascal-scene-state']:
  for src in (D/'recovered'/folder).iterdir():
   if src.suffix in ['.pas','.dpr','.inc']:shutil.copy2(src,out/'src'/src.name)
 try:c=compile_pascal(out,settings)
 except Exception:print(out,flush=True);raise
 text=(out/'src/build'/Path(settings['entry_point']).with_suffix('.map').name).read_text();entries=map_entries(text,c);names={r['symbol']:r['address']for r in sorted(entries,key=lambda x:x['segment'],reverse=True)}
 all_targets=json.loads((EXP/'targets.json').read_bytes());targets={k:v for k,v in all_targets.items()if ('core'if k.startswith('C3DescriptorCore.')else 'profiles'if k.startswith('C3ProfileFiles.')else 'map'if k.startswith('C3MapRestore.')else 'topology'if k.startswith('C3TopologyRestore.')else 'players'if k.startswith('C3PlayerRestore.')else 'mode'if k.startswith('C3ProjectMode.')else 'render'if k.startswith('C3MapRenderRestore.')else 'tags'if k.startswith('C3TagBegin.')else 'kernels')==group};bs={}
 for stage in ['04','05','06','07','08','09','10','11','12','13','14','15','16','17','18']:bs.update(json.loads((D/f'experiments/save-replay-{stage}/proof.json').read_bytes())['binding_names'])
 bs.update(all_targets);bs.update(json.loads((EXP/'native-bindings.json').read_bytes()))
 cat=json.loads((D/'reference/library_matches.json').read_bytes());cn={canonical(k):v for k,v in names.items()};bindings={names[k]:v for k,v in bs.items()if k in names}
 for r in cat['matches']+cat['identities']:
  if canonical(r['symbol'])in cn:bindings[cn[canonical(r['symbol'])]]=int(r['address'],16)
 for name,target in bs.items():
  if name in names:bindings[names[name]]=target
 metadata=[]
 if group=='kernels':
  at=names['Math.Min'];target=0x4a6d10
  upper=min(x['address']for x in entries if x['segment']==1 and x['address']>at)
  helper,hg=bounded_body(c,at,upper,profile='recovery');original,ng=bounded_body(n,target,min(int(k)for k in index['ranges']if int(k)>target),profile='recovery')
  assert helper==original and len(helper)==7
  p.prove_body(helper,at,c,original,target,n,{},spans=[])
  metadata.append({'symbol':'Math.Min','kind':'Complete stock Integer Min ABI span','compiled_va':at,'native_va':target,'size':7,'sha256':p.sha(original),'source_credit':False})
  symbol='C3KnownLoad.KnownReadFlag';at=names[symbol];target=0x8fa4f8
  assert image_bytes(c,at,1)==image_bytes(n,target,1)==b'\x01'
  metadata.append({'owner':'C3KnownLoad.TContext.LoadKnown','kind':'retained native Boolean passed by borrowed address','compiled_va':at,'native_va':target,'width':1,'value':True,'source_credit':False,'ownership':'Native global storage is retained; no Pascal data replacement is installed.'})
 if group=='topology':
  from topology_metadata import zone_array
  metadata.append(zone_array(c,n,names,bindings,entries))
 syms={}
 for unit in ['C3ValueTransfer','C3SchemaLoad','C3DescriptorCore','C3ProfileFiles','C3MapRestore','C3TopologyRestore','C3PlayerRestore','C3ProjectMode','C3MapRenderRestore','C3TagBegin','C3KnownLoad']:syms.update(code_symbols(text,c,unit,allow_methods=True))
 classes=[]
 rows=[]
 for sym,va in targets.items():
  if sym not in names:
   rows.append({'va':va,'map_symbol':sym,'status':'missing_MAP_symbol'});print('%08X'%va,sym,'missing_MAP_symbol',flush=True);continue
  at=names[sym];row={'va':va,'map_symbol':sym,'compiled_va':at,'map_upper_bound':syms[at]['upper_bound'],'native_upper_bound':min(int(k)for k in index['ranges']if int(k)>va)}
  try:
   if va==0x70bb04:
    import case_finally
    code,g,_,_=case_finally.bounded(c,at,row['map_upper_bound'],(names['System.@HandleFinally'],));native,ng,_,_=case_finally.bounded(n,va,row['native_upper_bound'],(0x404d1c,))
   elif '.Create'in sym:
    pairs=runtime_pairs(text,c,n,D);bound=framed_constructor_body if sym.startswith('C3DescriptorCore.') else constructor_body;code,g=bound(c,at,row['map_upper_bound'],tuple(pairs[x][0]for x in ('System.@ClassCreate','System.@AfterConstruction')));native,ng=bound(n,va,row['native_upper_bound'],tuple(pairs[x][1]for x in ('System.@ClassCreate','System.@AfterConstruction')))
    row['constructor_ownership']={'compiled':g,'native':ng,'runtime_bindings':pairs}
   elif va in (0x738134,0x738260,0x738390):
    code,g=scalar_result_bounds.bounded(c,at,row['map_upper_bound'],names['System.@HandleFinally'],1);native,ng=scalar_result_bounds.bounded(n,va,row['native_upper_bound'],0x404d1c,1);row['result_finally_ownership']={'compiled':g,'native':ng}
   elif va in (0x70B058,0x70C374):
    code,g=scalar_result_bounds.bounded(c,at,row['map_upper_bound'],names['System.@HandleFinally'],1);native,ng=scalar_result_bounds.bounded(n,va,row['native_upper_bound'],0x404d1c,1);row['result_finally_ownership']={'compiled':g,'native':ng}
   else:code,g=bounded_body(c,at,row['map_upper_bound'],profile='recovery',finally_handlers=(names['System.@HandleFinally'],));native,ng=bounded_body(n,va,row['native_upper_bound'],profile='recovery',finally_handlers=(0x404d1c,))
   row.update(size=len(code),native_size=len(native),code=code.hex(),native=native.hex(),graph=g,native_graph=ng)
   if va==0x70bb04:row['patches'],g,ng=case_finally.prove(code,at,c,native,va,n,bindings,finally_handlers=(0x404d1c,));row.update(graph=g,native_graph=ng,cfg_profile=case_finally.PROFILE)
   else:row['patches']=p.prove_body(code,at,c,native,va,n,bindings,spans=[],finally_handlers=(0x404d1c,))
   row['status']='proved'
  except ValueError as error:row['status']=str(error)
  rows.append(row);print(f'{va:08X}',sym,row.get('size'),row.get('native_size'),row['status'],flush=True)
 assert sum(x['native_size']for x in rows if x['status']=='proved')<=16000
 return {'functions':rows,'pins':{k:v for k,v in pins.items()if k!='manifest_sha256'},'binding_names':bs,'classes':classes,'typeinfo_bindings':metadata,'hard_full_native_byte_limit':16000},c,n,index,names,bindings,out,settings,entries
if __name__=='__main__':
 r,c,n,index,names,bindings,out,settings,entries=run(sys.argv[1]if len(sys.argv)>1 else 'kernels');(ROOT/('.local/kernels-preview19-'+(sys.argv[1]if len(sys.argv)>1 else 'kernels')+'.json')).write_text(json.dumps(r|{'out':str(out),'names':names,'bindings':bindings},indent=2,default=vars))
