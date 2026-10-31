import copy,json,shutil,sys,tempfile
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
 settings.update(source_directory='src',entry_point='DocumentProbe.dpr',output_image='DocumentProbe.dll')
 out=Path(tempfile.mkdtemp(prefix='c3scene-'));(out/'src').mkdir()
 for dirname in ['pascal-osw-document','pascal-osw-properties','pascal-camera-presets','pascal-save-extensions','pascal-scene-state','pascal-environment-state','pascal-map-state','pascal-replay-codecs','pascal-save-replay']:
  for src in (D/'recovered'/dirname).iterdir():
   if src.suffix in ['.pas','.dpr','.inc']:shutil.copy2(src,out/'src'/src.name)
 try:c=compile_pascal(out,settings)
 except Exception:print(out,flush=True);raise
 text=(out/'src/build/DocumentProbe.map').read_text();entries=map_entries(text,c);names={r['symbol']:r['address']for r in sorted(entries,key=lambda x:x['segment'],reverse=True)}
 targets=json.loads((EXP/'targets.json').read_bytes());bs=dict(targets)
 for stage in ['04','05','06','07','08','09']:bs.update(json.loads((D/f'experiments/save-replay-{stage}/proof.json').read_bytes())['binding_names'])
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
 import struct
 sec=c.sections[0];data=sec.get_data();base=c.OPTIONAL_HEADER.ImageBase+sec.VirtualAddress
 marker=b'\x0a\x06String';off=data.find(marker);assert off>=4 and data.find(marker,off+1)==-1
 assert struct.unpack('<I',p.image_bytes(c,base+off-4,4))[0]==base+off
 bindings[base+off-4]=0x401118
 syms=code_symbols(text,c,'C3OSWArchive',allow_methods=True)
 classes=[]
 rows=[]
 for sym,va in targets.items():
  at=names[sym];row={'va':va,'map_symbol':sym,'compiled_va':at,'map_upper_bound':syms[at]['upper_bound'],'native_upper_bound':min(int(k)for k in index['ranges']if int(k)>va)}
  try:
   try:
    code,g=bounded_body(c,at,row['map_upper_bound'],profile='recovery',finally_handlers=(names['System.@HandleFinally'],));native,ng=bounded_body(n,va,row['native_upper_bound'],profile='recovery',finally_handlers=(0x404d1c,))
   except ValueError:
    code,g=result_body(c,at,row['map_upper_bound'],names['System.@HandleFinally'],2 if va==0x89940c else 1);native,ng=result_body(n,va,row['native_upper_bound'],0x404d1c,2 if va==0x89940c else 1)
   row.update(size=len(code),native_size=len(native),code=code.hex(),native=native.hex(),graph=g,native_graph=ng)
   row['patches']=p.prove_body(code,at,c,native,va,n,bindings,finally_handlers=(0x404d1c,));row['status']='proved'
  except ValueError as error:row['status']=str(error)
  rows.append(row);print(f'{va:08X}',sym,row.get('size'),row.get('native_size'),row['status'],flush=True)
 assert sum(x['native_size']for x in rows if x['status']=='proved')<=10000
 return {'functions':rows,'pins':{k:v for k,v in pins.items()if k!='manifest_sha256'},'binding_names':bs,'classes':classes,'hard_full_native_byte_limit':10000},c,n,index,names,bindings,out,settings,entries
if __name__=='__main__':
 r,c,n,index,names,bindings,out,settings,entries=run();(ROOT/'.local/osw-preview10.json').write_text(json.dumps(r|{'out':str(out),'names':names,'bindings':bindings},indent=2,default=vars))
