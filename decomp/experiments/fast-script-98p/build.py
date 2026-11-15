"""Exact PFX binding propagation through unchanged native/MAP/CFG/link checkers."""
from pathlib import Path
import importlib.util,json,shutil,tempfile,sys
if sys.flags.optimize:raise RuntimeError('Enabled assertions required')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
spec=importlib.util.spec_from_file_location('_fast98_prior',D/'experiments/script-object-api-65/build.py');prior=importlib.util.module_from_spec(spec);spec.loader.exec_module(prior);base=prior.base
from address_link import image_bytes,sha,decode,replay_link
from graph_link import code_symbols
sys.path.append(str(D/'experiments/save-replay-13'));from copy_bounds import bounded_body as copy_bound
def packed_bound(pe,at,upper):
 code,fields=copy_bound(pe,at,upper,profile='recovery')
 return code,dict(profile='save-replay-13-packed-record-copy',MAP_upper=upper,size=len(code),frames=[],instructions=[[i.address-at,i.size]for i in decode(code,at)],fields=[vars(f)for f in fields])
UNIT='pascal-fast-script-98p';MODULE='fast-script-98p';ENC=lambda v:(json.dumps(v,indent=2,sort_keys=True)+'\n').encode()
read=lambda name:json.loads((EXP/name).read_bytes())
def proof(q):return dict(schema=1,native_va=q['va'],**{k:q[k]for k in ['compiled_va','size','compiled_sha256','native_sha256','instruction_sizes','patches','compiled_finally_handlers']})
def run(draft=False):
 n,index,m,pins=base.p.inputs();cfg=prior.settings(m);cfg.update(source_directory=UNIT,entry_point='ScriptProbe98p.dpr',output_image='ScriptProbe98p.dll',unit_directories=['pascal-script-map-81'])
 archive=ROOT/'.local/fast98';archive.mkdir(exist_ok=True);out=Path(tempfile.mkdtemp(prefix='proof-',dir=archive));shutil.copytree(D/'recovered'/UNIT,out/UNIT,ignore=shutil.ignore_patterns('build'))
 shutil.copytree(D/'recovered/pascal-script-map-81',out/'pascal-script-map-81',ignore=shutil.ignore_patterns('build'))
 c=base.carrier_compile.compile_carrier(out,cfg);text=(out/UNIT/'build/ScriptProbe98p.map').read_text();names={q['symbol']:q['address']for q in base.b.b.b.map_entries(text,c)}
 symbols=code_symbols(text,c,'TerrainRotations98',allow_methods=True);api=read('api.json');bindings={names[k]:v for k,v in read('targets.json').items()if k in names};bindings.update({names[q['symbol']]:q['va']for q in api});rows=[]
 for s in api:
  symbol=s['symbol'];va=s['va'];at=names[symbol];chunks=index['ranges'][str(va)]['chunks']
  try:
   if va==0x755c6c:
    code,cg=packed_bound(c,at,symbols[at]['upper_bound']);raw,ng=packed_bound(n,va,max(q['end']for q in chunks))
   else:
    code,cg=prior.bound(c,at,symbols[at]['upper_bound'],names['System.@HandleFinally']);raw,ng=prior.bound(n,va,max(q['end']for q in chunks),0x404d1c)
   assert not cg['frames']and not ng['frames'];assert chunks==[dict(start=va,end=va+len(raw))]
   patches=base.p.prove_body(code,at,c,raw,va,n,bindings,spans=[],finally_handlers=(0x404d1c,))
   q=dict(name=symbol.split('.',1)[1],symbol=symbol,map_symbol=symbol,va=va,compiled_va=at,size=len(code),indexed_bytes=len(raw),outside_index_bytes=0,code=code.hex(),native=raw.hex(),graph=cg,native_graph=ng,patches=patches,status='full_pascal_exact',compiled_sha256=sha(code),native_sha256=sha(raw),instruction_sizes=[i.size for i in decode(code,at)],compiled_finally_handlers=[],native_chunks=chunks)
   assert replay_link(code,at,c,va,proof(q))==raw;rows.append(q);print('MATCH',hex(va),len(raw),flush=True)
  except Exception as exc:
   (out/(hex(va)+'.txt')).write_text('COMPILED\n'+'\n'.join(f'{i.address:x} {i.mnemonic} {i.op_str}'for i in decode(code,at))+'\nNATIVE\n'+'\n'.join(f'{i.address:x} {i.mnemonic} {i.op_str}'for i in decode(raw,va)))
   if not draft:raise
   rows.append(dict(va=va,symbol=symbol,status='REFUSED',reason=str(exc)));print('REFUSED',hex(va),str(exc),flush=True)
 report=dict(schema=1,module=MODULE,functions=rows,pins={k:v for k,v in pins.items()if k!='manifest_sha256'},native_boundaries=[dict(symbol=k,native_va=v,prefix_sha256=sha(image_bytes(n,v,24)),body_installed=False,source_credit=0)for k,v in sorted(read('targets.json').items())if k in names])
 (out/'proof.json').write_bytes(ENC(report));(archive/'last.json').write_bytes(ENC(dict(archive=str(out),report=report)))
 return report,n
if __name__=='__main__':
 r,_=run('--draft'in sys.argv);print(json.dumps(dict(matched=sum(q['status']=='full_pascal_exact'for q in r['functions']),bytes=sum(q.get('indexed_bytes',0)for q in r['functions']))))
