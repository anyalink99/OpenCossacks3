"""Exact spatial source batch using unchanged native/MAP/CFG/replay checkers."""
import bisect,copy,importlib.util,json,shutil,sys,tempfile
from pathlib import Path
if sys.flags.optimize:raise RuntimeError('Assertions required')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
def load(name,path):
 spec=importlib.util.spec_from_file_location(name,path);m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m);return m
old=load('_xgroup-extra-20261116_cursor',D/'experiments/gui-cursor-scalars/build.py');base=old.base;prior=old.prior
from address_link import sha,decode,replay_link
from graph_link import code_symbols
UNIT='pascal-xgroup-extra-20261116';MODULE='xgroup-extra-20261116';ENTRY='XGroupExtraProbe'
ENC=lambda x:(json.dumps(x,indent=2,sort_keys=True)+'\n').encode()
read=lambda name:json.loads((EXP/name).read_bytes())
proof=old.proof
def settings(manifest):
 cfg=old.settings(manifest);cfg.update(source_directory=UNIT,entry_point=ENTRY+'.dpr',output_image=ENTRY+'.dll');return cfg
def run():
 n,index,manifest,pins=base.p.inputs();cfg=settings(manifest)
 archive=ROOT/'.local/xgroup-extra-20261116';archive.mkdir(parents=True,exist_ok=True)
 out=Path(tempfile.mkdtemp(prefix='p-',dir=archive));shutil.copytree(D/'recovered'/UNIT,out/UNIT)
 c=base.carrier_compile.compile_carrier(out,cfg);text=(out/UNIT/('build/'+ENTRY+'.map')).read_text()
 names={q['symbol']:q['address']for q in base.b.b.b.map_entries(text,c)};symbols={}
 for unit in {q['symbol'].split('.')[0]for q in read('api.json')}:symbols.update(code_symbols(text,c,unit,allow_methods=True))
 bindings={names[k]:v for k,v in read('targets.json').items()if k in names}
 bindings.update({names[q['symbol']]:q['va']for q in read('api.json')})
 starts=sorted(map(int,index['ranges']));rows=[]
 for spec in read('api.json'):
  symbol,va=spec['symbol'],spec['va'];at=names[symbol];chunks=index['ranges'][str(va)]['chunks'];upper=max(p['end']for p in chunks)
  try:
   code,cg=prior.bound(c,at,symbols[at]['upper_bound'],names['System.@HandleFinally']);raw,ng=prior.bound(n,va,upper,0x404d1c)
   assert not cg['frames']and not ng['frames'];assert len(code)==len(raw),(len(code),len(raw))
   assert chunks==[dict(start=va,end=va+len(raw))]
   if va in (0x7b4fe8,0x7b5050):
    compiled_constant=next(f['target']for f in cg['fields']if f['kind']=='image_memory')
    native_constant={0x7b4fe8:0x7b504c,0x7b5050:0x7b50b4}[va]
    compiled_literal=c.get_data(compiled_constant-c.OPTIONAL_HEADER.ImageBase,4)
    native_literal=n.get_data(native_constant-n.OPTIONAL_HEADER.ImageBase,4)
    assert compiled_literal==native_literal==bytes.fromhex('00003443')
    bindings[compiled_constant]=native_constant
   patches=base.p.prove_body(code,at,c,raw,va,n,bindings,spans=[],finally_handlers=(0x404d1c,))
   row=dict(name=symbol.split('.',1)[1],symbol=symbol,map_symbol=symbol,va=va,compiled_va=at,size=len(raw),indexed_bytes=len(raw),outside_index_bytes=0,code=code.hex(),native=raw.hex(),graph=cg,native_graph=ng,patches=patches,status='full_pascal_exact',compiled_sha256=sha(code),native_sha256=sha(raw),instruction_sizes=[i.size for i in decode(code,at)],compiled_finally_handlers=[],native_chunks=chunks)
   assert replay_link(code,at,c,va,proof(row))==raw;rows.append(row);print('MATCH',hex(va),symbol,len(raw),flush=True)
  except Exception as e:
   rows.append(dict(va=va,symbol=symbol,status='REFUSED',reason=str(e)));print('REFUSED',hex(va),symbol,str(e),flush=True)
   if 'code'in locals()and 'raw'in locals():
    (out/(hex(va)+'.disasm.txt')).write_text('COMPILED\n'+'\n'.join(f'{i.address:x} {i.mnemonic} {i.op_str}'for i in decode(code,at))+'\nNATIVE\n'+'\n'.join(f'{i.address:x} {i.mnemonic} {i.op_str}'for i in decode(raw,va)))
 report=dict(schema=1,module=MODULE,functions=rows,pins={k:v for k,v in pins.items()if k!='manifest_sha256'},full_build_executed=False,behavior_tested=False)
 (out/'report.json').write_bytes(ENC(report));(archive/'latest.json').write_bytes(ENC(report));print('ARCHIVE',out,flush=True)
 return report,n,index,names,bindings,c,out,cfg
if __name__=='__main__':run()
