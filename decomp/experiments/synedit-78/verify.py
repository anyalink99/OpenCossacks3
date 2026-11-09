"""Fresh source/ABI proofs, ownership, corrupt-input refusals and integration."""
from pathlib import Path
import argparse,copy,json,shutil,subprocess,sys
if sys.flags.optimize:raise RuntimeError('SynEdit78 requires enabled assertions')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sys.path.insert(0,str(EXP));import build
from address_link import sha,decode,replay_link,image_bytes,load_pe
ENC=lambda x:(json.dumps(x,indent=2,sort_keys=True,default=vars)+'\n').encode()
def link_proof(q):
 keys=['compiled_va','size','compiled_sha256','native_sha256','instruction_sizes','patches','compiled_finally_handlers']
 value=dict(schema=1,native_va=q['va'],**{k:q[k]for k in keys})
 if q['profile']=='dense_case':value.update(cfg_profile=build.d7_case_link.PROFILE,compiled_case_shape=q['graph'],native_case_shape=q['native_graph'])
 return value
def replay(code,q,c,proof=None):
 fn=build.d7_case_link.replay if q['profile']=='dense_case'else replay_link
 return fn(code,q['compiled_va'],c,q['va'],proof or link_proof(q))
def ownership(rows,index):
 spans=sorted((q['va'],q['va']+q['size'])for q in rows)
 for i,(a,b)in enumerate(spans):
  assert a<b and(not i or spans[i-1][1]<=a)
  for key,value in index['ranges'].items():
   if int(key)==a:continue
   assert not any(max(a,x['start'])<min(b,x['end'])for x in value['chunks']),'Foreign indexed owner'
 manifest=json.loads((D/'recovered/project.json').read_bytes())
 for layer in [manifest['pascal']]+manifest.get('pascal_layers',[]):
  if layer.get('module')==build.MODULE:continue
  for q in layer.get('functions',[]):assert not any(max(q['va'],a)<min(q['va']+q['size'],b)for a,b in spans),'Installed overlap'
 for old in json.loads((ROOT/'recovery/accepted.json').read_bytes())['functions']:
  if old['va']in{q['va']for q in rows}:
   assert 'decomp/experiments/synedit-78/proof.json'in old['proof_sources'];continue
  assert not any(max(x,a)<min(y,b)for x,y in old['ranges']for a,b in spans),'Accepted overlap'
def prepare(report,c,n,index,names):
 rows=report['functions'];ownership(rows,index)
 for q in rows:
  code=bytes.fromhex(q['code']);raw=bytes.fromhex(q['native']);sizes=[z[1]for z in q['graph']['instructions']]if q['profile']=='dense_case'else[i.size for i in decode(code,q['compiled_va'])]
  frames=q['graph'].get('frames',[])if q['profile']!='dense_case'else[q['graph'].get('seh')]if q['graph'].get('seh')else[]
  indexed=sum(max(0,min(q['va']+q['size'],x['end'])-max(q['va'],x['start']))for x in index['ranges'][str(q['va'])]['chunks'])
  q.update(name=q['symbol'].split('.',1)[1],map_symbol=q['symbol'],status='full_pascal_exact',compiled_sha256=sha(code),native_sha256=sha(raw),instruction_sizes=sizes,
           indexed_bytes=indexed,outside_index_bytes=q['size']-indexed,compiled_finally_handlers=[names['System.@HandleFinally']]if frames else[],native_chunks=[dict(start=q['va'],end=q['va']+q['size'])])
  assert replay(code,q,c)==raw
 assert len(rows)==169 and sum(q['size']for q in rows)==14840 and sum(q['indexed_bytes']for q in rows)==14648
def mutate(pe,at,value):
 raw=bytearray(pe.__data__);offset=pe.get_offset_from_rva(at-pe.OPTIONAL_HEADER.ImageBase);raw[offset:offset+len(value)]=value;return load_pe(bytes(raw))
class MissingRelocation:
 def __init__(self,pe,at):self.pe=pe;self._c3_relocation_types=dict(build.relocation_types(pe));self._c3_relocation_types.pop(at,None)
 def __getattr__(self,name):return getattr(self.pe,name)
def negatives(report,c,n,index,names,bindings,out):
 checks=[]
 def reject(label,action):
  try:action()
  except(ValueError,AssertionError,KeyError,StopIteration,IndexError):checks.append(dict(case=label,rejected=True))
  else:raise AssertionError('Corrupt input accepted: '+label)
 for q in report['functions']:
  code=bytes.fromhex(q['code']);label=q['symbol']
  reject('truncation_'+label,lambda q=q,code=code:replay(code[:-1],q,c))
  reject('opcode_'+label,lambda q=q,code=code:replay(bytes([code[0]^1])+code[1:],q,c))
  for frame in q['graph'].get('frames',[]):
   altered=mutate(c,frame['handler'],b'\xc3')
   reject('SEH_handler_'+label,lambda q=q,altered=altered:build.bounded(altered,q['compiled_va'],q['compiled_va']+q['size'],names['System.@HandleFinally'],q['profile']))
 # All ABI references are freshly checked, with wrong callees rejected rather
 # than normalized away. These controls cover independent boundary categories.
 abi=build.read('abi.json')
 for kind in ['existing_pinned_RTL_catalog','unique_complete6byte_import_thunk_identity','unit_named_complete6byte_import_thunk_identity','same_named_class_cell','named_native_VMT_slot']:
  bad=copy.deepcopy(abi);q=next(q for q in bad['terminals']if any(e['kind']==kind for e in q['evidence']));q['va']^=4
  reject('wrong_ABI_'+kind,lambda bad=bad:build.terminals(c,n,names,bad))
 text=(out/build.UNIT/'build/SynProbe.map').read_text()
 for old,new in [('00000504 C=BSS','00000500 C=BSS'),('M=SynHighlighterPas ACBP','M=OtherUnit ACBP')]:
  assert old in text
  reject('BSS_owner_'+old,lambda old=old,new=new:build.static_arrays(c,n,names,text.replace(old,new)))
 root=build.read('tables.json');reject('native_initialization_root',lambda:build.static_arrays(c,mutate(n,root['root_va'],b'\xc3'),names,text))
 writer=next(q for q in report['functions']if q['va']==0x8bd5b8)
 for operand in [6,11,98]:
  reject('writer_missing_HIGHLOW_'+str(operand),lambda operand=operand:build.bounded(MissingRelocation(c,writer['compiled_va']+operand),writer['compiled_va'],writer['compiled_va']+writer['size'],names['System.@HandleFinally'],'ordinary'))
 bad=copy.deepcopy(index);q=report['functions'][0];bad['ranges']['1']={'chunks':[dict(start=q['va'],end=q['va']+1)]}
 reject('foreign_index_owner',lambda:ownership(report['functions'],bad))
 for filename in ['build.py','verify.py','edit_demo.py']:
  if not(EXP/filename).exists():continue
  result=subprocess.run([sys.executable,'-O',str(EXP/filename)],capture_output=True,text=True,timeout=15);assert result.returncode!=0 and 'SynEdit78 requires enabled assertions'in result.stderr
  checks.append(dict(case='Python_O_'+filename,rejected=True))
 return checks
def sources():
 result={p.relative_to(D/'recovered').as_posix():sha(p.read_bytes())for p in sorted((D/'recovered'/build.UNIT).rglob('*'))if p.is_file()and p.suffix.lower()in('.pas','.dpr','.inc','.res')and'build'not in p.parts}
 for name in ['BUTTONS.RES','CONTROLS.RES','EXTDLGS.RES']:
  p=D/'recovered'/build.RESOURCES/name;result[p.relative_to(D/'recovered').as_posix()]=sha(p.read_bytes())
 return result
def inputs():
 paths=set(EXP.glob('*.py'))|{EXP/x for x in ['abi.json','tables.json','edit-demo.json']if(EXP/x).exists()}
 paths.update(D/'recovered'/x for x in sources());paths.add(D/'recovered'/build.UNIT/'upstream.json')
 for module in list(sys.modules.values()):
  value=getattr(module,'__file__',None)
  if value:
   p=Path(value).resolve()
   if p.suffix=='.py'and p.is_relative_to(D.resolve()):paths.add(p)
 return {p.relative_to(D).as_posix():sha(p.read_bytes())for p in sorted(paths)}
def install(report,n,update):
 path=D/'recovered/project.json';m=json.loads(path.read_bytes());functions=[]
 for q in report['functions']:
  functions.append(dict(name=q['name'],map_symbol=q['map_symbol'],unit=q['symbol'].split('.')[0],va=q['va'],size=q['size'],indexed_bytes=q['indexed_bytes'],file_offset=n.get_offset_from_rva(q['va']-m['image_base']),baseline_sha256=q['native_sha256'],instructions=len(q['instruction_sizes']),link_proof=link_proof(q)))
 layer=dict(copy.deepcopy(m['pascal']),module=build.MODULE,origin='recovered_pascal',compiler_profile=build.base.carrier_compile.PROFILE,source_directory=build.UNIT,unit_directories=[build.UNIT+'/upstream',build.RESOURCES],entry_point='SynProbe.dpr',output_image='SynProbe.dll',functions=functions,sources=[dict(path=k,sha256=v)for k,v in sorted(report['sources'].items())])
 old=[q for q in m['pascal_layers']if q.get('module')==build.MODULE]
 if update:
  assert len(old)<=1;m['pascal_layers']=[q for q in m['pascal_layers']if q.get('module')!=build.MODULE]+[layer];path.write_bytes((json.dumps(m,indent=2)+'\n').encode())
 else:assert old==[json.loads(ENC(layer))]
def produce():
 report,c,n,index,names,bindings,out,cfg=build.run()
 try:
  prepare(report,c,n,index,names)
  report.update(schema=1,accepted_count=169,indexed_bytes=14648,full_native_bytes=14840,outside_index_bytes=192,sources=sources(),negative_checks=negatives(report,c,n,index,names,bindings,out),source_edit_demonstration=build.read('edit-demo.json')if(EXP/'edit-demo.json').exists()else None)
  return report,n
 finally:shutil.rmtree(out)
def main():
 p=argparse.ArgumentParser();p.add_argument('--draft',action='store_true');p.add_argument('--install',action='store_true');p.add_argument('--freeze',action='store_true');a=p.parse_args()
 if not(a.draft or a.freeze):assert build.read('inputs-sha256.json')==inputs()
 report,n=produce()
 if a.freeze:
  assert not(EXP/'proof.json').exists()and report['source_edit_demonstration'];(EXP/'proof.json').write_bytes(ENC(report));(EXP/'inputs-sha256.json').write_bytes(ENC(inputs()))
 elif not a.draft:assert build.read('proof.json')==report
 else:(ROOT/'.local/synedit78-proof-draft.json').write_bytes(ENC(report))
 install(report,n,a.install);print(json.dumps(dict(module=build.MODULE,functions=169,indexed_bytes=14648,full_bytes=14840,negative_controls=len(report['negative_checks']),frozen=a.freeze)),flush=True)
if __name__=='__main__':main()
