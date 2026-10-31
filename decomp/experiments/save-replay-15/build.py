import copy,json,shutil,sys,tempfile,struct
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sys.path.insert(0,str(D/'toolchain/c3'))
import ghidra_rpc_pilot as p
from fixed_image import compile_pascal
from library_batch import map_entries
from graph_link import code_symbols,bounded_body
from rtl_catalog import canonical

sys.path.insert(0,str(D/'experiments/save-replay-13'))
sys.path.insert(0,str(D/'experiments/save-replay-14'))
from short_string_bounds import bounded as string_body
from scalar_result_bounds import bounded as result_body
sys.path.insert(0,str(D/'experiments/glscene-lifecycle-20261025'))
from constructor_bounds import constructor_body
from matrix_constructor_bounds import constructor_body as matrix_constructor_body
sys.path.insert(0,str(EXP))

def run():
 n,index,m,pins=p.inputs();settings=copy.deepcopy(m['pascal'])
 for k in ['compiler','library_directory']:settings[k]=str((D/'recovered'/settings[k]).resolve())
 for k in ['libraries','compiler_support']:
  for x in settings.get(k,[]):x['path']=str((D/'recovered'/x['path']).resolve())
 settings.update(source_directory='src',entry_point='TerrainOSWProbe.dpr',output_image='TerrainOSWProbe.dll')
 out=Path(tempfile.mkdtemp(prefix='c3scene-'));(out/'src').mkdir()
 for folder in ['pascal-terrain-osw','pascal-terrain-mesh','pascal-osw-document','pascal-osw-properties']:
  for src in (D/'recovered'/folder).iterdir():
   if src.suffix in ['.pas','.dpr','.inc']:shutil.copy2(src,out/'src'/src.name)
 try:c=compile_pascal(out,settings)
 except Exception:print(out,flush=True);raise
 text=(out/'src/build/TerrainOSWProbe.map').read_text();entries=map_entries(text,c);names={r['symbol']:r['address']for r in sorted(entries,key=lambda x:x['segment'],reverse=True)}
 targets=json.loads((EXP/'targets.json').read_bytes());bs=dict(targets)
 for stage in ['04','05','06','07','08','09','10','11','12','13','14']:bs.update(json.loads((D/f'experiments/save-replay-{stage}/proof.json').read_bytes())['binding_names'])
 bs.update(json.loads((EXP/'native-bindings.json').read_bytes()));bs.update({'System.@LStrAddRef':0x4058b0,'System.@LStrCmp':0x40580c,'System.@LStrCat3':0x40570c,'System.@LStrCat':0x4056c8})
 cat=json.loads((D/'reference/library_matches.json').read_bytes());cn={canonical(k):v for k,v in names.items()};bindings={names[k]:v for k,v in bs.items()if k in names}
 for r in cat['matches']+cat['identities']:
  if canonical(r['symbol'])in cn:bindings[cn[canonical(r['symbol'])]]=int(r['address'],16)
 for name,target in bs.items():
  if name in names:bindings[names[name]]=target
 syms={}
 for unit in ['C3TerrainDeps','C3OSWSerialization','C3TerrainBatches','C3TerrainNodes','C3OSWErrors','C3OSWProfiles']:syms.update(code_symbols(text,c,unit,allow_methods=True))
 classes=[]
 rows=[]
 for sym,va in targets.items():
  if sym not in names:
   rows.append({'va':va,'map_symbol':sym,'status':'missing_MAP_symbol'});print('%08X'%va,sym,'missing_MAP_symbol',flush=True);continue
  at=names[sym];row={'va':va,'map_symbol':sym,'compiled_va':at,'map_upper_bound':syms[at]['upper_bound'],'native_upper_bound':min(int(k)for k in index['ranges']if int(k)>va)}
  if va==0x59ca20:row['native_upper_bound']=max(x['end']for x in index['ranges'][str(va)]['chunks'])
  try:
   try:
    code,g=bounded_body(c,at,row['map_upper_bound'],profile='recovery',finally_handlers=(names['System.@HandleFinally'],));native,ng=bounded_body(n,va,row['native_upper_bound'],profile='recovery',finally_handlers=(0x404d1c,))
   except ValueError:
    if sym in ['C3TerrainMesh.FlatPattern','C3TerrainMesh.FlatPattern4']:
     code,g=string_body(c,at,row['map_upper_bound'],names['System.@HandleFinally'],1);native,ng=string_body(n,va,row['native_upper_bound'],0x404d1c,1)
    elif sym.endswith('.Create'):
     ctor=matrix_constructor_body if sym=='C3TerrainNodes.TBaseNode.Create'else constructor_body
     code,g=ctor(c,at,row['map_upper_bound'],(names['System.@ClassCreate'],names['System.@AfterConstruction']));native,ng=ctor(n,va,row['native_upper_bound'],(0x4048ec,0x404944))
    else:
     code,g=result_body(c,at,row['map_upper_bound'],names['System.@HandleFinally'],1);native,ng=result_body(n,va,row['native_upper_bound'],0x404d1c,1)
   row.update(size=len(code),native_size=len(native),code=code.hex(),native=native.hex(),graph=g,native_graph=ng)
   row['patches']=p.prove_body(code,at,c,native,va,n,bindings,spans=[],finally_handlers=(0x404d1c,));row['status']='proved'
  except ValueError as error:row['status']=str(error)
  rows.append(row);print(f'{va:08X}',sym,row.get('size'),row.get('native_size'),row['status'],flush=True)
 assert sum(x['native_size']for x in rows if x['status']=='proved')<=30000
 return {'functions':rows,'pins':{k:v for k,v in pins.items()if k!='manifest_sha256'},'binding_names':bs,'classes':classes,'hard_full_native_byte_limit':30000},c,n,index,names,bindings,out,settings,entries
if __name__=='__main__':
 r,c,n,index,names,bindings,out,settings,entries=run();(ROOT/'.local/terrain-preview15.json').write_text(json.dumps(r|{'out':str(out),'names':names,'bindings':bindings},indent=2,default=vars))
