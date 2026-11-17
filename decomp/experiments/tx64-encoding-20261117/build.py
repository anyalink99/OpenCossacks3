"""Fresh connected x86 encoding-state probes through unchanged strict tools."""
import importlib.util,json,shutil,sys
from pathlib import Path
if sys.flags.optimize:raise RuntimeError('Assertions required')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
spec=importlib.util.spec_from_file_location('_encoding_existing',D/'experiments/script-diagnostics-20261116/build.py')
old=importlib.util.module_from_spec(spec);spec.loader.exec_module(old)
base=old.base;prior=old.prior
from address_link import sha,image_bytes,decode,replay_link
from graph_link import code_symbols
UNIT='pascal-tx64-encoding';MODULE='tx64-encoding-20261117'
API={'Tx64Encoding.TInstructionStreamView.EmitState':0x52e02c,'Tx64State.ClearState':0x52d820,'Tx64State.ClearModRM':0x52137c,'Tx64State.ClearSIB':0x52d7c4,'Tx64State.ClearScalar':0x51b4cc}
TARGETS={'Tx64State.PackModRMNative':0x521388,'Tx64State.PackSIBNative':0x52d7d0,'Tx64Encoding.TInstructionStreamView.EmitByteNative':0x52e2c0,'Tx64Encoding.TInstructionStreamView.RecordFixupNative':0x52e378,'Tx64Encoding.ScalarValueNative':0x51b4ec}
ENC=lambda x:(json.dumps(x,indent=2,sort_keys=True)+'\n').encode()
def prove_bound_body(code,at,c,raw,va,n,bindings,constants):
 """Add exact retained-cell obligations, then run unchanged full prove_body.

 address_link.prove_body intentionally accepts equal readonly literals when a
 proposed binding does not match. This experiment additionally requires the
 two specifically researched cells. Both positive proofs and their corruption
 tests use this same stricter admission function.
 """
 owned=[q for q in constants if q['owner']==va]
 if va in(0x52e02c,0x52d820):
  if len(owned)!=1:raise ValueError('exactly_one_retained_cell_required')
  q,=owned
  if bindings.get(q['compiled_va'])!=q['native_va']:raise ValueError('retained_cell_binding_differs')
  if image_bytes(c,q['compiled_va'],2)!=bytes(2)or image_bytes(n,q['native_va'],2)!=bytes(2):raise ValueError('retained_cell_value_differs')
  for pe,cell in[(c,q['compiled_va']),(n,q['native_va'])]:
   section=pe.get_section_by_rva(cell-pe.OPTIONAL_HEADER.ImageBase)
   if section is None or section.Characteristics&0x80000000:raise ValueError('retained_cell_not_readonly')
  for data,start,cell in[(code,at,q['compiled_va']),(raw,va,q['native_va'])]:
   loads=[i for i in decode(data,start)if i.mnemonic=='mov'and i.op_str.startswith('ax, word ptr [0x')]
   if not loads or any(i.disp!=cell for i in loads):raise ValueError('retained_cell_operand_differs')
 return base.p.prove_body(code,at,c,raw,va,n,bindings,spans=[],finally_handlers=(0x404d1c,))
def run():
 n,index,manifest,pins=base.p.inputs();cfg=old.old.settings(manifest)
 cfg.update(source_directory=UNIT,entry_point='Tx64EncodingProbe.dpr',output_image='Tx64EncodingProbe.dll')
 out=ROOT/'.local/tx64-encoding-20261117';out.mkdir(exist_ok=True);src=out/UNIT;src.mkdir(exist_ok=True)
 for p in (D/'recovered'/UNIT).glob('*'):
  if p.suffix in('.pas','.dpr'):shutil.copy2(p,src/p.name)
 c=base.carrier_compile.compile_carrier(out,cfg);text=(src/'build/Tx64EncodingProbe.map').read_text()
 names={q['symbol']:q['address']for q in sorted(base.b.b.b.map_entries(text,c),key=lambda q:-q['segment'])}
 symbols={}
 for unit in ['Tx64State','Tx64Encoding']:symbols.update(code_symbols(text,c,unit,allow_methods=True))
 bindings={names[k]:v for k,v in dict(TARGETS,**API).items()if k in names}
 prepared={};constants=[]
 for symbol,va in API.items():
  at=names[symbol];upper=max(q['end']for q in index['ranges'][str(va)]['chunks'])
  code,cg=prior.bound(c,at,symbols[at]['upper_bound'],names.get('System.@HandleFinally',0));raw,ng=prior.bound(n,va,upper,0x404d1c);prepared[symbol]=(at,code,cg,raw,ng)
  if va in(0x52e02c,0x52d820):
   cells={i.disp for i in decode(code,at)if i.mnemonic=='mov'and i.op_str.startswith('ax, word ptr [0x')}
   if len(cells)==1:
    cell,=cells;native_cell={0x52e02c:0x52e2bc,0x52d820:0x52d87c}[va]
    assert image_bytes(c,cell,2)==image_bytes(n,native_cell,2)==bytes(2)
    assert cell not in bindings or bindings[cell]==native_cell,'Constant pooling collision'
    bindings[cell]=native_cell;constants.append(dict(owner=va,compiled_va=cell,native_va=native_cell,size=2,value=0,source_data_installed=False))
 rows=[];failed=[]
 for symbol,va in API.items():
  at,code,cg,raw,ng=prepared[symbol]
  try:
   patches=prove_bound_body(code,at,c,raw,va,n,bindings,constants)
   chunks=index['ranges'][str(va)]['chunks'];indexed=sum(q['end']-q['start']for q in chunks)
   row=dict(name=symbol.split('.',1)[1],symbol=symbol,map_symbol=symbol,va=va,compiled_va=at,size=len(raw),indexed_bytes=indexed,outside_index_bytes=len(raw)-indexed,code=code.hex(),native=raw.hex(),graph=cg,native_graph=ng,patches=patches,status='full_pascal_exact',compiled_sha256=sha(code),native_sha256=sha(raw),instruction_sizes=[i.size for i in decode(code,at)],compiled_finally_handlers=[],native_chunks=chunks)
   assert replay_link(code,at,c,va,old.old.proof(row))==raw
   rows.append(row);print('MATCH',symbol,len(raw),flush=True)
  except(ValueError,AssertionError,KeyError)as e:
   failed.append(dict(symbol=symbol,va=va,error=str(e),compiled_size=len(code),native_size=len(raw)));print('DEFER',failed[-1],flush=True)
  (out/(symbol+'.asm')).write_text('\n'.join(f'{i.address:08X} {i.bytes.hex():20} {i.mnemonic} {i.op_str}'for i in decode(code,at)))
 report=dict(module=MODULE,functions=rows,deferred=failed,retained_constants=constants,pins={k:v for k,v in pins.items()if k!='manifest_sha256'},sources={p.name:sha(p.read_bytes())for p in sorted((D/'recovered'/UNIT).iterdir())if p.suffix in('.pas','.dpr')})
 (out/'draft-proof.json').write_bytes(ENC(report));print(json.dumps(dict(matched=len(rows),bytes=sum(q['size']for q in rows),deferred=len(failed))),flush=True)
 return report,c,n,index,names,bindings,out,cfg
if __name__=='__main__':run()
