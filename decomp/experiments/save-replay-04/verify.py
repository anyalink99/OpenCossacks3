"""Fresh complete Pascal/MAP/CFG proofs and explicit owned fixture contracts."""
import argparse,copy,json,struct,subprocess,sys
from pathlib import Path
import build
from address_link import image_bytes,sha,replay_link
from graph_link import bounded_body
from fixed_image import compile_pascal
sys.path.insert(0,str(build.D/'experiments/save-replay-01'))
from runtime_identity import normalized
EXP=build.EXP; D=build.D; ROOT=build.ROOT
COUNT=100
REUSED={0x73b8dc,0x599b04,0x86122c,0x8364a4,0x80ca14}

def encoded(value):
 return (json.dumps(value,indent=2,sort_keys=True,default=vars)+'\n').encode()

def sources():
 paths=['pascal-replay-codecs/'+p.name for p in sorted((D/'recovered/pascal-replay-codecs').iterdir())if p.suffix in ['.pas','.dpr','.inc']]
 paths+=['pascal-save-replay/C3ReplayPackages.pas']
 return {p:sha((D/'recovered'/p).read_bytes())for p in paths}

def input_hashes():
 paths=['build.py','verify.py','integrate.py','edit_demo.py',
 '../glscene-lifecycle-20261025/constructor_bounds.py','../object-graph-05/result_bounds.py',
 '../save-replay-01/runtime_identity.py','../../toolchain/c3/address_link.py',
 '../../toolchain/c3/graph_link.py','../../toolchain/c3/fixed_image.py',
 '../../reference/native_ranges.json','../../reference/delphi_metadata.json',
 '../../reference/library_matches.json']
 return {p:sha((EXP/p).read_bytes())for p in paths}

def link_proof(row):
 return {k:row[k]for k in ['compiled_va','size','compiled_sha256','native_sha256','instruction_sizes','patches','compiled_finally_handlers']}|{'schema':1,'native_va':row['va']}

def array_type(pe,holder):
 info=struct.unpack('<I',image_bytes(pe,holder,4))[0]
 kind,length=image_bytes(pe,info,2);assert kind==17
 cursor=info+2+length;size,managed,vartype,element=struct.unpack('<IIII',image_bytes(pe,cursor,16))
 assert (size,managed,vartype)==(1,0,17)
 elem=struct.unpack('<I',image_bytes(pe,element,4))[0];ek,el=image_bytes(pe,elem,2)
 assert ek==1
 ordinal,low,high=struct.unpack('<Bii',image_bytes(pe,elem+2+el,9));assert (ordinal,low,high)==(1,0,255)
 return {'kind':kind,'element_bytes':size,'managed_element':managed,'variant_type':vartype,'ordinal':ordinal,'min':low,'max':high}

def dependencies(report,c,n,index,names,bindings,entries):
 used={p['compiled_target']for row in report['functions']for p in row['patches']}
 stock=[];facades=[];globals=[]
 accepted={row['map_symbol']for row in report['functions']}
 allnames=dict(report['binding_names'])
 for at,target in bindings.items():
  if at not in used:continue
  candidates=[name for name,a in names.items()if a==at]
  if not candidates:continue
  name=next((name for name in candidates if name in allnames),candidates[0])
  if name in ['C3SaveReaders.'+x for x in ['PacketPool','DefaultVersion','DefaultMin','DefaultMax']]:
   section=next(s for s in n.sections if n.OPTIONAL_HEADER.ImageBase+s.VirtualAddress<=target and target+4<=n.OPTIONAL_HEADER.ImageBase+s.VirtualAddress+max(s.Misc_VirtualSize,s.SizeOfRawData))
   offset=target-n.OPTIONAL_HEADER.ImageBase-section.VirtualAddress
   if offset+4<=section.SizeOfRawData:initial={'sha256':sha(image_bytes(n,target,4))}
   else:assert offset>=section.SizeOfRawData;initial={'zero_fill':True}
   globals.append({'symbol':name,'native_va':target,'width':4,'initial':initial,'source_credit':False});continue
  if name.startswith('C3'):
   if name not in accepted:
    facades.append({'symbol':name,'native_entry':target,'prefix_bytes':32,'native_prefix_sha256':sha(image_bytes(n,target,32)),'source_credit':False})
   continue
  upper=min(x['address']for x in entries if x['segment']==1 and x['address']>at)
  code=image_bytes(c,at,upper-at);native=image_bytes(n,target,len(code))
  a,layout=normalized(c,code,at);b,other=normalized(n,native,target)
  assert a==b and layout==other,('stock ABI differs',name,hex(target))
  stock.append({'symbol':name,'native_entry':target,'compiled_map_span':len(code),'native_sha256':sha(native),'compiled_sha256':sha(code),'normalized_sha256':sha(a),'source_credit':False})
 assert len(stock)>=10
 holders=[at for at,target in bindings.items()if target==0x5b3c1c]
 assert len(holders)==1
 native_array=array_type(n,0x5b3c1c);assert array_type(c,holders[0])==native_array
 classes=[]
 for row in report['classes']:
  def init(pe,vmt):
   ptr=struct.unpack('<I',image_bytes(pe,vmt-64,4))[0]
   if row['name']=='TPacketWriter':assert ptr==0;return None
   kind,length=image_bytes(pe,ptr,2);assert (kind,length)==(14,0)
   size,count,typ,offset=struct.unpack('<IIII',image_bytes(pe,ptr+2,16));assert (size,count,offset)==(0,1,8)
   return {'offset':offset,'type':array_type(pe,typ)}
  a=init(c,row['compiled_vmt']);b=init(n,row['native_vmt']);assert a==b
  classes.append(row|{'managed_field':a,'native_header_sha256':sha(image_bytes(n,row['native_vmt']-76,76))})
 reused=[]
 for method,va in [('WriteBytes',0x5b4620),('WriteByte',0x5b4838)]:
  symbol='C3PacketCodecs.TPacketWire.'+method;at=names[symbol]
  upper=min(x['address']for x in entries if x['segment']==1 and x['address']>at)
  code,g=bounded_body(c,at,upper,profile='recovery');chunks=index['ranges'][str(va)]['chunks'];assert len(chunks)==1
  native=image_bytes(n,va,chunks[0]['end']-va)
  patches=build.p.prove_body(code,at,c,native,va,n,bindings)
  reused.append({'symbol':symbol,'native_va':va,'size':len(code),'compiled_va':at,'compiled_sha256':sha(code),'native_sha256':sha(native),'patches':patches,'graph':g,'source_credit':False,'reason':'Already accepted Pascal body; reused without new credit'})
 return {'stock_abi_spans':sorted(stock,key=lambda x:x['symbol']),'retained_facades':sorted(facades,key=lambda x:x['symbol']),'native_globals':sorted(globals,key=lambda x:x['symbol']),'dynamic_byte_array':native_array,'packet_classes':classes,'reused_pascal':reused}

def fixture(out,settings):
 cfg=copy.deepcopy(settings);cfg.update(entry_point='CodecsChecks.dpr',output_image='CodecsChecks.exe')
 compile_pascal(out,cfg)
 p=subprocess.run([str(out/'src/build/CodecsChecks.exe')],capture_output=True,text=True,timeout=35)
 assert p.returncode==0,p.stdout+p.stderr
 parts=p.stdout.strip().split();assert parts[0]=='checks' and parts[2]=='raw_models'
 checks=int(parts[1]);models=int(parts[3]);assert checks>=1400 and models>0
 return {'checks':checks,'raw_model_calls':models,'scope':'Owned Delphi packet writers/read wrappers, shared-string lifetime, scalar/bit widths, clamping, stream wire order, replay manager state and section writer filtering. Raw packet reading and complete-input packet loading are explicit fixture models. Child payloads, collections and metadata are explicit callbacks. No natural game loading/playback or native backend equivalence is claimed.'}

def negatives(rows,c,n,index,bindings):
 result=[]
 def reject(case,fn):
  try:fn()
  except (ValueError,AssertionError)as e:result.append({'case':case,'rejected':True,'reason':str(e)})
  else:raise AssertionError('Invalid proof accepted: '+case)
 for row in rows:
  code=bytes.fromhex(row['code']);at=row['compiled_va']
  reject('truncated_'+format(row['va'],'08X'),lambda row=row,code=code,at=at:replay_link(code[:-1],at,c,row['va'],link_proof(row)))
  altered=bytearray(code);altered[0]^=1
  reject('changed_opcode_'+format(row['va'],'08X'),lambda row=row,code=altered,at=at:replay_link(bytes(code),at,c,row['va'],link_proof(row)))
 return result

def produce():
 r,c,n,index,names,bindings,out,settings,entries=build.run()
 deferred=[];accepted=[];reused=[]
 for row in r['functions']:
  if row['status']!='proved':
   deferred.append({'map_symbol':row['map_symbol'],'va':row['va'],'status':'retained_native_fixture_boundary','source_credit':False})
   continue
  row.update(name=row['map_symbol'].split('.',1)[1],status='full_pascal_exact',compiled_sha256=sha(bytes.fromhex(row['code'])),native_sha256=sha(bytes.fromhex(row['native'])),instruction_sizes=[x.size for x in build.p.decode(bytes.fromhex(row['code']),row['compiled_va'])],compiled_finally_handlers=[names['System.@HandleFinally']])
  chunks=index['ranges'][str(row['va'])]['chunks'];row['native_chunks']=chunks;row['indexed_bytes']=sum(x['end']-x['start']for x in chunks);row['outside_index_bytes']=row['size']-row['indexed_bytes'];assert row['outside_index_bytes']==0
  for at,entry in index['ranges'].items():
   if int(at)!=row['va']:assert not any(x['start']<row['va']+row['size']and row['va']<x['end']for x in entry['chunks'])
  if row['va'] in REUSED:
   row.update(status='reused_pascal_exact',source_credit=False);reused.append(row)
  else:accepted.append(row)
 assert len(accepted)==COUNT and len(deferred)==5
 assert len(reused)==5
 r.update(schema=1,module='save-replay-04',functions=accepted,reused_typed_methods=reused,deferred=deferred,accepted_count=COUNT,sources=sources())
 r['dependencies']=dependencies(r,c,n,index,names,bindings,entries)
 r['negative_checks']=negatives(accepted,c,n,index,bindings)
 r['fixture']=fixture(out,settings)
 r.pop('classes')
 return r

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args()
 if not a.freeze:assert json.loads((EXP/'inputs-sha256.json').read_bytes())==input_hashes(),'Pinned verifier inputs changed'
 r=produce()
 if a.freeze:
  (EXP/'proof.json').write_bytes(encoded(r));(EXP/'inputs-sha256.json').write_bytes(encoded(input_hashes()))
 else:
  assert json.loads((EXP/'proof.json').read_bytes())==json.loads(encoded(r)),'Fresh proof differs'
  layer=next(x for x in json.loads((D/'recovered/project.json').read_bytes())['pascal_layers']if x.get('module')=='save-replay-04')
  assert len(layer['functions'])==COUNT and {x['path']:x['sha256']for x in layer['sources']}==r['sources']
  for row in r['functions']:assert next(x for x in layer['functions']if x['va']==row['va'])['link_proof']==link_proof(row)
 print(json.dumps({'status':'passed','accepted':COUNT,'indexed_bytes':sum(x['indexed_bytes']for x in r['functions']),'fixture':r['fixture'],'negative_checks':len(r['negative_checks']),'stock_abi_spans':len(r['dependencies']['stock_abi_spans'])}))
if __name__=='__main__':main()
