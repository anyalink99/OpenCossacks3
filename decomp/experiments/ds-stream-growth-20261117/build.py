"""Fresh stream Grow proof using the unchanged strict empty-except profile."""
import importlib.util,json,shutil,sys
from pathlib import Path
if sys.flags.optimize:raise RuntimeError('Assertions required')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
def load(name,path):
 s=importlib.util.spec_from_file_location(name,path);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
old=load('_stream_grow_existing',D/'experiments/script-diagnostics-20261116/build.py');base=old.base
empty=load('_stream_grow_empty_except',D/'experiments/save-replay-38/empty_except.py')
runtime=load('_stream_grow_runtime',D/'experiments/save-replay-01/runtime_identity.py')
from address_link import sha,image_bytes,decode
from graph_link import code_symbols
UNIT='pascal-ds-stream-growth';MODULE='ds-stream-growth-20261117'
API={'DsStreamGrowth.TStreamGrowthView.Grow':0x52dfe4}
ENC=lambda x:(json.dumps(x,indent=2,sort_keys=True)+'\n').encode()
def proof(row):
 return dict(schema=1,native_va=row['va'],**{k:row[k]for k in ['compiled_va','size','compiled_sha256','native_sha256','instruction_sizes','patches','compiled_finally_handlers','cfg_profile','compiled_runtimes','native_runtimes','runtime_native_spans']})
def run():
 n,index,manifest,pins=base.p.inputs();cfg=old.old.settings(manifest)
 cfg.update(source_directory=UNIT,entry_point='DsStreamGrowthProbe.dpr',output_image='DsStreamGrowthProbe.dll',unit_directories=['pascal-ds-code-buffer'])
 out=ROOT/'.local/ds-stream-growth-20261117';out.mkdir(exist_ok=True);src=out/UNIT;src.mkdir(exist_ok=True)
 dep=out/'pascal-ds-code-buffer';dep.mkdir(exist_ok=True);shutil.copy2(D/'recovered/pascal-ds-code-buffer/DsCodeBuffer.pas',dep/'DsCodeBuffer.pas')
 for p in(D/'recovered'/UNIT).glob('*'):
  if p.suffix in('.pas','.dpr'):shutil.copy2(p,src/p.name)
 c=base.carrier_compile.compile_carrier(out,cfg);text=(src/'build/DsStreamGrowthProbe.map').read_text();entries=base.b.b.b.map_entries(text,c)
 names={q['symbol']:q['address']for q in sorted(entries,key=lambda q:-q['segment'])};symbols=code_symbols(text,c,'DsStreamGrowth',allow_methods=True)
 cr_all,nr_all,evidence=runtime.verify(c,n,entries);cr={k:cr_all[k]for k in ['any_except','done_except']};nr={k:nr_all[k]for k in cr}
 bindings={names['DsCodeBuffer.ResizeCode']:0x51f1c0};bindings.update({cr[k]:nr[k]for k in cr})
 rows=[];failed=[]
 for symbol,va in API.items():
  at=names[symbol];code,cg=empty.discover(c,at,symbols[at]['upper_bound'],cr);raw,ng=empty.discover(n,va,0x52e02c,nr)
  try:
   patches,cg,ng=empty.prove(code,at,c,raw,va,n,bindings,cr,nr)
   chunks=index['ranges'][str(va)]['chunks'];indexed=sum(q['end']-q['start']for q in chunks)
   spans=[dict(role=q['role'],va=q['native_entry'],size=q['named_compiled_map_span'],sha256=q['native_span_sha256'])for q in evidence]
   row=dict(name=symbol.split('.',1)[1],symbol=symbol,map_symbol=symbol,va=va,compiled_va=at,size=len(raw),indexed_bytes=indexed,outside_index_bytes=len(raw)-indexed,code=code.hex(),native=raw.hex(),graph=cg,native_graph=ng,patches=patches,status='full_pascal_exact',compiled_sha256=sha(code),native_sha256=sha(raw),instruction_sizes=[i.size for i in decode(code,at)],compiled_finally_handlers=[],native_chunks=chunks,cfg_profile=empty.PROFILE,compiled_runtimes=cr,native_runtimes=nr,runtime_native_spans=spans)
   assert empty.replay(code,at,c,va,proof(row),n)==raw
   rows.append(row);print('MATCH',symbol,len(raw),flush=True)
  except(ValueError,AssertionError,KeyError)as e:
   failed.append(dict(symbol=symbol,va=va,error=str(e),compiled_size=len(code),native_size=len(raw)));print('DEFER',failed[-1],flush=True)
  (out/(symbol+'.asm')).write_text('\n'.join(f'{i.address:08X} {i.bytes.hex():20} {i.mnemonic} {i.op_str}'for i in decode(code,at)))
 report=dict(module=MODULE,functions=rows,deferred=failed,runtime_identity=evidence,pins={k:v for k,v in pins.items()if k!='manifest_sha256'},sources={p.name:sha(p.read_bytes())for p in sorted((D/'recovered'/UNIT).iterdir())if p.suffix in('.pas','.dpr')})
 (out/'draft-proof.json').write_bytes(ENC(report));print(json.dumps(dict(matched=len(rows),bytes=sum(q['size']for q in rows),deferred=len(failed))),flush=True)
 return report,c,n,index,names,bindings,out,cfg
if __name__=='__main__':run()
