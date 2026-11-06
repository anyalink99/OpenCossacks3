"""Fresh complete proof, independent ABI/oracle, negative inputs and owned CPU."""
import sys,argparse,json,copy,subprocess,bisect
from pathlib import Path
if sys.flags.optimize:raise RuntimeError('Script59 requires enabled assertions')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sys.path.insert(0,str(EXP));import build,oracle,fixture
from address_link import sha,decode,replay_link,image_bytes,load_pe
COUNT=2084;HANDLERS=2079;FULL=94283;INDEXED=94268;OUTSIDE=15;CPU=16306
ENC=lambda x:(json.dumps(x,indent=2,sort_keys=True,default=vars)+'\n').encode()
u32=lambda pe,at:int.from_bytes(image_bytes(pe,at,4),'little')

def link_proof(q):return dict(schema=1,native_va=q['va'],**{k:q[k]for k in ['compiled_va','size','compiled_sha256','native_sha256','instruction_sizes','patches','compiled_finally_handlers']})
def replay(code,q,c,proof=None):return replay_link(code,q['compiled_va'],c,q['va'],link_proof(q)if proof is None else proof)

def prepare(r,c,n,index,names):
 rows=r['functions'];assert len(rows)==COUNT and len({q['va']for q in rows})==COUNT and all(q['status']=='MATCH'for q in rows)
 rows.sort(key=lambda q:q['va']);starts=[q['va']for q in rows]
 for i,q in enumerate(rows):
  assert i==0 or rows[i-1]['va']+rows[i-1]['size']<=q['va']
  code=bytes.fromhex(q['code']);native=bytes.fromhex(q['native']);assert len(code)==len(native)==q['size']
  q.update(name=q['symbol'].split('.',1)[1],map_symbol=q['symbol'],status='full_pascal_exact',compiled_sha256=sha(code),native_sha256=sha(native),instruction_sizes=[i.size for i in decode(code,q['compiled_va'])],compiled_finally_handlers=[names['System.@HandleFinally']]if q['va']==0x67e420 else[],native_chunks=[dict(start=q['va'],end=q['va']+q['size'])])
  assert replay(code,q,c)==native
 def intersects(lo,hi):
  j=max(0,bisect.bisect_right(starts,lo)-1)
  while j<len(rows)and rows[j]['va']<hi:
   q=rows[j]
   if lo<q['va']+q['size']:yield q
   j+=1
 for key,item in index['ranges'].items():
  for chunk in item['chunks']:
   for q in intersects(chunk['start'],chunk['end']):assert int(key)==q['va'],'Overlapping native index owner'
 accepted=json.loads((ROOT/'recovery/accepted.json').read_bytes())
 for old in accepted['functions']:
  if old['va']in starts:continue
  for lo,hi in old['ranges']:assert not list(intersects(lo,hi)),'Previously accepted source overlap'
 assert sum(q['size']for q in rows)==FULL and sum(q['indexed_bytes']for q in rows)==INDEXED and sum(q['outside_index_bytes']for q in rows)==OUTSIDE
 assert sum(q['kind']=='handler'for q in rows)==HANDLERS
 return rows

def abi(c,names):
 abstract=names['System.@AbstractError'];checks=[]
 for h in build.SPEC['helpers']:
  if not h.get('method'):continue
  vmt,=build.meta.vmts(c,'T'+h['name']);assert u32(c,vmt-40)==4;checks.append(dict(name='T'+h['name'],source_prefix=4,native_owning_size=None,source_VMT_installed=False))
 for h in build.SPEC['virtuals']:
  vmt,=build.meta.vmts(c,h['name']);assert u32(c,vmt-40)==4 and u32(c,vmt+h['slot'])==abstract
  assert all(u32(c,vmt+off)==abstract for off in range(0,h['slot'],4));checks.append(dict(name=h['name'],source_prefix=4,slot=h['slot'],native_owning_size=None,source_VMT_installed=False))
 vmt,=build.meta.vmts(c,'TScriptRegistrar');assert u32(c,vmt-40)==4
 assert all(u32(c,vmt+off)==abstract for off in range(0,0x4c,4))
 return dict(borrowed_dispatch=checks,registrar=dict(source_prefix=4,used_slots=[0x30,0x34,0x48],native_owning_size=None),public_declarations=oracle.source_abi(build.HANDLERS,D/'recovered'/build.UNIT),all_native_allocations_and_destruction_retained=True)

class Overlay:
 """One serialized section-byte mutation, delegating unchanged PE metadata."""
 def __init__(self,pe,va,data):self.pe=pe;self.va=va;self.data=data
 def __getattr__(self,k):return getattr(self.pe,k)
 def get_data(self,rva,length=None):
  raw=bytearray(self.pe.get_data(rva,length));base=self.pe.OPTIONAL_HEADER.ImageBase+rva
  for i,b in enumerate(self.data):
   at=self.va+i-base
   if 0<=at<len(raw):raw[at]=b
  return bytes(raw)

def bound_row(pe,q,upper=None):
 at=q['compiled_va'];upper=at+q['size']if upper is None else upper
 if q['va']==0x67e420:return build.scalar.bounded(pe,at,upper,q['compiled_finally_handlers'][0],1)
 cleanup=0
 if q['kind']=='handler':
  h=next(h for h in build.HANDLERS if h['va']==q['va']);cleanup=4*(len(h['params'])+(h['result']=='AnsiString'))
 return build.bounds.bounded(pe,at,upper,cleanup,registration=q['kind']=='registration')

def negatives(c,rows,r):
 cases=[]
 def reject(label,fn):
  try:fn()
  except(ValueError,AssertionError,StopIteration,KeyError):cases.append(dict(case=label,rejected=True))
  else:raise AssertionError('Corrupt input accepted: '+label)
 for q in rows:
  code=bytes.fromhex(q['code']);at=q['compiled_va'];name=q['symbol']
  reject('truncated_'+name,lambda q=q,code=code:replay(code[:-1],q,c))
  bad=bytes([code[0]^1])+code[1:];reject('opcode_'+name,lambda q=q,bad=bad:replay(bad,q,c))
  reject('MAP_cut_'+name,lambda q=q:bound_row(c,q,q['compiled_va']+q['size']-1))
  reject('return_cleanup_'+name,lambda q=q:bound_row(Overlay(c,q['compiled_va']+q['size']-1,b'\x90'),q))
  if q['patches']:
   proof=copy.deepcopy(link_proof(q));proof['patches'][0]['native_field_hex']='ff'*proof['patches'][0]['width'];reject('bound_target_'+name,lambda q=q,code=code,proof=proof:replay(code,q,c,proof))
 for cell in r['identity_cells']:
  q=next(q for q in rows if any((z.get('dependency')or{}).get('va')==cell['compiled_va']for z in q['patches']))
  reject('sealed_identity_'+cell['symbol'],lambda q=q,cell=cell:replay(bytes.fromhex(q['code']),q,Overlay(c,cell['compiled_va'],bytes(4))))
 reference=next(h for h in build.HANDLERS if sum(bool(p.get('byref'))for p in h['params'])>1)
 bad=copy.deepcopy(reference);next(p for p in bad['params']if p.get('byref'))['byref']=False
 reject('independent_byref_modifier',lambda:oracle.source_abi([bad],D/'recovered'/build.UNIT))
 bad=copy.deepcopy(reference);positions=[i for i,p in enumerate(bad['params'])if p.get('byref')];bad['params'][positions[-1]]['byref']=False
 reject('independent_grouped_byref_modifier',lambda:oracle.source_abi([bad],D/'recovered'/build.UNIT))
 # Serialized PE mutations additionally exercise real metadata readers rather
 # than the fast section-byte overlay used for the exhaustive per-body trials.
 vmt,=build.meta.vmts(c,'TScriptRegistrar')
 def corrupt(at,value):
  raw=bytearray(c.__data__);off=c.get_offset_from_rva(at-c.OPTIONAL_HEADER.ImageBase);raw[off:off+4]=value.to_bytes(4,'little');return load_pe(bytes(raw))
 reject('borrowed_registrar_prefix_width',lambda:abi(corrupt(vmt-40,8),{e['symbol']:e['address']for e in r['MAP_publics']}))
 reject('registrar_virtual_slot30',lambda:abi(corrupt(vmt+0x30,0),{e['symbol']:e['address']for e in r['MAP_publics']}))
 return cases

def sources():return{p.relative_to(D/'recovered').as_posix():sha(p.read_bytes())for p in sorted((D/'recovered'/build.UNIT).iterdir())if p.suffix in['.pas','.dpr']}
def inputs():
 paths=[p.name for p in EXP.glob('*.py')]+['handlers.json','bindings.json','registrations.json','registration-identities.json','targets.json','oracle.json','fixture-samples.json','provenance.json','edit-demo.json']
 paths+=['../script-api-58/build.py','../script-api-58/registry_bounds.py','../script-api-58/edit_demo.py','../model-assets-55/build.py','../model-formats-53/build.py','../model-formats-53/rtti.py','../md2-model-52/build.py','../3ds-mesh-51/build.py','../save-replay-13/scalar_result_bounds.py','../glscene-lifecycle-20261025/constructor_bounds.py','../save-replay-38/carrier_compile.py']
 paths+=['../../toolchain/c3/'+s for s in['address_link.py','graph_link.py','recovery_seh.py','fixed_image_3ds_material.py','ghidra_rpc_pilot.py','rtl_catalog.py','library_batch.py']]+['../../reference/'+s for s in['native_ranges.json','library_matches.json','delphi_metadata.json']]
 return{p:sha((EXP/p).read_bytes())for p in sorted(paths)}

def produce():
 r,c,n,index,names,bindings,out,cfg=build.run();rows=prepare(r,c,n,index,names);traces=oracle.extract(n,build.REGISTRATIONS)
 assert traces==json.loads((EXP/'oracle.json').read_bytes());assert oracle.fixture_data(traces)==(D/'recovered'/build.UNIT/'RegistryGolden.pas').read_bytes()
 contract=abi(c,names);negative=negatives(c,rows,r);cpu,pe=fixture.run(out,cfg,build.carrier_compile.compile_carrier,build.SPEC);assert cpu['checks']==CPU
 r.update(schema=1,module='script-gameplay-59',accepted_count=COUNT,handler_count=HANDLERS,registrar_count=5,full_native_bytes=FULL,indexed_bytes=INDEXED,outside_index_bytes=OUTSIDE,sources=sources(),ABI=contract,negative_checks=negative,fixture=cpu,oracle=traces,source_edit_demonstration=json.loads((EXP/'edit-demo.json').read_bytes())if(EXP/'edit-demo.json').exists()else None)
 for path in ['build.py','verify.py','edit_demo.py']:
  if not(EXP/path).exists():continue
  result=subprocess.run([sys.executable,'-O',str(EXP/path)],capture_output=True,text=True,timeout=20);assert result.returncode!=0 and 'Script59 requires enabled assertions'in result.stderr
 return r,n

def layer_functions(r,n):return json.loads(ENC([dict(name=q['name'],map_symbol=q['map_symbol'],unit=q['map_symbol'].split('.')[0],va=q['va'],size=q['size'],indexed_bytes=q['indexed_bytes'],file_offset=n.get_offset_from_rva(q['va']-n.OPTIONAL_HEADER.ImageBase),baseline_sha256=q['native_sha256'],instructions=len(q['instruction_sizes']),link_proof=link_proof(q))for q in r['functions']]))
def installed(r,n):
 m=json.loads((D/'recovered/project.json').read_bytes());layer,=[q for q in m['pascal_layers']if q.get('module')=='script-gameplay-59'];assert layer['functions']==layer_functions(r,n)and layer['origin']=='recovered_pascal'
 assert layer['source_directory']==build.UNIT and layer['entry_point']=='ScriptGameplayProbe.dpr'and layer['output_image']=='ScriptGameplayProbe.dll'and layer['compiler_profile']==build.carrier_compile.PROFILE
 assert layer['sources']==[dict(path=p,sha256=h)for p,h in sorted(r['sources'].items())]
 for key in['compiler','compiler_sha256','library_directory','libraries','compiler_support']:assert layer[key]==m['pascal'][key]
 return dict(source_functions=COUNT,identity_cells_or_native_models_installed=False,native_VMTs_replaced=False)

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--draft',action='store_true');ap.add_argument('--freeze',action='store_true');ap.add_argument('--install',action='store_true');args=ap.parse_args()
 if not(args.draft or args.freeze):assert json.loads((EXP/'inputs-sha256.json').read_bytes())==inputs()
 r,n=produce()
 if args.draft:(ROOT/'.local/verified59-draft.json').write_bytes(ENC(r));return
 if args.install:
  assert args.freeze and not(EXP/'proof.json').exists();path=D/'recovered/project.json';m=json.loads(path.read_bytes());layer,=[q for q in m['pascal_layers']if q.get('module')=='script-gameplay-59'];layer['functions']=layer_functions(r,n);layer['sources']=[dict(path=p,sha256=h)for p,h in sorted(r['sources'].items())];path.write_bytes((json.dumps(m,indent=2)+'\n').encode())
 assert r['source_edit_demonstration']is not None;r['production_installation']=installed(r,n)
 if args.freeze:(EXP/'proof.json').write_bytes(ENC(r));(EXP/'inputs-sha256.json').write_bytes(ENC(inputs()))
 else:assert json.loads((EXP/'proof.json').read_bytes())==json.loads(ENC(r))
 print(json.dumps(dict(accepted_count=COUNT,full_native_bytes=FULL,indexed_bytes=INDEXED,outside_index_bytes=OUTSIDE,CPU=CPU,negative_checks=len(r['negative_checks'])),indent=2))
if __name__=='__main__':main()
