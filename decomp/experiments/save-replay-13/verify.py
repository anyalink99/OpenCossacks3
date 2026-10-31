"""Strict complete player object-graph proof and owned format fixtures."""
import argparse,copy,json,struct,subprocess,sys
from pathlib import Path
import build
from address_link import sha,image_bytes,replay_link
from fixed_image import compile_pascal
sys.path.insert(0,str(build.D/'experiments/save-replay-01'))
from runtime_identity import normalized
EXP=build.EXP;D=build.D;ROOT=D.parent;COUNT=54;LIMIT=30000

def encoded(v):return(json.dumps(v,indent=2,sort_keys=True,default=vars)+'\n').encode()
def sources():
 paths=['pascal-save-state/'+p.name for p in sorted((D/'recovered/pascal-save-state').iterdir())if p.suffix in ['.pas','.dpr','.inc']]
 for dirname in ['pascal-player-graph','pascal-osw-values','pascal-osw-document','pascal-osw-properties','pascal-camera-presets','pascal-save-extensions','pascal-scene-state','pascal-environment-state','pascal-map-state','pascal-replay-codecs','pascal-save-replay']:
  paths +=[dirname+'/'+p.name for p in sorted((D/'recovered'/dirname).iterdir())if p.suffix in ['.pas','.inc']]
 return{p:sha((D/'recovered'/p).read_bytes())for p in paths}

def input_hashes():
 paths=[p.name for p in EXP.iterdir()if p.suffix=='.py']+['targets.json','retained-native.json','native-bindings.json','pak-usage.json']
 paths +=['../save-replay-'+x+'/proof.json'for x in ['04','05','06','07','08','09','10','11','12']]
 paths += ['../save-replay-01/runtime_identity.py','../glscene-lifecycle-20261025/constructor_bounds.py','../../toolchain/c3/ghidra_rpc_pilot.py','../../toolchain/c3/address_link.py','../../toolchain/c3/graph_link.py','../../toolchain/c3/fixed_image.py','../../reference/native_ranges.json','../../reference/delphi_metadata.json','../../reference/library_matches.json']
 return{p:sha((EXP/p).read_bytes())for p in sorted(paths)}

def link_proof(r):return{k:r[k]for k in ['compiled_va','size','compiled_sha256','native_sha256','instruction_sizes','patches','compiled_finally_handlers']}|{'schema':1,'native_va':r['va']}
def dependencies(r,c,n,names,bindings,entries):
 used={p['compiled_target']for row in r['functions']for p in row['patches']};accepted={x['map_symbol']for x in r['functions']};stock=[];facades=[];globals=[]
 for name,at in sorted(names.items()):
  if at not in used or at not in bindings:continue
  target=bindings[at]
  if name.startswith('C3'):
   if name in accepted:continue
   if '.Import_' in name or any(e['address']==at and e['segment']>1 for e in entries):
    width=256 if name=='C3OSWUtilities.Table'else 4;rva=target-n.OPTIONAL_HEADER.ImageBase;section=next(q for q in n.sections if q.VirtualAddress<=rva and rva+width<=q.VirtualAddress+q.Misc_VirtualSize)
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
 key=image_bytes(c,names['C3PakFiles.XorKey'],16);assert key==image_bytes(n,0x8fb30c,16)==bytes([152,131,132,142,130,159,131,146,158,131,130,154,143,132,159,137])
 metadata=json.loads((D/'reference/delphi_metadata.json').read_bytes());owner=next(x for x in metadata['classes']if x['name']=='TOSWPakFileStream');assert owner['size']==56 and owner['parent_name']=='TStream'
 read=next(x for x in owner['virtual_methods']if x['offset']==12);assert read['address']==0x89cbe0 and int.from_bytes(image_bytes(n,owner['vmt']+12,4),'little')==0x89cbe0
 assert next(x for x in r['functions']if x['va']==0x89cbe0)['size']==152
 from abi_types import validate
 return {'stock_abi_spans':stock,'native_facades':facades,'native_globals':globals,'managed_types':validate(c,n,names,bindings),'xor_key':{'native_va':0x8fb30c,'size':16,'sha256':sha(key)},'unindexed_read_owner':{'class':'TOSWPakFileStream','vmt':owner['vmt'],'slot_offset':12,'entry':read['address'],'full_size':152},'borrowed_prefixes':'Player, machine, decal and terrain views preserve native offsets. Native game instances remain owned by the engine. Synthetic Delphi objects in fixtures are isolated stand-ins, never native game allocations.'}

def fixture(out,settings):
 cfg=copy.deepcopy(settings);cfg.update(entry_point='SaveStateChecks.dpr',output_image='SaveStateChecks.exe');compile_pascal(out,cfg)
 t=subprocess.run([str(out/'src/build/SaveStateChecks.exe')],capture_output=True,text=True,timeout=35)
 assert t.returncode==0,t.stdout+t.stderr
 v=t.stdout.split();assert v[0]=='checks'and v[2]=='models';checks=int(v[1]);models=int(v[3]);assert checks>=5000 and models>0
 return{'checks':checks,'model_calls':models,'scope':'Owned synthetic PACK/PACZ archives and memory streams; XOR table/name parsing, cached/uncached payload reads, seeking/clamping, duplicates, path search and listing. Legacy/current terrain layouts, height lattice, dirty cells/blocks, all 56 geometry callbacks, numeric/hex/text utilities. Native services use opt-in models; natural game saves/replays and native rendering/backend equivalence are not exercised.'}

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
 adapted=[x for x in rows if isinstance(x['graph'],dict)and x['graph'].get('profile')=='d7-map-scalar-result-finally-bounds-v1'];assert adapted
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
 for row in rows:
  if not isinstance(row['graph'],dict):continue
  at=row['compiled_va'];upper=row['map_upper_bound'];profile=row['graph'].get('profile')
  def mutate(where,value):
   data=bytearray(c.__data__);data[c.get_offset_from_rva(where-c.OPTIONAL_HEADER.ImageBase)]=value;return build.p.load_pe(bytes(data))
  if profile=='d7-pak-managed-constructor-bounds-v1':
   create=row['graph'].get('create',0)
   def ctor(pe=c,create=0):return build.pak_constructor(pe,at,upper,create or row['_names']['System.@ClassCreate'],row['_names']['System.@AfterConstruction'],row['_names']['System.@HandleFinally'])
   reject('pak_constructor_wrong_runtime',lambda:ctor(create=1))
   reject('pak_constructor_wrong_prologue',lambda:ctor(mutate(at,0x90)))
  if profile=='d7-conditional-text-finally-bounds-v1':
   h=row['graph']['frames'][0]['handler'];rt=row['compiled_finally_handlers'][0];clear=row['_names']['System.@LStrClr']
   reject('text_else_wrong_clear_runtime',lambda:build.conditional_body(c,at,upper,rt,clear+1))
   reject('text_else_bad_else_opcode',lambda:build.conditional_body(mutate(h+7,0x90),at,upper,rt,clear))
   reject('text_else_bad_handler_runtime',lambda:build.conditional_body(c,at,upper,rt+1,clear))
 for row in rows:
  if row['va'] not in [0x82ed00,0x82ed4c]:continue
  code=bytes.fromhex(row['code']);at=row['compiled_va'];offsets=[i.address for i in build.p.decode(code,at)if bytes(i.bytes)==b'\xa4'];assert offsets
  for where in offsets:
   bad=bytearray(c.__data__);bad[c.get_offset_from_rva(where-c.OPTIONAL_HEADER.ImageBase)]=0x64
   reject('packed_record_foreign_prefix_'+str(where),lambda:build.copy_body(build.p.load_pe(bytes(bad)),at,row['map_upper_bound'],profile='recovery'))
 total=sum(r['size']for r in rows)
 def enforce_cap(cap):assert total<=cap
 reject('full_native_bytes_cap_'+str(total-1),lambda:enforce_cap(total-1));enforce_cap(LIMIT)
 return tests
def produce():
 r,c,n,index,names,bindings,out,settings,entries=build.run();r['attempted']=[{'va':x['va'],'symbol':x['map_symbol'],'status':x['status']}for x in r['functions']if x['status']!='proved' or x['va']==0x89cc80];rows=[x for x in r['functions']if x['status']=='proved'and x['va']!=0x89cc80];r['functions']=rows;assert len(rows)==COUNT,(len(rows),COUNT)
 for x in rows:
  x.update(name=x['map_symbol'].split('.',1)[1],status='full_pascal_exact',compiled_sha256=sha(bytes.fromhex(x['code'])),native_sha256=sha(bytes.fromhex(x['native'])),instruction_sizes=[i.size for i in build.p.decode(bytes.fromhex(x['code']),x['compiled_va'])],compiled_finally_handlers=[names['System.@HandleFinally']])
  x['native_chunks']=index['ranges'].get(str(x['va']),{'chunks':[]})['chunks'];x['indexed_bytes']=sum(c['end']-c['start']for c in x['native_chunks']);x['outside_index_bytes']=x['size']-x['indexed_bytes'];assert x['outside_index_bytes']>=0
  for va,other in index['ranges'].items():
   if int(va)!=x['va']:assert not any(c['start']<x['va']+x['size']and x['va']<c['end']for c in other['chunks'])
 total=sum(x['size']for x in rows);assert total<=LIMIT
 r.update(schema=1,module='save-replay-13',accepted_count=COUNT,sources=sources(),full_native_bytes=total,indexed_bytes=sum(x['indexed_bytes']for x in rows),outside_index_bytes=sum(x['outside_index_bytes']for x in rows),deferred=json.loads((EXP/'retained-native.json').read_bytes()))
 r['dependencies']=dependencies(r,c,n,names,bindings,entries)
 for row in rows:row['_names']=names
 r['negative_checks']=negatives(rows,c)
 for row in rows:del row['_names']
 r['fixture']=fixture(out,settings)
 usage=json.loads((EXP/'pak-usage.json').read_bytes());assert usage['binary_sha256']==sha((D/'game/cossacks.exe').read_bytes())
 for edge in usage['native_call_edges']:
  call=build.p.decode(image_bytes(n,edge['instruction'],5),edge['instruction']);assert len(call)==1 and call[0].mnemonic=='call'and call[0].operands[0].type==2 and call[0].operands[0].imm==edge['target']
  assert any(x['start']<=edge['instruction']<x['end']for x in index['ranges'][str(edge['caller'])]['chunks'])
 owner=next(x for x in json.loads((D/'reference/delphi_metadata.json').read_bytes())['classes']if x['name']==usage['property']['class']);prop=next(x for x in owner['properties']if x['name']==usage['property']['name']);assert prop['get']=={'kind':'Field','value':56}and prop['type']=='TOSWPakCollection'
 r['pak_usage']=usage
 return r
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args()
 if not a.freeze:assert json.loads((EXP/'inputs-sha256.json').read_bytes())==input_hashes()
 r=produce()
 if a.freeze:(EXP/'proof.json').write_bytes(encoded(r));(EXP/'inputs-sha256.json').write_bytes(encoded(input_hashes()))
 else:assert json.loads((EXP/'proof.json').read_bytes())==json.loads(encoded(r)),'Fresh complete proof differs'
 print(json.dumps({k:r[k]for k in ['accepted_count','full_native_bytes','indexed_bytes','outside_index_bytes','fixture']},indent=2))
if __name__=='__main__':main()
