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
UNIT='pascal-topology-geometry'
def run():
 n,index,m,pins=p.inputs();cfg=copy.deepcopy(m['pascal'])
 for k in ['compiler','library_directory']:cfg[k]=str((D/'recovered'/cfg[k]).resolve())
 for k in ['libraries','compiler_support']:
  for x in cfg.get(k,[]):x['path']=str((D/'recovered'/x['path']).resolve())
 cfg.update(source_directory='src',entry_point='TopologyGeometryProbe.dpr',output_image='TopologyGeometryProbe.dll')
 out=Path(tempfile.mkdtemp(prefix='c3-topology-'));(out/'src').mkdir()
 for f in list((D/'recovered'/UNIT).iterdir())+list((D/'recovered/pascal-topology-storage').iterdir())+list((D/'recovered/pascal-topology-paths').iterdir())+list((D/'recovered/pascal-topology-search').iterdir()):
  if f.suffix in ['.pas','.dpr','.inc']:shutil.copy2(f,out/'src'/f.name)
 try:c=compile_pascal(out,cfg)
 except Exception:print(out,flush=True);raise
 text=(out/'src/build/TopologyGeometryProbe.map').read_text();entries=map_entries(text,c);names={r['symbol']:r['address']for r in sorted(entries,key=lambda x:x['segment'],reverse=True)}
 targets=json.loads((EXP/'targets.json').read_bytes());bs={}
 for stage in ['04','05','06','07','08','09','10','11','12','13','14','15','16','17','18','19','20','21','22','23','24','25','26','27']:bs.update(json.loads((D/f'experiments/save-replay-{stage}/proof.json').read_bytes())['binding_names'])
 bs.update(targets);bs.update(json.loads((EXP/'native-bindings.json').read_bytes()));bindings={names[k]:v for k,v in bs.items()if k in names};cat=json.loads((D/'reference/library_matches.json').read_bytes());cn={canonical(k):v for k,v in names.items()}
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
  spec=importlib.util.spec_from_file_location('_geometry_array28',EXP/'array_contract.py');am=importlib.util.module_from_spec(spec);spec.loader.exec_module(am);metadata.append(am.bind(c,n,bindings))

 syms=code_symbols(text,c,'C3TopologyGeometry',allow_methods=True);rows=[]
 auxiliary={'C3TopologyGeometry.TGeometryParent.WorldToGrid':0x7d9374,'C3TopologyGeometry.TGeometryParent.CellToWorld':0x7d93cc}
 for sym,va in (targets|auxiliary).items():
  if sym not in names:rows.append({'va':va,'map_symbol':sym,'status':'missing_MAP_symbol'});continue
  at=names[sym];row={'va':va,'map_symbol':sym,'compiled_va':at,'map_upper_bound':syms[at]['upper_bound'],'native_upper_bound':min(int(k)for k in index['ranges']if int(k)>va)}
  try:
   if '.Create'in sym:
    pairs=runtime_pairs(text,c,n,D);code,g=constructor_body(c,at,row['map_upper_bound'],tuple(pairs[x][0]for x in ['System.@ClassCreate','System.@AfterConstruction']));raw,ng=constructor_body(n,va,row['native_upper_bound'],tuple(pairs[x][1]for x in ['System.@ClassCreate','System.@AfterConstruction']));row['constructor_ownership']={'compiled':g,'native':ng,'runtime_bindings':pairs}
   else:code,g=bounded_body(c,at,row['map_upper_bound'],profile='recovery',finally_handlers=(names.get('System.@HandleFinally',0),));raw,ng=bounded_body(n,va,row['native_upper_bound'],profile='recovery',finally_handlers=(0x404d1c,))
   row.update(size=len(code),native_size=len(raw),code=code.hex(),native=raw.hex(),graph=g,native_graph=ng);row['patches']=p.prove_body(code,at,c,raw,va,n,bindings,spans=[],finally_handlers=(0x404d1c,));row['status']='proved'
  except ValueError as e:row['status']=str(e)
  rows.append(row);print('%08X'%va,sym,row.get('size'),row.get('native_size'),row['status'],flush=True)
 aux=[x for x in rows if x['map_symbol']in auxiliary];rows=[x for x in rows if x['map_symbol']not in auxiliary]
 assert len(aux)==2 and all(x['status']=='proved'for x in aux),[(x['map_symbol'],x['status'])for x in aux]
 assert sum(x['native_size']for x in rows if x['status']=='proved')<=50000
 return {'functions':rows,'reused_auxiliary':aux,'pins':{k:v for k,v in pins.items()if k!='manifest_sha256'},'binding_names':bs,'typeinfo_bindings':metadata,'hard_full_native_byte_limit':50000},c,n,index,names,bindings,out,cfg,entries
if __name__=='__main__':
 r,c,n,index,names,bindings,out,cfg,entries=run();(ROOT/'.local/preview28.json').write_text(json.dumps(r|{'out':str(out),'names':names,'bindings':bindings},indent=2,default=vars),newline='\n')
