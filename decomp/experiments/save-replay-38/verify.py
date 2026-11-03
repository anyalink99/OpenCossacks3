"""Fresh complete body, runtime, SEH, factory metadata and owned CPU evidence."""
import argparse,copy,importlib.util,inspect,json,subprocess,sys
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sys.path.insert(0,str(EXP));import build,contracts,empty_except,managed_constructor_bounds as ctor
from address_link import sha,image_bytes,load_pe,replay_link
from carrier_compile import compile_pascal
import d7_case_link
UNIT='pascal-save-closure';COUNT=13;NATIVE=3491;INDEXED=3391
encoded=lambda value:(json.dumps(value,indent=2,sort_keys=True,default=vars)+'\n').encode()

def link_proof(row):
 keys=['compiled_va','size','compiled_sha256','native_sha256','instruction_sizes','patches','compiled_finally_handlers']
 result={k:row[k]for k in keys}|{'schema':1,'native_va':row['va']}
 if row.get('cfg_profile')==empty_except.PROFILE:
  result.update(cfg_profile=empty_except.PROFILE,compiled_runtimes=row['compiled_runtimes'],native_runtimes=row['native_runtimes'],runtime_native_spans=row['runtime_native_spans'])
 elif row.get('cfg_profile')==ctor.PROFILE:
  result.update(cfg_profile=ctor.PROFILE,constructor_runtime_spans=row['constructor_runtime_spans'])
 elif row.get('cfg_profile')==d7_case_link.PROFILE:
  result.update(cfg_profile=d7_case_link.PROFILE,compiled_case_shape=row['graph'],native_case_shape=row['native_graph'])
 return result

def replay(code,row,c,n,proof=None,allow=False):
 proof=link_proof(row)if proof is None else proof
 profile=proof.get('cfg_profile')
 if profile==empty_except.PROFILE:return empty_except.replay(code,row['compiled_va'],c,row['va'],proof,n,allow)
 if profile==ctor.PROFILE:return ctor.replay(code,row['compiled_va'],c,row['va'],proof,n,allow)
 if profile==d7_case_link.PROFILE:return d7_case_link.replay(code,row['compiled_va'],c,row['va'],proof,allow)
 return replay_link(code,row['compiled_va'],c,row['va'],proof,allow)

def sources():
 # The dependency resolver is run by build.run before this function.
 paths=json.loads((ROOT/'.local/dependencies38.json').read_bytes())
 paths+=[str(p.relative_to(D/'recovered'))for p in(D/'recovered'/UNIT).glob('*.dpr')]
 return {Path(x).as_posix():sha((D/'recovered'/x).read_bytes())for x in sorted(paths)}

def inputs():
 paths=[p.name for p in EXP.iterdir()if p.suffix=='.py']+['targets.json','native-bindings.json','remaining-scope.json','closure-audit.json','edit-demo.json']
 paths+=['../save-replay-37/'+x for x in ['proof.json','inputs-sha256.json','remaining-scope.json']]
 paths+=['../save-replay-01/runtime_identity.py','../save-replay-13/scalar_result_bounds.py','../save-replay-18/metadata_contract.py']
 paths+=['../../toolchain/c3/'+x for x in ['address_link.py','graph_link.py','recovery_seh.py','seh_supplement.py','fixed_image.py','fixed_image_cases.py','fixed_image_case_finally.py','fixed_image_save_closure.py','d7_case_link.py','ghidra_rpc_pilot.py']]
 paths+=['../../decomp.py']
 paths+=['../../reference/'+x for x in ['native_ranges.json','library_matches.json','delphi_metadata.json']]
 return {p:sha((EXP/p).read_bytes())for p in sorted(paths)}

def prepare(r,c,n,index,names,entries):
 rows=r['functions'];assert len(rows)==COUNT and all(q['status']=='proved'for q in rows)
 spans=contracts.runtime_spans(c,n,names,entries)
 for q in rows:
  code=bytes.fromhex(q['code']);raw=bytes.fromhex(q['native']);assert len(code)==len(raw)==q['size']
  ins=[size for off,size in q['graph']['instructions']]if q.get('cfg_profile')==d7_case_link.PROFILE else[i.size for i in build.p.decode(code,q['compiled_va'])]
  q.update(name=q['map_symbol'].split('.',1)[1],carrier='closure',status='full_pascal_exact',compiled_sha256=sha(code),native_sha256=sha(raw),instruction_sizes=ins,compiled_finally_handlers=[names['System.@HandleFinally']])
  chunks=index['ranges'][str(q['va'])]['chunks'];assert all(q['va']<=x['start']<x['end']<=q['va']+q['size']for x in chunks)
  q.update(native_chunks=chunks,indexed_bytes=sum(x['end']-x['start']for x in chunks));q['outside_index_bytes']=q['size']-q['indexed_bytes']
  for key,other in index['ranges'].items():
   if int(key)!=q['va']:assert not any(x['start']<q['va']+q['size']and q['va']<x['end']for x in other['chunks'])
  if q['va']==0x78e4c0:
   q['cfg_profile']=ctor.PROFILE;q['constructor_runtime_spans']=[s for s in spans if s['symbol']in ['System.@ClassCreate','System.@AfterConstruction','System.@HandleFinally']]
  if q.get('cfg_profile')==empty_except.PROFILE:
   byname={'System.@HandleAnyException':'any_except','System.@DoneExcept':'done_except'}
   q['runtime_native_spans']=[{'role':byname[s['symbol']],'va':s['native_va'],'size':s['size'],'sha256':s['native_sha256']}for s in spans if s['symbol']in byname]
  assert replay(code,q,c,n)==raw
 assert sum(q['size']for q in rows)==NATIVE and sum(q['indexed_bytes']for q in rows)==INDEXED
 return rows,spans

def negatives(c,n,rows,names):
 result=[]
 def reject(label,call):
  try:call()
  except(ValueError,AssertionError,StopIteration):result.append({'case':label,'rejected':True})
  else:raise AssertionError('Invalid evidence accepted: '+label)
 def corrupt(pe,at,data):
  raw=bytearray(pe.__data__);off=pe.get_offset_from_rva(at-pe.OPTIONAL_HEADER.ImageBase);raw[off:off+len(data)]=data;return load_pe(bytes(raw))
 for q in rows:
  code=bytes.fromhex(q['code']);at=q['compiled_va']
  reject('truncated_%08X'%q['va'],lambda q=q,code=code:replay(code[:-1],q,c,n))
  proof=link_proof(q);bad=copy.deepcopy(proof);bad['patches'][0]['native_field_hex']='00'*bad['patches'][0]['width']
  reject('bad_binding_%08X'%q['va'],lambda q=q,code=code,bad=bad:replay(code,q,c,n,bad))
  if q.get('cfg_profile')==empty_except.PROFILE:
   shape=q['graph']
   for label,at2 in [('registration',shape['registration']),('dispatch',shape['handler']),('normal_unlink',shape['normal_unlink']),('done_except',shape['done_except'])]:
    changed=corrupt(c,at2,b'\x90');payload=image_bytes(changed,at,len(code))
    reject('except_'+label+'_%08X'%q['va'],lambda q=q,changed=changed,payload=payload:replay(payload,q,changed,n,allow=True))
   for span in q['runtime_native_spans']:
    changed=corrupt(n,span['va'],bytes([image_bytes(n,span['va'],1)[0]^1]))
    reject('runtime_'+span['role']+'_%08X'%q['va'],lambda q=q,changed=changed,code=code:replay(code,q,c,changed,allow=True))
  if q.get('cfg_profile')==ctor.PROFILE:
   for label,offset in [('allocation',8),('managed_zero',3),('constructor_FS_unlink',code.index(bytes.fromhex('648f0500000000'))),('final_RET',len(code)-1)]:
    changed=corrupt(c,at+offset,b'\x90');payload=image_bytes(changed,at,len(code))
    reject(label,lambda q=q,changed=changed,payload=payload:replay(payload,q,changed,n,allow=True))
   for span in q['constructor_runtime_spans']:
    changed=corrupt(n,span['native_va'],bytes([image_bytes(n,span['native_va'],1)[0]^1]))
    reject(span['symbol'],lambda q=q,changed=changed,code=code:replay(code,q,c,changed,allow=True))
 import carrier_compile
 reject('changed_original_compile_function',lambda:carrier_compile.verify(inspect.getsource(carrier_compile.previous.compile_pascal)+'\n'))
 reject('carrier_optimization_flag_changed',lambda:carrier_compile.verify(carrier=inspect.getsource(carrier_compile.compile_carrier).replace("['-$C-']","['-$O-']")))
 reject('extra_carrier_range_flag',lambda:carrier_compile.verify(carrier=inspect.getsource(carrier_compile.compile_carrier).replace("flags[-1:-1] = ['-$C-']","flags[-1:-1] = ['-$C-', '-$R+']")))
 import fixed_image_save_closure as backend
 reject('unknown_carrier_profile',lambda:backend.compile_pascal(D/'recovered',{'compiler_profile':'unproved'}))
 owner=contracts.metadata(c,n,names)['owning_player'];cv=owner['compiled_vmt'];nv=owner['native_vmt']
 reject('owning_player_size',lambda:contracts.metadata(corrupt(c,cv-40,(124).to_bytes(4,'little')),n,names))
 init=contracts.u32(n,nv-64)
 reject('owning_player_GC_offset',lambda:contracts.metadata(c,corrupt(n,init+14,(16).to_bytes(4,'little')),names))
 holder=names['System.Import_AnsiString_Closure'];info=contracts.u32(c,holder);native_info=contracts.u32(n,0x401118)
 reject('compiled_open_array_element_kind',lambda:contracts.string_element(corrupt(c,info,b'\x09'),n,names))
 reject('native_open_array_element_name',lambda:contracts.string_element(c,corrupt(n,native_info+2,b'X'),names))
 reject('compiled_open_array_holder_pointer',lambda:contracts.string_element(corrupt(c,holder,(info+1).to_bytes(4,'little')),n,names))
 vector=contracts.u32(n,0x8fbd00);source_slot=names['C3ClosureGlobals.Import_EmptyPattern']
 reject('native_empty_vector_value',lambda:contracts.metadata(c,corrupt(n,vector,b'\x01'),names))
 reject('compiled_empty_vector_slot',lambda:contracts.metadata(corrupt(c,source_slot,(names['C3ClosureGlobals.EmptyPattern']+1).to_bytes(4,'little')),n,names))
 wrong=dict(names);wrong['C3ClosureGlobals.EmptyPattern']=source_slot
 reject('empty_vector_is_not_zero_initialized_BSS',lambda:contracts.metadata(c,n,wrong))
 return result

def fixture(out,cfg):
 cfg=copy.deepcopy(cfg);cfg.update(entry_point='ClosureChecks.dpr',output_image='ClosureChecks.exe');compile_pascal(out,cfg)
 t=subprocess.run([str(out/'src/build/ClosureChecks.exe')],capture_output=True,text=True,timeout=45);assert t.returncode==0,t.stdout+t.stderr
 assert t.stdout.strip()=='checks 397',t.stdout
 return {'checks':397,'scope':'Owned CPU fixtures execute all thirteen entries. Packet loading covers20 short-read limits, exact14-byte header/payload, completion/reset, negative length and caught read failure. Raw reads cover partial/complete/empty/rejected copies and cursor updates. Node loading covers nil, all/named/missing/filtered nodes. OSW sets cover golden bits, size gates and ensure failure; pattern retrieval covers invalid/count-zero/missing/existing/empty/nonempty shapes. Values cover golden bytes, absent owner globals, propagated writer/parser failures. OSW names cover root/child/grandchild and empty keys. Descriptor hits and native fallback failures, four deferred reference kinds/queue clearing, invalid group handles, player nil-save gate and constructor failure cleanup, water nil/success/model-failure paths are exercised. Explicit library/state/render stand-ins are not the engine. Successful player construction, nonempty player serialization, resolved native references and natural game/map/save/replay execution remain unverified.'}

def layer_functions(r,n):
 return [{'name':q['name'],'map_symbol':q['map_symbol'],'unit':q['map_symbol'].split('.')[0],'va':q['va'],'size':q['size'],'indexed_bytes':q['indexed_bytes'],'file_offset':n.get_offset_from_rva(q['va']-n.OPTIONAL_HEADER.ImageBase),'baseline_sha256':q['native_sha256'],'instructions':len(q['instruction_sizes']),'link_proof':link_proof(q)}for q in r['functions']]

def produce():
 r,c,n,index,names,bindings,out,cfg,entries=build.run();rows,spans=prepare(r,c,n,index,names,entries)
 backend=contracts.module('_closure_backend_compatibility38',EXP/'backend_compatibility.py')
 compatibility=backend.verify()
 import carrier_compile
 compatibility['carrier_compile']=carrier_compile.verify()
 audit=contracts.module('_closure_inventory38',EXP/'closure_audit.py').run(rows,r['binding_names'])
 assert json.loads((EXP/'closure-audit.json').read_bytes())==audit
 edit=json.loads((EXP/'edit-demo.json').read_bytes())
 result={'schema':1,'backend_compatibility':compatibility,'module':'save-replay-38','closure_audit':{'status':audit['status'],'decoded_roots':audit['decoded_roots'],'known_tail_remaining_functions':audit['known_tail_remaining']['functions'],'known_tail_remaining_indexed_bytes':audit['known_tail_remaining']['indexed_bytes'],'report':'closure-audit.json','sha256':sha((EXP/'closure-audit.json').read_bytes())},'source_edit_demonstration':{'report':'edit-demo.json','sha256':sha((EXP/'edit-demo.json').read_bytes()),'fresh_verifier':'decomp/experiments/save-replay-38/edit_demo.py','changed_bytes':edit['changed_bytes'],'edited_CPU_checks':edit['edited_CPU_checks']},'functions':rows,'binding_names':r['binding_names'],'sources':sources(),'pins':r['pins'],'accepted_count':COUNT,'full_native_bytes':NATIVE,'indexed_bytes':INDEXED,'outside_index_bytes':NATIVE-INDEXED,'hard_full_native_byte_limit':6095,'carriers':[{'group':'closure','entry_point':cfg['entry_point'],'output_image':cfg['output_image'],'functions':COUNT,'runtime_spans':spans,'metadata':contracts.metadata(c,n,names),'retained_preimages':contracts.preimages(n,index,rows,names,bindings,json.loads((EXP/'targets.json').read_bytes()),spans),'negative_checks':negatives(c,n,rows,names),'fixture':fixture(out,cfg)}]}
 return result,n

def installed(r,n):
 m=json.loads((D/'recovered/project.json').read_bytes());layers=[x for x in m['pascal_layers']if x.get('module')=='save-replay-38-closure'];assert len(layers)==1
 layer=layers[0];assert layer['functions']==layer_functions(r,n)
 assert layer['origin']=='recovered_pascal'and layer['source_directory']==UNIT
 assert layer['entry_point']=='SaveClosureProbe.dpr'and layer['output_image']=='SaveClosureProbe.dll'
 assert layer['compiler_profile']=='d7-save-closure-no-carrier-assert-literals-v1'
 expected=sorted({Path(p).parent.as_posix()for p in r['sources']if Path(p).parent.as_posix()!=UNIT})
 assert layer['unit_directories']==expected
 assert layer['sources']==[{'path':p,'sha256':h}for p,h in sorted(r['sources'].items())]
 return {'layers':1,'functions':COUNT,'scope':'Only these thirteen complete Pascal bodies; no compiler startup, fixtures, source VMTs or native facades installed.'}

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');ap.add_argument('--draft',action='store_true');a=ap.parse_args()
 if not(a.freeze or a.draft):assert json.loads((EXP/'inputs-sha256.json').read_bytes())==inputs()
 r,n=produce()
 if a.draft:
  (ROOT/'.local/proof38-draft.json').write_bytes(encoded(r));return
 r['production_installation']=installed(r,n)
 if a.freeze:(EXP/'proof.json').write_bytes(encoded(r));(EXP/'inputs-sha256.json').write_bytes(encoded(inputs()))
 else:assert json.loads((EXP/'proof.json').read_bytes())==json.loads(encoded(r))
 print(json.dumps({k:r[k]for k in ['accepted_count','full_native_bytes','indexed_bytes','outside_index_bytes']},indent=2))
if __name__=='__main__':main()
