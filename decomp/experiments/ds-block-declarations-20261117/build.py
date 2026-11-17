"""Once-only entry symbols and actual source/debug bridge command emission."""
import importlib.util,json,shutil,sys
from pathlib import Path
if sys.flags.optimize:raise RuntimeError('Assertions required')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
s=importlib.util.spec_from_file_location('_frames_existing',D/'experiments/script-diagnostics-20261116/build.py');old=importlib.util.module_from_spec(s);s.loader.exec_module(old)
base=old.base;prior=old.prior
from address_link import sha,image_bytes,decode,replay_link
from graph_link import code_symbols
UNIT='pascal-ds-block-declarations';MODULE='ds-block-declarations-20261117'
API={'DsBlockDeclarations.TDeclarationBlock.GetOrCreateArray':0x51cd40,'DsBlockDeclarations.TDeclarationBlock.NewVariable':0x51cf88}
TARGETS={'C3ScriptArchive.FindType':0x51fcb0,'C3SchemaState.ArraySymbolName':0x517ff0,'DsBlockDeclarations.TArrayDeclarationFactory.CreateArray':0x5184f0,'C3TypeDescriptors.TDescriptor.AddType':0x5203dc,'C3TypeDescriptors.FindAny':0x51fc68,'C3TailDescriptors.TVariableTail.CreateTail':0x520980,'System.@LStrClr':0x405400,'System.@HandleFinally':0x404d1c}
DEPENDENCIES={'pascal-serialization-kernels':['C3DescriptorCore.pas'],'pascal-typed-lifecycle':['C3TypeDescriptors.pas'],'pascal-save-tail':['C3TailDescriptors.pas'],'pascal-schema-state':['C3SchemaState.pas'],'pascal-save-extensions':['C3ScriptArchive.pas'],'pascal-typed-state':['C3TypedState.pas'],'pascal-scene-state':['C3StateWire.pas']}
spec=importlib.util.spec_from_file_location('_decl_existing_copy',D/'experiments/save-replay-13/copy_bounds.py');copy_bounds=importlib.util.module_from_spec(spec);spec.loader.exec_module(copy_bounds)

ENC=lambda x:(json.dumps(x,indent=2,sort_keys=True)+'\n').encode()
def prove_bound(code,at,c,raw,va,n,bindings,constants):
 if va==0x51cf88:
  owned=[q for q in constants if q['owner']==va];assert len(owned)==2
  assert {(q['native_va'],q['value'])for q in owned}=={(0x51d008,0x128),(0x51d00c,0x400)}
  for q in owned:
   assert bindings[q['compiled_va']]==q['native_va']
   for pe,cell,data,start in[(c,q['compiled_va'],code,at),(n,q['native_va'],raw,va)]:
    assert image_bytes(pe,cell,4)==q['value'].to_bytes(4,'little')
    section=pe.get_section_by_rva(cell-pe.OPTIONAL_HEADER.ImageBase);assert section is not None and not section.Characteristics&0x80000000
    loads=[i for i in decode(data,start)if i.mnemonic=='mov'and i.disp_size==4 and i.disp==cell]
    assert len(loads)==1 and loads[0].op_str.startswith('eax, dword ptr [0x')
 return base.p.prove_body(code,at,c,raw,va,n,bindings,spans=[],finally_handlers=(0x404d1c,))

def run():
 n,index,manifest,pins=base.p.inputs();cfg=old.old.settings(manifest)
 cfg.update(source_directory=UNIT,entry_point='DsBlockDeclarationsProbe.dpr',output_image='DsBlockDeclarationsProbe.dll',unit_directories=list(DEPENDENCIES))
 out=ROOT/'.local/ds-block-declarations-20261117';out.mkdir(exist_ok=True);src=out/UNIT;src.mkdir(exist_ok=True)
 for unit,files in DEPENDENCIES.items():
  dep=out/unit;dep.mkdir(exist_ok=True)
  for name in files:shutil.copy2(D/'recovered'/unit/name,dep/name)
 for p in(D/'recovered'/UNIT).glob('*'):
  if p.suffix in('.pas','.dpr'):shutil.copy2(p,src/p.name)
 c=base.carrier_compile.compile_carrier(out,cfg);text=(src/'build/DsBlockDeclarationsProbe.map').read_text();entries=base.b.b.b.map_entries(text,c)
 names={q['symbol']:q['address']for q in sorted(entries,key=lambda q:-q['segment'])};symbols=code_symbols(text,c,'DsBlockDeclarations',allow_methods=True)
 bindings={names[k]:v for k,v in dict(TARGETS,**API).items()if k in names}
 references=[]
 for source,native,cell,size in[('TArrayDeclarationFactory','TDSTypeArray',0x517f4c,64),('TVariableTail','TDSVariable',0x51ee74,40),('TDeclarationBlock','TDSProgramBlock',0x51c9f8,104)]:references.append(prior.class_reference(c,n,dict(class_name=source,native_cell=cell,native_owning_extent=size,native_class=native,source_borrowed_prefix=size),bindings))
 constants=[];rows=[];failed=[]
 for symbol,va in API.items():
  at=names[symbol];upper=va+{0x51cd40:204,0x51cf88:126}[va]
  if va==0x51cf88:
   code,fields=copy_bounds.bounded_body(c,at,symbols[at]['upper_bound'],profile='recovery');raw,nfields=copy_bounds.bounded_body(n,va,upper,profile='recovery');cg=dict(profile='unchanged-save-replay-13-copy-bounds',frames=[]);ng=dict(profile='unchanged-save-replay-13-copy-bounds',frames=[])
   for value,nativecell in[(0x128,0x51d008),(0x400,0x51d00c)]:
    cells={i.disp for i in decode(code,at)if i.mnemonic in('mov','and','or')and i.disp_size==4 and i.disp and image_bytes(c,i.disp,4)==value.to_bytes(4,'little')}
    cell,=cells;bindings[cell]=nativecell;constants.append(dict(owner=va,compiled_va=cell,native_va=nativecell,value=value,size=4,source_data_installed=False))
  else:code,cg=prior.bound(c,at,symbols[at]['upper_bound'],names.get('System.@HandleFinally',0));raw,ng=prior.bound(n,va,upper,0x404d1c)
  try:
   patches=prove_bound(code,at,c,raw,va,n,bindings,constants)
   chunks=index['ranges'].get(str(va),{}).get('chunks',[]);indexed=sum(q['end']-q['start']for q in chunks)
   row=dict(name=symbol.split('.',1)[1],symbol=symbol,map_symbol=symbol,va=va,compiled_va=at,size=len(raw),indexed_bytes=indexed,outside_index_bytes=len(raw)-indexed,code=code.hex(),native=raw.hex(),graph=cg,native_graph=ng,patches=patches,status='full_pascal_exact',compiled_sha256=sha(code),native_sha256=sha(raw),instruction_sizes=[i.size for i in decode(code,at)],compiled_finally_handlers=[names['System.@HandleFinally']]if cg['frames']else[],native_chunks=chunks)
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
