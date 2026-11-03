import copy,json,shutil,sys,tempfile
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sys.path.insert(0,str(D/'toolchain/c3'))
import ghidra_rpc_pilot as p
from fixed_image import compile_pascal
from library_batch import map_entries
from graph_link import code_symbols,bounded_body
from rtl_catalog import canonical
sys.path.insert(0,str(D/'experiments/glscene-lifecycle-20261025'))
from constructor_bounds import constructor_body,runtime_pairs
sys.path.insert(0,str(EXP))
UNIT='pascal-pool-collision'
def run():
 n,index,m,pins=p.inputs();cfg=copy.deepcopy(m['pascal'])
 for k in ['compiler','library_directory']:cfg[k]=str((D/'recovered'/cfg[k]).resolve())
 for k in ['libraries','compiler_support']:
  for x in cfg.get(k,[]):x['path']=str((D/'recovered'/x['path']).resolve())
 cfg.update(source_directory='src',entry_point='CollisionProbe.dpr',output_image='CollisionProbe.dll')
 out=Path(tempfile.mkdtemp(prefix='c3-topology-'));(out/'src').mkdir()
 for f in list((D/'recovered'/UNIT).iterdir()):
  if f.suffix in ['.pas','.dpr','.inc']:shutil.copy2(f,out/'src'/f.name)
 try:c=compile_pascal(out,cfg)
 except Exception:print(out,flush=True);raise
 text=(out/'src/build/CollisionProbe.map').read_text();entries=map_entries(text,c);names={r['symbol']:r['address']for r in sorted(entries,key=lambda x:x['segment'],reverse=True)}
 targets=json.loads((EXP/'targets.json').read_bytes());bs={}
 for stage in ['04','05','06','07','08','09','10','11','12','13','14','15','16','17','18','19','20','21','22','23','24','25','26','27','28','29','30','31','32']:bs.update(json.loads((D/f'experiments/save-replay-{stage}/proof.json').read_bytes())['binding_names'])
 bs.update(targets);bs.update(json.loads((EXP/'native-bindings.json').read_bytes()));bindings={names[k]:v for k,v in bs.items()if k in names};cat=json.loads((D/'reference/library_matches.json').read_bytes());cn={canonical(k):v for k,v in names.items()}
 for r in cat['matches']+cat['identities']:
  if canonical(r['symbol'])in cn:bindings[cn[canonical(r['symbol'])]]=int(r['address'],16)
 for name,target in bs.items():
  if name in names:bindings[names[name]]=target
 import array_contract
 metadata=array_contract.bind(c,n,names,bindings)+array_contract.factories(c,n,names,bindings)
 for item in metadata:
  if 'symbol'in item and item['symbol'].startswith('C3'):bs[item['symbol']]=item['native_self_slot']

 syms=code_symbols(text,c,'C3PoolCollision',allow_methods=True);rows=[]
 for sym,va in targets.items():
  if sym not in names:rows.append({'va':va,'map_symbol':sym,'status':'missing_MAP_symbol'});continue
  at=names[sym];row={'va':va,'map_symbol':sym,'compiled_va':at,'map_upper_bound':syms[at]['upper_bound'],'native_upper_bound':min(int(k)for k in index['ranges']if int(k)>va)}
  try:
   if sym=='C3PoolCollision.TPool.Create':
    import frame8_constructor
    code,g=frame8_constructor.bounded(c,at,row['map_upper_bound'],(names['System.@ClassCreate'],names['System.@AfterConstruction']));raw,ng=frame8_constructor.bounded(n,va,row['native_upper_bound'],(0x4048ec,0x404944))
   elif sym.endswith('.Create'):
    code,g=constructor_body(c,at,row['map_upper_bound'],(names['System.@ClassCreate'],names['System.@AfterConstruction']));raw,ng=constructor_body(n,va,row['native_upper_bound'],(0x4048ec,0x404944))
   else:
    code,g=bounded_body(c,at,row['map_upper_bound'],profile='recovery');raw,ng=bounded_body(n,va,row['native_upper_bound'],profile='recovery')
   row.update(size=len(code),native_size=len(raw),code=code.hex(),native=raw.hex(),graph=g,native_graph=ng);row['patches']=p.prove_body(code,at,c,raw,va,n,bindings,spans=[],finally_handlers=(0x404d1c,));row['status']='proved'
  except ValueError as e:
   row['status']=str(e)

  rows.append(row);print('%08X'%va,sym,row.get('size'),row.get('native_size'),row['status'],flush=True)
 assert sum(x['native_size']for x in rows if x['status']=='proved')<=3195
 return {'functions':rows,'pins':{k:v for k,v in pins.items()if k!='manifest_sha256'},'binding_names':bs,'typeinfo_bindings':metadata,'hard_full_native_byte_limit':3195},c,n,index,names,bindings,out,cfg,entries
if __name__=='__main__':
 r,c,n,index,names,bindings,out,cfg,entries=run();(ROOT/'.local/preview33-production.json').write_text(json.dumps(r|{'out':str(out),'names':names,'bindings':bindings},indent=2,default=vars),newline='\n')
