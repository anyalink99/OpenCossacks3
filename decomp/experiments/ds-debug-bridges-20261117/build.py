"""Once-only entry symbols and actual source/debug bridge command emission."""
import importlib.util,json,shutil,sys
from pathlib import Path
if sys.flags.optimize:raise RuntimeError('Assertions required')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
s=importlib.util.spec_from_file_location('_frames_existing',D/'experiments/script-diagnostics-20261116/build.py');old=importlib.util.module_from_spec(s);s.loader.exec_module(old)
base=old.base;prior=old.prior
from address_link import sha,image_bytes,decode,replay_link
from graph_link import code_symbols
UNIT='pascal-ds-debug-bridges';MODULE='ds-debug-bridges-20261117'
API={'DsDebugBridges.DebugPoint':0x51d010,'DsDebugBridges.DebugEnter':0x51d0c4,'DsDebugBridges.DebugLeave':0x51d174}
TARGETS={'DsDebugger.GetDebugger':0x51b6e8,'DsWatcherConstruction.TWatcherFactory.CreateWatcher':0x51b6fc,'System.TObject.Free':0x404574,'System.@FinalizeArray':0x406270,'System.@HandleFinally':0x404d1c}
DEPENDENCIES={'pascal-script-diagnostics':['DsDebugger.pas','DsLocations.pas'],'pascal-ds-watcher-construction':['DsWatcherConstruction.pas']}

ENC=lambda x:(json.dumps(x,indent=2,sort_keys=True)+'\n').encode()
def run():
 n,index,manifest,pins=base.p.inputs();cfg=old.old.settings(manifest)
 cfg.update(source_directory=UNIT,entry_point='DsDebugBridgesProbe.dpr',output_image='DsDebugBridgesProbe.dll',unit_directories=list(DEPENDENCIES))
 out=ROOT/'.local/ds-debug-bridges-20261117';out.mkdir(exist_ok=True);src=out/UNIT;src.mkdir(exist_ok=True)
 for unit,files in DEPENDENCIES.items():
  dep=out/unit;dep.mkdir(exist_ok=True)
  for name in files:shutil.copy2(D/'recovered'/unit/name,dep/name)
 for p in(EXP/'drafts').glob('*'):
  if p.suffix in('.pas','.dpr'):shutil.copy2(p,src/p.name)
 c=base.carrier_compile.compile_carrier(out,cfg);text=(src/'build/DsDebugBridgesProbe.map').read_text();entries=base.b.b.b.map_entries(text,c)
 names={q['symbol']:q['address']for q in sorted(entries,key=lambda q:-q['segment'])};symbols=code_symbols(text,c,'DsDebugBridges',allow_methods=True)
 bindings={names[k]:v for k,v in dict(TARGETS,**API).items()if k in names}
 prior.class_reference(c,n,dict(class_name='TWatcherFactory',native_cell=0x51b608,native_owning_extent=20,native_class='TDSWatcher',source_borrowed_prefix=20),bindings)
 marker=b'\x0f\x0bIDSDebugger';positions=[i for i in range(len(c.__data__))if c.__data__.startswith(marker,i)];assert len(positions)==1
 ti=c.OPTIONAL_HEADER.ImageBase+c.get_rva_from_offset(positions[0]);bindings[ti-4]=0x51b664;bindings[ti]=0x51b668
 assert image_bytes(c,ti-4,4)==ti.to_bytes(4,'little')and image_bytes(n,0x51b664,4)==(0x51b668).to_bytes(4,'little')
 assert image_bytes(c,ti,13)==image_bytes(n,0x51b668,13)==marker
 assert image_bytes(c,ti+17,17)==image_bytes(n,0x51b668+17,17)==bytes(17)
 rows=[];failed=[]
 for symbol,va in API.items():
  at=names[symbol];upper=va+{0x51d010:179,0x51d0c4:175,0x51d174:175}[va]+1
  code,cg=old.nested.bounded(c,at,symbols[at]['upper_bound'],names['System.@HandleFinally'],2);raw,ng=old.nested.bounded(n,va,upper,0x404d1c,2)
  try:
   patches=base.p.prove_body(code,at,c,raw,va,n,bindings,spans=[],finally_handlers=(0x404d1c,))
   chunks=index['ranges'].get(str(va),{}).get('chunks',[]);indexed=sum(q['end']-q['start']for q in chunks)
   row=dict(name=symbol.split('.',1)[1],symbol=symbol,map_symbol=symbol,va=va,compiled_va=at,size=len(raw),indexed_bytes=indexed,outside_index_bytes=len(raw)-indexed,code=code.hex(),native=raw.hex(),graph=cg,native_graph=ng,patches=patches,status='full_pascal_exact',compiled_sha256=sha(code),native_sha256=sha(raw),instruction_sizes=[i.size for i in decode(code,at)],compiled_finally_handlers=[names['System.@HandleFinally']],native_chunks=chunks)
   assert replay_link(code,at,c,va,old.old.proof(row))==raw
   rows.append(row);print('MATCH',symbol,len(raw),flush=True)
  except(ValueError,AssertionError,KeyError)as e:
   failed.append(dict(symbol=symbol,va=va,error=str(e),compiled_size=len(code),native_size=len(raw)));print('DEFER',failed[-1],flush=True)
  (out/(symbol+'.asm')).write_text('\n'.join(f'{i.address:08X} {i.bytes.hex():20} {i.mnemonic} {i.op_str}'for i in decode(code,at)))
 report=dict(module=MODULE,functions=rows,deferred=failed,pins={k:v for k,v in pins.items()if k!='manifest_sha256'},sources={p.name:sha(p.read_bytes())for p in sorted((EXP/'drafts').iterdir())if p.suffix in('.pas','.dpr')})
 (out/'draft-proof.json').write_bytes(ENC(report));print(json.dumps(dict(matched=len(rows),bytes=sum(q['size']for q in rows),deferred=len(failed))),flush=True)
 return report,c,n,index,names,bindings,out,cfg
if __name__=='__main__':run()
