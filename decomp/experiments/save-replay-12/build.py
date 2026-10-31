import copy,json,shutil,sys,tempfile,struct
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sys.path.insert(0,str(D/'toolchain/c3'))
import ghidra_rpc_pilot as p
from fixed_image import compile_pascal
from library_batch import map_entries
from graph_link import code_symbols,bounded_body
from rtl_catalog import canonical

from scalar_result_bounds import bounded as result_body
sys.path.insert(0,str(EXP))

def run():
 n,index,m,pins=p.inputs();settings=copy.deepcopy(m['pascal'])
 for k in ['compiler','library_directory']:settings[k]=str((D/'recovered'/settings[k]).resolve())
 for k in ['libraries','compiler_support']:
  for x in settings.get(k,[]):x['path']=str((D/'recovered'/x['path']).resolve())
 settings.update(source_directory='src',entry_point='PlayerGraphProbe.dpr',output_image='PlayerGraphProbe.dll')
 out=Path(tempfile.mkdtemp(prefix='c3scene-'));(out/'src').mkdir()
 for dirname in ['pascal-player-graph','pascal-osw-values','pascal-osw-document','pascal-osw-properties','pascal-camera-presets','pascal-save-extensions','pascal-scene-state','pascal-environment-state','pascal-map-state','pascal-replay-codecs','pascal-save-replay']:
  for src in (D/'recovered'/dirname).iterdir():
   if src.suffix in ['.pas','.dpr','.inc']:shutil.copy2(src,out/'src'/src.name)
 try:c=compile_pascal(out,settings)
 except Exception:print(out,flush=True);raise
 text=(out/'src/build/PlayerGraphProbe.map').read_text();entries=map_entries(text,c);names={r['symbol']:r['address']for r in sorted(entries,key=lambda x:x['segment'],reverse=True)}
 targets=json.loads((EXP/'targets.json').read_bytes());bs=dict(targets)
 for stage in ['04','05','06','07','08','09','10','11']:bs.update(json.loads((D/f'experiments/save-replay-{stage}/proof.json').read_bytes())['binding_names'])
 bs.update(json.loads((EXP/'native-bindings.json').read_bytes()));bs.update({'System.@LStrAddRef':0x4058b0,'System.@LStrCmp':0x40580c,'System.@LStrCat3':0x40570c,'System.@LStrCat':0x4056c8})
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
 # Independently identify the imported unit-global slot through an address getter.
 # The getter is an ABI witness only; it is never installed or credited.
 getter=names['C3ObjectGraph.ReferenceTagsAddress'];raw=p.image_bytes(c,getter,6)
 assert raw[0]==0xa1 and raw[5]==0xc3
 slot=struct.unpack_from('<I',raw,1)[0]
 assert struct.unpack('<I',p.image_bytes(c,slot,4))[0]==names['C3GraphNames.ReferenceTags']
 from address_link import relocation_types
 assert relocation_types(c)[getter+1]==relocation_types(c)[slot]==3
 names['C3ObjectGraph.Import_ReferenceTags']=slot;bs['C3ObjectGraph.Import_ReferenceTags']=0x8fc4f0;bindings[slot]=0x8fc4f0
 syms=code_symbols(text,c,'C3ObjectGraph',allow_methods=True)
 classes=[]
 rows=[]
 for sym,va in targets.items():
  at=names[sym];row={'va':va,'map_symbol':sym,'compiled_va':at,'map_upper_bound':syms[at]['upper_bound'],'native_upper_bound':min(int(k)for k in index['ranges']if int(k)>va)}
  try:
   try:
    code,g=bounded_body(c,at,row['map_upper_bound'],profile='recovery',finally_handlers=(names['System.@HandleFinally'],));native,ng=bounded_body(n,va,row['native_upper_bound'],profile='recovery',finally_handlers=(0x404d1c,))
   except ValueError:
    code,g=result_body(c,at,row['map_upper_bound'],names['System.@HandleFinally'],1);native,ng=result_body(n,va,row['native_upper_bound'],0x404d1c,1)
   row.update(size=len(code),native_size=len(native),code=code.hex(),native=native.hex(),graph=g,native_graph=ng)
   row['patches']=p.prove_body(code,at,c,native,va,n,bindings,finally_handlers=(0x404d1c,));row['status']='proved'
  except ValueError as error:row['status']=str(error)
  rows.append(row);print(f'{va:08X}',sym,row.get('size'),row.get('native_size'),row['status'],flush=True)
 assert sum(x['native_size']for x in rows if x['status']=='proved')<=10000
 return {'functions':rows,'pins':{k:v for k,v in pins.items()if k!='manifest_sha256'},'binding_names':bs,'classes':classes,'hard_full_native_byte_limit':10000},c,n,index,names,bindings,out,settings,entries
if __name__=='__main__':
 r,c,n,index,names,bindings,out,settings,entries=run();(ROOT/'.local/player-preview12.json').write_text(json.dumps(r|{'out':str(out),'names':names,'bindings':bindings},indent=2,default=vars))
