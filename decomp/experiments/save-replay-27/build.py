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
UNIT='pascal-topology-contours'
def run():
 n,index,m,pins=p.inputs();cfg=copy.deepcopy(m['pascal'])
 for k in ['compiler','library_directory']:cfg[k]=str((D/'recovered'/cfg[k]).resolve())
 for k in ['libraries','compiler_support']:
  for x in cfg.get(k,[]):x['path']=str((D/'recovered'/x['path']).resolve())
 cfg.update(source_directory='src',entry_point='TopologyContoursProbe.dpr',output_image='TopologyContoursProbe.dll')
 out=Path(tempfile.mkdtemp(prefix='c3-topology-'));(out/'src').mkdir()
 for f in list((D/'recovered'/UNIT).iterdir())+list((D/'recovered/pascal-topology-storage').iterdir())+[D/'recovered/pascal-topology-paths/C3TopologyPaths.pas']:
  if f.suffix in ['.pas','.dpr','.inc']:shutil.copy2(f,out/'src'/f.name)
 try:c=compile_pascal(out,cfg)
 except Exception:print(out,flush=True);raise
 text=(out/'src/build/TopologyContoursProbe.map').read_text();entries=map_entries(text,c);names={r['symbol']:r['address']for r in sorted(entries,key=lambda x:x['segment'],reverse=True)}
 targets=json.loads((EXP/'targets.json').read_bytes());bs={}
 for stage in ['04','05','06','07','08','09','10','11','12','13','14','15','16','17','18','19','20','21','22','23','24','25','26']:bs.update(json.loads((D/f'experiments/save-replay-{stage}/proof.json').read_bytes())['binding_names'])
 fixture_targets={'C3ContourFixtures.'+k.split('.')[-1]:v for k,v in targets.items()if '.TContourTopology.'not in k}
 bs.update(fixture_targets);bs.update(targets);bs.update(json.loads((EXP/'native-bindings.json').read_bytes()));bindings={names[k]:v for k,v in bs.items()if k in names};cat=json.loads((D/'reference/library_matches.json').read_bytes());cn={canonical(k):v for k,v in names.items()}
 for r in cat['matches']+cat['identities']:
  if canonical(r['symbol'])in cn:bindings[cn[canonical(r['symbol'])]]=int(r['address'],16)
 for name,target in bs.items():
  if name in names:bindings[names[name]]=target
 metadata=[]
 if True:
  import importlib.util
  spec=importlib.util.spec_from_file_location('_unchanged_path_metadata20',D/'experiments/save-replay-20/metadata_contract.py');mc=importlib.util.module_from_spec(spec);spec.loader.exec_module(mc)
  bind_arrays=mc.bind_arrays;class_layouts=mc.class_layouts
  metadata=bind_arrays(c,n,names,bindings)+class_layouts(c,n)

 syms=code_symbols(text,c,'C3TopologyContours',allow_methods=True)|code_symbols(text,c,'C3ContourFixtures',allow_methods=True);rows=[]
 auxiliary_targets={'C3TopologyContours.TContourParent.CellToWorld':0x7d93cc}
 targets=targets|fixture_targets|auxiliary_targets
 for sym,va in targets.items():
  if sym not in names:rows.append({'va':va,'map_symbol':sym,'status':'missing_MAP_symbol'});continue
  at=names[sym];row={'va':va,'map_symbol':sym,'compiled_va':at,'map_upper_bound':syms[at]['upper_bound'],'native_upper_bound':min(int(k)for k in index['ranges']if int(k)>va)}
  try:
   if '.Create'in sym:
    pairs=runtime_pairs(text,c,n,D);code,g=constructor_body(c,at,row['map_upper_bound'],tuple(pairs[x][0]for x in ['System.@ClassCreate','System.@AfterConstruction']));raw,ng=constructor_body(n,va,row['native_upper_bound'],tuple(pairs[x][1]for x in ['System.@ClassCreate','System.@AfterConstruction']));row['constructor_ownership']={'compiled':g,'native':ng,'runtime_bindings':pairs}
   else:code,g=bounded_body(c,at,row['map_upper_bound'],profile='recovery',finally_handlers=(names.get('System.@HandleFinally',0),));raw,ng=bounded_body(n,va,row['native_upper_bound'],profile='recovery',finally_handlers=(0x404d1c,))
   row.update(size=len(code),native_size=len(raw),code=code.hex(),native=raw.hex(),graph=g,native_graph=ng);row['patches']=p.prove_body(code,at,c,raw,va,n,bindings,spans=[],finally_handlers=(0x404d1c,));row['status']='proved'
  except ValueError as e:row['status']=str(e)
  rows.append(row);print('%08X'%va,sym,row.get('size'),row.get('native_size'),row['status'],flush=True)
 auxiliary_rows=[x for x in rows if x['map_symbol']in auxiliary_targets];rows=[x for x in rows if x['map_symbol']not in auxiliary_targets]
 assert len(auxiliary_rows)==1 and auxiliary_rows[0]['status']=='proved'
 fixture_rows=[x for x in rows if x['map_symbol'].startswith('C3ContourFixtures.')];rows=[x for x in rows if not x['map_symbol'].startswith('C3ContourFixtures.')]
 assert len(fixture_rows)==5 and all(x['status']=='proved'for x in fixture_rows)
 assert sum(x['native_size']for x in rows if x['status']=='proved')<=10000
 return {'functions':rows,'fixture_helpers':fixture_rows,'reused_auxiliary':auxiliary_rows,'pins':{k:v for k,v in pins.items()if k!='manifest_sha256'},'binding_names':bs,'typeinfo_bindings':metadata,'hard_full_native_byte_limit':10000},c,n,index,names,bindings,out,cfg,entries
if __name__=='__main__':
 r,c,n,index,names,bindings,out,cfg,entries=run();(ROOT/'.local/preview27.json').write_text(json.dumps(r|{'out':str(out),'names':names,'bindings':bindings},indent=2,default=vars),newline='\n')
