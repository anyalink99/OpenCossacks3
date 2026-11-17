"""Fresh TX64 source probes through the existing strict compiler/CFG/linker."""
import bisect,copy,importlib.util,json,shutil,sys
from pathlib import Path
if sys.flags.optimize: raise RuntimeError('Assertions required')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
spec=importlib.util.spec_from_file_location('_tx64_existing',D/'experiments/script-diagnostics-20261116/build.py')
old=importlib.util.module_from_spec(spec);spec.loader.exec_module(old)
base=old.base;prior=old.prior
from address_link import sha,image_bytes,decode,replay_link
from graph_link import code_symbols
UNIT='pascal-tx64-linker';MODULE='tx64-linker-20261117'
API={
 'Tx64Linker.TInstructionStreamView.RecordFixup':0x52e378,
 'Tx64Linker.TLinkerView.FinalizePrograms':0x52e890,
 'Tx64Linker.TLinkerView.PrepareSymbols':0x52e8cc,
 'Tx64Linker.TLinkerView.PrepareCode':0x52e908,
 'Tx64Linker.TLinkerView.AssignFrameOffsets':0x52e944,
 'Tx64Linker.TLinkerView.ResetPrograms':0x52e97c,
 'Tx64Linker.TProgramCommandsView.PrepareSymbolsNative':0x52ef2c,
 'Tx64Linker.TProgramCommandsView.ResetNative':0x52ef38,
}
TARGETS={
 'Tx64Linker.TLinkerView.ProgramCountNative':0x52e9ec,
 'Tx64Linker.TProgramListView.ItemNative':0x89df30,
 'Tx64Linker.TProgramCommandsView.FinalizeNative':0x52ed60,
 'Tx64Linker.TProgramCommandsView.PrepareSymbolsNative':0x52ef2c,
 'Tx64Linker.TProgramCommandsView.PrepareCodeNative':0x52ea54,
 'Tx64Linker.TProgramCommandsView.AssignFrameOffsetsNative':0x52edf0,
 'Tx64Linker.TProgramCommandsView.ResetNative':0x52ef38,
 'System.@DynArrayHigh':0x406b7c,
 'System.@DynArraySetLength':0x406d50,
 'Tx64Linker.TLinkerView.ProgramAt':0x52e9d8,
}
ENC=lambda x:(json.dumps(x,indent=2,sort_keys=True)+'\n').encode()
def run():
 n,index,manifest,pins=base.p.inputs();cfg=old.old.settings(manifest)
 cfg.update(source_directory=UNIT,entry_point='Tx64LinkerProbe.dpr',output_image='Tx64LinkerProbe.dll')
 cfg['unit_directories']=['pascal-script-diagnostics']
 out=ROOT/'.local/tx64-linker-20261117';out.mkdir(exist_ok=True)
 src=out/UNIT;src.mkdir(exist_ok=True)
 dep=out/'pascal-script-diagnostics';dep.mkdir(exist_ok=True)
 shutil.copy2(D/'recovered/pascal-script-diagnostics/DsLocations.pas',dep/'DsLocations.pas')
 for p in (D/'recovered'/UNIT).glob('*'):
  if p.suffix in ('.pas','.dpr'):shutil.copy2(p,src/p.name)
 c=base.carrier_compile.compile_carrier(out,cfg)
 text=(src/'build/Tx64LinkerProbe.map').read_text()
 names={q['symbol']:q['address'] for q in sorted(base.b.b.b.map_entries(text,c),key=lambda q:-q['segment'])}
 symbols=code_symbols(text,c,'Tx64Linker',allow_methods=True)
 bindings={names[k]:v for k,v in dict(TARGETS,**API).items() if k in names}
 marker=b'\x11\x07TFixups';data=bytes(c.__data__);positions=[i for i in range(len(data)) if data.startswith(marker,i)];assert len(positions)==1
 ti=c.OPTIONAL_HEADER.ImageBase+c.get_rva_from_offset(positions[0]);bindings[ti-4]=0x52d8b8
 starts=sorted(map(int,index['ranges']));rows=[];failed=[]
 for symbol,va in API.items():
  at=names[symbol];upper=max(q['end']for q in index['ranges'][str(va)]['chunks'])
  code,cg=prior.bound(c,at,symbols[at]['upper_bound'],names.get('System.@HandleFinally',0))
  raw,ng=prior.bound(n,va,upper,0x404d1c)
  try:
   patches=base.p.prove_body(code,at,c,raw,va,n,bindings,spans=[],finally_handlers=(0x404d1c,))
   chunks=index['ranges'][str(va)]['chunks'];indexed=sum(max(0,min(va+len(raw),q['end'])-max(va,q['start']))for q in chunks)
   row=dict(name=symbol.split('.',1)[1],symbol=symbol,map_symbol=symbol,va=va,compiled_va=at,size=len(raw),indexed_bytes=indexed,outside_index_bytes=len(raw)-indexed,code=code.hex(),native=raw.hex(),graph=cg,native_graph=ng,patches=patches,status='full_pascal_exact',compiled_sha256=sha(code),native_sha256=sha(raw),instruction_sizes=[i.size for i in decode(code,at)],compiled_finally_handlers=[],native_chunks=chunks)
   assert replay_link(code,at,c,va,old.old.proof(row))==raw
   rows.append(row);print('MATCH',symbol,len(raw),flush=True)
  except (ValueError,AssertionError,KeyError) as e:
   failed.append(dict(symbol=symbol,va=va,error=str(e),compiled_size=len(code),native_size=len(raw)))
   print('DEFER',symbol,failed[-1],flush=True)
  (out/(symbol+'.asm')).write_text('\n'.join(f'{i.address:08X} {i.bytes.hex():20} {i.mnemonic} {i.op_str}'for i in decode(code,at)))
 report=dict(module=MODULE,functions=rows,deferred=failed,pins={k:v for k,v in pins.items()if k!='manifest_sha256'},sources={p.name:sha(p.read_bytes()) for p in sorted((D/'recovered'/UNIT).iterdir())if p.suffix in('.pas','.dpr')})
 (out/'draft-proof.json').write_bytes(ENC(report))
 print(json.dumps(dict(matched=len(rows),bytes=sum(q['size']for q in rows),deferred=len(failed))),flush=True)
 return report,c,n,index,names,bindings,out,cfg
if __name__=='__main__':run()
