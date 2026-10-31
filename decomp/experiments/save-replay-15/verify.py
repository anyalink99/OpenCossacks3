"""Complete terrain backend / OSW serialization proof and owned fixtures."""
import argparse,copy,json,struct,subprocess,sys
from pathlib import Path
import build
from address_link import sha,image_bytes,replay_link
from fixed_image import compile_pascal
sys.path.insert(0,str(build.D/'experiments/save-replay-01'))
from runtime_identity import normalized
EXP=build.EXP;D=build.D;ROOT=D.parent;COUNT=28;LIMIT=30000

def encoded(v):return(json.dumps(v,indent=2,sort_keys=True,default=vars)+'\n').encode()
def sources():
 return {'pascal-terrain-osw/'+p.name:sha(p.read_bytes())for p in sorted((D/'recovered/pascal-terrain-osw').iterdir())if p.suffix in ['.pas','.dpr','.inc']}

def input_hashes():
 paths=[p.name for p in EXP.iterdir()if p.suffix=='.py']+['targets.json','retained-native.json','native-bindings.json']
 paths+=['../save-replay-'+x+'/proof.json'for x in ['04','05','06','07','08','09','10','11','12','13','14']]
 paths+=['../save-replay-14/short_string_bounds.py','../save-replay-13/scalar_result_bounds.py','../save-replay-01/runtime_identity.py','../glscene-lifecycle-20261025/constructor_bounds.py','../../toolchain/c3/ghidra_rpc_pilot.py','../../toolchain/c3/address_link.py','../../toolchain/c3/graph_link.py','../../toolchain/c3/recovery_seh.py','../../toolchain/c3/fixed_image.py','../../reference/native_ranges.json','../../reference/delphi_metadata.json','../../reference/library_matches.json']
 paths += ['../../recovered/'+folder+'/'+p.name for folder in ['pascal-terrain-mesh','pascal-osw-document','pascal-osw-properties']for p in (D/'recovered'/folder).iterdir()if p.suffix in ['.pas','.dpr','.inc']]
 paths += ['../../recovered/pascal-glscene-data-01/common/PersistentClasses.pas']
 return {p:sha((EXP/p).read_bytes())for p in sorted(paths)}

def link_proof(r):return{k:r[k]for k in ['compiled_va','size','compiled_sha256','native_sha256','instruction_sizes','patches','compiled_finally_handlers']}|{'schema':1,'native_va':r['va']}
def dependencies(r,c,n,names,bindings,entries):
 used={p['compiled_target']for row in r['functions']for p in row['patches']};accepted={x['map_symbol']for x in r['functions']};stock=[];facades=[];globals=[]
 for name,at in sorted(names.items()):
  if at not in used or at not in bindings:continue
  target=bindings[at]
  if name.startswith('C3'):
   if name in accepted:continue
   if '.Import_' in name or any(e['address']==at and e['segment']>1 for e in entries):
    width={'C3OSWSerialization.UTF8Trails':256,'C3OSWSerialization.UTF8Offsets':24,'C3OSWProfiles.EventNames':16,'C3OSWProfiles.CycleOptions':16,'C3OSWErrors.FilerResource':8}.get(name,4);rva=target-n.OPTIONAL_HEADER.ImageBase;section=next(q for q in n.sections if q.VirtualAddress<=rva and rva+width<=q.VirtualAddress+q.Misc_VirtualSize)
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
 metadata=json.loads((D/'reference/delphi_metadata.json').read_bytes());classes=[]
 for name,slot,size in [('TOSWCoordinates',0x890314,48),('TXRenderShaderLODList',0x5464a8,48),('EReadError',0x421fc4,12),('EFilerException',0x89d430,12)]:
  cls=next(x for x in metadata['classes']if x['name']==name);assert cls['size']==size and cls['vmt_header']==slot and int.from_bytes(image_bytes(n,slot,4),'little')==cls['vmt']
  classes.append({'name':name,'native_slot':slot,'native_size':size,'managed_fields':cls['managed_fields'],'allocation_policy':'Retain original native VMT and parent constructors. Source prefixes are borrowed views; fixture stand-ins are isolated owned Delphi objects.'})
 # The standalone fixture imports the same immutable GLScene UTF-8 tables.
 expected_trails=bytes(0 if i<0xc0 else 1 if i<0xe0 else 2 if i<0xf0 else 3 if i<0xf8 else 4 if i<0xfc else 5 for i in range(256))
 expected_offsets=struct.pack('<6I',0,0x3080,0xe2080,0x3c82080,0xfa082080,0x82082080)
 assert image_bytes(n,0x8fb31c,256)==expected_trails
 assert image_bytes(n,0x8fb41c,24)==expected_offsets
 assert image_bytes(n,0x8fb434,32)==struct.pack('<8I',0xffff,0x7fffffff,0xfffd,10,0x10000,0x3ff,0xd800,0xdc00)
 return {'stock_abi_spans':stock,'native_facades':facades,'native_globals':globals,'native_classes':classes,'scope':'28 complete source bodies. Native coordinate/resource factories, bucket storage, OSW node storage/flag writer and error resource strings remain explicit boundaries; models earn no source credit.'}

def fixture(out,settings):
 cfg=copy.deepcopy(settings);cfg.update(entry_point='TerrainOSWChecks.dpr',output_image='TerrainOSWChecks.exe');compile_pascal(out,cfg)
 t=subprocess.run([str(out/'src/build/TerrainOSWChecks.exe')],capture_output=True,text=True,timeout=35)
 assert t.returncode==0,t.stdout+t.stderr
 v=t.stdout.split();assert v[0]=='checks'and v[2]=='models';checks=int(v[1]);models=int(v[3]);assert checks>=75000 and models>0
 return {'checks':checks,'model_calls':models,'scope':'Owned isolated Delphi objects and trees: masks/corners/templates, bounds/detail aggregation, definition initialization, constructor matrix/vector ordering, explicit height-event invocation, cliff batch callback pairs, all non-surrogate BMP values and 4096 supplementary UTF-8 samples plus legacy quirks, GUI event/hint serialization, player profile/time/ping serialization, cycle collection modes and original error classes. Factories/storage/services use opt-in models; natural game loading, graphics callbacks and rendered output are untested.'}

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
  if row['map_symbol']!='C3TerrainNodes.TBaseNode.Create':continue
  at=row['compiled_va'];upper=row['map_upper_bound'];g=row['graph'];helpers=(row['_names']['System.@ClassCreate'],row['_names']['System.@AfterConstruction'])
  def mutate(where,value):
   data=bytearray(c.__data__);data[c.get_offset_from_rva(where-c.OPTIONAL_HEADER.ImageBase)]=value;return build.p.load_pe(bytes(data))
  def matrix(pe=c,h=helpers):return build.matrix_constructor_body(pe,at,upper,h)
  reject('matrix_wrong_allocator',lambda:matrix(h=(helpers[0]+1,helpers[1])))
  reject('matrix_wrong_afterconstruction',lambda:matrix(h=(helpers[0],helpers[1]+1)))
  reject('matrix_missing_allocation_guard',lambda:matrix(mutate(g['allocation_guard'],0x90)))
  reject('matrix_bad_fs_unlink',lambda:matrix(mutate(g['fs_unlink'],0x90)))
  copies=[i.address for i in build.p.decode(bytes.fromhex(row['code']),at)if bytes(i.bytes)==b'\xf3\xa5'];assert len(copies)==1
  reject('matrix_foreign_copy_segment',lambda:matrix(mutate(copies[0],0x64)))
 total=sum(r['size']for r in rows)
 def enforce_cap(cap):assert total<=cap
 reject('full_native_bytes_cap_'+str(total-1),lambda:enforce_cap(total-1));enforce_cap(LIMIT)
 return tests
def produce():
 r,c,n,index,names,bindings,out,settings,entries=build.run();r['attempted']=[{'va':x['va'],'symbol':x['map_symbol'],'status':x['status']}for x in r['functions']if x['status']!='proved'];rows=[x for x in r['functions']if x['status']=='proved'];r['functions']=rows;assert len(rows)==COUNT,(len(rows),COUNT)
 for x in rows:
  x.update(name=x['map_symbol'].split('.',1)[1],status='full_pascal_exact',compiled_sha256=sha(bytes.fromhex(x['code'])),native_sha256=sha(bytes.fromhex(x['native'])),instruction_sizes=[i.size for i in build.p.decode(bytes.fromhex(x['code']),x['compiled_va'])],compiled_finally_handlers=[names['System.@HandleFinally']])
  x['native_chunks']=[{'start':max(c['start'],x['va']),'end':min(c['end'],x['va']+x['size'])}for c in index['ranges'].get(str(x['va']),{'chunks':[]})['chunks']if c['start']<x['va']+x['size']and x['va']<c['end']];x['indexed_bytes']=sum(c['end']-c['start']for c in x['native_chunks']);x['outside_index_bytes']=x['size']-x['indexed_bytes'];assert x['outside_index_bytes']>=0
  for va,other in index['ranges'].items():
   if int(va)!=x['va']:assert not any(c['start']<x['va']+x['size']and x['va']<c['end']for c in other['chunks'])
 total=sum(x['size']for x in rows);assert total<=LIMIT
 r.update(schema=1,module='save-replay-15',accepted_count=COUNT,sources=sources(),full_native_bytes=total,indexed_bytes=sum(x['indexed_bytes']for x in rows),outside_index_bytes=sum(x['outside_index_bytes']for x in rows),deferred=json.loads((EXP/'retained-native.json').read_bytes()))
 r['dependencies']=dependencies(r,c,n,names,bindings,entries)
 for row in rows:row['_names']=names
 r['negative_checks']=negatives(rows,c)
 for row in rows:del row['_names']
 r['fixture']=fixture(out,settings)

 return r
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args()
 if not a.freeze:assert json.loads((EXP/'inputs-sha256.json').read_bytes())==input_hashes()
 r=produce()
 if a.freeze:(EXP/'proof.json').write_bytes(encoded(r));(EXP/'inputs-sha256.json').write_bytes(encoded(input_hashes()))
 else:assert json.loads((EXP/'proof.json').read_bytes())==json.loads(encoded(r)),'Fresh complete proof differs'
 print(json.dumps({k:r[k]for k in ['accepted_count','full_native_bytes','indexed_bytes','outside_index_bytes','fixture']},indent=2))
if __name__=='__main__':main()
