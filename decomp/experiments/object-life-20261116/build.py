"""Original life-frame and rendering parameter operations, using unchanged strict source proofs."""
from pathlib import Path
import importlib.util,json,shutil,tempfile,sys
if sys.flags.optimize:raise RuntimeError('Assertions required')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
spec=importlib.util.spec_from_file_location('_life98',D/'experiments/fast-script-98/build.py');old=importlib.util.module_from_spec(spec);spec.loader.exec_module(old)
base,prior=old.base,old.prior
from address_link import image_bytes,sha,decode,replay_link,relocation_types
from graph_link import code_symbols
from geometry_catalog import linked_body
import struct
spec=importlib.util.spec_from_file_location('_object_life_contracts',EXP/'contracts.py');contracts=importlib.util.module_from_spec(spec);spec.loader.exec_module(contracts)
UNIT='pascal-object-life-20261116';MODULE='object-life-20261116';ENC=lambda x:(json.dumps(x,indent=2,sort_keys=True)+'\n').encode()
def run():
 n,index,m,pins=base.p.inputs();cfg=prior.settings(m);cfg.update(source_directory=UNIT,entry_point='LifeProbe.dpr',output_image='LifeProbe.dll',unit_directories=[])
 archive=ROOT/'.local/object-life';archive.mkdir(exist_ok=True);out=Path(tempfile.mkdtemp(prefix='proof-',dir=archive));shutil.copytree(D/'recovered'/UNIT,out/UNIT,ignore=shutil.ignore_patterns('build','*.dcu','*.drc'))
 c=base.carrier_compile.compile_carrier(out,cfg);text=(out/UNIT/'build/LifeProbe.map').read_text();names={q['symbol']:q['address']for q in base.b.b.b.map_entries(text,c)}
 symbols=code_symbols(text,c,'LifeFrames',allow_methods=True)
 bindings={names[k]:v for k,v in json.loads((EXP/'targets.json').read_bytes()).items()if k in names}
 boundary_evidence=contracts.boundaries(c,n,names,bindings)
 def callback_array(pe,slot):
  ptr=lambda a:int.from_bytes(image_bytes(pe,a,4),'little')
  ti=ptr(slot);assert relocation_types(pe)[slot]==3 and image_bytes(pe,ti,1)==b'\x11'
  length=image_bytes(pe,ti+1,1)[0];q=ti+2+length
  width,managed,variant,child=struct.unpack('<IIII',image_bytes(pe,q,16));assert (width,managed,variant)==(8,0,0xffffffff)
  event=ptr(child);length=image_bytes(pe,event+1,1)[0];name=image_bytes(pe,event+2,length);assert name==b'TNotifyEvent' and image_bytes(pe,event,1)==b'\x08'
  signature=bytes([0,1,8,6])+b'Sender'+bytes([7])+b'TObject'
  assert image_bytes(pe,event+2+length,len(signature))==signature
  return dict(width=width,managed=managed,variant=variant,element=name.decode(),signature=signature.hex())
 needle=b'\x11'+bytes([len('TLifeCallbacks')])+b'TLifeCallbacks';raw=c.__data__;hits=[];start=0
 while True:
  pos=raw.find(needle,start)
  if pos<0:break
  start=pos+1;ti=c.OPTIONAL_HEADER.ImageBase+c.get_rva_from_offset(pos);slot=ti-4
  if int.from_bytes(image_bytes(c,slot,4),'little')==ti:hits.append(slot)
 cs,=hits;assert callback_array(c,cs)==callback_array(n,0x6c8908);bindings[cs]=0x6c8908
 api=json.loads((EXP/'api.json').read_bytes());rows=[];fail={}
 for iteration in range(len(api)+1):
  changed=False
  for q in api:
   if any(r['va']==q['va']for r in rows):continue
   sym,va=q['symbol'],q['va'];at=names[sym];chunks=index['ranges'][str(va)]['chunks']
   code=raw=b''
   try:
    if q.get('profile')=='linked':
     code=linked_body(c,at,symbols[at]['upper_bound']);raw=linked_body(n,va,max(x['end']for x in chunks));assert code is not None and raw is not None
     cg=dict(profile='unchanged_linked_body',MAP_upper=symbols[at]['upper_bound'],frames=[]);ng=dict(profile='unchanged_linked_body',index_end=max(x['end']for x in chunks),frames=[])
    else:
     nu=prior.native_bounds.upper(n,va,index,0x404d1c)if q.get('profile')=='finally'else max(x['end']for x in chunks)
     code,cg=prior.bound(c,at,symbols[at]['upper_bound'],names['System.@HandleFinally']);raw,ng=prior.bound(n,va,nu,0x404d1c)
    assert all(va<=x['start']<x['end']<=va+len(raw)for x in chunks)
    if q.get('profile')!='finally':assert not cg['frames']and not ng['frames']
    patches=base.p.prove_body(code,at,c,raw,va,n,bindings,spans=[],finally_handlers=(0x404d1c,))
    row=dict(name=sym.split('.',1)[1],symbol=sym,map_symbol=sym,va=va,compiled_va=at,size=len(raw),indexed_bytes=sum(x['end']-x['start']for x in chunks),outside_index_bytes=len(raw)-sum(x['end']-x['start']for x in chunks),code=code.hex(),native=raw.hex(),graph=cg,native_graph=ng,patches=patches,status='full_pascal_exact',compiled_sha256=sha(code),native_sha256=sha(raw),instruction_sizes=[i.size for i in decode(code,at)],compiled_finally_handlers=[names['System.@HandleFinally']] if cg['frames'] else [],native_chunks=[dict(start=va,end=va+len(raw))])
    assert replay_link(code,at,c,va,old.proof(row))==raw
    bindings[at]=va;rows.append(row);changed=True;fail.pop(str(va),None);print('MATCH',hex(va),len(raw),sym,flush=True)
   except Exception as e:
    fail[str(va)]=str(e);print('REFUSED',hex(va),str(e),flush=True)
    (out/(hex(va)+'.txt')).write_text('COMPILED\n'+'\n'.join(f'{i.address:x} {i.mnemonic} {i.op_str}'for i in list(__import__('capstone').Cs(3,4).disasm(code,at)))+'\nNATIVE\n'+'\n'.join(f'{i.address:x} {i.mnemonic} {i.op_str}'for i in list(__import__('capstone').Cs(3,4).disasm(raw,va))))
  if not changed:break
 assert not fail,fail
 rows.sort(key=lambda q:q['va'])
 contracts.source_ownership(rows,c,text)
 layout_evidence=contracts.layouts(c,n)
 report=dict(native_boundaries=boundary_evidence,layouts=layout_evidence,schema=1,module=MODULE,functions=rows,refused=fail,pins={k:v for k,v in pins.items()if k!='manifest_sha256'})
 (out/'proof.json').write_bytes(ENC(report));(archive/'last.json').write_bytes(ENC(dict(archive=str(out),report=report)))
 print(json.dumps(dict(matched=len(rows),indexed_bytes=sum(q['indexed_bytes']for q in rows),refused=fail,archive=str(out))),flush=True)
 return report,n
if __name__=='__main__':run()
