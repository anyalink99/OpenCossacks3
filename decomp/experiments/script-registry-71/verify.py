"""Complete byte proof, independent native trace, negative cases and owned CPU fixture."""
import sys,argparse,copy,json,subprocess,shutil
from pathlib import Path
if sys.flags.optimize:raise RuntimeError('Registry71 requires enabled assertions')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sys.path.insert(0,str(EXP));import build
sys.path.insert(0,str(D/'experiments/script-api-58'));import oracle
from address_link import image_bytes,sha,decode,replay_link,load_pe,relocation_types
COUNT=2;BYTES=5543;REGISTRATIONS=325;HANDLERS=325;CPU=3275;UNIT=build.UNIT
ENC=lambda x:(json.dumps(x,indent=2,sort_keys=True,default=vars)+'\n').encode()
u32=lambda pe,a:int.from_bytes(image_bytes(pe,a,4),'little')
def link_proof(q):return dict(schema=1,native_va=q['va'],**{k:q[k]for k in ['compiled_va','size','compiled_sha256','native_sha256','instruction_sizes','patches','compiled_finally_handlers']})
def replay(code,q,c,proof=None):return replay_link(code,q['compiled_va'],c,q['va'],link_proof(q)if proof is None else proof)

def prepare(r,c,n,index,names):
 rows=r['functions'];assert len(rows)==COUNT and len({q['va']for q in rows})==COUNT and all(q['status']=='MATCH'for q in rows)
 accepted=json.loads((ROOT/'recovery/accepted.json').read_bytes())
 for q in rows:
  code=bytes.fromhex(q['code']);native=bytes.fromhex(q['native']);assert len(code)==len(native)==q['size']
  chunks=index['ranges'][str(q['va'])]['chunks'];assert chunks==[dict(start=q['va'],end=q['va']+q['size'])]
  q.update(name=q['symbol'].split('.',1)[1],map_symbol=q['symbol'],status='full_pascal_exact',compiled_sha256=sha(code),native_sha256=sha(native),instruction_sizes=[i.size for i in decode(code,q['compiled_va'])],compiled_finally_handlers=[],native_chunks=chunks,indexed_bytes=q['size'],outside_index_bytes=0)
  for other in accepted['functions']:
   if other['va']==q['va']:assert 'decomp/experiments/script-registry-71/proof.json'in other['proof_sources']
   else:assert not any(a<q['va']+q['size']and q['va']<b for a,b in other['ranges'])
  for key,other in index['ranges'].items():
   if int(key)!=q['va']:assert not any(x['start']<q['va']+q['size']and q['va']<x['end']for x in other['chunks'])
  assert replay(code,q,c)==native
 assert sum(q['size']for q in rows)==BYTES and sum(len(q['records'])for q in build.REGISTRY)==REGISTRATIONS and len(build.HANDLERS)==HANDLERS
 return rows

def abi(c,names):
 vmt,=build.meta.vmts(c,'TScriptRegistrar');assert u32(c,vmt-40)==4
 abstract=names['System.@AbstractError']
 assert all(u32(c,vmt+off)==abstract for off in range(0,0x34,4))
 return dict(source_borrowed_prefix=4,used_native_receiver_field=dict(offset=0,width=4,role='original native VMT pointer'),registration_virtual_slot=0x30,native_full_instance_size=None,native_VM_callback_ABI='opaque; script declaration is not the native callback prototype',source_VMT_or_token_bodies_installed=False)

def negatives(c,rows,names):
 result=[]
 def reject(label,fn):
  try:fn()
  except(ValueError,AssertionError,StopIteration,KeyError):result.append(dict(case=label,rejected=True))
  else:raise AssertionError('Corrupt proof accepted: '+label)
 def corrupt(pe,at,data):
  raw=bytearray(pe.__data__);off=pe.get_offset_from_rva(at-pe.OPTIONAL_HEADER.ImageBase);raw[off:off+len(data)]=data;return load_pe(bytes(raw))
 for row,spec in zip(rows,build.REGISTRY):
  unit=row['symbol'].split('.')[0];callbacks={z['handler']:names[unit+'.'+z['handler']]for z in spec['records']}
  code=bytes.fromhex(row['code']);at=row['compiled_va'];name=row['symbol']
  reject('truncated_'+name,lambda:replay(code[:-1],row,c))
  changed=corrupt(c,at,b'\x90');reject('opcode_'+name,lambda:replay(image_bytes(changed,at,len(code)),row,changed))
  proof=copy.deepcopy(link_proof(row));proof['patches'][0]['native_field_hex']='ffffffff';reject('bound_target_'+name,lambda:replay(code,row,c,proof))
  chain=names[next(k for k,v in build.TARGETS.items()if v==spec['chain'])]if spec['chain']else None
  def grammar(pe=c,upper=None,records=spec['records'],cb=callbacks,target=chain):return build.registry_bounds.bounded(pe,at,at+len(code)if upper is None else upper,records,cb,target,source_identities=True)
  reject('MAP_cut_'+name,lambda:grammar(upper=at+len(code)-1))
  reject('prolog_'+name,lambda:grammar(pe=corrupt(c,at,b'\x90')))
  for pos in sorted({0,len(spec['records'])//2,len(spec['records'])-1}):
   site=at+4+pos*17;literal=row['graph']['literal_refs'][pos];length=len(bytes.fromhex(spec['records'][pos]['declaration_hex']))
   reject('handler_%s_%d'%(name,pos),lambda site=site:grammar(pe=corrupt(c,site+1,(u32(c,site+1)+1).to_bytes(4,'little'))))
   reject('slot_%s_%d'%(name,pos),lambda site=site:grammar(pe=corrupt(c,site+16,b'\x34')))
   reject('declaration_%s_%d'%(name,pos),lambda literal=literal:grammar(pe=corrupt(c,literal,bytes([image_bytes(c,literal,1)[0]^32]))))
   reject('terminator_%s_%d'%(name,pos),lambda literal=literal,length=length:grammar(pe=corrupt(c,literal+length,b'X')))
   identity=row['graph']['callback_refs'][pos]
   reject('identity_marker_%s_%d'%(name,pos),lambda identity=identity:grammar(pe=corrupt(c,identity,bytes(4))))
   reject('sealed_identity_dependency_%s_%d'%(name,pos),lambda identity=identity:replay(code,row,corrupt(c,identity,bytes(4))))
  first=row['graph']['literal_refs'][0];reject('mutable_AnsiString_'+name,lambda:grammar(pe=corrupt(c,first-8,bytes(4))))
  reject('missing_registration_'+name,lambda:grammar(records=spec['records'][:-1]))
  if chain:reject('wrong_chain_'+name,lambda:grammar(target=chain+1))
  else:reject('status_'+name,lambda:grammar(pe=corrupt(c,at+len(code)-5,b'\x33\xc0')))
  reject('epilog_'+name,lambda:grammar(pe=corrupt(c,at+len(code)-1,b'\xcc')))
  reloc=next(x for block in c.DIRECTORY_ENTRY_BASERELOC for x in block.entries if x.rva==at+5-c.OPTIONAL_HEADER.ImageBase);raw=bytearray(c.__data__);off=reloc.struct.get_file_offset();raw[off:off+2]=bytes(2)
  reject('missing_callback_HIGHLOW_'+name,lambda:grammar(pe=load_pe(bytes(raw))))
 vmt,=build.meta.vmts(c,'TScriptRegistrar')
 reject('borrowed_prefix_width',lambda:abi(corrupt(c,vmt-40,(8).to_bytes(4,'little')),names))
 reject('registration_slot',lambda:abi(corrupt(c,vmt+0x30,(u32(c,vmt+0x30)+1).to_bytes(4,'little')),names))
 return result

def sources():return{p.relative_to(D/'recovered').as_posix():sha(p.read_bytes())for p in sorted((D/'recovered'/UNIT).iterdir())if p.suffix in ['.pas','.dpr']}
def fixture(out,cfg):
 cfg=copy.deepcopy(cfg);cfg.update(entry_point='ScriptChecks.dpr',output_image='ScriptChecks.exe');c=build.carrier_compile.compile_carrier(out,cfg)
 entries=build.b.b.b.map_entries((out/UNIT/'build/ScriptChecks.map').read_text(),c);names={x['symbol']:x['address']for x in entries};vmt,=build.meta.vmts(c,'TRecorder')
 assert u32(c,vmt+0x30)==names['ScriptChecks.TRecorder.RegisterFunction']
 result=subprocess.run([str(out/UNIT/'build/ScriptChecks.exe')],capture_output=True,text=True,timeout=60);assert result.returncode==0 and result.stdout.strip()=='checks '+str(CPU),result.stdout+result.stderr
 return dict(checks=CPU,trace_entries=325,scope='Both actual Pascal declaration chains in an owned recording registrar: all 325 exact declaration bytes/callback identities/tags/order, original AL-shaped status and abort on first/last registration of each chain. Tokens are typed linkage cells, not callable models, and remain uninstalled. No script compiler/VM, native engine handlers, game, GPU or Steam execution.')
def inputs():
 paths=[p.name for p in EXP.glob('*.py')]+['targets.json','registry.json','handlers.json','oracle.json','edit-demo.json','../script-api-58/registry_bounds.py','../script-api-58/oracle.py']
 paths+=['../model-assets-55/build.py','../model-formats-53/build.py','../model-formats-53/rtti.py','../md2-model-52/build.py','../3ds-mesh-51/build.py','../save-replay-13/scalar_result_bounds.py','../glscene-lifecycle-20261025/constructor_bounds.py','../save-replay-38/carrier_compile.py']
 paths+=['../../toolchain/c3/'+s for s in ['address_link.py','graph_link.py','recovery_seh.py','fixed_image_3ds_material.py','ghidra_rpc_pilot.py','rtl_catalog.py','library_batch.py']]+['../../reference/'+s for s in ['native_ranges.json','library_matches.json','delphi_metadata.json']]
 return{p:sha((EXP/p).read_bytes())for p in sorted(paths)}
def produce():
 r,c,n,index,names,bindings,out,cfg,entries=build.run();rows=prepare(r,c,n,index,names)
 expected,flat=oracle.extract(n,build.REGISTRY,build.HANDLERS);assert expected==json.loads((EXP/'oracle.json').read_bytes());assert oracle.fixture_data(build.HANDLERS,flat)==(D/'recovered'/UNIT/'C3ScriptFixtureData.pas').read_bytes()
 r.update(schema=1,module='script-registry-71',accepted_count=COUNT,full_native_bytes=BYTES,indexed_bytes=BYTES,outside_index_bytes=0,source_registrations=REGISTRATIONS,retained_native_handler_entries=HANDLERS,handlers_recovered_or_installed=0,sources=sources(),ABI=abi(c,names),oracle=expected,negative_checks=negatives(c,rows,names),fixture=fixture(out,cfg),source_edit_demonstration=json.loads((EXP/'edit-demo.json').read_bytes())if(EXP/'edit-demo.json').exists()else None)
 for file in ['build.py','verify.py','edit_demo.py']:
  result=subprocess.run([sys.executable,'-O',str(EXP/file)],capture_output=True,text=True,timeout=20);assert result.returncode!=0 and 'Registry71 requires enabled assertions'in result.stderr
 shutil.rmtree(out)
 return r,n
def layer_functions(r,n):return json.loads(ENC([dict(name=q['name'],map_symbol=q['map_symbol'],unit=q['map_symbol'].split('.')[0],va=q['va'],size=q['size'],indexed_bytes=q['indexed_bytes'],file_offset=n.get_offset_from_rva(q['va']-n.OPTIONAL_HEADER.ImageBase),baseline_sha256=q['native_sha256'],instructions=len(q['instruction_sizes']),link_proof=link_proof(q))for q in r['functions']]))
def installed(r,n):
 m=json.loads((D/'recovered/project.json').read_bytes());layer,=[x for x in m['pascal_layers']if x.get('module')=='script-registry-71'];assert layer['functions']==layer_functions(r,n)and layer['origin']=='recovered_pascal'
 assert layer['source_directory']==UNIT and layer['entry_point']=='ScriptProbe.dpr'and layer['output_image']=='ScriptProbe.dll'and layer['compiler_profile']==build.carrier_compile.PROFILE
 for k in ['compiler','compiler_sha256','library_directory','libraries','compiler_support']:assert layer[k]==m['pascal'][k]
 assert layer['sources']==[dict(path=p,sha256=h)for p,h in sorted(r['sources'].items())];return dict(source_functions=COUNT,callbacks_or_VMTs_installed=False)
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--draft',action='store_true');ap.add_argument('--freeze',action='store_true');ap.add_argument('--install',action='store_true');args=ap.parse_args()
 if not(args.draft or args.freeze):assert json.loads((EXP/'inputs-sha256.json').read_bytes())==inputs()
 r,n=produce()
 if args.install:
  assert args.draft and not(EXP/'proof.json').exists()
  path=D/'recovered/project.json';m=json.loads(path.read_bytes());assert not any(x.get('module')=='script-registry-71'for x in m['pascal_layers'])
  layer=dict(copy.deepcopy(m['pascal']),module='script-registry-71',origin='recovered_pascal',compiler_profile=build.carrier_compile.PROFILE,source_directory=UNIT,entry_point='ScriptProbe.dpr',output_image='ScriptProbe.dll',functions=layer_functions(r,n),sources=[dict(path=p,sha256=h)for p,h in sorted(r['sources'].items())])
  assert len(layer['functions'])==2 and all(x['unit']=='C3ScriptAdditional'for x in layer['functions'])
  assert all(x['source_credit']==0 and not x['source_model_installed']for x in r['callback_boundaries'])
  m['pascal_layers'].append(layer);path.write_bytes((json.dumps(m,indent=2)+'\n').encode())
 if args.draft:(ROOT/'.local/proof71-draft.json').write_bytes(ENC(r));return
 assert r['source_edit_demonstration']is not None;r['production_installation']=installed(r,n)
 if args.freeze:(EXP/'proof.json').write_bytes(ENC(r));(EXP/'inputs-sha256.json').write_bytes(ENC(inputs()))
 else:assert json.loads((EXP/'proof.json').read_bytes())==json.loads(ENC(r))
 print(json.dumps({k:r[k]for k in ['accepted_count','full_native_bytes','indexed_bytes','outside_index_bytes','source_registrations','retained_native_handler_entries']},indent=2))
if __name__=='__main__':main()
