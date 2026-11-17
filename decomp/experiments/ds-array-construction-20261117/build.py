"""Once-only entry symbols and actual source/debug bridge command emission."""
import importlib.util,json,shutil,sys
from pathlib import Path
if sys.flags.optimize:raise RuntimeError('Assertions required')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
s=importlib.util.spec_from_file_location('_frames_existing',D/'experiments/script-diagnostics-20261116/build.py');old=importlib.util.module_from_spec(s);s.loader.exec_module(old)
base=old.base;prior=old.prior
from address_link import sha,image_bytes,decode,replay_link
from graph_link import code_symbols
UNIT='pascal-ds-array-construction';MODULE='ds-array-construction-20261117'
API={'DsArrayConstruction.TArrayFactory.CreateArray':0x5184f0}
TARGETS={'C3SchemaState.ArraySymbolName':0x517ff0,'C3DescriptorCore.TType.CreateTyped':0x51ff3c,'System.@LStrLAsg':0x405498,'System.@LStrClr':0x405400,'System.@ClassCreate':0x4048ec,'System.@AfterConstruction':0x404944,'System.@HandleFinally':0x404d1c}
DEPENDENCIES={'pascal-serialization-kernels':['C3DescriptorCore.pas'],'pascal-typed-lifecycle':['C3TypeDescriptors.pas'],'pascal-schema-state':['C3SchemaState.pas'],'pascal-typed-state':['C3TypedState.pas'],'pascal-scene-state':['C3StateWire.pas']}
import array_ctor_bounds

ENC=lambda x:(json.dumps(x,indent=2,sort_keys=True)+'\n').encode()
def run():
 n,index,manifest,pins=base.p.inputs();cfg=old.old.settings(manifest)
 cfg.update(source_directory=UNIT,entry_point='DsArrayConstructionProbe.dpr',output_image='DsArrayConstructionProbe.dll',unit_directories=list(DEPENDENCIES))
 out=ROOT/'.local/ds-array-construction-20261117';out.mkdir(exist_ok=True);src=out/UNIT;src.mkdir(exist_ok=True)
 for unit,files in DEPENDENCIES.items():
  dep=out/unit;dep.mkdir(exist_ok=True)
  for name in files:shutil.copy2(D/'recovered'/unit/name,dep/name)
 for p in(D/'recovered'/UNIT).glob('*'):
  if p.suffix in('.pas','.dpr'):shutil.copy2(p,src/p.name)
 c=base.carrier_compile.compile_carrier(out,cfg);text=(src/'build/DsArrayConstructionProbe.map').read_text();entries=base.b.b.b.map_entries(text,c)
 names={q['symbol']:q['address']for q in sorted(entries,key=lambda q:-q['segment'])};symbols=code_symbols(text,c,'DsArrayConstruction',allow_methods=True)
 bindings={names[k]:v for k,v in dict(TARGETS,**API).items()if k in names}
 references=[prior.class_reference(c,n,dict(class_name='TArrayFactory',native_cell=0x517f4c,native_owning_extent=64,native_class='TDSTypeArray',source_borrowed_prefix=64),bindings)]
 rows=[];failed=[]
 for symbol,va in API.items():
  at=names[symbol];upper=0x5185bc
  code,cg=array_ctor_bounds.bounded(c,at,symbols[at]['upper_bound'],names['System.@HandleFinally'],1,(names['System.@ClassCreate'],names['System.@AfterConstruction']));raw,ng=array_ctor_bounds.bounded(n,va,upper,0x404d1c,1,(0x4048ec,0x404944));cg=json.loads(ENC(cg));ng=json.loads(ENC(ng))
  try:
   patches=base.p.prove_body(code,at,c,raw,va,n,bindings,spans=[],finally_handlers=(0x404d1c,))
   chunks=index['ranges'][str(va)]['chunks'];indexed=sum(q['end']-q['start']for q in chunks)
   row=dict(name=symbol.split('.',1)[1],symbol=symbol,map_symbol=symbol,va=va,compiled_va=at,size=len(raw),indexed_bytes=indexed,outside_index_bytes=len(raw)-indexed,code=code.hex(),native=raw.hex(),graph=cg,native_graph=ng,patches=patches,status='full_pascal_exact',compiled_sha256=sha(code),native_sha256=sha(raw),instruction_sizes=[i.size for i in decode(code,at)],compiled_finally_handlers=[names['System.@HandleFinally']],native_chunks=chunks)
   assert replay_link(code,at,c,va,old.old.proof(row))==raw
   rows.append(row);print('MATCH',symbol,len(raw),flush=True)
  except(ValueError,AssertionError,KeyError)as e:
   failed.append(dict(symbol=symbol,va=va,error=str(e),compiled_size=len(code),native_size=len(raw)));print('DEFER',failed[-1],flush=True)
  (out/(symbol+'.asm')).write_text('\n'.join(f'{i.address:08X} {i.bytes.hex():20} {i.mnemonic} {i.op_str}'for i in decode(code,at)))
 report=dict(module=MODULE,functions=rows,deferred=failed,class_references=references,pins={k:v for k,v in pins.items()if k!='manifest_sha256'},sources={p.name:sha(p.read_bytes())for p in sorted((D/'recovered'/UNIT).iterdir())if p.suffix in('.pas','.dpr')})
 (out/'draft-proof.json').write_bytes(ENC(report));print(json.dumps(dict(matched=len(rows),bytes=sum(q['size']for q in rows),deferred=len(failed))),flush=True)
 import time
 archive=out/'archives'/str(time.time_ns());archive.mkdir(parents=True);shutil.copytree(src,archive/UNIT);(archive/'draft-proof.json').write_bytes(ENC(report))
 for p in out.glob('*.asm'):shutil.copy2(p,archive/p.name)
 return report,c,n,index,names,bindings,out,cfg
if __name__=='__main__':run()
