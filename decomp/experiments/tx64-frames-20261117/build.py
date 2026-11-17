"""Program/block frame-layout probes with actual nested Pascal static-link ABI."""
import importlib.util,json,shutil,sys
from pathlib import Path
if sys.flags.optimize:raise RuntimeError('Assertions required')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
s=importlib.util.spec_from_file_location('_frames_existing',D/'experiments/script-diagnostics-20261116/build.py');old=importlib.util.module_from_spec(s);s.loader.exec_module(old)
base=old.base;prior=old.prior
from address_link import sha,image_bytes,decode,replay_link
from graph_link import code_symbols
UNIT='pascal-tx64-frames';MODULE='tx64-frames-20261117'
MAIN='Tx64Frames.AssignFrameOffsets'
TARGETS={'Tx64Frames.TSymbolFrameView.MemberCountNative':0x51f980,'Tx64Frames.TSymbolFrameView.MemberAtNative':0x51f958,'Tx64Frames.TBlockFrameView.ChildCountNative':0x51cc94,'Tx64Frames.TBlockFrameView.ChildAtNative':0x51cc80,'Tx64Frames.TProgramFrameView.SetFrameSizeNative':0x51d480,'Tx64Frames.TProgramFrameView.SetArgumentSizeNative':0x51d47c,'Tx64Frames.TProgramFrameView.ArgumentCountNative':0x520f94,'Tx64Frames.TProgramFrameView.ArgumentAtNative':0x520f58,'C3TypeDescriptors.TDescriptor.IsClass':0x51f2a8,'C3TypeDescriptors.TDescriptor.IsString':0x51f32c,'C3TypeDescriptors.TDescriptor.IsArray':0x51f36c,'System.@IsClass':0x40470c,'System.@AsClass':0x404730}
ENC=lambda x:(json.dumps(x,indent=2,sort_keys=True)+'\n').encode()
def run():
 n,index,manifest,pins=base.p.inputs();cfg=old.old.settings(manifest)
 cfg.update(source_directory=UNIT,entry_point='Tx64FramesProbe.dpr',output_image='Tx64FramesProbe.dll',unit_directories=['pascal-typed-lifecycle'])
 out=ROOT/'.local/tx64-frames-20261117';out.mkdir(exist_ok=True);src=out/UNIT;src.mkdir(exist_ok=True)
 dep=out/'pascal-typed-lifecycle';dep.mkdir(exist_ok=True);shutil.copy2(D/'recovered/pascal-typed-lifecycle/C3TypeDescriptors.pas',dep/'C3TypeDescriptors.pas')
 for p in(D/'recovered'/UNIT).glob('*'):
  if p.suffix in('.pas','.dpr'):shutil.copy2(p,src/p.name)
 c=base.carrier_compile.compile_carrier(out,cfg);text=(src/'build/Tx64FramesProbe.map').read_text();entries=base.b.b.b.map_entries(text,c)
 names={q['symbol']:q['address']for q in sorted(entries,key=lambda q:-q['segment'])};symbols=code_symbols(text,c,'Tx64Frames',allow_methods=True)
 nested={q['symbol']:q['address']for q in entries if q['segment']==1 and 'AssignBlock'in q['symbol']}
 print('NESTED_MAP',nested,flush=True);assert len(nested)==1
 child,=nested;api={child:0x52ed64}
 bindings={names[k]:v for k,v in dict(TARGETS,**api).items()if k in names}
 reference=prior.class_reference(c,n,dict(class_name='TProgramFrameView',native_cell=0x51cab0,native_owning_extent=128,native_class='TDSProgram',source_borrowed_prefix=128),bindings)
 rows=[];failed=[]
 for symbol,va in api.items():
  at=names[symbol];upper=max(q['end']for q in index['ranges'][str(va)]['chunks'])
  code,cg=prior.bound(c,at,symbols[at]['upper_bound'],names.get('System.@HandleFinally',0));raw,ng=prior.bound(n,va,upper,0x404d1c)
  try:
   patches=base.p.prove_body(code,at,c,raw,va,n,bindings,spans=[],finally_handlers=(0x404d1c,))
   chunks=index['ranges'][str(va)]['chunks'];indexed=sum(q['end']-q['start']for q in chunks)
   row=dict(name=symbol.split('.',1)[1],symbol=symbol,map_symbol=symbol,va=va,compiled_va=at,size=len(raw),indexed_bytes=indexed,outside_index_bytes=len(raw)-indexed,code=code.hex(),native=raw.hex(),graph=cg,native_graph=ng,patches=patches,status='full_pascal_exact',compiled_sha256=sha(code),native_sha256=sha(raw),instruction_sizes=[i.size for i in decode(code,at)],compiled_finally_handlers=[],native_chunks=chunks)
   assert replay_link(code,at,c,va,old.old.proof(row))==raw
   rows.append(row);print('MATCH',symbol,len(raw),flush=True)
  except(ValueError,AssertionError,KeyError)as e:
   failed.append(dict(symbol=symbol,va=va,error=str(e),compiled_size=len(code),native_size=len(raw)));print('DEFER',failed[-1],flush=True)
  (out/(symbol+'.asm')).write_text('\n'.join(f'{i.address:08X} {i.bytes.hex():20} {i.mnemonic} {i.op_str}'for i in decode(code,at)))
 report=dict(module=MODULE,functions=rows,deferred=failed,program_class_reference=reference,pins={k:v for k,v in pins.items()if k!='manifest_sha256'},sources={p.name:sha(p.read_bytes())for p in sorted((D/'recovered'/UNIT).iterdir())if p.suffix in('.pas','.dpr')})
 (out/'draft-proof.json').write_bytes(ENC(report));print(json.dumps(dict(matched=len(rows),bytes=sum(q['size']for q in rows),deferred=len(failed))),flush=True)
 return report,c,n,index,names,bindings,out,cfg
if __name__=='__main__':run()
