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
 rows=['pascal-castle-graph/'+x for x in ['C3CastleGraph.pas','CastleContextTypes.inc','CastleContext.inc','GraphProbe.dpr','GraphChecks.dpr']]+['pascal-map-io/C3MapNative.pas']
 return {x:sha((D/'recovered'/x).read_bytes())for x in rows}
def link_proof(row):
 return {k:row[k]for k in ['compiled_va','size','compiled_sha256','native_sha256','instruction_sizes','patches','compiled_finally_handlers']}|{'schema':1,'native_va':row['va']}
def fixture(out,settings):
 cfg=copy.deepcopy(settings);cfg.update(entry_point='GraphChecks.dpr',output_image='GraphChecks.exe')
 compile_pascal(out,cfg)
 result=subprocess.run([str(out/'src/build/GraphChecks.exe')],capture_output=True,text=True,timeout=35)
 if result.returncode:raise ValueError('Owned graph fixture failed: '+result.stdout+result.stderr)
 checks=int(result.stdout.strip().rsplit(' ',1)[1]);assert checks>=75
 return {'checks':checks,'scope':'owned synthetic castle/wall graphs, recursive collection ownership, wire roundtrip, cycles, missing references, case rules, player/race pruning, nil/index boundaries, native layout and explicit fixture callbacks; no game or assets'}
def stock(report,c,n,names,entries):
 used={q['compiled_target']for row in report['functions']for q in row['patches']};rows=[]
 for name,target in report['bindings'].items():
  if name.startswith('C3')or name not in names or names[name]not in used:continue
  at=names[name];upper=min(r['address']for r in entries if r['segment']==1 and r['address']>at)
  code=image_bytes(c,at,upper-at);original=image_bytes(n,target,len(code))
  a,layout=normalized(c,code,at);b,other=normalized(n,original,target)
  if a!=b or layout!=other:raise ValueError('Stock ABI span differs: '+name)
  rows.append({'symbol':name,'native_entry':target,'compiled_map_span':len(code),'native_sha256':sha(original),'compiled_sha256':sha(code),'normalized_sha256':sha(a),'source_credit':False})
 assert len(rows)>=10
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
 return {'retained_static_calls':rows,'virtual_boundaries':[{'view':'TWallListView','offset':76,'operation':'Clean','source_credit':False}],
  'compiler_only_facades_and_vmt_never_installed':True}

def negatives(report,c,n,bindings):
 rows=[]
 def reject(case,fn):
  try:fn()
  except (ValueError,AssertionError)as e:rows.append({'case':case,'rejected':True,'reason':str(e)})
  else:raise ValueError('Invalid proof accepted: '+case)
 for row in report['functions']:
  code=bytes.fromhex(row['compiled_code']);at=row['compiled_va']
  reject('truncated_body_'+format(row['va'],'08x'),lambda row=row,code=code,at=at:replay_link(code[:-1],at,c,row['va'],link_proof(row)))
 for va in [0x74a3d0,0x747558]:
  row=next(r for r in report['functions']if r['va']==va);at=row['compiled_va'];upper=row['map_bounds']['upper_bound'];rt=row['compiled_finally_handlers'][0]
  reject('wrong_finally_runtime_'+format(va,'08x'),lambda at=at,upper=upper,rt=rt:build.bounded(c,at,upper,rt+1,1))
  reject('wrong_frame_count_'+format(va,'08x'),lambda at=at,upper=upper,rt=rt:build.bounded(c,at,upper,rt,2))
  reject('missing_result_return_'+format(va,'08x'),lambda row=row,at=at,rt=rt:build.bounded(c,at,at+row['size']-1,rt,1))
 return rows

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args()
 if not a.freeze:
  for path,h in json.loads((EXP/'inputs-sha256.json').read_bytes()).items():
   assert Path(path).suffix.lower()not in ['.dcu','.drc','.dll','.exe','.map','.log','.bin']
   assert sha((EXP/path).read_bytes())==h,path
 r,c,n,index,names,bindings,out,settings,entries=build.run()
 assert len(r['functions'])==60 and all(q['status']=='proved'for q in r['functions'])
 for row in r['functions']:
  row['name']=row['map_symbol'].split('.',1)[1];row['status']='full_pascal_exact';row['indexed_bytes']=sum(x['end']-x['start']for x in row['native_chunks']);row['outside_index_bytes']=row['size']-row['indexed_bytes']
  for va,span in index['ranges'].items():
   if int(va)!=row['va']:assert not any(x['start']<row['va']+row['size']and row['va']<x['end']for x in span['chunks'])
 r.update(schema=1,batch=1,accepted_count=60,sources=sources(),stock_abi_spans=stock(r,c,n,names,entries),native_boundaries=boundaries(r,c,n,index,names),negative_checks=negatives(r,c,n,bindings),fixture=fixture(out,settings))
 if a.freeze:(EXP/'proof.json').write_bytes(encoded(r))
 else:
  assert json.loads((EXP/'proof.json').read_bytes())==json.loads(encoded(r)),'Fresh proof differs'
  m=json.loads((D/'recovered/project.json').read_bytes());layer=next(l for l in m['pascal_layers']if l.get('module')=='object-graph-01')
  assert {q['path']:q['sha256']for q in layer['sources']}==r['sources']
  assert len(layer['functions'])==60
  for row in r['functions']:assert next(q for q in layer['functions']if q['va']==row['va'])['link_proof']==link_proof(row)
 print(json.dumps({'status':'passed','accepted':60,'indexed_bytes':sum(q['indexed_bytes']for q in r['functions']),'full_bytes':sum(q['size']for q in r['functions']),'fixture':r['fixture'],'negative_checks':len(r['negative_checks'])}))
if __name__=='__main__':main()
