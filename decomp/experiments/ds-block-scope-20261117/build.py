"""Once-only entry symbols and actual source/debug bridge command emission."""
import importlib.util,json,shutil,sys
from pathlib import Path
if sys.flags.optimize:raise RuntimeError('Assertions required')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
s=importlib.util.spec_from_file_location('_frames_existing',D/'experiments/script-diagnostics-20261116/build.py');old=importlib.util.module_from_spec(s);s.loader.exec_module(old)
base=old.base;prior=old.prior
from address_link import sha,image_bytes,decode,replay_link
from graph_link import code_symbols
UNIT='pascal-ds-block-scope';MODULE='ds-block-scope-20261117'
API={'DsBlockScope.TProgramBlock.Create':0x51cb88,'DsBlockScope.TProgramBlock.Destroy':0x51cc38,'DsBlockScope.TProgramBlock.CreateBlock':0x51cbe4,'DsBlockScope.TProgramBlock.Notify':0x51cca0,'DsBlockScope.TProgramBlock.NewChild':0x51cd14,'DsBlockScope.TProgramBlock.ChildAt':0x51cc80}
TARGETS={'C3DescriptorCore.TCompileType.Create':0x51f714,'C3DescriptorCore.TCompileType.Destroy':0x51f7c8,'DsBlockScope.TBlockListFactory.CreateOwned':0x51fcfc,'C3DescriptorCore.CleanFree':0x89e1b4,'C3DescriptorCore.ListClass':0x51eb0c,'System.@BeforeDestruction':0x404954,'System.@ClassDestroy':0x40493c,'C3DescriptorCore.TCompileType.CreateFunction':0x51f778,'C3DescriptorCore.TCompileType.Notify':0x51f98c,'C3DescriptorCore.TListBase.Remove':0x89e038,'C3DescriptorCore.TListBase.Get':0x89df30,'System.@IsClass':0x40470c,'System.@ClassCreate':0x4048ec,'System.@AfterConstruction':0x404944}
DEPENDENCIES={'pascal-serialization-kernels':['C3DescriptorCore.pas'],'pascal-typed-lifecycle':['C3TypeDescriptors.pas']}
spec=importlib.util.spec_from_file_location('_block_existing_ctor',D/'experiments/save-replay-19/framed_constructor.py');ctor=importlib.util.module_from_spec(spec);spec.loader.exec_module(ctor)

ENC=lambda x:(json.dumps(x,indent=2,sort_keys=True)+'\n').encode()
def prove_bound(code,at,c,raw,va,n,bindings,constants):
 if va==0x51cbe4:
  q,=[q for q in constants if q['owner']==va]
  assert q['native_va']==0x51cc34 and bindings[q['compiled_va']]==q['native_va']
  for pe,cell,data,start in[(c,q['compiled_va'],code,at),(n,q['native_va'],raw,va)]:
   assert image_bytes(pe,cell,4)==bytes(4)
   section=pe.get_section_by_rva(cell-pe.OPTIONAL_HEADER.ImageBase);assert section is not None and not section.Characteristics&0x80000000
   loads=[i for i in decode(data,start)if i.mnemonic=='mov'and i.op_str.startswith('eax, dword ptr [0x')]
   assert len(loads)==1 and loads[0].disp==cell
 return base.p.prove_body(code,at,c,raw,va,n,bindings,spans=[],finally_handlers=(0x404d1c,))

def run():
 n,index,manifest,pins=base.p.inputs();cfg=old.old.settings(manifest)
 cfg.update(source_directory=UNIT,entry_point='DsBlockScopeProbe.dpr',output_image='DsBlockScopeProbe.dll',unit_directories=list(DEPENDENCIES))
 out=ROOT/'.local/ds-block-scope-20261117';out.mkdir(exist_ok=True);src=out/UNIT;src.mkdir(exist_ok=True)
 for unit,files in DEPENDENCIES.items():
  dep=out/unit;dep.mkdir(exist_ok=True)
  for name in files:shutil.copy2(D/'recovered'/unit/name,dep/name)
 for p in(D/'recovered'/UNIT).glob('*'):
  if p.suffix in('.pas','.dpr'):shutil.copy2(p,src/p.name)
 c=base.carrier_compile.compile_carrier(out,cfg);text=(src/'build/DsBlockScopeProbe.map').read_text();entries=base.b.b.b.map_entries(text,c)
 names={q['symbol']:q['address']for q in sorted(entries,key=lambda q:-q['segment'])};symbols=code_symbols(text,c,'DsBlockScope',allow_methods=True)
 bindings={names[k]:v for k,v in dict(TARGETS,**API).items()if k in names}
 references=[prior.class_reference(c,n,dict(class_name='TProgramBlock',native_cell=0x51c9f8,native_owning_extent=104,native_class='TDSProgramBlock',source_borrowed_prefix=104),bindings)]
 references.append(prior.class_reference(c,n,dict(class_name='TBlockListFactory',native_cell=0x51eb0c,native_owning_extent=36,native_class='TDSBaseObjectList',source_borrowed_prefix=36),bindings))
 constants=[];rows=[];failed=[]
 for symbol,va in API.items():
  at=names[symbol];upper={0x51cb88:0x51cbe4,0x51cc38:0x51cc65}.get(va)or max(q['end']for q in index['ranges'][str(va)]['chunks'])
  if va in(0x51cbe4,0x51cb88):
   code,cg=ctor.constructor_body(c,at,symbols[at]['upper_bound'],(names['System.@ClassCreate'],names['System.@AfterConstruction']));raw,ng=ctor.constructor_body(n,va,upper,(0x4048ec,0x404944))
  else:code,cg=prior.bound(c,at,symbols[at]['upper_bound'],names.get('System.@HandleFinally',0));raw,ng=prior.bound(n,va,upper,0x404d1c)
  if va==0x51cbe4:
   cell,={i.disp for i in decode(code,at)if i.mnemonic=='mov'and i.op_str.startswith('eax, dword ptr [0x')};assert image_bytes(c,cell,4)==image_bytes(n,0x51cc34,4)==bytes(4);bindings[cell]=0x51cc34;constants.append(dict(owner=va,compiled_va=cell,native_va=0x51cc34,size=4,source_data_installed=False))

  try:
   patches=prove_bound(code,at,c,raw,va,n,bindings,constants)
   chunks=index['ranges'].get(str(va),{}).get('chunks',[]);indexed=sum(q['end']-q['start']for q in chunks)
   row=dict(name=symbol.split('.',1)[1],symbol=symbol,map_symbol=symbol,va=va,compiled_va=at,size=len(raw),indexed_bytes=indexed,outside_index_bytes=len(raw)-indexed,code=code.hex(),native=raw.hex(),graph=cg,native_graph=ng,patches=patches,status='full_pascal_exact',compiled_sha256=sha(code),native_sha256=sha(raw),instruction_sizes=[i.size for i in decode(code,at)],compiled_finally_handlers=[],native_chunks=chunks)
   assert replay_link(code,at,c,va,old.old.proof(row))==raw
   rows.append(row);print('MATCH',symbol,len(raw),flush=True)
  except(ValueError,AssertionError,KeyError)as e:
   failed.append(dict(symbol=symbol,va=va,error=str(e),compiled_size=len(code),native_size=len(raw)));print('DEFER',failed[-1],flush=True)
  (out/(symbol+'.asm')).write_text('\n'.join(f'{i.address:08X} {i.bytes.hex():20} {i.mnemonic} {i.op_str}'for i in decode(code,at)))
 report=dict(module=MODULE,functions=rows,deferred=failed,class_references=references,retained_constants=constants,pins={k:v for k,v in pins.items()if k!='manifest_sha256'},sources={p.name:sha(p.read_bytes())for p in sorted((D/'recovered'/UNIT).iterdir())if p.suffix in('.pas','.dpr')})
 (out/'draft-proof.json').write_bytes(ENC(report));print(json.dumps(dict(matched=len(rows),bytes=sum(q['size']for q in rows),deferred=len(failed))),flush=True)
 import time
 archive=out/'archives'/str(time.time_ns());archive.mkdir(parents=True);shutil.copytree(src,archive/UNIT);(archive/'draft-proof.json').write_bytes(ENC(report))
 for p in out.glob('*.asm'):shutil.copy2(p,archive/p.name)
 return report,c,n,index,names,bindings,out,cfg
if __name__=='__main__':run()
