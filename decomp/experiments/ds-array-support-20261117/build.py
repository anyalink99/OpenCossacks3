"""Once-only entry symbols and actual source/debug bridge command emission."""
import importlib.util,json,shutil,sys
from pathlib import Path
if sys.flags.optimize:raise RuntimeError('Assertions required')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
s=importlib.util.spec_from_file_location('_frames_existing',D/'experiments/script-diagnostics-20261116/build.py');old=importlib.util.module_from_spec(s);s.loader.exec_module(old)
base=old.base;prior=old.prior
from address_link import sha,image_bytes,decode,replay_link
from graph_link import code_symbols
import runtime_abi
UNIT='pascal-ds-array-support';MODULE='ds-array-support-20261117'
API={'DsArraySupport.TArraySupport.Create':0x5184ac,'DsArraySupport.TArraySupport.TypeText':0x5185dc,'DsArraySupport.TArraySupport.Prepare':0x5186e8}
TARGETS={'C3DescriptorCore.TType.Create':0x51fea4,'C3TypeDescriptors.TDescriptor.CompleteMembers':0x5201ac,'SysUtils.IntToStr':0x40c758,'System.@LStrCatN':0x405780,'System.@LStrArrayClr':0x405424,'System.@ClassCreate':0x4048ec,'System.@AfterConstruction':0x404944,'System.@HandleFinally':0x404d1c}
DEPENDENCIES={'pascal-serialization-kernels':['C3DescriptorCore.pas'],'pascal-typed-lifecycle':['C3TypeDescriptors.pas']}
spec=importlib.util.spec_from_file_location('_array_support_existing_ctor',D/'experiments/save-replay-19/framed_constructor.py');ctor=importlib.util.module_from_spec(spec);spec.loader.exec_module(ctor)

ENC=lambda x:(json.dumps(x,indent=2,sort_keys=True)+'\n').encode()
def run():
 n,index,manifest,pins=base.p.inputs();cfg=old.old.settings(manifest)
 cfg.update(source_directory=UNIT,entry_point='DsArraySupportProbe.dpr',output_image='DsArraySupportProbe.dll',unit_directories=list(DEPENDENCIES))
 out=ROOT/'.local/ds-array-support-20261117';out.mkdir(exist_ok=True);src=out/UNIT;src.mkdir(exist_ok=True)
 for unit,files in DEPENDENCIES.items():
  dep=out/unit;dep.mkdir(exist_ok=True)
  for name in files:shutil.copy2(D/'recovered'/unit/name,dep/name)
 for p in(D/'recovered'/UNIT).glob('*'):
  if p.suffix in('.pas','.dpr'):shutil.copy2(p,src/p.name)
 c=base.carrier_compile.compile_carrier(out,cfg);text=(src/'build/DsArraySupportProbe.map').read_text();entries=base.b.b.b.map_entries(text,c)
 names={q['symbol']:q['address']for q in sorted(entries,key=lambda q:-q['segment'])};symbols=code_symbols(text,c,'DsArraySupport',allow_methods=True)
 bindings={names[k]:v for k,v in dict(TARGETS,**API).items()if k in names}
 # Resolve the Integer overload by complete29-byte CFG and unique native
 # normalized correspondence; a duplicated MAP name is not an identity.
 chosen=[]
 for address in {q['address']for q in entries if q['symbol']=='SysUtils.IntToStr'and q['segment']==1}:
  upper=min(q['address']for q in entries if q['segment']==1 and q['address']>address)
  if upper-address!=32:continue
  code,graph=prior.bound(c,address,upper,names.get('System.@HandleFinally',0))
  if len(code)!=29 or code[-1]!=0xc3:continue
  identity=runtime_abi.unique(code,address,c,n,0x40c758)
  native,ng=prior.bound(n,0x40c758,0x40c775,0x404d1c);assert len(native)==29
  chosen.append(dict(symbol='SysUtils.IntToStr',overload='Integer',compiled_va=address,native_va=0x40c758,size=29,map_upper=upper,compiled_code=code.hex(),native_code=native.hex(),compiled_cfg=graph,native_cfg=ng,identity=identity))
 integer,=chosen;bindings.pop(names['SysUtils.IntToStr'],None);names['SysUtils.IntToStr']=integer['compiled_va'];bindings[integer['compiled_va']]=0x40c758
 references=[prior.class_reference(c,n,dict(class_name='TArraySupport',native_cell=0x517f4c,native_owning_extent=64,native_class='TDSTypeArray',source_borrowed_prefix=64),bindings)]
 rows=[];failed=[]
 for symbol,va in API.items():
  at=names[symbol];upper=va+{0x5184ac:67,0x5185dc:202,0x5186e8:26}[va]
  if va==0x5184ac:code,cg=ctor.constructor_body(c,at,symbols[at]['upper_bound'],(names['System.@ClassCreate'],names['System.@AfterConstruction']));raw,ng=ctor.constructor_body(n,va,upper,(0x4048ec,0x404944))
  else:code,cg=prior.bound(c,at,symbols[at]['upper_bound'],names.get('System.@HandleFinally',0));raw,ng=prior.bound(n,va,upper,0x404d1c)
  try:
   patches=base.p.prove_body(code,at,c,raw,va,n,bindings,spans=[],finally_handlers=(0x404d1c,))
   chunks=index['ranges'].get(str(va),{}).get('chunks',[]);indexed=sum(q['end']-q['start']for q in chunks)
   row=dict(name=symbol.split('.',1)[1],symbol=symbol,map_symbol=symbol,va=va,compiled_va=at,size=len(raw),indexed_bytes=indexed,outside_index_bytes=len(raw)-indexed,code=code.hex(),native=raw.hex(),graph=cg,native_graph=ng,patches=patches,status='full_pascal_exact',compiled_sha256=sha(code),native_sha256=sha(raw),instruction_sizes=[i.size for i in decode(code,at)],compiled_finally_handlers=[names['System.@HandleFinally']]if cg.get('frames')else[],native_chunks=chunks)
   assert replay_link(code,at,c,va,old.old.proof(row))==raw
   rows.append(row);print('MATCH',symbol,len(raw),flush=True)
  except(ValueError,AssertionError,KeyError)as e:
   failed.append(dict(symbol=symbol,va=va,error=str(e),compiled_size=len(code),native_size=len(raw)));print('DEFER',failed[-1],flush=True)
  (out/(symbol+'.asm')).write_text('\n'.join(f'{i.address:08X} {i.bytes.hex():20} {i.mnemonic} {i.op_str}'for i in decode(code,at)))
 report=dict(rtl_overloads=chosen,module=MODULE,functions=rows,deferred=failed,class_references=references,pins={k:v for k,v in pins.items()if k!='manifest_sha256'},sources={p.name:sha(p.read_bytes())for p in sorted((D/'recovered'/UNIT).iterdir())if p.suffix in('.pas','.dpr')})
 (out/'draft-proof.json').write_bytes(ENC(report));print(json.dumps(dict(matched=len(rows),bytes=sum(q['size']for q in rows),deferred=len(failed))),flush=True)
 import time
 archive=out/'archives'/str(time.time_ns());archive.mkdir(parents=True);shutil.copytree(src,archive/UNIT);(archive/'draft-proof.json').write_bytes(ENC(report))
 for p in out.glob('*.asm'):shutil.copy2(p,archive/p.name)
 return report,c,n,index,names,bindings,out,cfg
if __name__=='__main__':run()
