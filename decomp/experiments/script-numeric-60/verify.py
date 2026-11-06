"""Independent ABI, full source proof, corrupt-input refusals and CPU checks."""
import sys,json,copy,subprocess,argparse,importlib.util,bisect,re
from pathlib import Path
if sys.flags.optimize:raise RuntimeError('Numeric60 requires enabled assertions')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
def module(name,path):
 sp=importlib.util.spec_from_file_location(name,path);m=importlib.util.module_from_spec(sp);sp.loader.exec_module(m);return m
build=module('_numeric60_build',EXP/'build.py');fixture=module('_numeric60_fixture',EXP/'fixture.py');oracle=module('_numeric60_declarations',D/'experiments/script-gameplay-59/oracle.py')
from address_link import sha,decode,replay_link,image_bytes,load_pe
COUNT=94;INDEXED=5558
ENC=lambda v:(json.dumps(v,indent=2,sort_keys=True,default=vars)+'\n').encode()
def link_proof(q):return dict(schema=1,native_va=q['va'],**{k:q[k]for k in ['compiled_va','size','compiled_sha256','native_sha256','instruction_sizes','patches','compiled_finally_handlers']})
def replay(code,q,c,proof=None):return replay_link(code,q['compiled_va'],c,q['va'],link_proof(q)if proof is None else proof)
def prepare(r,c,n,index):
 rows=r['functions'];assert len(rows)==COUNT and len({q['va']for q in rows})==COUNT;rows.sort(key=lambda q:q['va']);starts=[q['va']for q in rows]
 for i,q in enumerate(rows):
  assert q['status']=='MATCH'and len(bytes.fromhex(q['code']))==len(bytes.fromhex(q['native']))==q['size']
  assert not i or rows[i-1]['va']+rows[i-1]['size']<=q['va']
  code=bytes.fromhex(q['code']);q.update(name=q['symbol'].split('.',1)[1],map_symbol=q['symbol'],status='full_pascal_exact',compiled_sha256=sha(code),native_sha256=sha(bytes.fromhex(q['native'])),instruction_sizes=[i.size for i in decode(code,q['compiled_va'])],compiled_finally_handlers=[],native_chunks=[dict(start=q['va'],end=q['va']+q['size'])]);assert replay(code,q,c)==bytes.fromhex(q['native'])
 def intersect(lo,hi):
  i=max(0,bisect.bisect_right(starts,lo)-1)
  while i<len(rows)and rows[i]['va']<hi:
   if lo<rows[i]['va']+rows[i]['size']:yield rows[i]
   i+=1
 for key,z in index['ranges'].items():
  for chunk in z['chunks']:
   for q in intersect(chunk['start'],chunk['end']):assert int(key)==q['va'],'Another native index owner overlaps'
 for old in json.loads((ROOT/'recovery/accepted.json').read_bytes())['functions']:
  if old['va']in starts:continue
  for lo,hi in old['ranges']:assert not list(intersect(lo,hi)),'Previously accepted overlap'
 assert sum(q['size']for q in rows)==INDEXED and sum(q['indexed_bytes']for q in rows)==INDEXED and sum(q['outside_index_bytes']for q in rows)==0
 return rows
def aggregate_contract(spec):
 expected={0x7d4d78,0x7cc45c,0x7cc340}|{q['va']for q in build.KERNELS};found=set()
 for h in spec['helpers']:
  if h['va']in expected:
   assert h.get('method')and h['result']=='TVector3'and h['args']==['Pointer'];found.add(h['va'])
  if h['va']==0x739bf8:assert h.get('method')and h['args']==['Pointer']and h['result']=='Pointer'
  if h['va']in [0x811e70,0x811ed4]:assert h.get('method')and h['args']==['Pointer','Single','Single','Single']and h['result']=='Single'
 assert found==expected
 return dict(aggregate_results=sorted(found),result_size=12,incoming_receiver='EAX',aggregate_result_address='EDX',terrain_argument_stack_owner=[0x811e70,0x811ed4],terrain_intermediate_has_no_stack_arguments=True)
def abi(c,names,n):
 contract=aggregate_contract(build.SPEC);classes=[]
 for h in build.SPEC['helpers']:
  if not h.get('method'):continue
  vmt,=build.meta.vmts(c,'T'+h['name']);assert int.from_bytes(image_bytes(c,vmt-40,4),'little')==4;classes.append(dict(name='T'+h['name'],borrowed_prefix=4,native_owning_size=None,source_VMT_installed=False))
 original={q['native_va']:q for q in build.base.base.HANDLERS};sites=[]
 for q in build.API:
  old=original[q['va']];assert q['decls']==old['declarations']
  for at in old['owned_pointer_sites']:assert int.from_bytes(image_bytes(n,at,4),'little')==q['va'];sites.append(dict(site=at,target=q['va']))
 return dict(public_declarations=oracle.source_abi(build.API,D/'recovered'/build.UNIT),native_result_contract=contract,original_registration_pointer_sites=sites,borrowed_classes=classes,group_view_size=0x14c,formation_view_size=0x4c,group_views_are_partial=True)
class Overlay:
 def __init__(self,pe,at,data):self.pe,self.at,self.data=pe,at,data
 def __getattr__(self,k):return getattr(self.pe,k)
 def get_data(self,rva,length=None):
  raw=bytearray(self.pe.get_data(rva,length));base=self.pe.OPTIONAL_HEADER.ImageBase+rva
  for i,v in enumerate(self.data):
   at=self.at+i-base
   if 0<=at<len(raw):raw[at]=v
  return bytes(raw)
def bounded(pe,q,upper=None):
 h=next(h for h in build.API+build.KERNELS if h['va']==q['va']);cleanup=0 if q['kind']=='kernel'else 4*(len(h['params'])+(h['result']=='AnsiString'))
 code,graph=build.bounds.bounded(pe,q['compiled_va'],q['compiled_va']+q['size']if upper is None else upper,cleanup)
 assert len(code)==q['size'],'The baseline proof must cover the complete owned body'
 return code,graph
def negatives(c,n,rows,bindings):
 cases=[]
 def reject(label,fn):
  try:fn()
  except (ValueError,AssertionError,KeyError,StopIteration):cases.append(dict(case=label,rejected=True))
  else:raise AssertionError('Corrupt input accepted: '+label)
 for q in rows:
  code=bytes.fromhex(q['code']);label=q['symbol'];at=q['compiled_va']
  reject('truncate_'+label,lambda q=q,code=code:replay(code[:-1],q,c))
  reject('opcode_'+label,lambda q=q,code=code:replay(bytes([code[0]^1])+code[1:],q,c))
  reject('MAP_cut_'+label,lambda q=q:bounded(c,q,q['compiled_va']+q['size']-1))
  ret=next(i for i in decode(code,at)if i.mnemonic=='ret');reject('return_removed_'+label,lambda q=q,ret=ret:bounded(Overlay(c,ret.address,b'\x90'),q))
  if q['patches']:
   bad=copy.deepcopy(link_proof(q));bad['patches'][0]['native_field_hex']='ff'*bad['patches'][0]['width'];reject('relocation_target_'+label,lambda q=q,code=code,bad=bad:replay(code,q,c,bad))
  # Exact native operand changes are not excused as inferred layout differences.
  raw=bytes.fromhex(q['native']);bad=bytes([raw[0]^1])+raw[1:]
  reject('native_opcode_'+label,lambda q=q,code=code,bad=bad:build.p.prove_body(code,q['compiled_va'],c,bad,q['va'],n,bindings,spans=[],finally_handlers=(0x404d1c,)))
 q=next(q for q in rows if q['kind']=='kernel');raw=bytearray(c.__data__);off=c.get_offset_from_rva(q['compiled_va']-c.OPTIONAL_HEADER.ImageBase);raw[off]=0xc3;reject('serialized_PE_early_return',lambda:bounded(load_pe(bytes(raw)),q))
 for va in [0x7be1c0,0x7cc45c,0x739bf8,0x811e70]:
  spec=copy.deepcopy(build.SPEC);h=next(h for h in spec['helpers']if h['va']==va)
  if va in [0x7be1c0,0x7cc45c]:h['result']='Pointer'
  else:h['args']=h['args']+['Single']
  reject('native_ABI_'+hex(va),lambda spec=spec:aggregate_contract(spec))
 h=copy.deepcopy(build.API[0]);h['result']='Integer';reject('script_return_type',lambda:oracle.source_abi([h],D/'recovered'/build.UNIT))
 q=next(q for q in rows if any(i.mnemonic in ['je','jne','jle','jl']and i.size==2 for i in decode(bytes.fromhex(q['code']),q['compiled_va'])));branch=next(i for i in decode(bytes.fromhex(q['code']),q['compiled_va'])if i.mnemonic in ['je','jne','jle','jl']and i.size==2)
 reject('CFG_backward_branch',lambda:bounded(Overlay(c,branch.address+1,b'\xfc'),q))
 reject('SEH_foreign_segment',lambda:bounded(Overlay(c,q['compiled_va'],b'\x64\xa1\x00\x00\x00\x00'),q))
 return cases
def sources():return {p.relative_to(D/'recovered').as_posix():sha(p.read_bytes())for p in sorted((D/'recovered'/build.UNIT).iterdir())if p.suffix in ['.pas','.dpr']}
def inputs():
 paths=[p for p in EXP.glob('*.py')]+[EXP/s for s in ['api.json','bindings.json','kernels.json','frontier.json','provenance.json','edit-demo.json']]+[D/'experiments/script-api-58'/s for s in ['handlers.json','registry.json','targets.json']]
 # Preserve the complete existing transitive compiler/checker input inventory.
 old=D/'experiments/script-gameplay-59';inventory=json.loads((old/'inputs-sha256.json').read_bytes())
 for name,expected in inventory.items():
  path=(old/name).resolve();assert sha(path.read_bytes())==expected,'Historical input changed: '+name;paths.append(path)
 return {p.relative_to(D).as_posix():sha(p.read_bytes())for p in sorted(set(p.resolve()for p in paths))}
def produce():
 r,c,n,index,names,bindings,out,cfg=build.run();rows=prepare(r,c,n,index);contract=abi(c,names,n);negative=negatives(c,n,rows,bindings);cpu,_=fixture.run(out,cfg,build.carrier_compile.compile_carrier,build.SPEC,build.API,build.KERNELS)
 for name in ['build.py','verify.py','edit_demo.py']:
  result=subprocess.run([sys.executable,'-O',str(EXP/name)],capture_output=True,text=True,timeout=20);assert result.returncode!=0 and 'Numeric60 requires enabled assertions'in result.stderr
 r.update(schema=1,module='script-numeric-60',accepted_count=COUNT,API_count=88,kernel_count=6,full_native_bytes=INDEXED,indexed_bytes=INDEXED,outside_index_bytes=0,sources=sources(),ABI=contract,negative_checks=negative,fixture=cpu,source_edit_demonstration=json.loads((EXP/'edit-demo.json').read_bytes())if(EXP/'edit-demo.json').exists()else None);return r,n
def layer_functions(r,n):return json.loads(ENC([dict(name=q['name'],map_symbol=q['map_symbol'],unit=q['symbol'].split('.')[0],va=q['va'],size=q['size'],indexed_bytes=q['indexed_bytes'],file_offset=n.get_offset_from_rva(q['va']-n.OPTIONAL_HEADER.ImageBase),baseline_sha256=q['native_sha256'],instructions=len(q['instruction_sizes']),link_proof=link_proof(q))for q in r['functions']]))
def install(r,n,update=False):
 path=D/'recovered/project.json';m=json.loads(path.read_bytes());layers=[q for q in m['pascal_layers']if q.get('module')=='script-numeric-60'];expected=dict(copy.deepcopy(m['pascal']),module='script-numeric-60',origin='recovered_pascal',compiler_profile=build.carrier_compile.PROFILE,source_directory=build.UNIT,entry_point='NumericProbe.dpr',output_image='NumericProbe.dll',functions=layer_functions(r,n),sources=[dict(path=p,sha256=h)for p,h in sorted(r['sources'].items())])
 if update:
  if layers:assert len(layers)==1;layers[0].clear();layers[0].update(expected)
  else:m['pascal_layers'].append(expected)
  path.write_bytes((json.dumps(m,indent=2)+'\n').encode())
 else:assert layers==[expected]
 return dict(installed_source_bodies=COUNT,source_VMT_or_fixture_models_installed=False)
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--draft',action='store_true');ap.add_argument('--freeze',action='store_true');ap.add_argument('--install',action='store_true');a=ap.parse_args()
 if not(a.draft or a.freeze):assert json.loads((EXP/'inputs-sha256.json').read_bytes())==inputs()
 r,n=produce()
 if a.draft:
  (ROOT/'.local/verified60-draft.json').write_bytes(ENC(r))
  if a.install:install(r,n,True)
  return
 assert r['source_edit_demonstration']is not None;r['production_installation']=install(r,n,a.install and a.freeze)
 if a.freeze:assert not(EXP/'proof.json').exists();(EXP/'proof.json').write_bytes(ENC(r));(EXP/'inputs-sha256.json').write_bytes(ENC(inputs()))
 else:assert json.loads((EXP/'proof.json').read_bytes())==json.loads(ENC(r))
 print(json.dumps(dict(functions=COUNT,indexed_bytes=INDEXED,CPU=r['fixture']['checks'],negative_checks=len(r['negative_checks'])),indent=2))
if __name__=='__main__':main()
