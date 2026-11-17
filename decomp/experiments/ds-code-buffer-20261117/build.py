"""Fresh ds executable-buffer Pascal/CFG/replay probes; never executes code."""
import importlib.util,json,shutil,sys
from pathlib import Path
if sys.flags.optimize:raise RuntimeError('Assertions required')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
spec=importlib.util.spec_from_file_location('_buffer_existing',D/'experiments/script-diagnostics-20261116/build.py')
old=importlib.util.module_from_spec(spec);spec.loader.exec_module(old)
base=old.base;prior=old.prior
from address_link import sha,image_bytes,decode,replay_link
from graph_link import code_symbols
UNIT='pascal-ds-code-buffer';MODULE='ds-code-buffer-20261117'
API={'DsCodeBuffer.MakeExecutable':0x51f148,'DsCodeBuffer.ReleaseCode':0x51f1a0,'DsCodeBuffer.ResizeCode':0x51f1c0,'DsCodeBuffer.TProgramBufferView.InstallCode':0x51f8a8}
TARGETS={'Windows.GetCurrentProcess':0x408234,'Windows.FlushInstructionCache':0x4081cc,'Windows.VirtualProtect':0x408454,'SysUtils.Sleep':0x412538,'System.@FreeMem':0x402eac,'System.@ReallocMem':0x402ecc,'DsCodeBuffer.CodeProtectionNative':0x51f140}
ENC=lambda x:(json.dumps(x,indent=2,sort_keys=True)+'\n').encode()
def run():
 n,index,manifest,pins=base.p.inputs();cfg=old.old.settings(manifest)
 cfg.update(source_directory=UNIT,entry_point='DsCodeBufferProbe.dpr',output_image='DsCodeBufferProbe.dll')
 out=ROOT/'.local/ds-code-buffer-20261117';out.mkdir(exist_ok=True);src=out/UNIT;src.mkdir(exist_ok=True)
 for p in (D/'recovered'/UNIT).glob('*'):
  if p.suffix in('.pas','.dpr'):shutil.copy2(p,src/p.name)
 c=base.carrier_compile.compile_carrier(out,cfg);text=(src/'build/DsCodeBufferProbe.map').read_text()
 names={q['symbol']:q['address']for q in sorted(base.b.b.b.map_entries(text,c),key=lambda q:-q['segment'])}
 symbols=code_symbols(text,c,'DsCodeBuffer',allow_methods=True)
 bindings={names[k]:v for k,v in dict(TARGETS,**API).items()if k in names};bindings[names['DsCodeBuffer.BufferErrors']]=0x8f6130
 rows=[];failed=[]
 for symbol,va in API.items():
  at=names[symbol];chunks=index['ranges'].get(str(va),{}).get('chunks',[])
  upper=0x51f904 if va==0x51f8a8 else max(q['end']for q in chunks)
  code,cg=prior.bound(c,at,symbols[at]['upper_bound'],names.get('System.@HandleFinally',0));raw,ng=prior.bound(n,va,upper,0x404d1c)
  try:
   patches=base.p.prove_body(code,at,c,raw,va,n,bindings,spans=[],finally_handlers=(0x404d1c,))
   indexed=sum(q['end']-q['start']for q in chunks)
   row=dict(name=symbol.split('.',1)[1],symbol=symbol,map_symbol=symbol,va=va,compiled_va=at,size=len(raw),indexed_bytes=indexed,outside_index_bytes=len(raw)-indexed,code=code.hex(),native=raw.hex(),graph=cg,native_graph=ng,patches=patches,status='full_pascal_exact',compiled_sha256=sha(code),native_sha256=sha(raw),instruction_sizes=[i.size for i in decode(code,at)],compiled_finally_handlers=[],native_chunks=chunks)
   assert replay_link(code,at,c,va,old.old.proof(row))==raw
   rows.append(row);print('MATCH',symbol,len(raw),flush=True)
  except(ValueError,AssertionError,KeyError)as e:
   failed.append(dict(symbol=symbol,va=va,error=str(e),compiled_size=len(code),native_size=len(raw)));print('DEFER',failed[-1],flush=True)
  (out/(symbol+'.asm')).write_text('\n'.join(f'{i.address:08X} {i.bytes.hex():20} {i.mnemonic} {i.op_str}'for i in decode(code,at)))
 report=dict(module=MODULE,functions=rows,deferred=failed,pins={k:v for k,v in pins.items()if k!='manifest_sha256'},sources={p.name:sha(p.read_bytes())for p in sorted((D/'recovered'/UNIT).iterdir())if p.suffix in('.pas','.dpr')})
 (out/'draft-proof.json').write_bytes(ENC(report));print(json.dumps(dict(matched=len(rows),bytes=sum(q['size']for q in rows),deferred=len(failed))),flush=True)
 return report,c,n,index,names,bindings,out,cfg
if __name__=='__main__':run()
