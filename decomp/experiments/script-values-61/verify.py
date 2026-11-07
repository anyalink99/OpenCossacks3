"""Fresh actual-source proof, ABI/layout checks, corrupt-input refusals and CPU."""
import sys,json,copy,subprocess,argparse,bisect
from pathlib import Path
if sys.flags.optimize:raise RuntimeError('Values61 requires enabled assertions')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
import importlib.util
def module(name,path):
 sp=importlib.util.spec_from_file_location(name,path);m=importlib.util.module_from_spec(sp);sp.loader.exec_module(m);return m
build=module('_values61_build',EXP/'build.py');fixture=module('_values61_fixture',EXP/'fixture.py');oracle=module('_values61_abi',D/'experiments/script-gameplay-59/oracle.py')
from address_link import sha,decode,replay_link,image_bytes
ENC=lambda x:(json.dumps(x,indent=2,sort_keys=True,default=vars)+'\n').encode()
def link_proof(q):return dict(schema=1,native_va=q['va'],**{k:q[k]for k in ['compiled_va','size','compiled_sha256','native_sha256','instruction_sizes','patches','compiled_finally_handlers']})
def replay(code,q,c,proof=None):return replay_link(code,q['compiled_va'],c,q['va'],link_proof(q)if proof is None else proof)
def main_ownership(rows):
 rows=sorted(rows,key=lambda q:q['va']);starts=[q['va']for q in rows];manifest=json.loads((D/'recovered/project.json').read_bytes())
 for layer in[manifest['pascal']]+manifest.get('pascal_layers',[]):
  if layer.get('module')=='script-values-61':continue
  for old in layer.get('functions',[]):
   lo=old['va'];hi=lo+old['size'];i=max(0,bisect.bisect_right(starts,lo)-1)
   while i<len(rows)and rows[i]['va']<hi:
    assert rows[i]['va']+rows[i]['size']<=lo,'An existing main layer (including zero-credit DCU identities) overlaps';i+=1
def prepare(r,c,n,index,names):
 scope=json.loads((EXP/'scope.json').read_bytes());rows=r['functions'];assert len(rows)==scope['functions']and len({q['va']for q in rows})==len(rows);rows.sort(key=lambda q:q['va']);starts=[q['va']for q in rows];api={q['va']:q for q in build.API}
 for i,q in enumerate(rows):
  assert q['status']=='MATCH'and len(bytes.fromhex(q['code']))==len(bytes.fromhex(q['native']))==q['size'];assert not i or rows[i-1]['va']+rows[i-1]['size']<=q['va']
  code=bytes.fromhex(q['code']);q.update(name=q['symbol'].split('.',1)[1],map_symbol=q['symbol'],status='full_pascal_exact',compiled_sha256=sha(code),native_sha256=sha(bytes.fromhex(q['native'])),instruction_sizes=[z.size for z in decode(code,q['compiled_va'])],compiled_finally_handlers=[names['System.@HandleFinally']]if api[q['va']].get('seh_frames')else[],native_chunks=[dict(start=q['va'],end=q['va']+q['size'])]);assert replay(code,q,c)==bytes.fromhex(q['native'])
 def intersects(lo,hi):
  i=max(0,bisect.bisect_right(starts,lo)-1)
  while i<len(rows)and rows[i]['va']<hi:
   if lo<rows[i]['va']+rows[i]['size']:yield rows[i]
   i+=1
 for key,z in index['ranges'].items():
  for ch in z['chunks']:
   for q in intersects(ch['start'],ch['end']):assert int(key)==q['va'],'Another native index owner overlaps'
 for old in json.loads((ROOT/'recovery/accepted.json').read_bytes())['functions']:
  if old['va']in starts:continue
  for lo,hi in old['ranges']:assert not list(intersects(lo,hi)),'Previously accepted source overlaps'
 main_ownership(rows)
 assert sum(q['indexed_bytes']for q in rows)==scope['indexed_bytes']and sum(q['size']for q in rows)==scope['full_bytes']and sum(q['outside_index_bytes']for q in rows)==scope['outside_index_bytes'];assert 50000<=scope['indexed_bytes']<=150000
 return rows
def abi(c,names,n):
 original={q['native_va']:q for q in build.base.HANDLERS};script=[h for h in build.API if h.get('kind')!='native-service'];sites=[]
 for h in script:
  old=original[h['va']];assert h['decls']==old['declarations']
  for at in old['owned_pointer_sites']:assert int.from_bytes(image_bytes(n,at,4),'little')==h['va'];sites.append(dict(site=at,target=h['va']))
 abstract=names.get('System.@AbstractError');classes=[]
 for h in build.SPEC['helpers']:
  if not h.get('method'):continue
  vmt,=build.meta.vmts(c,'T'+h['name']);assert int.from_bytes(image_bytes(c,vmt-40,4),'little')==4;classes.append(dict(name='T'+h['name'],source_prefix=4,native_owning_size=None,source_VMT_installed=False))
 for h in build.SPEC['virtuals']:
  vmt,=build.meta.vmts(c,h['name']);assert int.from_bytes(image_bytes(c,vmt-40,4),'little')==4;assert all(int.from_bytes(image_bytes(c,vmt+off,4),'little')==abstract for off in range(0,h['slot']+4,4));classes.append(dict(name=h['name'],source_prefix=4,slot=h['slot'],native_owning_size=None,source_VMT_installed=False))
 return dict(public_declarations=oracle.source_abi(script,D/'recovered'/build.UNIT),original_registration_pointer_sites=sites,borrowed_dispatch_classes=classes,layout_scope='Every emitted partial field view is compiled and checked by the owned CPU layout fixture; prefix sizes never establish native owning sizes.')
class Overlay:
 def __init__(self,pe,at,data):self.pe,self.at,self.data=pe,at,data
 def __getattr__(self,k):return getattr(self.pe,k)
 def get_data(self,rva,length=None):
  raw=bytearray(self.pe.get_data(rva,length));base=self.pe.OPTIONAL_HEADER.ImageBase+rva
  for i,v in enumerate(self.data):
   at=self.at+i-base
   if 0<=at<len(raw):raw[at]=v
  return bytes(raw)
def negatives(c,n,rows,bindings,names):
 cases=[];by={h['va']:h for h in build.API}
 def reject(label,fn):
  try:fn()
  except(ValueError,AssertionError,StopIteration,KeyError):cases.append(dict(case=label,rejected=True))
  else:raise AssertionError('Corrupt input accepted: '+label)
 def bound(pe,q,upper=None):return build.bounded(pe,q['compiled_va'],q['compiled_va']+q['size']if upper is None else upper,by[q['va']],names.get('System.@HandleFinally',0))
 def bound_and_prove(pe,q):
  code,_=bound(pe,q)
  # Removing an early RET can leave a valid closed CFG with different behavior.
  # Acceptance still requires the complete unchanged native-body proof.
  return build.p.prove_body(code,q['compiled_va'],pe,bytes.fromhex(q['native']),q['va'],n,bindings,spans=[],finally_handlers=(0x404d1c,))
 for q in rows:
  at=q['compiled_va'];code=bytes.fromhex(q['code']);label=q['symbol']
  reject('truncate_'+label,lambda q=q,code=code:replay(code[:-1],q,c));reject('opcode_'+label,lambda q=q,code=code:replay(bytes([code[0]^1])+code[1:],q,c));reject('MAP_cut_'+label,lambda q=q:bound(c,q,q['compiled_va']+q['size']-1))
  ret=next(z for z in decode(code,at)if z.mnemonic=='ret');reject('return_removed_'+label,lambda q=q,ret=ret:bound_and_prove(Overlay(c,ret.address,b'\x90'),q))
  raw=bytes.fromhex(q['native']);reject('native_opcode_'+label,lambda q=q,code=code,raw=raw:build.p.prove_body(code,q['compiled_va'],c,bytes([raw[0]^1])+raw[1:],q['va'],n,bindings,spans=[],finally_handlers=(0x404d1c,)))
  if q['patches']:
   bad=copy.deepcopy(link_proof(q));bad['patches'][0]['native_field_hex']='ff'*bad['patches'][0]['width'];reject('bound_target_'+label,lambda q=q,code=code,bad=bad:replay(code,q,c,bad))
  if q['compiled_finally_handlers']:
   reject('SEH_frame_count_'+label,lambda q=q:build.scalar.bounded(c,q['compiled_va'],q['compiled_va']+q['size'],names['System.@HandleFinally'],2));reject('SEH_native_tail_cut_'+label,lambda q=q,code=code,raw=raw:build.p.prove_body(code,q['compiled_va'],c,raw[:-1],q['va'],n,bindings,spans=[],finally_handlers=(0x404d1c,)))
 q=next(q for q in rows if not q['compiled_finally_handlers']);reject('foreign_SEH_segment',lambda:bound(Overlay(c,q['compiled_va'],b'\x64\xa1\x00\x00\x00\x00'),q))
 reject('existing_stock_RTL_DCU_identity_425DDC',lambda:main_ownership([dict(va=0x425ddc,size=7)]))
 return cases
def sources():return {p.relative_to(D/'recovered').as_posix():sha(p.read_bytes())for p in sorted((D/'recovered'/build.UNIT).iterdir())if p.suffix in['.pas','.dpr']}
def inputs():
 paths=list(EXP.glob('*.py'))+[EXP/s for s in['api.json','bindings.json','scope.json','provenance.json','edit-demo.json','mapped-edit-demo.json']]
 old=D/'experiments/script-numeric-60';inventory=json.loads((old/'inputs-sha256.json').read_bytes())
 for name,expected in inventory.items():
  path=(D/name).resolve();assert sha(path.read_bytes())==expected,'Historical input changed: '+name;paths.append(path)
 paths+=[old/'inputs-sha256.json',D/'experiments/script-gameplay-59/oracle.py']
 return {p.relative_to(D).as_posix():sha(p.read_bytes())for p in sorted(set(p.resolve()for p in paths))}
def produce():
 r,c,n,index,names,bindings,out,cfg=build.run();rows=prepare(r,c,n,index,names);contract=abi(c,names,n);negative=negatives(c,n,rows,bindings,names);cpu,_=fixture.run(out,cfg,build.carrier_compile.compile_carrier,build.SPEC,build.API)
 for name in['build.py','verify.py','edit_demo.py','mapped_edit.py']:
  result=subprocess.run([sys.executable,'-O',str(EXP/name)],capture_output=True,text=True,timeout=20);assert result.returncode!=0 and'Values61 requires enabled assertions'in result.stderr
 r.update(schema=1,module='script-values-61',accepted_count=len(rows),indexed_bytes=sum(q['indexed_bytes']for q in rows),full_native_bytes=sum(q['size']for q in rows),outside_index_bytes=sum(q['outside_index_bytes']for q in rows),sources=sources(),ABI=contract,negative_checks=negative,fixture=cpu,source_edit_demonstration=json.loads((EXP/'edit-demo.json').read_bytes())if(EXP/'edit-demo.json').exists()else None,mapped_full_EXE_demonstration=json.loads((EXP/'mapped-edit-demo.json').read_bytes())if(EXP/'mapped-edit-demo.json').exists()else None);return r,n
def layer_functions(r,n):return json.loads(ENC([dict(name=q['name'],map_symbol=q['map_symbol'],unit=q['symbol'].split('.')[0],va=q['va'],size=q['size'],indexed_bytes=q['indexed_bytes'],file_offset=n.get_offset_from_rva(q['va']-n.OPTIONAL_HEADER.ImageBase),baseline_sha256=q['native_sha256'],instructions=len(q['instruction_sizes']),link_proof=link_proof(q))for q in r['functions']]))
def install(r,n,update=False):
 path=D/'recovered/project.json';m=json.loads(path.read_bytes());layers=[q for q in m['pascal_layers']if q.get('module')=='script-values-61'];expected=dict(copy.deepcopy(m['pascal']),module='script-values-61',origin='recovered_pascal',compiler_profile=build.carrier_compile.PROFILE,source_directory=build.UNIT,entry_point='ValuesProbe.dpr',output_image='ValuesProbe.dll',functions=layer_functions(r,n),sources=[dict(path=p,sha256=h)for p,h in sorted(r['sources'].items())])
 if update:
  if layers:assert len(layers)==1;layers[0].clear();layers[0].update(expected)
  else:m['pascal_layers'].append(expected)
  path.write_bytes((json.dumps(m,indent=2)+'\n').encode())
 else:assert layers==[expected]
 return dict(installed_source_bodies=len(r['functions']),source_VMT_or_fixture_models_installed=False)
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--draft',action='store_true');ap.add_argument('--freeze',action='store_true');ap.add_argument('--install',action='store_true');a=ap.parse_args()
 if not(a.draft or a.freeze):assert json.loads((EXP/'inputs-sha256.json').read_bytes())==inputs()
 r,n=produce()
 if a.draft:
  (ROOT/'.local/verified61-draft.json').write_bytes(ENC(r))
  if a.install:install(r,n,True)
  return
 assert r['source_edit_demonstration']is not None and r['mapped_full_EXE_demonstration']is not None;r['production_installation']=install(r,n,a.install and a.freeze)
 if a.freeze:assert not(EXP/'proof.json').exists();(EXP/'proof.json').write_bytes(ENC(r));(EXP/'inputs-sha256.json').write_bytes(ENC(inputs()))
 else:assert json.loads((EXP/'proof.json').read_bytes())==json.loads(ENC(r))
 print(json.dumps(dict(functions=len(r['functions']),indexed_bytes=r['indexed_bytes'],CPU=r['fixture']['checks'],negative_checks=len(r['negative_checks'])),indent=2))
if __name__=='__main__':main()
