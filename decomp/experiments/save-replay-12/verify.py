"""Strict complete player object-graph proof and owned format fixtures."""
import argparse,copy,json,struct,subprocess,sys
from pathlib import Path
import build
from address_link import sha,image_bytes,replay_link
from fixed_image import compile_pascal
sys.path.insert(0,str(build.D/'experiments/save-replay-01'))
from runtime_identity import normalized
EXP=build.EXP;D=build.D;ROOT=D.parent;COUNT=1;LIMIT=10000

def encoded(v):return(json.dumps(v,indent=2,sort_keys=True,default=vars)+'\n').encode()
def sources():
 paths=['pascal-player-graph/'+p.name for p in sorted((D/'recovered/pascal-player-graph').iterdir())if p.suffix in ['.pas','.dpr','.inc']]
 paths+=['pascal-scene-state/C3StateWire.pas','pascal-scene-state/C3MachineState.pas']
 return{p:sha((D/'recovered'/p).read_bytes())for p in paths}

def input_hashes():
 paths=['build.py','verify.py','integrate.py','edit_demo.py','targets.json','retained-native.json','../save-replay-04/proof.json','../save-replay-05/proof.json','../save-replay-06/proof.json','../save-replay-07/proof.json','scalar_result_bounds.py','native-bindings.json','../save-replay-08/proof.json','../save-replay-09/proof.json','../save-replay-10/proof.json','../save-replay-11/proof.json','../../toolchain/c3/ghidra_rpc_pilot.py','../save-replay-01/runtime_identity.py','../../toolchain/c3/address_link.py','../../toolchain/c3/graph_link.py','../../toolchain/c3/fixed_image.py','../../reference/native_ranges.json','../../reference/delphi_metadata.json','../../reference/library_matches.json']
 return{p:sha((EXP/p).read_bytes())for p in paths}
def link_proof(r):return{k:r[k]for k in ['compiled_va','size','compiled_sha256','native_sha256','instruction_sizes','patches','compiled_finally_handlers']}|{'schema':1,'native_va':r['va']}
def dependencies(r,c,n,names,bindings,entries):
 used={p['compiled_target']for row in r['functions']for p in row['patches']};accepted={x['map_symbol']for x in r['functions']};stock=[];facades=[];globals=[]
 for name,at in sorted(names.items()):
  if at not in used or at not in bindings:continue
  target=bindings[at]
  if name.startswith('C3'):
   if name in accepted:continue
   if name=='C3ObjectGraph.Import_ReferenceTags' or any(e['address']==at and e['segment']>1 for e in entries):
    width=4;rva=target-n.OPTIONAL_HEADER.ImageBase;section=next(q for q in n.sections if q.VirtualAddress<=rva and rva+width<=q.VirtualAddress+q.Misc_VirtualSize)
    if rva+width<=section.VirtualAddress+section.SizeOfRawData:initial=image_bytes(n,target,width);storage='file-backed'
    else:assert rva>=section.VirtualAddress+section.SizeOfRawData;initial=b'\0'*width;storage='PE zero-filled virtual tail'
    globals.append({'symbol':name,'native_va':target,'width':width,'storage':storage,'initial_sha256':sha(initial),'source_credit':False})
   else:facades.append({'symbol':name,'native_entry':target,'prefix_size':32,'native_prefix_sha256':sha(image_bytes(n,target,32)),'source_credit':False})
   continue
  if not name.startswith(('System.','Classes.','SysUtils.','DateUtils.')):continue
  upper=min(x['address']for x in entries if x['segment']==1 and x['address']>at)
  if name=='SysUtils.IntToStr.Integer':
   code,_=build.bounded_body(c,at,upper,profile='recovery');original,_=build.bounded_body(n,target,target+32,profile='recovery');assert len(code)==len(original)==29
  else:code=image_bytes(c,at,upper-at);original=image_bytes(n,target,len(code))
  a,la=normalized(c,code,at);b,lb=normalized(n,original,target)
  assert a==b and la==lb,('stock ABI mismatch',name,hex(target))
  stock.append({'symbol':name,'native_entry':target,'compiled_map_span':len(code),'compiled_sha256':sha(code),'native_sha256':sha(original),'normalized_sha256':sha(a),'source_credit':False})
 assert len(stock)>=6
 slot=names['C3ObjectGraph.Import_ReferenceTags'];table=struct.unpack('<I',image_bytes(n,0x8fc4f0,4))[0]
 tags=[]
 for i in range(7):
  at=struct.unpack('<I',image_bytes(n,table+4*i,4))[0];length=struct.unpack('<I',image_bytes(n,at-4,4))[0]
  assert 0<length<64
  tags.append(image_bytes(n,at,length).decode('ascii'))
 assert tags==['TXGameObject','TXGroup','TXPlayer','i','u','g','p']
 return {'stock_abi_spans':stock,'native_facades':facades,'native_globals':globals,'imported_reference_table':{'address_getter_symbol':'C3ObjectGraph.ReferenceTagsAddress','getter_sha256':sha(image_bytes(c,names['C3ObjectGraph.ReferenceTagsAddress'],6)),'slot':slot,'compiled_target_map_symbol':'C3GraphNames.ReferenceTags','native_slot':0x8fc4f0,'native_table':table,'entries':tags,'native_table_sha256':sha(image_bytes(n,table,28)),'source_credit':False},'borrowed_prefixes':'Object vectors+44/48/4C/50, scene+5C, model+A4, player+A8, parameter library+C8, child parts+CC/D0/D4/D8, scalar pair+148, version flag+1A8. Model definition identity+1B8; configuration offsets are independently checked by complete native instruction correspondence. Never allocate/copy/free these native views as owning game objects.'}

def fixture(out,settings):
 cfg=copy.deepcopy(settings);cfg.update(entry_point='PlayerGraphChecks.dpr',output_image='PlayerGraphChecks.exe');compile_pascal(out,cfg)
 t=subprocess.run([str(out/'src/build/PlayerGraphChecks.exe')],capture_output=True,text=True,timeout=35)
 assert t.returncode==0,t.stdout+t.stderr
 v=t.stdout.split();assert v[0]=='checks'and v[2]=='models';checks=int(v[1]);models=int(v[3]);assert checks>=5000 and models>0
 return{'checks':checks,'model_calls':models,'scope':'Owned synthetic object views and strict memory streams; native factories/codecs/configuration lookups are opt-in models. Versions0..5, all seven native reference tag names and unknown tag, queued callback arguments, byte/vector/pair layout, conditional state parameters, virtual slots38/A4, recursive source loading, unresolved/skipped child result, cache/render caller dispatch, every truncated fixture prefix and caller stream ownership. Native codec payload equivalence, active animation/state paths and natural game saves/replays are not executed.'}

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
 # The scalar-result adapter must reject invalid exception registrations,
 # frame counts, cleanup backjumps and non-grammar return instructions.
 adapted=[x for x in rows if isinstance(x['graph'],dict)and x['graph']['profile']=='d7-map-scalar-result-finally-bounds-v1'];assert adapted
 for row in adapted:
  at=row['compiled_va'];upper=row['map_upper_bound'];runtime=row['compiled_finally_handlers'][0]
  g=row['graph'];frame=g['frames'][0];continuation=frame['continuation'];handler=frame['handler']
  def mutated(address,value):
   raw=bytearray(c.__data__);offset=c.get_offset_from_rva(address-c.OPTIONAL_HEADER.ImageBase);raw[offset]=value
   return build.p.load_pe(bytes(raw))
  def run(pe=c,frames=1,rt=runtime):return build.result_body(pe,at,upper,rt,frames)
  suffix=format(row['va'],'08X')
  reject('bad_frame_count_'+suffix,lambda:run(frames=2))
  reject('bad_runtime_identity_'+suffix,lambda:run(rt=runtime+1))
  reject('bad_prologue_'+suffix,lambda:run(mutated(at,0x90)))
  reject('bad_epilogue_opcode_'+suffix,lambda:run(mutated(continuation,0x90)))
  reject('bad_cleanup_backjump_'+suffix,lambda:run(mutated(handler+5,0x90)))
  reject('bad_registration_fs_'+suffix,lambda:run(mutated(frame['registration']+8,0x90)))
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
 total=sum(x['size']for x in rows);assert total==5284 and total<=LIMIT
 r.update(schema=1,module='save-replay-12',accepted_count=COUNT,sources=sources(),full_native_bytes=total,indexed_bytes=sum(x['indexed_bytes']for x in rows),outside_index_bytes=sum(x['outside_index_bytes']for x in rows),deferred=json.loads((EXP/'retained-native.json').read_bytes()))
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
