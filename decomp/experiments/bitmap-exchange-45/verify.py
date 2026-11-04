"""Fresh complete bitmap export Pascal/MAP/CFG, ABI, fixtures and negative proofs."""
import argparse,copy,json,subprocess,sys
if sys.flags.optimize:raise RuntimeError('Bitmap45 requires enabled assertions')
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sys.path.insert(0,str(EXP));import build
sys.path.insert(0,str(EXP));import contracts
from address_link import image_bytes,sha,load_pe,replay_link
UNIT='pascal-bitmap-exchange';COUNT=1;NATIVE=231;INDEXED=231;CHECKS=16218
encoded=lambda x:(json.dumps(x,indent=2,sort_keys=True,default=vars)+'\n').encode()

def link_proof(q):
 return {k:q[k]for k in ['compiled_va','size','compiled_sha256','native_sha256','instruction_sizes','patches','compiled_finally_handlers']}|{'schema':1,'native_va':q['va']}

def prepare(r,c,n,index,names):
 rows=r['functions'];assert len(rows)==COUNT and all(q['status']=='MATCH'for q in rows)
 for q in rows:
  code=bytes.fromhex(q['code']);raw=bytes.fromhex(q['native']);assert len(code)==len(raw)==q['size']
  q.update(map_symbol=q['symbol'],name=q['symbol'].split('.',1)[1],status='full_pascal_exact',compiled_sha256=sha(code),native_sha256=sha(raw),instruction_sizes=[i.size for i in build.p.decode(code,q['compiled_va'])],compiled_finally_handlers=[])
  chunks=index['ranges'][str(q['va'])]['chunks'];assert all(q['va']<=x['start']<x['end']<=q['va']+q['size']for x in chunks)
  q.update(native_chunks=chunks,indexed_bytes=sum(x['end']-x['start']for x in chunks));q['outside_index_bytes']=q['size']-q['indexed_bytes']
  for key,other in index['ranges'].items():
   if int(key)!=q['va']:assert not any(x['start']<q['va']+q['size']and q['va']<x['end']for x in other['chunks'])
  assert replay_link(code,q['compiled_va'],c,q['va'],link_proof(q))==raw
 assert sum(q['size']for q in rows)==NATIVE and sum(q['indexed_bytes']for q in rows)==INDEXED
 return rows

def negatives(c,n,rows,names,bindings,entries):
 checks=[]
 def reject(label,fn):
  try:fn()
  except(ValueError,AssertionError,StopIteration):checks.append({'case':label,'rejected':True})
  else:raise AssertionError('Invalid evidence accepted: '+label)
 def corrupt(pe,at,data):
  raw=bytearray(pe.__data__);off=pe.get_offset_from_rva(at-pe.OPTIONAL_HEADER.ImageBase);raw[off:off+len(data)]=data;return load_pe(bytes(raw))
 for q in rows:
  code=bytes.fromhex(q['code']);at=q['compiled_va'];proof=link_proof(q)
  reject('truncated_%08X'%q['va'],lambda:replay_link(code[:-1],at,c,q['va'],proof))
  first=corrupt(c,at,b'\x90')
  reject('opcode_baseline_%08X'%q['va'],lambda:replay_link(image_bytes(first,at,len(code)),at,first,q['va'],proof))
  reject('opcode_native_exact_%08X'%q['va'],lambda:build.p.prove_body(image_bytes(first,at,len(code)),at,first,bytes.fromhex(q['native']),q['va'],n,bindings,spans=[],finally_handlers=()))
  last_return=build.p.decode(code,at)[-1];assert last_return.mnemonic=='ret'
  last=corrupt(c,last_return.address,b'\x90');reject('return_opcode_%08X'%q['va'],lambda:replay_link(image_bytes(last,at,len(code)),at,last,q['va'],proof,True))
  if last_return.size==3:
   changed=corrupt(c,last_return.address+1,b'\x08');reject('return_stack_operand_%08X'%q['va'],lambda:build.p.prove_body(image_bytes(changed,at,len(code)),at,changed,bytes.fromhex(q['native']),q['va'],n,bindings,spans=[]))
  # Every body receives a negative binding test. A body with no address fields
  # must reject an injected foreign patch rather than omit this obligation.
  bad=copy.deepcopy(proof)
  if not bad['patches']:bad['patches']=[copy.deepcopy(next(p for row in rows for p in row['patches']))]
  bad['patches'][0]['native_field_hex']='00'*bad['patches'][0]['width']
  reject('binding_%08X'%q['va'],lambda:replay_link(code,at,c,q['va'],bad))
 cv,=contracts.vmt.vmts(c,'TBitmapExchange');nv,=contracts.vmt.vmts(n,'TOSWBitmap32');bc,=contracts.vmt.vmts(c,'TBitmap');bn,=contracts.vmt.vmts(n,'TBitmap');gn,=contracts.vmt.vmts(n,'TGraphic')
 reject('source_prefix_extent',lambda:contracts.metadata(corrupt(c,cv-40,(24).to_bytes(4,'little')),n,names))
 reject('native_full_extent',lambda:contracts.metadata(c,corrupt(n,nv-40,(20).to_bytes(4,'little')),names))
 reject('source_bitmap_class_ref',lambda:contracts.metadata(corrupt(c,bc-76,bytes(4)),n,names))
 reject('native_bitmap_class_ref',lambda:contracts.metadata(c,corrupt(n,bn-76,bytes(4)),names))
 reject('source_VCL_bitmap_size',lambda:contracts.metadata(corrupt(c,bc-40,(64).to_bytes(4,'little')),n,names))
 reject('native_VCL_bitmap_size',lambda:contracts.metadata(c,corrupt(n,bn-40,(64).to_bytes(4,'little')),names))
 reject('native_graphic_size',lambda:contracts.metadata(c,corrupt(n,gn-40,(44).to_bytes(4,'little')),names))
 reject('native_bitmap_parent',lambda:contracts.metadata(c,corrupt(n,bn-36,bytes(4)),names))
 reject('native_scanline_wrapper',lambda:contracts.runtime_spans(c,corrupt(n,0x891620,b'\x90'),names,entries,rows,bindings))
 reject('source_virtual_get_width',lambda:contracts.runtime_spans(corrupt(c,bc+0x2c,(names['Graphics.TBitmap.Create']).to_bytes(4,'little')),n,names,entries,rows,bindings))
 target=contracts.u32(n,bn+0x34);reject('native_virtual_set_height_opcode',lambda:contracts.runtime_spans(c,corrupt(n,target,b'\x90'),names,entries,rows,bindings))
 reject('native_bitmap_constructor_opcode',lambda:contracts.runtime_spans(c,corrupt(n,0x437030,b'\x90'),names,entries,rows,bindings))
 return checks

def source_edit_negative(out,cfg,rows,c):
 q=rows[0];source=out/'src/C3BitmapExchange.pas';original=source.read_bytes();needle=b'Dest^[K+3]:=Src^[K+3];';assert original.count(needle)==1
 try:
  source.write_bytes(original.replace(needle,b'Dest^[K+3]:=Src^[K+0];'));changed=build.carrier_compile.compile_carrier(out,cfg)
  try:replay_link(image_bytes(changed,q['compiled_va'],q['size']),q['compiled_va'],changed,q['va'],link_proof(q),True)
  except ValueError as error:assert any(marker in str(error)for marker in ['edited_instruction_boundaries_changed','incomplete_decode'])
  else:raise AssertionError('Zero-displacement edit changed layout but was accepted')
 finally:source.write_bytes(original)
 restored=build.carrier_compile.compile_carrier(out,cfg);assert replay_link(image_bytes(restored,q['compiled_va'],q['size']),q['compiled_va'],restored,q['va'],link_proof(q))==bytes.fromhex(q['native'])
 return [{'case':'actual_zero_displacement_layout_change','rejected':True,'positive_control_restored':True}]

def fixture(out,cfg):
 cfg=copy.deepcopy(cfg);cfg.update(entry_point='ExchangeChecks.dpr',output_image='ExchangeChecks.exe');build.carrier_compile.compile_carrier(out,cfg)
 result=subprocess.run([str(out/'src/build/ExchangeChecks.exe')],capture_output=True,text=True,timeout=90)
 assert result.returncode==0 and result.stdout.strip()=='checks '+str(CHECKS),result.stdout+result.stderr
 return {'checks':CHECKS,'scope':'Owned actual VCL DIB fixtures cover9 widths/5 heights with new and supplied destination bitmaps, independent BGRA/vertical/alpha expectations and unchanged source RGBA, native-offset20 sentinel, an actual memory BMP save/load RGB roundtrip, empty input, and faults at each scanline for new/provided destinations with explicit fixture cleanup of the native leaked-on-error new bitmap. No game/renderer or arbitrary asset corpus claim.'}

def sources():
 files=[p for p in (D/'recovered'/UNIT).iterdir()if p.suffix in ['.pas','.dpr','.inc']]
 files+=[D/'recovered/pascal-bitmap-cpu/C3BitmapCpu.pas'];return {p.relative_to(D/'recovered').as_posix():sha(p.read_bytes())for p in sorted(files)}

def inputs():
 paths=[x.name for x in EXP.glob('*.py')]+['edit-demo.json']
 paths+=['../save-replay-38/carrier_compile.py','../save-replay-18/metadata_contract.py','../save-replay-01/runtime_identity.py']
 paths+=['../../toolchain/c3/'+s for s in ['address_link.py','graph_link.py','recovery_seh.py','seh_supplement.py','fixed_image.py','fixed_image_save_closure.py','ghidra_rpc_pilot.py','rtl_catalog.py','library_batch.py']]
 paths+=['../../reference/'+s for s in ['native_ranges.json','library_matches.json','delphi_metadata.json']]
 return {p:sha((EXP/p).read_bytes())for p in sorted(paths)}

def execution_guards():
 result=[]
 for name in ['build.py','verify.py','edit_demo.py']:
  run=subprocess.run([sys.executable,'-O',str(EXP/name)],capture_output=True,text=True,timeout=20)
  assert run.returncode!=0 and 'Bitmap45 requires enabled assertions'in run.stderr
  result.append({'script':name,'Python_optimized_execution_rejected':True})
 return result

def produce():
 r,c,n,index,names,bindings,out,cfg,entries=build.run();rows=prepare(r,c,n,index,names)
 edit=json.loads((EXP/'edit-demo.json').read_bytes())if(EXP/'edit-demo.json').exists()else None
 r.update(schema=1,module='bitmap-exchange-45',accepted_count=COUNT,full_native_bytes=NATIVE,indexed_bytes=INDEXED,outside_index_bytes=0,sources=sources(),metadata=contracts.metadata(c,n,names),runtime_spans=contracts.runtime_spans(c,n,names,entries,rows,bindings),negative_checks=negatives(c,n,rows,names,bindings,entries)+source_edit_negative(out,cfg,rows,c),fixture=fixture(out,cfg),execution_guards=execution_guards(),source_edit_demonstration=edit)
 return r,n

def layer_functions(r,n):
 return [{'name':q['name'],'map_symbol':q['map_symbol'],'unit':q['map_symbol'].split('.')[0],'va':q['va'],'size':q['size'],'indexed_bytes':q['indexed_bytes'],'file_offset':n.get_offset_from_rva(q['va']-n.OPTIONAL_HEADER.ImageBase),'baseline_sha256':q['native_sha256'],'instructions':len(q['instruction_sizes']),'link_proof':link_proof(q)}for q in r['functions']]

def installed(r,n):
 manifest=json.loads((D/'recovered/project.json').read_bytes());layer,=[q for q in manifest['pascal_layers']if q.get('module')=='bitmap-exchange-45']
 assert layer['functions']==layer_functions(r,n)and layer['origin']=='recovered_pascal'
 assert layer['source_directory']==UNIT and layer['entry_point']=='ExchangeProbe.dpr'and layer['output_image']=='ExchangeProbe.dll'
 assert layer['compiler_profile']==build.carrier_compile.PROFILE and layer.get('unit_directories',[])==['pascal-bitmap-cpu']
 assert layer['sources']==[{'path':p,'sha256':h}for p,h in sorted(r['sources'].items())]
 return {'layers':1,'functions':COUNT,'scope':'Only one complete bitmap export body installed; source metadata, boundary models, hooks, carrier startup and fixtures excluded.'}

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--draft',action='store_true');ap.add_argument('--freeze',action='store_true');a=ap.parse_args()
 if not(a.draft or a.freeze):assert json.loads((EXP/'inputs-sha256.json').read_bytes())==inputs()
 r,n=produce()
 if a.draft:(ROOT/'.local/proof45-draft.json').write_bytes(encoded(r));return
 assert r['source_edit_demonstration']is not None;r['production_installation']=installed(r,n)
 if a.freeze:(EXP/'proof.json').write_bytes(encoded(r));(EXP/'inputs-sha256.json').write_bytes(encoded(inputs()))
 else:assert json.loads((EXP/'proof.json').read_bytes())==json.loads(encoded(r))
 print(json.dumps({k:r[k]for k in ['accepted_count','full_native_bytes','indexed_bytes','outside_index_bytes']},indent=2))
if __name__=='__main__':main()
