"""Fresh complete child-stream Pascal/MAP/CFG, ABI, fixtures and negative proofs."""
import argparse,copy,json,subprocess,sys
if sys.flags.optimize:raise RuntimeError('Child42 requires enabled assertions')
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sys.path.insert(0,str(EXP));import build
sys.path.insert(0,str(EXP));import contracts
from address_link import image_bytes,sha,load_pe,replay_link
UNIT='pascal-object-writer';COUNT=3;NATIVE=3370;INDEXED=3356;CHECKS=3860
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
 cv,=contracts.vmt.vmts(c,'TObjectWriter');reject('object_prefix_size',lambda:contracts.metadata(corrupt(c,cv-40,(440).to_bytes(4,'little')),n,names))
 reject('native_object_class_slot',lambda:contracts.metadata(c,corrupt(n,0x7c3160,bytes(4)),names))
 reject('native_object_full_size',lambda:contracts.metadata(c,corrupt(n,0x7c31ac-40,(428).to_bytes(4,'little')),names))
 collection,=contracts.vmt.vmts(c,'TCameraCollection');reject('collection_parent',lambda:contracts.metadata(corrupt(c,collection-36,(cv-76).to_bytes(4,'little')),n,names))
 slot=names['C3ObjectWriter.ImportReferenceTags'];reject('tag_import_pointer',lambda:contracts.metadata(corrupt(c,slot,bytes(4)),n,names))
 table=contracts.u32(n,0x8fc4f0);reject('native_tag_pointer',lambda:contracts.metadata(c,corrupt(n,table,bytes(4)),names))
 base,=contracts.vmt.vmts(c,'TCollection');init=contracts.u32(c,base-64);reject('inherited_collection_managed_offset',lambda:contracts.metadata(corrupt(c,init+14,(16).to_bytes(4,'little')),n,names))
 sel,=contracts.vmt.vmts(c,'TSelection');reject('selection_width',lambda:contracts.metadata(corrupt(c,sel-40,(36).to_bytes(4,'little')),n,names))
 return checks

def fixture(out,cfg):
 cfg=copy.deepcopy(cfg);cfg.update(entry_point='WriterChecks.dpr',output_image='WriterChecks.exe');build.carrier_compile.compile_carrier(out,cfg)
 result=subprocess.run([str(out/'src/build/WriterChecks.exe')],capture_output=True,text=True,timeout=45)
 assert result.returncode==0 and result.stdout.strip()=='checks '+str(CHECKS),result.stdout+result.stderr
 return {'checks':CHECKS,'scope':'Owned CPU fixtures execute all three methods: real TCollection storage and owning proxy cleanup with full Integer Fast values, nil/empty and faults at each I/O; an independent typed decoder checks six reference forms, Double delta, model slot/selector gates, initialized absent-state defaults, all19 state getters, conditional children/cache/decal/render streams, two attachment blocks, nested object filtering and recursion, and propagated child/write exceptions. Retained services use explicit models. No native factory/lifetime or natural save/replay corpus claim.'}


def sources():
 files=list((D/'recovered'/UNIT).glob('*.pas'))+list((D/'recovered'/UNIT).glob('*.dpr'))+[D/'recovered/pascal-scene-state/C3StateWire.pas',D/'recovered/pascal-player-graph/C3GraphNames.pas']
 return {p.relative_to(D/'recovered').as_posix():sha(p.read_bytes())for p in sorted(files)}

def frontier(rows):
 path=EXP.parent/'save-replay-41/frontier.json';old=json.loads(path.read_bytes());own={q['va']for q in rows};remaining=[q for q in old['remaining_previously_named_children']if q['va']not in own]
 return {'schema':1,'baseline_git_commit':contracts.BASELINE,'previous_inventory_sha256':sha(path.read_bytes()),'new_complete_bodies':len(rows),'new_indexed_bytes':INDEXED,'remaining_previously_named_children':remaining,'remaining_previously_named_child_count':len(remaining),'remaining_previously_named_indexed_bytes':sum(q['indexed_bytes']for q in remaining),'known_original_tail':old['known_original_tail'],'status':'incomplete','limits':old['limits'],'new_dynamic_calls':[{'caller':q['va'],'site':i.address,'operand':i.op_str,'status':'receiver contract/fixture only; runtime target family remains native'}for q in rows for i in build.p.decode(bytes.fromhex(q['native']),q['va'])if i.mnemonic=='call'and i.operands[0].type!=2]}


def inputs():
 paths=[x.name for x in EXP.glob('*.py')]+['frontier.json','edit-demo.json','bindings.json']
 paths+=['../save-replay-38/carrier_compile.py','../save-replay-13/scalar_result_bounds.py','../save-replay-18/metadata_contract.py','../save-replay-01/runtime_identity.py','../save-replay-41/frontier.json']
 paths+=['../../toolchain/c3/'+s for s in ['camera_contract.py','address_link.py','graph_link.py','recovery_seh.py','seh_supplement.py','fixed_image.py','fixed_image_save_closure.py','ghidra_rpc_pilot.py','rtl_catalog.py','library_batch.py']]
 paths+=['../../reference/'+s for s in ['native_ranges.json','library_matches.json','delphi_metadata.json']]
 return {p:sha((EXP/p).read_bytes())for p in sorted(paths)}

def execution_guards():
 result=[]
 for name in ['build.py','verify.py','edit_demo.py']:
  run=subprocess.run([sys.executable,'-O',str(EXP/name)],capture_output=True,text=True,timeout=20)
  assert run.returncode!=0 and 'Child42 requires enabled assertions'in run.stderr
  result.append({'script':name,'Python_optimized_execution_rejected':True})
 return result

def fresh_camera_contract():
 import camera_contract
 report=camera_contract.verify(D/'recovered',ROOT/'.local/camera-contract42-fresh.json')
 assert report['status']=='passed'and report['layout']['checks']==105
 # The complete fresh inventory (including current source/native ownership) is
 # kept in the ignored report. Freeze ABI/call-site declarations, not the live
 # classification that legitimately changes when another source body is added.
 stable={k:report[k]for k in ['native_sha256','sources','layout','script_api','ownership','runtime_tested','claim']}
 stable['declared_layers']=[{'unit':q['unit'],'installed_functions':q['installed_functions'],'bindings':[{k:v for k,v in b.items()if k not in ['kind','installed']}for b in q['bindings']]}for q in report['layers']]
 stable['full_live_inventory_report']='.local/camera-contract42-fresh.json'
 return stable


def produce():
 r,c,n,index,names,bindings,out,cfg,entries=build.run();rows=prepare(r,c,n,index,names)
 spans=contracts.runtime_spans(c,n,names,entries,rows,bindings);audit=frontier(rows)
 r['execution_guards']=execution_guards()
 edit=json.loads((EXP/'edit-demo.json').read_bytes())if(EXP/'edit-demo.json').exists()else None
 r['fresh_camera_contract']=fresh_camera_contract()
 r.update(schema=1,module='save-replay-42',accepted_count=COUNT,full_native_bytes=NATIVE,indexed_bytes=INDEXED,outside_index_bytes=NATIVE-INDEXED,sources=sources(),metadata=contracts.metadata(c,n,names),runtime_spans=spans,retained_preimages=contracts.preimages(n,index,rows,names,bindings,spans),negative_checks=negatives(c,n,rows,names,bindings),fixture=fixture(out,cfg),frontier={'report':'frontier.json','sha256':sha(encoded(audit)),'status':'incomplete','remaining_previously_named_child_count':audit['remaining_previously_named_child_count']},source_edit_demonstration=edit)
 return r,n,audit

def layer_functions(r,n):
 return [{'name':q['name'],'map_symbol':q['map_symbol'],'unit':q['map_symbol'].split('.')[0],'va':q['va'],'size':q['size'],'indexed_bytes':q['indexed_bytes'],'file_offset':n.get_offset_from_rva(q['va']-n.OPTIONAL_HEADER.ImageBase),'baseline_sha256':q['native_sha256'],'instructions':len(q['instruction_sizes']),'link_proof':link_proof(q)}for q in r['functions']]

def installed(r,n):
 manifest=json.loads((D/'recovered/project.json').read_bytes());layer,=[q for q in manifest['pascal_layers']if q.get('module')=='save-replay-42-object-writer']
 assert layer['functions']==layer_functions(r,n)and layer['origin']=='recovered_pascal'
 assert layer['source_directory']==UNIT and layer['entry_point']=='WriterProbe.dpr'and layer['output_image']=='WriterProbe.dll'
 assert layer['compiler_profile']==build.carrier_compile.PROFILE and layer['unit_directories']==['pascal-scene-state','pascal-player-graph']
 assert layer['sources']==[{'path':p,'sha256':h}for p,h in sorted(r['sources'].items())]
 return {'layers':1,'functions':COUNT,'scope':'Only three complete method bodies installed; source metadata, helpers, hooks, carrier startup and fixture code excluded.'}

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--draft',action='store_true');ap.add_argument('--freeze',action='store_true');a=ap.parse_args()
 if not(a.draft or a.freeze):assert json.loads((EXP/'inputs-sha256.json').read_bytes())==inputs()
 r,n,audit=produce()
 if a.draft:(ROOT/'.local/proof42-draft.json').write_bytes(encoded(r));(ROOT/'.local/frontier42-draft.json').write_bytes(encoded(audit));return
 assert r['source_edit_demonstration']is not None;r['production_installation']=installed(r,n)
 if a.freeze:
  (EXP/'frontier.json').write_bytes(encoded(audit));(EXP/'proof.json').write_bytes(encoded(r));(EXP/'inputs-sha256.json').write_bytes(encoded(inputs()))
 else:assert json.loads((EXP/'frontier.json').read_bytes())==audit and json.loads((EXP/'proof.json').read_bytes())==json.loads(encoded(r))
 print(json.dumps({k:r[k]for k in ['accepted_count','full_native_bytes','indexed_bytes','outside_index_bytes']},indent=2))
if __name__=='__main__':main()
