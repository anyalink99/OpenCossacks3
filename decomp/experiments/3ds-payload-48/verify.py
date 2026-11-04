"""Fresh whole-body case/copy/finally proof, ABI, negatives and owned fixtures."""
import argparse,copy,json,subprocess,sys,importlib.util
if sys.flags.optimize:raise RuntimeError('3DS48 requires enabled assertions')
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sys.path.insert(0,str(EXP));import build
def local_module(name):
 spec=importlib.util.spec_from_file_location('_3ds48_'+name,EXP/(name+'.py'));module=importlib.util.module_from_spec(spec);spec.loader.exec_module(module);return module
contracts=local_module('contracts');compatibility=local_module('compatibility')
from address_link import image_bytes,sha,load_pe
UNIT='pascal-3ds-payload';COUNT=2;NATIVE=9033;INDEXED=8635;CHECKS=3582
encoded=lambda x:(json.dumps(x,indent=2,sort_keys=True,default=vars)+'\n').encode()

def checker_for(q):return build.d7_case_copy_link if q['graph']['profile']==build.d7_case_copy_link.PROFILE else build.d7_case_link

def link_proof(q):
 result={k:q[k]for k in ['compiled_va','size','compiled_sha256','native_sha256','instruction_sizes','patches','compiled_finally_handlers']}|{'schema':1,'native_va':q['va'],'cfg_profile':q['graph']['profile'],'compiled_case_shape':q['graph'],'native_case_shape':q['native_graph']}
 if checker_for(q)is build.d7_case_copy_link:result['checker_sha256']={p.name:sha(p.read_bytes())for p in [Path(build.d7_case_copy_link.__file__),build.d7_case_copy_link._envelope]}
 return result

def replay(code,q,c,proof=None,changes=False):return checker_for(q).replay(code,q['compiled_va'],c,q['va'],link_proof(q)if proof is None else proof,changes)

def prepare(r,c,n,index,names):
 rows=r['functions'];assert len(rows)==COUNT and all(q['status']=='MATCH'for q in rows)
 for q in rows:
  code=bytes.fromhex(q['code']);raw=bytes.fromhex(q['native']);assert len(code)==len(raw)==q['size']
  q.update(map_symbol=q['symbol'],name=q['symbol'].split('.',1)[1],status='full_pascal_exact',compiled_sha256=sha(code),native_sha256=sha(raw),instruction_sizes=[i[1]for i in q['graph']['instructions']],compiled_finally_handlers=[names['System.@HandleFinally']])
  chunks=index['ranges'][str(q['va'])]['chunks'];assert all(q['va']<=x['start']<x['end']<=q['va']+q['size']for x in chunks)
  q.update(native_chunks=chunks,indexed_bytes=sum(x['end']-x['start']for x in chunks));q['outside_index_bytes']=q['size']-q['indexed_bytes']
  for key,other in index['ranges'].items():
   if int(key)!=q['va']:assert not any(x['start']<q['va']+q['size']and q['va']<x['end']for x in other['chunks'])
  assert replay(code,q,c)==raw
 assert sum(q['size']for q in rows)==NATIVE and sum(q['indexed_bytes']for q in rows)==INDEXED
 return rows

def negatives(c,n,rows,names,bindings,index):
 checks=[]
 def reject(label,fn):
  try:fn()
  except(ValueError,AssertionError,StopIteration):checks.append({'case':label,'rejected':True})
  else:raise AssertionError('Invalid evidence accepted: '+label)
 def corrupt(pe,at,data):
  raw=bytearray(pe.__data__);off=pe.get_offset_from_rva(at-pe.OPTIONAL_HEADER.ImageBase);raw[off:off+len(data)]=data;return load_pe(bytes(raw))
 for q in rows:
  code=bytes.fromhex(q['code']);at=q['compiled_va'];raw=bytes.fromhex(q['native']);checker=checker_for(q);handlers=[names['System.@HandleFinally']]
  checker.bounded(c,at,at+len(code),handlers)
  reject('truncated_%08X'%q['va'],lambda:replay(code[:-1],q,c))
  changed=corrupt(c,at,b'\x90')
  reject('opcode_%08X'%q['va'],lambda:replay(image_bytes(changed,at,len(code)),q,changed))
  bad=copy.deepcopy(link_proof(q));bad['patches'][0]['native_field_hex']='00'*bad['patches'][0]['width']
  reject('binding_%08X'%q['va'],lambda:replay(code,q,c,bad))
  mid=at+next(offset+1 for offset,size in q['graph']['instructions']if size>1)
  for table in q['graph']['tables']:
   address=at+table['offset'];badpe=corrupt(c,address,mid.to_bytes(4,'little'))
   reject('case_mid_instruction_%08X_%d'%(q['va'],table['offset']),lambda:checker.bounded(badpe,at,at+len(code),handlers))
   entry,=[e for block in c.DIRECTORY_ENTRY_BASERELOC for e in block.entries if e.rva==address-c.OPTIONAL_HEADER.ImageBase]
   original=bytearray(c.__data__);offset=entry.struct.get_file_offset();value=int.from_bytes(original[offset:offset+2],'little')&0xfff;original[offset:offset+2]=value.to_bytes(2,'little');changed=load_pe(bytes(original))
   reject('case_missing_HIGHLOW_%08X_%d'%(q['va'],table['offset']),lambda:checker.bounded(changed,at,at+len(code),handlers))
   changed=corrupt(c,address,at.to_bytes(4,'little'))
   reject('case_changed_target_%08X_%d'%(q['va'],table['offset']),lambda:checker.prove(image_bytes(changed,at,len(code)),at,changed,raw,q['va'],n,bindings,finally_handlers=(0x404d1c,)))
   guard=at+table['guard'];before=image_bytes(c,guard,2)
   assert before[:1]==b'\x77' or before==b'\x0f\x87'
   changed=corrupt(c,guard,b'\x76'if before[:1]==b'\x77'else b'\x0f\x86')
   reject('case_guard_%08X_%d'%(q['va'],table['offset']),lambda:checker.bounded(changed,at,at+len(code),handlers))
  if checker is build.d7_case_copy_link:
   bad=copy.deepcopy(link_proof(q));bad['checker_sha256'][Path(checker.__file__).name]='0'*64
   reject('checker_pin_during_edit',lambda:replay(code,q,c,bad,changes=True))
   for slot,pattern in [('cleanup_count',bytes.fromhex('ba0f000000')),('zero_frame',bytes.fromhex('b91f000000'))]:
    offset=code.index(pattern)+1;changed=corrupt(c,at+offset,bytes([code[offset]^1]))
    reject(slot+'_during_edit',lambda:replay(image_bytes(changed,at,len(code)),q,changed,changes=True))
   copy_offset=next(o for o,size in q['graph']['instructions']if code[o:o+size]in [b'\xa5',b'\xf3\xa5'])
   for label,value in [('movsb',b'\xa4'),('operand_prefix',b'\x66\xa5'),('address_prefix',b'\x67\xa5'),('segment_prefix',b'\x64\xa5'),('repne',b'\xf2\xa5'),('sse',b'\xf2\x0f\x10\x00')]:
    changed=corrupt(c,at+copy_offset,value)
    reject('copy_'+label+'_during_edit',lambda:replay(image_bytes(changed,at,len(code)),q,changed,changes=True))
 for label,pe,at in [('source_size',c,build.parent.meta.vmts(c,'TFile3DSPayload')[0]-40),('native_size',n,0x54aa2c-40)]:
  changed=corrupt(pe,at,(65).to_bytes(4,'little'))
  reject(label,lambda:contracts.metadata(build,changed if pe is c else c,n if pe is c else changed,names,bindings,rows))
 assert len(checks)==37
 return checks

def fixture(out,cfg):
 cfg=copy.deepcopy(cfg);cfg.update(entry_point='PayloadChecks.dpr',output_image='PayloadChecks.exe');build.carrier_compile.compile_carrier(out,cfg)
 run=subprocess.run([str(out/'pascal-3ds-payload/build/PayloadChecks.exe')],capture_output=True,text=True,timeout=90)
 assert run.returncode==0 and run.stdout.strip()=='checks '+str(CHECKS),run.stdout+run.stderr
 return {'checks':CHECKS,'scope':'Owned real-source CPU fixtures cover RGB, scalar/string/cache/short reads, geometry, materials, box maps, lights/cameras, track variants, raw data and a synthetic nested mesh through a parent reader hook. Explicit native-service models; original raw release does not finalize managed payloads. No game, natural asset, OSW conversion, rendering, malicious stream or allocation-failure claim.'}

def sources():
 paths=list((D/'recovered'/UNIT).glob('*.pas'))+list((D/'recovered'/UNIT).glob('*.dpr'))+list((D/'recovered/pascal-3ds-support').glob('*.pas'))
 return{p.relative_to(D/'recovered').as_posix():sha(p.read_bytes())for p in sorted(paths)}

def inputs():
 paths=[p.name for p in EXP.glob('*.py')]+['bindings.json','edit-demo.json','retained-native.json','provenance.json']
 paths+=['../3ds-support-47/build.py','../save-replay-38/carrier_compile.py','../save-replay-13/scalar_result_bounds.py','../save-replay-18/metadata_contract.py','../glscene-lifecycle-20261025/constructor_bounds.py','../save-replay-19/case_finally.py','../save-replay-19/case_finally_envelope.py']
 paths+=['../../toolchain/c3/'+s for s in ['address_link.py','graph_link.py','recovery_seh.py','seh_supplement.py','fixed_image.py','fixed_image_save_closure.py','fixed_image_3ds_payload.py','ghidra_rpc_pilot.py','rtl_catalog.py','library_batch.py','d7_case_link.py','d7_case_copy_link.py']]
 paths+=['../../reference/'+s for s in ['native_ranges.json','library_matches.json','delphi_metadata.json']]
 return{p:sha((EXP/p).read_bytes())for p in sorted(paths)}

def execution_guards():
 result=[]
 for name in ['build.py','verify.py','edit_demo.py','archive.py']:
  run=subprocess.run([sys.executable,'-O',str(EXP/name)],capture_output=True,text=True,timeout=20)
  assert run.returncode!=0 and '3DS48 requires enabled assertions'in run.stderr
  result.append({'script':name,'Python_optimized_execution_rejected':True})
 return result

def produce():
 r,c,n,index,names,bindings,out,cfg,entries=build.run();rows=prepare(r,c,n,index,names);build._binding_names=r['binding_names']
 assert json.loads((EXP/'bindings.json').read_bytes())==r['binding_names']
 r.update(compatibility=compatibility.verify(),schema=1,module='3ds-payload-48',accepted_count=COUNT,full_native_bytes=NATIVE,indexed_bytes=INDEXED,outside_index_bytes=NATIVE-INDEXED,sources=sources(),metadata=contracts.metadata(build,c,n,names,bindings,rows),retained_boundaries=contracts.boundaries(build,c,n,names,bindings,rows,index),deferred=json.loads((EXP/'retained-native.json').read_bytes()),negative_checks=negatives(c,n,rows,names,bindings,index),fixture=fixture(out,cfg),execution_guards=execution_guards(),source_edit_demonstration=json.loads((EXP/'edit-demo.json').read_bytes())if(EXP/'edit-demo.json').exists()else None)
 return r,n

def layer_functions(r,n):return[{'name':q['name'],'map_symbol':q['map_symbol'],'unit':q['map_symbol'].split('.')[0],'va':q['va'],'size':q['size'],'indexed_bytes':q['indexed_bytes'],'file_offset':n.get_offset_from_rva(q['va']-n.OPTIONAL_HEADER.ImageBase),'baseline_sha256':q['native_sha256'],'instructions':len(q['instruction_sizes']),'link_proof':link_proof(q)}for q in r['functions']]

def installed(r,n):
 manifest=json.loads((D/'recovered/project.json').read_bytes());layer,=[q for q in manifest['pascal_layers']if q.get('module')=='3ds-payload-48']
 assert layer['functions']==layer_functions(r,n)and layer['origin']=='recovered_pascal'
 assert layer['source_directory']==UNIT and layer['entry_point']=='PayloadProbe.dpr'and layer['output_image']=='PayloadProbe.dll'
 assert layer['compiler_profile']==build.carrier_compile.PROFILE
 for key in ['compiler','compiler_sha256','library_directory','libraries','compiler_support']:assert layer[key]==manifest['pascal'][key]
 assert layer['sources']==[{'path':p,'sha256':h}for p,h in sorted(r['sources'].items())]
 return {'layers':1,'functions':COUNT,'scope':'Only two complete payload bodies installed. Native VMTs, utilities, file factory, carrier startup and fixture models earn no new source credit.'}

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--draft',action='store_true');ap.add_argument('--freeze',action='store_true');a=ap.parse_args()
 if not(a.draft or a.freeze):assert json.loads((EXP/'inputs-sha256.json').read_bytes())==inputs()
 r,n=produce()
 if a.draft:(ROOT/'.local/proof48-draft.json').write_bytes(encoded(r));return
 assert r['source_edit_demonstration']is not None;r['production_installation']=installed(r,n)
 if a.freeze:(EXP/'proof.json').write_bytes(encoded(r));(EXP/'inputs-sha256.json').write_bytes(encoded(inputs()))
 else:assert json.loads((EXP/'proof.json').read_bytes())==json.loads(encoded(r))
 print(json.dumps({k:r[k]for k in ['accepted_count','full_native_bytes','indexed_bytes','outside_index_bytes']},indent=2))
if __name__=='__main__':main()
