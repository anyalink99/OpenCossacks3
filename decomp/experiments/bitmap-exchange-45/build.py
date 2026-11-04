import sys,json,copy,shutil,tempfile,struct,importlib.util
if sys.flags.optimize:raise RuntimeError('Bitmap45 requires enabled assertions')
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
 cfg.update(compiler_profile=carrier_compile.PROFILE,source_directory='src',entry_point='ExchangeProbe.dpr',output_image='ExchangeProbe.dll');out=Path(tempfile.mkdtemp(prefix='c3-bitmap45-'));shutil.copytree(D/'recovered/pascal-bitmap-exchange',out/'src');shutil.copy2(D/'recovered/pascal-bitmap-cpu/C3BitmapCpu.pas',out/'src/C3BitmapCpu.pas');c=carrier_compile.compile_carrier(out,cfg)
 text=(out/'src/build/ExchangeProbe.map').read_text();entries=map_entries(text,c);names={q['symbol']:q['address']for q in entries};syms=code_symbols(text,c,'C3BitmapExchange',allow_methods=True)
 targets={'C3BitmapExchange.TBitmapExchange.Export32':0x4c25fc}
 bs=targets|{'C3BitmapExchange.BitmapScanline':0x891620,'Graphics.TBitmap.Create':0x437030,'Graphics.TBitmap.SetPixelFormat':0x4386f4,'System.@ReallocMem':0x402ecc}
 import importlib.util
 spec=importlib.util.spec_from_file_location('_bitmap45_vmt',D/'experiments/save-replay-18/metadata_contract.py');meta=importlib.util.module_from_spec(spec);spec.loader.exec_module(meta);bv,=meta.vmts(c,'TBitmap');names['C3BitmapExchange.BitmapClassRef']=bv-76;bs['C3BitmapExchange.BitmapClassRef']=0x43087c
 bindings={names[k]:v for k,v in bs.items()if k in names}
 cat=json.loads((D/'reference/library_matches.json').read_bytes());cn={canonical(k):v for k,v in names.items()}
 for q in cat['matches']+cat['identities']:
  if canonical(q['symbol'])in cn:bindings[cn[canonical(q['symbol'])]]=int(q['address'],16)
 rows=[]
 for sym,va in targets.items():
  at=names[sym];upper=min(int(k)for k in index['ranges']if int(k)>va)
  code,g=bounded_body(c,at,syms[at]['upper_bound'],profile='recovery');raw,ng=bounded_body(n,va,upper,profile='recovery')
  q=dict(symbol=sym,va=va,compiled_va=at,size=len(code),native_size=len(raw),code=code.hex(),native=raw.hex(),graph=g,native_graph=ng)
  try:q['patches']=p.prove_body(code,at,c,raw,va,n,bindings,spans=[]);q['status']='MATCH'
  except ValueError as e:q['status']=str(e)
  (out/(sym+'.asm')).write_text('\n'.join('%08X %-22s %s %s'%(i.address,i.bytes.hex(),i.mnemonic,i.op_str)for i in capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32).disasm(code,at)))
  print(sym,len(code),len(raw),q['status'],flush=True);rows.append(q)
 Path('.local/probe45.json').write_text(json.dumps(dict(out=str(out),rows=rows,names=names,binding_names=bs),indent=2,default=vars));print(out,flush=True)
 return {'functions':rows,'binding_names':bs,'pins':{k:v for k,v in pins.items()if k!='manifest_sha256'}},c,n,index,names,bindings,out,cfg,entries
if __name__=='__main__':run()
