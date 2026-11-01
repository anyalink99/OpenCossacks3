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
sys.path.insert(0,str(EXP))

def run(group="post"):
 assert group in ('post','schema')
 n,index,m,pins=p.inputs();settings=copy.deepcopy(m['pascal'])
 for k in ['compiler','library_directory']:settings[k]=str((D/'recovered'/settings[k]).resolve())
 for k in ['libraries','compiler_support']:
  for x in settings.get(k,[]):x['path']=str((D/'recovered'/x['path']).resolve())
 settings.update(source_directory='src',entry_point='PostStateProbe.dpr',output_image='PostStateProbe.dll')
 if group=='schema':settings.update(entry_point='SchemaStateProbe.dpr',output_image='SchemaStateProbe.dll')
 out=Path(tempfile.mkdtemp(prefix='c3scene-'));(out/'src').mkdir()
 for folder in ['pascal-schema-state','pascal-typed-lifecycle','pascal-typed-state','pascal-save-extensions','pascal-scene-state']:
  for src in (D/'recovered'/folder).iterdir():
   if src.suffix in ['.pas','.dpr','.inc']:shutil.copy2(src,out/'src'/src.name)
 try:c=compile_pascal(out,settings)
 except Exception:print(out,flush=True);raise
 text=(out/'src/build'/Path(settings['entry_point']).with_suffix('.map').name).read_text();entries=map_entries(text,c);names={r['symbol']:r['address']for r in sorted(entries,key=lambda x:x['segment'],reverse=True)}
 all_targets=json.loads((EXP/'targets.json').read_bytes());targets={k:v for k,v in all_targets.items()if ('post'if k.startswith('C3PostState.')else 'schema')==group};bs={}
 for stage in ['04','05','06','07','08','09','10','11','12','13','14','15','16','17']:bs.update(json.loads((D/f'experiments/save-replay-{stage}/proof.json').read_bytes())['binding_names'])
 bs.update(all_targets);bs.update(json.loads((EXP/'native-bindings.json').read_bytes()))
 cat=json.loads((D/'reference/library_matches.json').read_bytes());cn={canonical(k):v for k,v in names.items()};bindings={names[k]:v for k,v in bs.items()if k in names}
 for r in cat['matches']+cat['identities']:
  if canonical(r['symbol'])in cn:bindings[cn[canonical(r['symbol'])]]=int(r['address'],16)
 for name,target in bs.items():
  if name in names:bindings[names[name]]=target
 overloads=sorted(x['address']for x in entries if x['symbol']=='SysUtils.IntToStr' and x['segment']==1)
 if group=='schema':
  assert 1<=len(overloads)<=2
  names['SysUtils.IntToStr.Integer']=overloads[0];bindings[overloads[0]]=0x40c758;bs['SysUtils.IntToStr.Integer']=0x40c758
 metadata=[]
 syms={}
 for unit in ['C3PostState','C3SchemaState']:syms.update(code_symbols(text,c,unit,allow_methods=True))
 classes=[]
 rows=[]
 for sym,va in targets.items():
  if sym not in names:
   rows.append({'va':va,'map_symbol':sym,'status':'missing_MAP_symbol'});print('%08X'%va,sym,'missing_MAP_symbol',flush=True);continue
  at=names[sym];row={'va':va,'map_symbol':sym,'compiled_va':at,'map_upper_bound':syms[at]['upper_bound'],'native_upper_bound':min(int(k)for k in index['ranges']if int(k)>va)}
  try:
   if sym.endswith('.Create'):
    pairs=runtime_pairs(text,c,n,D);code,g=constructor_body(c,at,row['map_upper_bound'],tuple(pairs[x][0]for x in ('System.@ClassCreate','System.@AfterConstruction')));native,ng=constructor_body(n,va,row['native_upper_bound'],tuple(pairs[x][1]for x in ('System.@ClassCreate','System.@AfterConstruction')))
    row['constructor_ownership']={'compiled':g,'native':ng,'runtime_bindings':pairs}
   elif va in (0x70B058,0x70C374):
    code,g=scalar_result_bounds.bounded(c,at,row['map_upper_bound'],names['System.@HandleFinally'],1);native,ng=scalar_result_bounds.bounded(n,va,row['native_upper_bound'],0x404d1c,1);row['result_finally_ownership']={'compiled':g,'native':ng}
   else:code,g=bounded_body(c,at,row['map_upper_bound'],profile='recovery',finally_handlers=(names['System.@HandleFinally'],));native,ng=bounded_body(n,va,row['native_upper_bound'],profile='recovery',finally_handlers=(0x404d1c,))
   row.update(size=len(code),native_size=len(native),code=code.hex(),native=native.hex(),graph=g,native_graph=ng)
   row['patches']=p.prove_body(code,at,c,native,va,n,bindings,spans=[],finally_handlers=(0x404d1c,))
   row['status']='proved'
  except ValueError as error:row['status']=str(error)
  rows.append(row);print(f'{va:08X}',sym,row.get('size'),row.get('native_size'),row['status'],flush=True)
 assert sum(x['native_size']for x in rows if x['status']=='proved')<=30000
 return {'functions':rows,'pins':{k:v for k,v in pins.items()if k!='manifest_sha256'},'binding_names':bs,'classes':classes,'typeinfo_bindings':metadata,'hard_full_native_byte_limit':30000},c,n,index,names,bindings,out,settings,entries
if __name__=='__main__':
 r,c,n,index,names,bindings,out,settings,entries=run(sys.argv[1]if len(sys.argv)>1 else 'post');(ROOT/('.local/schema-preview18-'+(sys.argv[1]if len(sys.argv)>1 else 'post')+'.json')).write_text(json.dumps(r|{'out':str(out),'names':names,'bindings':bindings},indent=2,default=vars))
