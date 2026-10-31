"""Strict complete proof and scene/composite format fixtures."""
import argparse,copy,json,struct,subprocess,sys
from pathlib import Path
import build
from address_link import sha,image_bytes,replay_link
from fixed_image import compile_pascal
sys.path.insert(0,str(build.D/'experiments/save-replay-01'))
from runtime_identity import normalized
EXP=build.EXP;D=build.D;ROOT=D.parent;COUNT=41;LIMIT=15000

def encoded(v):return(json.dumps(v,indent=2,sort_keys=True,default=vars)+'\n').encode()
def sources():
 paths=['pascal-scene-state/'+p.name for p in sorted((D/'recovered/pascal-scene-state').iterdir())if p.suffix in ['.pas','.dpr','.inc']]
 paths+=['pascal-environment-state/C3EnvironmentState.pas','pascal-map-state/C3MapState.pas','pascal-map-state/C3SeasonState.pas','pascal-replay-codecs/C3SaveReaders.pas','pascal-replay-codecs/C3PacketCodecs.pas','pascal-save-replay/C3ReplayPackages.pas']
 return{p:sha((D/'recovered'/p).read_bytes())for p in paths}
def input_hashes():
 paths=['build.py','verify.py','integrate.py','edit_demo.py','targets.json','retained-native.json','../save-replay-04/proof.json','../save-replay-05/proof.json','../save-replay-06/proof.json','../save-replay-01/runtime_identity.py','../../toolchain/c3/address_link.py','../../toolchain/c3/graph_link.py','../../toolchain/c3/fixed_image.py','../../reference/native_ranges.json','../../reference/delphi_metadata.json','../../reference/library_matches.json']
 return{p:sha((EXP/p).read_bytes())for p in paths}
def link_proof(r):return{k:r[k]for k in ['compiled_va','size','compiled_sha256','native_sha256','instruction_sizes','patches','compiled_finally_handlers']}|{'schema':1,'native_va':r['va']}
def dependencies(r,c,n,names,bindings,entries):
 used={p['compiled_target']for row in r['functions']for p in row['patches']};accepted={x['map_symbol']for x in r['functions']};stock=[];facades=[];globals=[]
 for name,at in sorted(names.items()):
  if at not in used or at not in bindings:continue
  target=bindings[at]
  if name.startswith('C3'):
   if name in accepted:continue
   if name in ['C3MachineState.NativeStateClass','C3MachineState.NativeGlobalsClass','C3MachineState.NativeParserClass','C3PlayerPayload.CurrentSide']:
    width=1 if name.endswith('DefaultCloudBlend')else 4;globals.append({'symbol':name,'native_va':target,'width':width,'initial_sha256':sha(image_bytes(n,target,width)),'source_credit':False})
   else:facades.append({'symbol':name,'native_entry':target,'prefix_size':32,'native_prefix_sha256':sha(image_bytes(n,target,32)),'source_credit':False})
   continue
  if not name.startswith(('System.','Classes.','SysUtils.','DateUtils.')):continue
  upper=min(x['address']for x in entries if x['segment']==1 and x['address']>at)
  code=image_bytes(c,at,upper-at);original=image_bytes(n,target,len(code));a,la=normalized(c,code,at);b,lb=normalized(n,original,target)
  assert a==b and la==lb,('stock ABI mismatch',name,hex(target))
  stock.append({'symbol':name,'native_entry':target,'compiled_map_span':len(code),'compiled_sha256':sha(code),'native_sha256':sha(original),'normalized_sha256':sha(a),'source_credit':False})
 assert len(stock)>=8
 def array_shape(pe,slot):
  ptr=struct.unpack('<I',image_bytes(pe,slot,4))[0];kind,length=image_bytes(pe,ptr,2);assert kind==17
  size,record,variant,element=struct.unpack('<IIII',image_bytes(pe,ptr+2+length,16));assert(size,variant,record==element)==(12,0xffffffff,True)
  record=struct.unpack('<I',image_bytes(pe,record,4))[0];kind,length=image_bytes(pe,record,2);assert kind==14
  size,count=struct.unpack('<II',image_bytes(pe,record+2+length,8));assert(size,count)==(12,2)
  fields=[]
  for i in range(count):
   holder,offset=struct.unpack('<II',image_bytes(pe,record+2+length+8+i*8,8));typ=struct.unpack('<I',image_bytes(pe,holder,4))[0];assert image_bytes(pe,typ,1)==b'\x0a';fields.append(offset)
  assert fields==[0,4];return {'element_bytes':12,'managed_ansi_string_offsets':fields,'variant_type':-1}
 clear=next(x for x in r['functions']if x['va']==0x865314);patch=next(x for x in clear['patches']if x['kind']=='image_memory');assert patch['native_target']==0x8622ec
 shape=array_shape(c,patch['compiled_target']);assert shape==array_shape(n,patch['native_target'])
 return{'stock_abi_spans':stock,'native_facades':facades,'native_globals':globals,'values_array':shape}

def fixture(out,settings):
 cfg=copy.deepcopy(settings);cfg.update(entry_point='SceneChecks.dpr',output_image='SceneChecks.exe');compile_pascal(out,cfg)
 t=subprocess.run([str(out/'src/build/SceneChecks.exe')],capture_output=True,text=True,timeout=35)
 assert t.returncode==0,t.stdout+t.stderr
 v=t.stdout.split();assert v[0]=='checks'and v[2]=='models';checks=int(v[1]);models=int(v[3]);assert checks>=200 and models>0
 return{'checks':checks,'model_calls':models,'scope':'Owned Delphi exact 360-byte composite scalar/color/flag wire order, false-bit union and preserved omitted secondary slots, resource versions 0..8, case-insensitive base-path comparisons, tag rejection and nil streams, real 12-byte managed value array clear/count/parse/serialize and empty machine guards. Native setters and string framing use opt-in fixture models. Does not claim native string backend equivalence, full player/machine payload runtime or natural game load.'}

def negatives(rows,c):
 tests=[]
 def reject(name,call):
  try:call()
  except(ValueError,AssertionError)as error:tests.append({'case':name,'rejected':True,'reason':str(error)})
  else:raise AssertionError('Bad proof accepted '+name)
 for row in rows:
  code=bytes.fromhex(row['code']);proof=link_proof(row);at=row['compiled_va']
  reject('truncated_'+format(row['va'],'08X'),lambda row=row,at=at,code=code,proof=proof:replay_link(code[:-1],at,c,row['va'],proof))
  bad=bytearray(code);bad[0]^=1
  reject('opcode_changed_'+format(row['va'],'08X'),lambda row=row,at=at,bad=bad,proof=proof:replay_link(bytes(bad),at,c,row['va'],proof))
 total=sum(r['size']for r in rows)
 def enforce_cap(cap):assert total<=cap
 reject('full_native_bytes_cap_'+str(total-1),lambda:enforce_cap(total-1));enforce_cap(LIMIT)
 return tests
def produce():
 r,c,n,index,names,bindings,out,settings,entries=build.run();rows=r['functions'];assert len(rows)==COUNT and all(x['status']=='proved'for x in rows)
 for x in rows:
  x.update(name=x['map_symbol'].split('.',1)[1],status='full_pascal_exact',compiled_sha256=sha(bytes.fromhex(x['code'])),native_sha256=sha(bytes.fromhex(x['native'])),instruction_sizes=[i.size for i in build.p.decode(bytes.fromhex(x['code']),x['compiled_va'])],compiled_finally_handlers=[names['System.@HandleFinally']])
  x['native_chunks']=index['ranges'][str(x['va'])]['chunks'];x['indexed_bytes']=sum(c['end']-c['start']for c in x['native_chunks']);x['outside_index_bytes']=x['size']-x['indexed_bytes'];assert x['outside_index_bytes']>=0
  for va,other in index['ranges'].items():
   if int(va)!=x['va']:assert not any(c['start']<x['va']+x['size']and x['va']<c['end']for c in other['chunks'])
 total=sum(x['size']for x in rows);assert total==11682 and total<=LIMIT
 r.update(schema=1,module='save-replay-07',accepted_count=COUNT,sources=sources(),full_native_bytes=total,indexed_bytes=sum(x['indexed_bytes']for x in rows),outside_index_bytes=sum(x['outside_index_bytes']for x in rows),deferred=json.loads((EXP/'retained-native.json').read_bytes()))
 r['dependencies']=dependencies(r,c,n,names,bindings,entries);r['negative_checks']=negatives(rows,c);r['fixture']=fixture(out,settings)
 return r
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args()
 if not a.freeze:assert json.loads((EXP/'inputs-sha256.json').read_bytes())==input_hashes()
 r=produce()
 if a.freeze:(EXP/'proof.json').write_bytes(encoded(r));(EXP/'inputs-sha256.json').write_bytes(encoded(input_hashes()))
 else:assert json.loads((EXP/'proof.json').read_bytes())==json.loads(encoded(r)),'Fresh complete proof differs'
 print(json.dumps({k:r[k]for k in ['accepted_count','full_native_bytes','indexed_bytes','outside_index_bytes','fixture']},indent=2))
if __name__=='__main__':main()
