"""Fresh complete child-stream Pascal/MAP/CFG, ABI, fixtures and negative proofs."""
import argparse,copy,json,subprocess,sys
if sys.flags.optimize:raise RuntimeError('Child40 requires enabled assertions')
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sys.path.insert(0,str(EXP));import build
sys.path.insert(0,str(EXP));import contracts
from address_link import image_bytes,sha,load_pe,replay_link
UNIT='pascal-child-streams';COUNT=16;NATIVE=3433;INDEXED=3391;CHECKS=4414
encoded=lambda x:(json.dumps(x,indent=2,sort_keys=True,default=vars)+'\n').encode()

def link_proof(q):
 return {k:q[k]for k in ['compiled_va','size','compiled_sha256','native_sha256','instruction_sizes','patches','compiled_finally_handlers']}|{'schema':1,'native_va':q['va']}

def prepare(r,c,n,index,names):
 rows=r['functions'];assert len(rows)==COUNT and all(q['status']=='MATCH'for q in rows)
 for q in rows:
  code=bytes.fromhex(q['code']);raw=bytes.fromhex(q['native']);assert len(code)==len(raw)==q['size']
  q.update(map_symbol=q['symbol'],name=q['symbol'].split('.',1)[1],status='full_pascal_exact',compiled_sha256=sha(code),native_sha256=sha(raw),instruction_sizes=[i.size for i in build.p.decode(code,q['compiled_va'])],compiled_finally_handlers=[names['System.@HandleFinally']])
  chunks=index['ranges'][str(q['va'])]['chunks'];assert all(q['va']<=x['start']<x['end']<=q['va']+q['size']for x in chunks)
  q.update(native_chunks=chunks,indexed_bytes=sum(x['end']-x['start']for x in chunks));q['outside_index_bytes']=q['size']-q['indexed_bytes']
  for key,other in index['ranges'].items():
   if int(key)!=q['va']:assert not any(x['start']<q['va']+q['size']and q['va']<x['end']for x in other['chunks'])
  assert replay_link(code,q['compiled_va'],c,q['va'],link_proof(q))==raw
 assert sum(q['size']for q in rows)==NATIVE and sum(q['indexed_bytes']for q in rows)==INDEXED
 return rows

def negatives(c,n,rows,names,bindings):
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
  reject('opcode_native_exact_%08X'%q['va'],lambda:build.p.prove_body(image_bytes(first,at,len(code)),at,first,bytes.fromhex(q['native']),q['va'],n,bindings,spans=[],finally_handlers=(0x404d1c,)))
  last=corrupt(c,at+len(code)-1,b'\x90');reject('return_%08X'%q['va'],lambda:replay_link(image_bytes(last,at,len(code)),at,last,q['va'],proof,True))
  # Every body receives a negative binding test. A body with no address fields
  # must reject an injected foreign patch rather than omit this obligation.
  bad=copy.deepcopy(proof)
  if not bad['patches']:bad['patches']=[copy.deepcopy(next(p for row in rows for p in row['patches']))]
  bad['patches'][0]['native_field_hex']='00'*bad['patches'][0]['width']
  reject('binding_%08X'%q['va'],lambda:replay_link(code,at,c,q['va'],bad))
  if code.startswith(bytes.fromhex('558bec')):
   for label,sig in [('SEH_registration','64ff30'),('SEH_unlink','648910')]:
    offset=code.index(bytes.fromhex(sig));changed=corrupt(c,at+offset,b'\x90');reject(label+'_%08X'%q['va'],lambda:replay_link(image_bytes(changed,at,len(code)),at,changed,q['va'],proof,True))
 slot=names['C3ChildStreams.MemberRowsTypeSlot'];info=contracts.u32(c,slot);length=image_bytes(c,info+1,1)[0];size=info+2+length
 reject('array_element_width',lambda:contracts.metadata(corrupt(c,size,(8).to_bytes(4,'little')),n,names))
 reject('array_missing_row_descriptor',lambda:contracts.metadata(corrupt(c,size+4,bytes(4)),n,names))
 native=contracts.u32(n,0x7c0358);length=image_bytes(n,native+1,1)[0]
 reject('native_array_wrong_width',lambda:contracts.metadata(c,corrupt(n,native+2+length,(8).to_bytes(4,'little')),names))
 cv,=contracts.vmt.vmts(c,'TExtraItem');reject('extra_prefix_size',lambda:contracts.metadata(corrupt(c,cv-40,(160).to_bytes(4,'little')),n,names))
 init=contracts.u32(c,cv-64);reject('extra_managed_name_offset',lambda:contracts.metadata(corrupt(c,init+14,(8).to_bytes(4,'little')),n,names))
 return checks

def fixture(out,cfg):
 cfg=copy.deepcopy(cfg);cfg.update(entry_point='ChildChecks.dpr',output_image='ChildChecks.exe');build.carrier_compile.compile_carrier(out,cfg)
 result=subprocess.run([str(out/'src/build/ChildChecks.exe')],capture_output=True,text=True,timeout=45)
 assert result.returncode==0 and result.stdout.strip()=='checks '+str(CHECKS),result.stdout+result.stderr
 return {'checks':CHECKS,'scope':'Owned CPU fixtures execute all sixteen methods: fixed wire field order, 256 axis-set combinations preserving unspecified bits, reference-ID rows, Boolean grids, star scalar block, binary and extra-item child callbacks, track strings/reserved bytes, water coordinate order, empty/nil gates and propagated partial I/O exceptions. String helpers and unrecovered services use explicit fixture models. No native factory/lifetime, natural game corpus or rendered behavior claim.'}

def sources():
 files=list((D/'recovered'/UNIT).glob('*.pas'))+list((D/'recovered'/UNIT).glob('*.dpr'))+[D/'recovered/pascal-scene-state/C3StateWire.pas']
 return {p.relative_to(D/'recovered').as_posix():sha(p.read_bytes())for p in sorted(files)}

def frontier(rows):
 path=EXP.parent/'save-replay-39/closure-audit.json';old=json.loads(path.read_bytes());own={q['va']for q in rows};remaining=[q for q in old['retained_direct_serializers']if q['va']not in own]
 return {'schema':1,'baseline_git_commit':contracts.BASELINE,'previous_inventory_sha256':sha(path.read_bytes()),'new_complete_bodies':len(rows),'new_indexed_bytes':INDEXED,'remaining_previously_named_children':remaining,'remaining_previously_named_child_count':len(remaining),'remaining_previously_named_indexed_bytes':sum(q['indexed_bytes']for q in remaining),'known_original_tail':old['known_tail_remaining'],'status':'incomplete','limits':old['limits'],'new_dynamic_calls':[{'caller':q['va'],'site':i.address,'operand':i.op_str,'status':'receiver contract/fixture only; runtime target family remains native'}for q in rows for i in build.p.decode(bytes.fromhex(q['native']),q['va'])if i.mnemonic=='call'and i.operands[0].type!=2]}

def inputs():
 paths=[x.name for x in EXP.glob('*.py')]+['frontier.json','edit-demo.json']
 paths+=['../save-replay-38/carrier_compile.py','../save-replay-13/scalar_result_bounds.py','../save-replay-18/metadata_contract.py','../save-replay-01/runtime_identity.py','../save-replay-39/closure-audit.json']
 paths+=['../../toolchain/c3/'+s for s in ['address_link.py','graph_link.py','recovery_seh.py','seh_supplement.py','fixed_image.py','fixed_image_save_closure.py','ghidra_rpc_pilot.py','rtl_catalog.py','library_batch.py']]
 paths+=['../../reference/'+s for s in ['native_ranges.json','library_matches.json','delphi_metadata.json']]
 return {p:sha((EXP/p).read_bytes())for p in sorted(paths)}

def execution_guards():
 result=[]
 for name in ['build.py','verify.py','edit_demo.py']:
  run=subprocess.run([sys.executable,'-O',str(EXP/name)],capture_output=True,text=True,timeout=20)
  assert run.returncode!=0 and 'Child40 requires enabled assertions'in run.stderr
  result.append({'script':name,'Python_optimized_execution_rejected':True})
 return result

def produce():
 r,c,n,index,names,bindings,out,cfg,entries=build.run();rows=prepare(r,c,n,index,names)
 spans=contracts.runtime_spans(c,n,names,entries,rows,bindings);audit=frontier(rows)
 r['execution_guards']=execution_guards()
 edit=json.loads((EXP/'edit-demo.json').read_bytes())if(EXP/'edit-demo.json').exists()else None
 r.update(schema=1,module='save-replay-40',accepted_count=COUNT,full_native_bytes=NATIVE,indexed_bytes=INDEXED,outside_index_bytes=NATIVE-INDEXED,sources=sources(),metadata=contracts.metadata(c,n,names),runtime_spans=spans,retained_preimages=contracts.preimages(n,index,rows,names,bindings,spans),negative_checks=negatives(c,n,rows,names,bindings),fixture=fixture(out,cfg),frontier={'report':'frontier.json','sha256':sha(encoded(audit)),'status':'incomplete','remaining_previously_named_child_count':audit['remaining_previously_named_child_count']},source_edit_demonstration=edit)
 return r,n,audit

def layer_functions(r,n):
 return [{'name':q['name'],'map_symbol':q['map_symbol'],'unit':q['map_symbol'].split('.')[0],'va':q['va'],'size':q['size'],'indexed_bytes':q['indexed_bytes'],'file_offset':n.get_offset_from_rva(q['va']-n.OPTIONAL_HEADER.ImageBase),'baseline_sha256':q['native_sha256'],'instructions':len(q['instruction_sizes']),'link_proof':link_proof(q)}for q in r['functions']]

def installed(r,n):
 manifest=json.loads((D/'recovered/project.json').read_bytes());layer,=[q for q in manifest['pascal_layers']if q.get('module')=='save-replay-40-child-streams']
 assert layer['functions']==layer_functions(r,n)and layer['origin']=='recovered_pascal'
 assert layer['source_directory']==UNIT and layer['entry_point']=='ChildProbe.dpr'and layer['output_image']=='ChildProbe.dll'
 assert layer['compiler_profile']==build.carrier_compile.PROFILE and layer['unit_directories']==['pascal-scene-state']
 assert layer['sources']==[{'path':p,'sha256':h}for p,h in sorted(r['sources'].items())]
 return {'layers':1,'functions':COUNT,'scope':'Only sixteen complete method bodies installed; source metadata, helpers, hooks, carrier startup and fixture code excluded.'}

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--draft',action='store_true');ap.add_argument('--freeze',action='store_true');a=ap.parse_args()
 if not(a.draft or a.freeze):assert json.loads((EXP/'inputs-sha256.json').read_bytes())==inputs()
 r,n,audit=produce()
 if a.draft:(ROOT/'.local/proof40-draft.json').write_bytes(encoded(r));(ROOT/'.local/frontier40-draft.json').write_bytes(encoded(audit));return
 assert r['source_edit_demonstration']is not None;r['production_installation']=installed(r,n)
 if a.freeze:
  (EXP/'frontier.json').write_bytes(encoded(audit));(EXP/'proof.json').write_bytes(encoded(r));(EXP/'inputs-sha256.json').write_bytes(encoded(inputs()))
 else:assert json.loads((EXP/'frontier.json').read_bytes())==audit and json.loads((EXP/'proof.json').read_bytes())==json.loads(encoded(r))
 print(json.dumps({k:r[k]for k in ['accepted_count','full_native_bytes','indexed_bytes','outside_index_bytes']},indent=2))
if __name__=='__main__':main()
