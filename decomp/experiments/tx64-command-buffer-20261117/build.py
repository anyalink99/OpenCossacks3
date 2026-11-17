"""Command-array ownership, insertion, validation and complete57-byte copy."""
import importlib.util,json,shutil,sys
from pathlib import Path
if sys.flags.optimize:raise RuntimeError('Assertions required')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
s=importlib.util.spec_from_file_location('_frames_existing',D/'experiments/script-diagnostics-20261116/build.py');old=importlib.util.module_from_spec(s);s.loader.exec_module(old)
base=old.base;prior=old.prior
from address_link import sha,image_bytes,decode,replay_link
from graph_link import code_symbols
spec=importlib.util.spec_from_file_location('_program_existing_copy',D/'experiments/save-replay-13/copy_bounds.py')
copy_bounds=importlib.util.module_from_spec(spec);spec.loader.exec_module(copy_bounds)
def bound(pe,at,upper):
 raw,fields=copy_bounds.bounded_body(pe,at,upper,profile='recovery')
 ins=list(decode(raw,at));edges=[]
 for i in ins:
  branch=i.mnemonic.startswith('j')or i.mnemonic=='call'
  if branch and i.op_str.startswith('0x'):edges.append(dict(site=i.address-at,target=int(i.op_str,16),kind=i.mnemonic))
  if not(i.mnemonic.startswith('ret')or i.mnemonic=='jmp'):edges.append(dict(site=i.address-at,target=i.address+i.size,kind='fallthrough'))
 return raw,dict(checker='experiments/save-replay-13/copy_bounds.py',instructions=[[i.address-at,i.size]for i in ins],edges=edges,address_fields=[vars(f)for f in fields],frames=[])
UNIT='pascal-tx64-command-buffer';MODULE='tx64-command-buffer-20261117'
API={'Tx64CommandBuffer.TCommandBufferView.Grow':0x52914c,'Tx64CommandBuffer.TCommandBufferView.Clear':0x529180,'Tx64CommandBuffer.TCommandBufferView.AppendCommands':0x529188,'Tx64CommandBuffer.TCommandBufferView.InsertCommands':0x529194,'Tx64CommandBuffer.TCommandBufferView.Append':0x529208,'Tx64CommandBuffer.TCommandBufferView.Put':0x529268}
TARGETS={'System.@DynArrayHigh':0x406b7c,'System.@DynArraySetLength':0x406d50,'System.Move':0x403104}
DEPENDENCIES={'pascal-script-diagnostics':['DsCodegen.pas','DsLocations.pas']}
ENC=lambda x:(json.dumps(x,indent=2,sort_keys=True)+'\n').encode()
def run():
 n,index,manifest,pins=base.p.inputs();cfg=old.old.settings(manifest)
 cfg.update(source_directory=UNIT,entry_point='Tx64CommandBufferProbe.dpr',output_image='Tx64CommandBufferProbe.dll',unit_directories=list(DEPENDENCIES))
 out=ROOT/'.local/tx64-command-buffer-20261117';out.mkdir(exist_ok=True);src=out/UNIT;src.mkdir(exist_ok=True)
 for unit,files in DEPENDENCIES.items():
  dep=out/unit;dep.mkdir(exist_ok=True)
  for name in files:shutil.copy2(D/'recovered'/unit/name,dep/name)
 for p in(D/'recovered'/UNIT).glob('*'):
  if p.suffix in('.pas','.dpr'):shutil.copy2(p,src/p.name)
 c=base.carrier_compile.compile_carrier(out,cfg);text=(src/'build/Tx64CommandBufferProbe.map').read_text();entries=base.b.b.b.map_entries(text,c)
 names={q['symbol']:q['address']for q in sorted(entries,key=lambda q:-q['segment'])};symbols=code_symbols(text,c,'Tx64CommandBuffer',allow_methods=True)
 bindings={names[k]:v for k,v in dict(TARGETS,**API).items()if k in names}
 marker=bytes([17,len('TCommandArray')])+b'TCommandArray';data=bytes(c.__data__);hits=[i for i in range(len(data))if data.startswith(marker,i)];assert len(hits)==1
 ti=c.OPTIONAL_HEADER.ImageBase+c.get_rva_from_offset(hits[0]);bindings[ti-4]=0x528ef4
 rows=[];failed=[]
 for symbol,va in API.items():
  at=names[symbol];upper=max(q['end']for q in index['ranges'][str(va)]['chunks'])
  code,cg=bound(c,at,symbols[at]['upper_bound']);raw,ng=bound(n,va,upper)
  try:
   patches=base.p.prove_body(code,at,c,raw,va,n,bindings,spans=[],finally_handlers=(0x404d1c,))
   chunks=index['ranges'][str(va)]['chunks'];indexed=sum(q['end']-q['start']for q in chunks)
   row=dict(name=symbol.split('.',1)[1],symbol=symbol,map_symbol=symbol,va=va,compiled_va=at,size=len(raw),indexed_bytes=indexed,outside_index_bytes=len(raw)-indexed,code=code.hex(),native=raw.hex(),graph=cg,native_graph=ng,patches=patches,status='full_pascal_exact',compiled_sha256=sha(code),native_sha256=sha(raw),instruction_sizes=[i.size for i in decode(code,at)],compiled_finally_handlers=[],native_chunks=chunks)
   assert replay_link(code,at,c,va,old.old.proof(row))==raw
   rows.append(row);print('MATCH',symbol,len(raw),flush=True)
  except(ValueError,AssertionError,KeyError)as e:
   failed.append(dict(symbol=symbol,va=va,error=str(e),compiled_size=len(code),native_size=len(raw)));print('DEFER',failed[-1],flush=True)
  (out/(symbol+'.asm')).write_text('\n'.join(f'{i.address:08X} {i.bytes.hex():20} {i.mnemonic} {i.op_str}'for i in decode(code,at)))
 report=dict(module=MODULE,functions=rows,deferred=failed,array_typeinfo=dict(compiled_ti=ti,compiled_cell=ti-4,native_ti=0x528ef8,native_cell=0x528ef4,source_typeinfo_installed=False),pins={k:v for k,v in pins.items()if k!='manifest_sha256'},sources={p.name:sha(p.read_bytes())for p in sorted((D/'recovered'/UNIT).iterdir())if p.suffix in('.pas','.dpr')})
 (out/'draft-proof.json').write_bytes(ENC(report));print(json.dumps(dict(matched=len(rows),bytes=sum(q['size']for q in rows),deferred=len(failed))),flush=True)
 return report,c,n,index,names,bindings,out,cfg
if __name__=='__main__':run()
