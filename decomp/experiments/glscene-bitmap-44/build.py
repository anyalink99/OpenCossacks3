import sys,json,copy,shutil,tempfile,struct,importlib.util
if sys.flags.optimize:raise RuntimeError('Bitmap44 requires enabled assertions')
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];sys.path[:0]=[str(D/'toolchain/c3'),str(D/'experiments/save-replay-38'),str(D/'experiments/save-replay-13')]
import ghidra_rpc_pilot as p,carrier_compile,scalar_result_bounds,capstone
from library_batch import map_entries
from graph_link import code_symbols,bounded_body
from rtl_catalog import canonical

def run():
 n,index,m,pins=p.inputs();cfg=copy.deepcopy(m['pascal'])
 for k in ['compiler','library_directory']:cfg[k]=str((D/'recovered'/cfg[k]).resolve())
 for k in ['libraries','compiler_support']:
  for q in cfg.get(k,[]):q['path']=str((D/'recovered'/q['path']).resolve())
 cfg.update(compiler_profile=carrier_compile.PROFILE,source_directory='src',entry_point='BitmapProbe.dpr',output_image='BitmapProbe.dll');out=Path(tempfile.mkdtemp(prefix='c3-bitmap44-'));shutil.copytree(D/'recovered/pascal-bitmap-cpu',out/'src');c=carrier_compile.compile_carrier(out,cfg)
 text=(out/'src/build/BitmapProbe.map').read_text();entries=map_entries(text,c);names={q['symbol']:q['address']for q in entries};syms=code_symbols(text,c,'C3BitmapCpu',allow_methods=True);syms.update(code_symbols(text,c,'C3WinColors',allow_methods=True))
 targets={'TBitmapCpu.IsEmpty':0x4c26e4,'TBitmapCpu.SetWidth':0x4c26f8,'TBitmapCpu.SetHeight':0x4c272c,'TBitmapCpu.GetScanLine':0x4c2750,'TBitmapCpu.SetAlphaFromIntensity':0x4c275c,'TBitmapCpu.SqrtAlpha':0x4c28bc,'TBitmapCpu.BrightnessCorrection':0x4c2910,'TBitmapCpu.GammaCorrection':0x4c2938,'GammaCorrectRGBAArray':0x4c2040,'BrightenRGBAArray':0x4c2128}
 targets={'C3BitmapCpu.'+k:v for k,v in targets.items()}|{'C3WinColors.InitWinColors':0x8919c4}
 bs=json.loads((EXP/'bindings.json').read_bytes());assert all(bs[k]==v for k,v in targets.items())
 bindings={names[k]:v for k,v in bs.items()if k in names}
 cat=json.loads((D/'reference/library_matches.json').read_bytes());cn={canonical(k):v for k,v in names.items()}
 for q in cat['matches']+cat['identities']:
  if canonical(q['symbol'])in cn:bindings[cn[canonical(q['symbol'])]]=int(q['address'],16)
 # Named imported color variables: every source/global import target is checked below.
 fieldnames=[x for x in names if x.startswith('C3ColorSlots.clr')]
 import re
 declared=re.findall(r'(clr\w+):=ConvertWinColor', (D/'recovered/pascal-bitmap-cpu/C3WinColors.pas').read_text())
 nat=list(p.decode(p.image_bytes(n,0x8919c4,811),0x8919c4));src_at=names['C3WinColors.InitWinColors'];src,_=bounded_body(c,src_at,syms[src_at]['upper_bound'],profile='recovery');ci=list(p.decode(src,src_at))
 loads=lambda seq:[struct.unpack('<I',bytes(i.bytes)[1:])[0]for i in seq if len(i.bytes)==5 and i.bytes[0]==0xa1]
 native_slots=loads(nat);compiled_slots=loads(ci);assert len(declared)==len(native_slots)==len(compiled_slots)==25
 for label,cs,ns in zip(declared,compiled_slots,native_slots):
  key='C3WinColors.Import_'+label;names[key]=cs;assert bs[key]==ns;bindings[cs]=bs[key]
 rows=[]
 for sym,va in targets.items():
  at=names[sym];upper=min(int(k)for k in index['ranges']if int(k)>va)
  code,g=bounded_body(c,at,syms[at]['upper_bound'],profile='recovery');raw,ng=bounded_body(n,va,upper,profile='recovery')
  q=dict(symbol=sym,va=va,compiled_va=at,size=len(code),native_size=len(raw),code=code.hex(),native=raw.hex(),graph=g,native_graph=ng)
  try:q['patches']=p.prove_body(code,at,c,raw,va,n,bindings,spans=[]);q['status']='MATCH'
  except ValueError as e:q['status']=str(e)
  (out/(sym+'.asm')).write_text('\n'.join('%08X %-22s %s %s'%(i.address,i.bytes.hex(),i.mnemonic,i.op_str)for i in capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32).disasm(code,at)))
  print(sym,len(code),len(raw),q['status'],flush=True);rows.append(q)
 Path('.local/probe44.json').write_text(json.dumps(dict(out=str(out),rows=rows,names=names,binding_names=bs),indent=2,default=vars));print(out,flush=True)
 return {'functions':rows,'binding_names':bs,'pins':{k:v for k,v in pins.items()if k!='manifest_sha256'}},c,n,index,names,bindings,out,cfg,entries
if __name__=='__main__':run()
