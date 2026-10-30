"""Complete fresh MAP/CFG proof, runtime ABI and owned serialization fixtures."""
import argparse,copy,json,struct,subprocess,sys
from pathlib import Path
import build
from address_link import sha,image_bytes,replay_link
from fixed_image import compile_pascal
from season_constructor_bounds import constructor_body
sys.path.insert(0,str(build.D/'experiments/save-replay-01'))
from runtime_identity import normalized
EXP=build.EXP;D=build.D;ROOT=D.parent;COUNT=37

def encoded(value):return (json.dumps(value,indent=2,sort_keys=True,default=vars)+'\n').encode()
def sources():
 paths=['pascal-map-state/'+p.name for p in sorted((D/'recovered/pascal-map-state').iterdir())if p.suffix in ['.pas','.dpr','.inc']]
 paths+=['pascal-replay-codecs/C3SaveReaders.pas','pascal-replay-codecs/C3PacketCodecs.pas','pascal-save-replay/C3ReplayPackages.pas']
 return {p:sha((D/'recovered'/p).read_bytes())for p in paths}
def input_hashes():
 paths=['build.py','verify.py','integrate.py','edit_demo.py','season_constructor_bounds.py','../save-replay-04/proof.json','../save-replay-01/runtime_identity.py','../../toolchain/c3/address_link.py','../../toolchain/c3/graph_link.py','../../toolchain/c3/fixed_image.py','../../reference/native_ranges.json','../../reference/delphi_metadata.json','../../reference/library_matches.json']
 return {p:sha((EXP/p).read_bytes())for p in paths}
def link_proof(row):
 return {k:row[k]for k in ['compiled_va','size','compiled_sha256','native_sha256','instruction_sizes','patches','compiled_finally_handlers']}|{'schema':1,'native_va':row['va']}
def array_shape(pe,holder):
 ptr=struct.unpack('<I',image_bytes(pe,holder,4))[0];kind,length=image_bytes(pe,ptr,2)
 assert kind==17
 size,managed,variant,element=struct.unpack('<IIII',image_bytes(pe,ptr+2+length,16))
 assert(size,managed,variant,element)==(4,0,0xffffffff,0)
 return {'kind':17,'element_bytes':4,'managed_element':False,'variant_type':-1,'element_type_ref':0}
def dependencies(r,c,n,index,names,bindings,entries):
 used={p['compiled_target']for x in r['functions']for p in x['patches']};accepted={x['map_symbol']for x in r['functions']}
 stock=[];facades=[];globals=[];arrays=[]
 for symbol,at in sorted(names.items()):
  if at not in used:continue
  target=bindings.get(at)
  if target is None:continue
  if symbol.startswith('C3'):
   if symbol in accepted:continue
   if symbol in ['C3SeasonState.DefaultVectorA','C3SeasonState.DefaultVectorB','C3ScriptGlobals.SerialTypesClass','C3ScriptGlobals.SerialTypesDefault','C3PlayerState.PlayerClass']:
    globals.append({'symbol':symbol,'native_va':target,'width':4,'initial_sha256':sha(image_bytes(n,target,4)),'source_credit':False})
   else:facades.append({'symbol':symbol,'native_entry':target,'native_prefix_sha256':sha(image_bytes(n,target,32)),'prefix_size':32,'source_credit':False})
   continue
  if not symbol.startswith(('System.','Classes.','SysUtils.')):continue
  upper=min(x['address']for x in entries if x['segment']==1 and x['address']>at)
  code=image_bytes(c,at,upper-at);native=image_bytes(n,target,len(code));a,layout=normalized(c,code,at);b,other=normalized(n,native,target)
  assert a==b and layout==other,('stock ABI mismatch',symbol,hex(target))
  stock.append({'symbol':symbol,'native_entry':target,'compiled_map_span':len(code),'compiled_sha256':sha(code),'native_sha256':sha(native),'normalized_sha256':sha(a),'source_credit':False})
 for row in r['functions']:
  if not row['map_symbol'].startswith('C3ScriptGlobals.')or row['map_symbol'].split('.')[-1]not in ['BeforeSave','AfterSave','SaveScripts','BeforeLoad','AfterLoad','LoadScripts']:continue
  fs=[p for p in row['patches']if p['kind']=='image_memory'and p['native_target']in [0x70cdcc,0x70ce7c,0x70cf2c,0x70cfdc,0x70d08c,0x70d13c]]
  assert len(fs)==2
  for p in fs:assert array_shape(c,p['compiled_target'])==array_shape(n,p['native_target'])
  p=fs[0];arrays.append({'method':row['map_symbol'],'native_holder':p['native_target'],'shape':array_shape(n,p['native_target']),'source_credit':False})
 assert len(arrays)==6 and len(stock)>=10
 metadata=json.loads((D/'reference/delphi_metadata.json').read_bytes());classes=[]
 for row in r['classes']:
  native=next(x for x in metadata['classes']if x['name']==row['native']);assert row['size']==native['size']
  def managed(pe,vmt):
   ptr=struct.unpack('<I',image_bytes(pe,vmt-64,4))[0]
   if row['name']=='TSeasonLibrary':assert ptr==0;return []
   kind,length=image_bytes(pe,ptr,2);assert(kind,length)==(14,0)
   size,count,typ,offset=struct.unpack('<IIII',image_bytes(pe,ptr+2,16));assert(size,count,offset)==(0,1,4)
   return [offset]
  assert managed(c,row['compiled_vmt'])==managed(n,row['native_vmt'])
  classes.append({k:v for k,v in row.items()if k!='compiled_vmt'}|{'managed_offsets':managed(n,row['native_vmt']),'native_header_sha256':sha(image_bytes(n,row['native_vmt']-76,76))})
 return {'stock_abi_spans':stock,'native_facades':facades,'native_globals':globals,'script_argument_arrays':arrays,'season_classes':classes}
def fixture(out,settings):
 cfg=copy.deepcopy(settings);cfg.update(entry_point='StateChecks.dpr',output_image='StateChecks.exe');compile_pascal(out,cfg)
 test=subprocess.run([str(out/'src/build/StateChecks.exe')],capture_output=True,text=True,timeout=35)
 assert test.returncode==0,test.stdout+test.stderr
 fields=test.stdout.split();assert fields[0]=='checks'and fields[2]=='native_callbacks';checks=int(fields[1]);callbacks=int(fields[3]);assert checks>1000 and callbacks>0
 return {'checks':checks,'native_callbacks':callbacks,'scope':'Owned Delphi season constructor/layout, four-slot selection/cache invalidation, short-string 257-byte record lengths/clamping/stream position, integer/zero padding including negative and remainder cases, selected-index bounds, script callback argument and absent-handler contracts. Retained cache/reset and script invocation are explicit callbacks. Does not test natural game loads, child payloads or native backend equivalence.'}
def negatives(rows,c,n,names):
 results=[]
 def reject(case,call):
  try:call()
  except(ValueError,AssertionError)as error:results.append({'case':case,'rejected':True,'reason':str(error)})
  else:raise AssertionError('Invalid proof accepted '+case)
 for row in rows:
  code=bytes.fromhex(row['code']);at=row['compiled_va'];proof=link_proof(row)
  reject('truncated_'+format(row['va'],'08X'),lambda row=row,code=code,at=at,proof=proof:replay_link(code[:-1],at,c,row['va'],proof))
  bad=bytearray(code);bad[0]^=1
  reject('opcode_changed_'+format(row['va'],'08X'),lambda row=row,bad=bad,at=at,proof=proof:replay_link(bytes(bad),at,c,row['va'],proof))
 ctor=next(x for x in rows if x['va']==0x576d04);at=ctor['compiled_va'];code=bytes.fromhex(ctor['code']);upper=ctor['map_upper_bound']
 helpers=(names['System.@ClassCreate'],names['System.@AfterConstruction'])
 class Mutated:
  pass
 # Exact grammar rejection on a fresh independently decoded PE, not native-length slicing.
 original=c.get_data
 def changed_image(raw):
  pe=copy.deepcopy(c);rva=at-pe.OPTIONAL_HEADER.ImageBase;pe.set_bytes_at_rva(rva,raw);return pe
 for label,mutation in [('missing_vector_copy',lambda b:b.replace(b'\xa5',b'\x90',1)),('explicit_segment_copy',lambda b:b.replace(b'\xa5',b'\x64',1))]:
  bad=mutation(code);pe=changed_image(bad);reject(label,lambda pe=pe:constructor_body(pe,at,upper,helpers))
 reject('wrong_constructor_helper',lambda:constructor_body(c,at,upper,(helpers[0]+1,helpers[1])))
 return results
def produce():
 r,c,n,index,names,bindings,out,settings,entries=build.run();rows=r['functions'];assert len(rows)==COUNT and all(x['status']=='proved'for x in rows)
 for x in rows:
  x.update(name=x['map_symbol'].split('.',1)[1],status='full_pascal_exact',compiled_sha256=sha(bytes.fromhex(x['code'])),native_sha256=sha(bytes.fromhex(x['native'])),instruction_sizes=[i.size for i in build.p.decode(bytes.fromhex(x['code']),x['compiled_va'])],compiled_finally_handlers=[names['System.@HandleFinally']])
  symbols=build.code_symbols((out/'src/build/StateProbe.map').read_text(),c,x['map_symbol'].split('.')[0],allow_methods=True)
  x['map_upper_bound']=symbols[x['compiled_va']]['upper_bound'];x['native_upper_bound']=min(int(k)for k in index['ranges']if int(k)>x['va'])
  x['native_chunks']=index['ranges'][str(x['va'])]['chunks'];x['indexed_bytes']=sum(c['end']-c['start']for c in x['native_chunks']);x['outside_index_bytes']=x['size']-x['indexed_bytes'];assert x['outside_index_bytes']>=0
  for key,entry in index['ranges'].items():
   if int(key)!=x['va']:assert not any(c['start']<x['va']+x['size']and x['va']<c['end']for c in entry['chunks'])
 r.update(schema=1,module='save-replay-05',accepted_count=COUNT,sources=sources(),deferred=[{'va':0x78fffc,'status':'retained_native','reason':'Empty-except resume CFG needs a separate strict profile; zero new credit.'}])
 r['dependencies']=dependencies(r,c,n,index,names,bindings,entries);r['negative_checks']=negatives(rows,c,n,names);r['fixture']=fixture(out,settings);r.pop('classes')
 return r
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args()
 if not args.freeze:assert json.loads((EXP/'inputs-sha256.json').read_bytes())==input_hashes()
 r=produce()
 if args.freeze:
  (EXP/'proof.json').write_bytes(encoded(r));(EXP/'inputs-sha256.json').write_bytes(encoded(input_hashes()))
 else:assert json.loads((EXP/'proof.json').read_bytes())==json.loads(encoded(r)),'Fresh full proof differs'
 print(json.dumps({'accepted':COUNT,'indexed_bytes':sum(x['indexed_bytes']for x in r['functions']),'outside_index_bytes':sum(x['outside_index_bytes']for x in r['functions']),'fixture':r['fixture'],'negative_checks':len(r['negative_checks'])},indent=2))
if __name__=='__main__':main()
