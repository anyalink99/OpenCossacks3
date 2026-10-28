"""Fresh compiler/MAP/CFG proof and owned graph fixtures; no game process."""
import argparse,copy,json,subprocess,sys
from pathlib import Path
import build
from address_link import image_bytes,replay_link,load_pe,sha
from fixed_image import compile_pascal
EXP=build.EXP;D=build.D;ROOT=build.ROOT
sys.path.insert(0,str(EXP.parent/'save-replay-01'))
from runtime_identity import normalized

def encoded(x):return (json.dumps(x,indent=2,sort_keys=True,default=lambda x:vars(x))+'\n').encode()
def sources():
 rows=['pascal-osw-graph/'+x for x in ['C3OSWGraph.pas','GraphProbe.dpr','GraphChecks.dpr']]
 rows+=['pascal-osw-codecs/C3OSWCodecs.pas','pascal-castle-import/C3CastleImport.pas','pascal-castle-import/ParserNodes.inc','pascal-map-io/C3MapNative.pas']
 return {x:sha((D/'recovered'/x).read_bytes())for x in rows}

def link_proof(row):
 return {k:row[k]for k in ['compiled_va','size','compiled_sha256','native_sha256','instruction_sizes','patches','compiled_finally_handlers']}|{'schema':1,'native_va':row['va']}
def fixture(out,settings):
 cfg=copy.deepcopy(settings);cfg.update(entry_point='GraphChecks.dpr',output_image='GraphChecks.exe')
 compile_pascal(out,cfg)
 result=subprocess.run([str(out/'src/build/GraphChecks.exe')],capture_output=True,text=True,timeout=35)
 if result.returncode:raise ValueError('Owned graph fixture failed: '+result.stdout+result.stderr)
 checks=int(result.stdout.strip().rsplit(' ',1)[1]);assert checks==154
 return {'checks':checks,'scope':'owned native-layout node/parser/reference lifetime, independent golden node bytes, binary reader and append behavior, textual reference import and nested cache scopes; regex engine, copy/advanced lookup, list storage and file access are explicit models; no engine execution'}
def stock(report,c,n,names,entries):
 used={q['compiled_target']for row in report['functions']for q in row['patches']};rows=[]
 for name,target in report['bindings'].items():
  if name.startswith('C3')or name not in names or names[name]not in used:continue
  at=names[name];upper=min(r['address']for r in entries if r['segment']==1 and r['address']>at)
  if name=='SysUtils.FreeAndNil':
   code,cg=build.bounded_body(c,at,upper,profile='recovery');original,ng=build.bounded_body(n,target,target+512,profile='recovery');assert len(code)==len(original)
   bounds={'compiled':cg,'native':ng,'basis':'independent closed compiler MAP/CFG and native CFG; following unit data excluded'}
  else:code=image_bytes(c,at,upper-at);original=image_bytes(n,target,len(code));bounds={'basis':'complete named MAP symbol span'}
  a,layout=normalized(c,code,at);b,other=normalized(n,original,target)
  if a!=b or layout!=other:raise ValueError('Stock ABI span differs: '+name)
  rows.append({'symbol':name,'native_entry':target,'compiled_map_span':len(code),'native_sha256':sha(original),'compiled_sha256':sha(code),'normalized_sha256':sha(a),'source_credit':False,'bounds':bounds})
 assert {'SysUtils.Trim','SysUtils.FreeAndNil','System.@LStrDelete','System.TObject.Destroy','System.@UniqueStringA'} <= {r['symbol']for r in rows}, 'Missing required OSW RTL identities'
 return rows

def boundaries(report,c,n,index,names):
 accepted={q['map_symbol']for q in report['functions']};used={q['compiled_target']for row in report['functions']for q in row['patches']};rows=[]
 for name,target in report['bindings'].items():
  if not name.startswith('C3')or name in accepted or name not in names or names[name]not in used:continue
  chunks=index['ranges'].get(str(target),{}).get('chunks',[])
  # These are pinned retained entry identities, never accepted function extents.
  rows.append({'symbol':name,'native_va':target,'indexed_chunks':chunks,'entry_prefix_bytes':32,'entry_prefix_sha256':sha(image_bytes(n,target,32)),'source_credit':False})
 metadata=json.loads((D/'reference/delphi_metadata.json').read_bytes())
 for row in report['classes']:
  native=next(q for q in metadata['classes']if q['name']==row['name'])
  row['native_vmt_header_sha256']=sha(image_bytes(n,row['native_header'],76))
  row['native_managed_fields']=native['managed_fields']
 virtual=[]
 for name,offsets in [('TOSWParserStruct',[-4]),('TOSWParserEx',[-4]),('TRegExpr',[-4]),('TPersistentObjectList',[0x48,0x4c]),('TStream',[0x0c,0x10])]:
  cl=next(r for r in metadata['classes']if r['name']==name)
  for offset in offsets:
   target=build.struct.unpack('<I',image_bytes(n,cl['vmt']+offset,4))[0]
   virtual.append({'declared_class':name,'offset':offset,'native_entry':target,'entry_prefix_bytes':32,'entry_prefix_sha256':sha(image_bytes(n,target,32)),'source_credit':False,'scope':'retained original VMT; runtime subclasses can override stream methods'})
 return {'retained_static_calls':rows,'virtual_boundaries':virtual,'compiler_only_facades_and_vmt_never_installed':True}


def outside_owners(report,n):
 metadata=json.loads((D/'reference/delphi_metadata.json').read_bytes());rows=[]
 for va,name in [(0x894fb8,'TReferParser'),(0x895944,'TOSWParserStruct'),(0x898714,'TOSWParserEx')]:
  cl=next(r for r in metadata['classes']if r['name']==name)
  target=build.struct.unpack('<I',image_bytes(n,cl['vmt']-4,4))[0];assert target==va
  f=next(r for r in report['functions']if r['va']==va);assert not f['native_chunks']
  rows.append({'native_class':name,'slot':-4,'vmt':cl['vmt'],'native_entry':va,'complete_size':f['size'],'basis':'independent native VMT destructor slot and complete native/compiled CFG','indexed_bytes':0})
 return rows

def negatives(report,c,n,bindings):
 rows=[]
 def reject(case,fn):
  try:fn()
  except (ValueError,AssertionError)as e:rows.append({'case':case,'rejected':True,'reason':str(e)})
  else:raise ValueError('Invalid proof accepted: '+case)
 for row in report['functions']:
  code=bytes.fromhex(row['compiled_code']);at=row['compiled_va']
  reject('truncated_body_'+format(row['va'],'08x'),lambda row=row,code=code,at=at:replay_link(code[:-1],at,c,row['va'],link_proof(row)))
 for va in [0x894fe8,0x8950d0,0x8951c4,0x895430,0x89847c,0x898788,0x899dbc,0x898c28]:
  row=next(r for r in report['functions']if r['va']==va);at=row['compiled_va'];upper=row['map_bounds']['upper_bound'];rt=row['compiled_finally_handlers'][0]
  reject('wrong_finally_runtime_'+format(va,'08x'),lambda at=at,upper=upper,rt=rt:build.bounded(c,at,upper,rt+1,1))
  reject('wrong_frame_count_'+format(va,'08x'),lambda at=at,upper=upper,rt=rt:build.bounded(c,at,upper,rt,2))
  reject('missing_result_return_'+format(va,'08x'),lambda row=row,at=at,rt=rt:build.bounded(c,at,at+row['size']-1,rt,1))
 for row in report['functions']:
  code=bytes.fromhex(row['compiled_code']);bad=b'\x90'+code[1:];at=row['compiled_va']
  reject('changed_prologue_opcode_'+format(row['va'],'08x'),lambda row=row,bad=bad,at=at:build.p.prove_body(bad,at,c,bytes.fromhex(row['native_code']),row['va'],n,bindings,finally_handlers=(0x404d1c,)))
 ctor=next(r for r in report['functions']if r['va']==0x894f34);at=ctor['compiled_va'];upper=ctor['map_bounds']['upper_bound'];rt=ctor['compiled_finally_handlers'][0];helpers=tuple(ctor['graph']['constructor_helpers'])
 reject('managed_ctor_wrong_create',lambda:build.bounded(c,at,upper,rt,1,constructor_helpers=(helpers[0]+1,helpers[1])))
 reject('managed_ctor_wrong_after',lambda:build.bounded(c,at,upper,rt,1,constructor_helpers=(helpers[0],helpers[1]+1)))
 reject('managed_ctor_wrong_frame_count',lambda:build.bounded(c,at,upper,rt,2,constructor_helpers=helpers))
 def corrupt(pe,va,data):
  raw=bytearray(pe.__data__);off=pe.get_offset_from_rva(va-pe.OPTIONAL_HEADER.ImageBase);raw[off:off+len(data)]=data;return load_pe(bytes(raw))
 damaged=corrupt(c,at+6,b'\x90')
 reject('managed_ctor_changed_allocation_guard',lambda:build.bounded(damaged,at,upper,rt,1,constructor_helpers=helpers))
 continuation=ctor['graph']['frames'][0]['continuation'];damaged=corrupt(c,continuation+11,b'\x90')
 reject('managed_ctor_changed_fs_unlink',lambda:build.bounded(damaged,at,upper,rt,1,constructor_helpers=helpers))
 edi=next(r for r in report['functions']if r['va']==0x898c28);ea=edi['compiled_va'];end=edi['graph']['frames'][0]['continuation'];damaged=corrupt(c,end,b'\x8b\xc4')
 reject('unsupported_esp_result_epilogue',lambda:build.bounded(damaged,ea,edi['map_bounds']['upper_bound'],edi['compiled_finally_handlers'][0],1))
 return rows


def main():
 ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args()
 if not a.freeze:
  for path,h in json.loads((EXP/'inputs-sha256.json').read_bytes()).items():
   assert Path(path).suffix.lower()not in ['.dcu','.drc','.dll','.exe','.map','.log','.bin']
   assert sha((EXP/path).read_bytes())==h,path
 r,c,n,index,names,bindings,out,settings,entries=build.run()
 assert len(r['functions'])==27 and all(q['status']=='proved'for q in r['functions'])
 for row in r['functions']:
  row['name']=row['map_symbol'].split('.',1)[1];row['status']='full_pascal_exact';row['indexed_bytes']=sum(x['end']-x['start']for x in row['native_chunks']);row['outside_index_bytes']=row['size']-row['indexed_bytes']
  for va,span in index['ranges'].items():
   if int(va)!=row['va']:assert not any(x['start']<row['va']+row['size']and row['va']<x['end']for x in span['chunks'])
 r.update(schema=1,batch=5,deferred=json.loads((EXP/'selection.json').read_bytes())['deferred'],accepted_count=27,sources=sources(),stock_abi_spans=stock(r,c,n,names,entries),native_boundaries=boundaries(r,c,n,index,names),negative_checks=negatives(r,c,n,bindings),fixture=fixture(out,settings),outside_index_owners=outside_owners(r,n))
 if a.freeze:(EXP/'proof.json').write_bytes(encoded(r))
 else:
  assert json.loads((EXP/'proof.json').read_bytes())==json.loads(encoded(r)),'Fresh proof differs'
  m=json.loads((D/'recovered/project.json').read_bytes());layer=next(l for l in m['pascal_layers']if l.get('module')=='object-graph-05')
  assert {q['path']:q['sha256']for q in layer['sources']}==r['sources']
  assert len(layer['functions'])==27
  for row in r['functions']:assert next(q for q in layer['functions']if q['va']==row['va'])['link_proof']==link_proof(row)
 print(json.dumps({'status':'passed','accepted':27,'indexed_bytes':sum(q['indexed_bytes']for q in r['functions']),'full_bytes':sum(q['size']for q in r['functions']),'fixture':r['fixture'],'negative_checks':len(r['negative_checks'])}))
if __name__=='__main__':main()
