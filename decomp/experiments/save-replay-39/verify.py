"""Fresh exact group bodies, layouts, ABI, CPU fixtures and strict replays."""
import argparse,copy,json,subprocess,sys
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sys.path.insert(0,str(EXP));import build
sys.path.insert(0,str(EXP));import contracts,closure_audit
from address_link import sha,image_bytes,load_pe,replay_link
UNIT='pascal-group-streams';COUNT=2;NATIVE=4152;INDEXED=4124
encoded=lambda x:(json.dumps(x,indent=2,sort_keys=True,default=vars)+'\n').encode()

def link_proof(q):
 return {k:q[k]for k in ['compiled_va','size','compiled_sha256','native_sha256','instruction_sizes','patches','compiled_finally_handlers']}|{'schema':1,'native_va':q['va']}

def prepare(r,c,n,index,names):
 rows=r['functions'];assert len(rows)==2 and all(q['status']=='MATCH'for q in rows)
 for q in rows:
  code=bytes.fromhex(q['code']);raw=bytes.fromhex(q['native']);assert len(code)==len(raw)==q['size']
  q.update(map_symbol=q['symbol'],name=q['symbol'].split('.',1)[1],status='full_pascal_exact',compiled_sha256=sha(code),native_sha256=sha(raw),instruction_sizes=[x.size for x in build.p.decode(code,q['compiled_va'])],compiled_finally_handlers=[names['System.@HandleFinally']])
  chunks=index['ranges'][str(q['va'])]['chunks'];assert all(q['va']<=x['start']<x['end']<=q['va']+q['size']for x in chunks)
  q.update(native_chunks=chunks,indexed_bytes=sum(x['end']-x['start']for x in chunks));q['outside_index_bytes']=q['size']-q['indexed_bytes']
  for key,other in index['ranges'].items():
   if int(key)!=q['va']:assert not any(x['start']<q['va']+q['size']and q['va']<x['end']for x in other['chunks'])
  assert replay_link(code,q['compiled_va'],c,q['va'],link_proof(q))==raw
 assert sum(q['size']for q in rows)==NATIVE and sum(q['indexed_bytes']for q in rows)==INDEXED
 return rows

def negatives(c,n,rows,names):
 result=[]
 def reject(label,fn):
  try:fn()
  except(ValueError,AssertionError,StopIteration):result.append({'case':label,'rejected':True})
  else:raise AssertionError('Invalid evidence accepted: '+label)
 def corrupt(pe,at,data):
  raw=bytearray(pe.__data__);off=pe.get_offset_from_rva(at-pe.OPTIONAL_HEADER.ImageBase);raw[off:off+len(data)]=data;return load_pe(bytes(raw))
 for q in rows:
  code=bytes.fromhex(q['code']);at=q['compiled_va'];proof=link_proof(q)
  reject('truncated_%08X'%q['va'],lambda:replay_link(code[:-1],at,c,q['va'],proof))
  bad=copy.deepcopy(proof);bad['patches'][0]['native_field_hex']='00'*bad['patches'][0]['width']
  reject('binding_%08X'%q['va'],lambda:replay_link(code,at,c,q['va'],bad))
  for label,offset in [('SEH_registration',code.index(bytes.fromhex('64ff30'))),('SEH_unlink',code.index(bytes.fromhex('648910'))),('final_RET',len(code)-1)]:
   changed=corrupt(c,at+offset,b'\x90');payload=image_bytes(changed,at,len(code))
   reject(label+'_%08X'%q['va'],lambda:replay_link(payload,at,changed,q['va'],proof,True))
 group,=contracts.vmt.vmts(c,'TGroup');native=0x7af634
 reject('source_group_size',lambda:contracts.metadata(corrupt(c,group-40,(428).to_bytes(4,'little')),n,names))
 init=contracts.u32(n,native-64)
 reject('native_group_managed_field',lambda:contracts.metadata(c,corrupt(n,init+14,(16).to_bytes(4,'little')),names))
 slot=names['C3GroupStreams.NativeMemberClassRef']
 reject('source_member_class_slot',lambda:contracts.metadata(corrupt(c,slot,(contracts.u32(c,slot)+4).to_bytes(4,'little')),n,names))
 reject('native_member_class_slot',lambda:contracts.metadata(c,corrupt(n,0x7c3160,(0x7c31b0).to_bytes(4,'little')),names))
 holder=names['C3GroupGlobals.ImportClock']
 reject('clock_import_target',lambda:contracts.metadata(corrupt(c,holder,(names['C3GroupGlobals.Clock']+1).to_bytes(4,'little')),n,names))
 cell=contracts.u32(n,0x8fc414)
 reject('clock_initial_pointer',lambda:contracts.metadata(c,corrupt(n,cell,b'\x01'),names))
 return result

def fixture(out,cfg):
 cfg=copy.deepcopy(cfg);cfg.update(entry_point='GroupChecks.dpr',output_image='GroupChecks.exe');build.carrier_compile.compile_carrier(out,cfg)
 t=subprocess.run([str(out/'src/build/GroupChecks.exe')],capture_output=True,text=True,timeout=45)
 assert t.returncode==0 and t.stdout.strip()=='checks 385',t.stdout+t.stderr
 return {'checks':385,'scope':'Owned CPU group and child-service models: versions0..7, name/ID references, missing/wrong-class IDs, record stride, value order, clock rebasing, post-load callback, nil gates and propagated partial read/write errors. Native children, natural game files and engine lifecycle are not executed.'}

def layer_functions(r,n):
 return [{'name':q['name'],'map_symbol':q['map_symbol'],'unit':'C3GroupStreams','va':q['va'],'size':q['size'],'indexed_bytes':q['indexed_bytes'],'file_offset':n.get_offset_from_rva(q['va']-n.OPTIONAL_HEADER.ImageBase),'baseline_sha256':q['native_sha256'],'instructions':len(q['instruction_sizes']),'link_proof':link_proof(q)}for q in r['functions']]

def sources(chosen):
 paths=list(chosen.values())+list((D/'recovered'/UNIT).glob('*.dpr'))
 return {p.relative_to(D/'recovered').as_posix():sha(p.read_bytes())for p in sorted(paths)}

def inputs():
 paths=[x.name for x in EXP.glob('*.py')]+['native-bindings.json','closure-audit.json','edit-demo.json']
 paths+=['../save-replay-38/'+x for x in ['proof.json','inputs-sha256.json','carrier_compile.py','closure_audit.py','epoch.py']]
 paths+=['../save-replay-01/runtime_identity.py','../save-replay-13/scalar_result_bounds.py','../save-replay-18/metadata_contract.py']
 paths+=['../../toolchain/c3/'+x for x in ['address_link.py','graph_link.py','recovery_seh.py','seh_supplement.py','fixed_image.py','fixed_image_save_closure.py','ghidra_rpc_pilot.py','rtl_catalog.py','library_batch.py']]
 paths+=['../../reference/'+x for x in ['native_ranges.json','library_matches.json','delphi_metadata.json']]
 return {p:sha((EXP/p).read_bytes())for p in sorted(paths)}

def produce():
 r,c,n,index,names,bindings,out,cfg,entries,chosen=build.run();rows=prepare(r,c,n,index,names)
 spans=contracts.runtime_spans(c,n,names,entries,rows);audit=closure_audit.run(rows,r['binding_names'])
 edit=json.loads((EXP/'edit-demo.json').read_bytes())if(EXP/'edit-demo.json').exists()else None
 audit_ref={'report':'closure-audit.json','sha256':sha(encoded(audit)),'status':audit['status'],'decoded_roots':audit['decoded_roots'],'known_tail_remaining_functions':audit['known_tail_remaining']['functions'],'known_tail_remaining_indexed_bytes':audit['known_tail_remaining']['indexed_bytes']}
 r.update(schema=1,module='save-replay-39',accepted_count=COUNT,full_native_bytes=NATIVE,indexed_bytes=INDEXED,outside_index_bytes=28,sources=sources(chosen),metadata=contracts.metadata(c,n,names),runtime_spans=spans,retained_preimages=contracts.preimages(n,index,rows,names,bindings,spans),negative_checks=negatives(c,n,rows,names),fixture=fixture(out,cfg),closure_audit=audit_ref,source_edit_demonstration=edit)
 return r,n,audit

def installed(r,n):
 m=json.loads((D/'recovered/project.json').read_bytes());layer,=[x for x in m['pascal_layers']if x.get('module')=='save-replay-39-groups']
 assert layer['functions']==layer_functions(r,n)
 assert layer['origin']=='recovered_pascal'and layer['source_directory']==UNIT
 assert layer['entry_point']=='GroupProbe.dpr'and layer['output_image']=='GroupProbe.dll'
 assert layer['compiler_profile']==build.carrier_compile.PROFILE
 assert layer['unit_directories']==sorted({str(Path(x).parent).replace('\\','/')for x in r['sources']if Path(x).parent.as_posix()!=UNIT})
 assert layer['sources']==[{'path':p,'sha256':h}for p,h in sorted(r['sources'].items())]
 return {'layers':1,'functions':2,'scope':'Only the two proved Load/Save bodies installed. No source class metadata, startup, fixture or helper facade installed.'}

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--draft',action='store_true');ap.add_argument('--freeze',action='store_true');a=ap.parse_args()
 if not(a.draft or a.freeze):assert json.loads((EXP/'inputs-sha256.json').read_bytes())==inputs()
 r,n,audit=produce()
 if a.draft:
  (ROOT/'.local/proof39-draft.json').write_bytes(encoded(r));return
 assert r['source_edit_demonstration']is not None
 r['production_installation']=installed(r,n)
 if a.freeze:
  (EXP/'closure-audit.json').write_bytes(encoded(audit));(EXP/'proof.json').write_bytes(encoded(r));(EXP/'inputs-sha256.json').write_bytes(encoded(inputs()))
 else:
  assert json.loads((EXP/'closure-audit.json').read_bytes())==audit
  assert json.loads((EXP/'proof.json').read_bytes())==json.loads(encoded(r))
 print(json.dumps({k:r[k]for k in ['accepted_count','full_native_bytes','indexed_bytes','outside_index_bytes']},indent=2))
if __name__=='__main__':main()
