"""Managed name-group construction with original class factories and complete stock-runtime ABI."""
import importlib.util,json,shutil,sys
from pathlib import Path
if sys.flags.optimize:raise RuntimeError('Assertions required')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
s=importlib.util.spec_from_file_location('_frames_existing',D/'experiments/script-diagnostics-20261116/build.py');old=importlib.util.module_from_spec(s);s.loader.exec_module(old)
base=old.base;prior=old.prior
from address_link import sha,image_bytes,decode,replay_link
from graph_link import code_symbols
UNIT='pascal-ds-program-default-init';MODULE='ds-program-default-init-20261117'
spec=importlib.util.spec_from_file_location('_lifetime_existing_ctor',EXP/'constructor16.py')
ctor=importlib.util.module_from_spec(spec);spec.loader.exec_module(ctor)
spec=importlib.util.spec_from_file_location('_lifetime_existing_runtime_identity',D/'experiments/save-replay-01/runtime_identity.py')
runtime_identity=importlib.util.module_from_spec(spec);spec.loader.exec_module(runtime_identity)
API={'DsProgramDefaultInit.TProgramDefault.Create':0x51d224}
TARGETS={'DsBlockScope.TProgramBlock.CreateBlock':0x51cbe4,'C3DescriptorCore.TCompileType.Create':0x51f714,'C3TypeDescriptors.TDescriptor.IsClass':0x51f2a8,'C3TypeDescriptors.TDescriptor.IsString':0x51f32c,'C3TypeDescriptors.TDescriptor.IsArray':0x51f36c,'DsProgramDefaultInit.TProgramDefault.CreateArgumentNative':0x520f9c,'Types.Point':0x407e5c,'System.@ClassCreate':0x4048ec,'System.@AfterConstruction':0x404944}

DEPENDENCIES={'pascal-ds-block-scope':['DsBlockScope.pas'],'pascal-serialization-kernels':['C3DescriptorCore.pas'],'pascal-typed-lifecycle':['C3TypeDescriptors.pas']}
ENC=lambda x:(json.dumps(x,indent=2,sort_keys=True)+'\n').encode()
def run():
 n,index,manifest,pins=base.p.inputs();cfg=old.old.settings(manifest)
 cfg.update(source_directory=UNIT,entry_point='DsProgramDefaultInitProbe.dpr',output_image='DsProgramDefaultInitProbe.dll',unit_directories=list(DEPENDENCIES))
 out=ROOT/'.local/ds-program-default-init-20261117';out.mkdir(exist_ok=True);src=out/UNIT;src.mkdir(exist_ok=True)
 for unit,files in DEPENDENCIES.items():
  dep=out/unit;dep.mkdir(exist_ok=True)
  for name in files:shutil.copy2(D/'recovered'/unit/name,dep/name)
 for p in(EXP/'drafts').glob('*'):
  if p.suffix in('.pas','.dpr'):shutil.copy2(p,src/p.name)
 c=base.carrier_compile.compile_carrier(out,cfg);text=(src/'build/DsProgramDefaultInitProbe.map').read_text();entries=base.b.b.b.map_entries(text,c)
 names={q['symbol']:q['address']for q in sorted(entries,key=lambda q:-q['segment'])};symbols=code_symbols(text,c,'DsProgramDefaultInit',allow_methods=True)
 bindings={names[k]:v for k,v in dict(TARGETS,**API).items()if k in names}
 references=[]
 for source,native,cell,size in [('TProgramDefault','TDSProgram',0x51cab0,128),('TProgramBlock','TDSProgramBlock',0x51c9f8,104)]:
  references.append(prior.class_reference(c,n,dict(class_name=source,native_cell=cell,native_owning_extent=size,native_class=native,source_borrowed_prefix=size),bindings))
 import runtime_abi
 abi=runtime_abi.verify(c,n,names,entries)
 pairs=ctor.runtime_pairs(text,c,n,D);assert {name:values[1]for name,values in pairs.items()}=={'System.@ClassCreate':0x4048ec,'System.@AfterConstruction':0x404944}
 constants=[];rows=[];failed=[]
 for symbol,va in API.items():
  at=names[symbol];upper=max(q['end']for q in index['ranges'][str(va)]['chunks'])
  code,cg=ctor.constructor_body(c,at,symbols[at]['upper_bound'],(names['System.@ClassCreate'],names['System.@AfterConstruction']));raw,ng=ctor.constructor_body(n,va,upper,(0x4048ec,0x404944))
  for value,nativecell in [(0x238,0x51d334),(0x30,0x51d338),(0,0x51d34c)]:
   cell,={i.disp for i in decode(code,at)if i.mnemonic=='mov'and i.op_str.startswith(('eax, dword ptr [0x','ecx, dword ptr [0x'))and image_bytes(c,i.disp,4)==value.to_bytes(4,'little')};bindings[cell]=nativecell;constants.append(dict(owner=va,compiled_va=cell,native_va=nativecell,value=value,size=4,source_data_installed=False))
  try:
   patches=base.p.prove_body(code,at,c,raw,va,n,bindings,spans=[],finally_handlers=(0x404d1c,))
   chunks=index['ranges'][str(va)]['chunks'];indexed=sum(q['end']-q['start']for q in chunks)
   row=dict(name=symbol.split('.',1)[1],symbol=symbol,map_symbol=symbol,va=va,compiled_va=at,size=len(raw),indexed_bytes=indexed,outside_index_bytes=len(raw)-indexed,code=code.hex(),native=raw.hex(),graph=cg,native_graph=ng,patches=patches,status='full_pascal_exact',compiled_sha256=sha(code),native_sha256=sha(raw),instruction_sizes=[i.size for i in decode(code,at)],compiled_finally_handlers=[],native_chunks=chunks)
   assert replay_link(code,at,c,va,old.old.proof(row))==raw
   rows.append(row);print('MATCH',symbol,len(raw),flush=True)
  except(ValueError,AssertionError,KeyError)as e:
   failed.append(dict(symbol=symbol,va=va,error=str(e),compiled_size=len(code),native_size=len(raw)));print('DEFER',failed[-1],flush=True)
  (out/(symbol+'.asm')).write_text('\n'.join(f'{i.address:08X} {i.bytes.hex():20} {i.mnemonic} {i.op_str}'for i in decode(code,at)))
 report=dict(retained_constants=constants,module=MODULE,functions=rows,deferred=failed,class_references=references,runtime_abi=abi,pins={k:v for k,v in pins.items()if k!='manifest_sha256'},sources={p.name:sha(p.read_bytes())for p in sorted((EXP/'drafts').iterdir())if p.suffix in('.pas','.dpr')})
 (out/'draft-proof.json').write_bytes(ENC(report));print(json.dumps(dict(matched=len(rows),bytes=sum(q['size']for q in rows),deferred=len(failed))),flush=True)
 import time
 archive=out/'archives'/str(time.time_ns());archive.mkdir(parents=True);shutil.copytree(src,archive/UNIT);(archive/'draft-proof.json').write_bytes(ENC(report))
 for p in out.glob('*.asm'):shutil.copy2(p,archive/p.name)
 return report,c,n,index,names,bindings,out,cfg
if __name__=='__main__':run()
