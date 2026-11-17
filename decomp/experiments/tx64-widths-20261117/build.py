"""Scalar/encoded widths, address reset and scale validation through unchanged strict profiles."""
import importlib.util,json,shutil,sys
from pathlib import Path
if sys.flags.optimize:raise RuntimeError('Assertions required')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
s=importlib.util.spec_from_file_location('_frames_existing',D/'experiments/script-diagnostics-20261116/build.py');old=importlib.util.module_from_spec(s);s.loader.exec_module(old)
base=old.base;prior=old.prior
from address_link import sha,image_bytes,decode,replay_link
from graph_link import code_symbols
UNIT='pascal-tx64-widths';MODULE='tx64-widths-20261117'
import d7_case_link as cases
API={'Tx64Widths.ScalarWidth':0x51b46c,'Tx64Widths.WidthBytes':0x517ec0,'Tx64Widths.ClampScale':0x52d7b8,'Tx64Widths.ClearAddress':0x51b52c}
TARGETS={'Tx64Operands.ClearRegisterNative':0x51b298,'Tx64State.ClearScalar':0x51b4cc}
def proof(row):
 result=old.old.proof(row)
 if row.get('cfg_profile')==cases.PROFILE:result.update(cfg_profile=cases.PROFILE,compiled_case_shape=row['graph'],native_case_shape=row['native_graph'])
 return result
def replay(row,c):
 if row.get('cfg_profile')==cases.PROFILE:return cases.replay(bytes.fromhex(row['code']),row['compiled_va'],c,row['va'],proof(row))
 return replay_link(bytes.fromhex(row['code']),row['compiled_va'],c,row['va'],proof(row))
ENC=lambda x:(json.dumps(x,indent=2,sort_keys=True)+'\n').encode()
def run():
 n,index,manifest,pins=base.p.inputs();cfg=old.old.settings(manifest)
 cfg.update(source_directory=UNIT,entry_point='Tx64WidthsProbe.dpr',output_image='Tx64WidthsProbe.dll',unit_directories=['pascal-tx64-encoding','pascal-tx64-operands'])
 out=ROOT/'.local/tx64-widths-20261117';out.mkdir(exist_ok=True);src=out/UNIT;src.mkdir(exist_ok=True)
 dep=out/'pascal-tx64-encoding';dep.mkdir(exist_ok=True)
 for name in ['Tx64State.pas']:shutil.copy2(D/'recovered/pascal-tx64-encoding'/name,dep/name)
 op=out/'pascal-tx64-operands';op.mkdir(exist_ok=True);shutil.copy2(D/'recovered/pascal-tx64-operands/Tx64Operands.pas',op/'Tx64Operands.pas')
 for p in(D/'recovered'/UNIT).glob('*'):
  if p.suffix in('.pas','.dpr'):shutil.copy2(p,src/p.name)
 c=base.carrier_compile.compile_carrier(out,cfg);text=(src/'build/Tx64WidthsProbe.map').read_text();entries=base.b.b.b.map_entries(text,c)
 names={q['symbol']:q['address']for q in sorted(entries,key=lambda q:-q['segment'])};symbols=code_symbols(text,c,'Tx64Widths',allow_methods=True)
 bindings={names[k]:v for k,v in dict(TARGETS,**API).items()if k in names}
 rows=[];failed=[]
 for symbol,va in API.items():
  at=names[symbol];upper=max(q['end']for q in index['ranges'][str(va)]['chunks'])
  if va==0x517ec0:
   code,cg,_,_=cases.bounded(c,at,symbols[at]['upper_bound']);raw,ng,_,_=cases.bounded(n,va,0x517f12)
  else:
   code,cg=prior.bound(c,at,symbols[at]['upper_bound'],names.get('System.@HandleFinally',0));raw,ng=prior.bound(n,va,upper,0x404d1c)
  try:
   if va==0x517ec0:patches,cg,ng=cases.prove(code,at,c,raw,va,n,bindings)
   else:patches=base.p.prove_body(code,at,c,raw,va,n,bindings,spans=[],finally_handlers=(0x404d1c,))
   chunks=index['ranges'][str(va)]['chunks'];indexed=sum(q['end']-q['start']for q in chunks)
   row=dict(name=symbol.split('.',1)[1],symbol=symbol,map_symbol=symbol,va=va,compiled_va=at,size=len(raw),indexed_bytes=indexed,outside_index_bytes=len(raw)-indexed,code=code.hex(),native=raw.hex(),graph=cg,native_graph=ng,patches=patches,status='full_pascal_exact',compiled_sha256=sha(code),native_sha256=sha(raw),instruction_sizes=[i.size for i in decode(code,at)],compiled_finally_handlers=[],native_chunks=chunks)
   if va==0x517ec0:row.update(cfg_profile=cases.PROFILE,instruction_sizes=[size for off,size in cg['instructions']])
   assert replay(row,c)==raw
   rows.append(row);print('MATCH',symbol,len(raw),flush=True)
  except(ValueError,AssertionError,KeyError)as e:
   failed.append(dict(symbol=symbol,va=va,error=str(e),compiled_size=len(code),native_size=len(raw)));print('DEFER',failed[-1],flush=True)
  (out/(symbol+'.asm')).write_text('\n'.join(f'{i.address:08X} {i.bytes.hex():20} {i.mnemonic} {i.op_str}'for i in decode(code,at)))
 report=dict(module=MODULE,functions=rows,deferred=failed,pins={k:v for k,v in pins.items()if k!='manifest_sha256'},sources={p.name:sha(p.read_bytes())for p in sorted((D/'recovered'/UNIT).iterdir())if p.suffix in('.pas','.dpr')})
 (out/'draft-proof.json').write_bytes(ENC(report));print(json.dumps(dict(matched=len(rows),bytes=sum(q['size']for q in rows),deferred=len(failed))),flush=True)
 return report,c,n,index,names,bindings,out,cfg
if __name__=='__main__':run()
