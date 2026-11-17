"""Accept only the genuine nested block-frame allocator, retaining its static link."""
import argparse,copy,json,shutil,sys,time
from pathlib import Path
import build
from address_link import sha,image_bytes,decode,replay_link
EXP,D,ROOT,ENC=build.EXP,build.D,build.ROOT,build.ENC
READ=lambda p:json.loads(p.read_bytes())
VA=0x52ed64;END=VA+138

def inputs():
 paths=set(EXP.glob('*.py'))|{EXP/'ownership.json',EXP/'deferred.json',D/'reference/delphi_metadata.json',D/'recovered/pascal-typed-lifecycle/C3TypeDescriptors.pas'}
 paths.update(p for p in(D/'recovered'/build.UNIT).iterdir()if p.suffix in('.pas','.dpr'))
 for module in list(sys.modules.values()):
  p=Path(getattr(module,'__file__','')or'.').resolve()
  if p.suffix=='.py'and p.is_relative_to(D.resolve()):paths.add(p)
 return {p.resolve().relative_to(D).as_posix():sha(p.read_bytes())for p in sorted(paths)}

def ownership(report,index,n):
 row,=report['functions'];assert row['va']==VA and row['size']==row['indexed_bytes']==138 and not row['outside_index_bytes']
 def overlap(a,b):return a<END and VA<b
 for key,value in index['ranges'].items():
  for p in value['chunks']:
   if overlap(p['start'],p['end']):assert int(key)==VA,'Foreign indexed owner'
 m=READ(D/'recovered/project.json')
 for layer in[m['pascal']]+m['pascal_layers']:
  if layer.get('module')==build.MODULE:continue
  for q in layer.get('functions',[]):assert not overlap(q['va'],q['va']+q['size'])
 for q in READ(ROOT/'recovery/accepted.json')['functions']:
  if q['va']==VA:assert 'decomp/experiments/'+build.MODULE+'/proof.json'in q['proof_sources']
  else:
   for a,b in q['ranges']:assert not overlap(a,b)
 owned=READ(EXP/'ownership.json');assert owned['native']==row['native']and owned['native_graph']==row['native_graph']
 assert owned['binary_sha256']==sha((D/'game/cossacks.exe').read_bytes())and owned['index_sha256']==sha((D/'reference/native_ranges.json').read_bytes())
 assert image_bytes(n,0x52ee78,14).hex()==owned['outer_call_sequence']
 ins,=[i for i in decode(image_bytes(n,0x52ee78,14),0x52ee78)if i.address==0x52ee80]
 assert ins.mnemonic=='call'and ins.op_str==hex(VA)

def contracts(report,c,n,names,bindings):
 row,=report['functions'];boundaries=[]
 for symbol,va in list(build.TARGETS.items())[:4]:
  assert bindings[names[symbol]]==va
  calls=[i for i in decode(bytes.fromhex(row['native']),VA)if i.mnemonic=='call'and i.op_str==hex(va)]
  assert len(calls)==1
  boundaries.append(dict(symbol=symbol,va=va,call_site=calls[0].address,call_bytes=calls[0].bytes.hex(),prefix_sha256=sha(image_bytes(n,va,8)),source_credit=0))
 for pe,at,raw in[(c,row['compiled_va'],bytes.fromhex(row['code'])),(n,VA,bytes.fromhex(row['native']))]:
  instructions=list(decode(raw,at));calls=[i for i in instructions if i.mnemonic=='call']
  assert len(calls)==7
  assert [(i.mnemonic,i.op_str)for i in calls if '['in i.op_str]==[('call','dword ptr [edx + 8]'),('call','dword ptr [ecx + 0x14]')]
  recursive,=[i for i in calls if i.op_str==hex(at)]
  assert image_bytes(pe,recursive.address+5,1)==b'\x59'
  assert image_bytes(pe,at+100,4)==bytes.fromhex('8b450850') # [EBP+8] forwarded unchanged
  assert raw[-10:]==bytes.fromhex('8a45fb5f5e5b8be55dc3')
  assert not row['graph']['frames']and not row['native_graph']['frames']
 for name,size in [('TSymbolFrameView',24),('TBlockFrameView',24),('TProgramFrameView',128),('TLinkerProgramFrameView',20)]:
  vmt,=build.base.meta.vmts(c,name);assert int.from_bytes(image_bytes(c,vmt-40,4),'little')==size
 return dict(native_boundaries=boundaries,static_link=dict(stack_offset=8,forwarded_to_recursive_call=True,caller_pop_bytes=4,hidden_link_dereferenced=False),virtual_slots=dict(storage_size=8,assign_address=20),borrowed_views=True,result='Uninitialized native Boolean preserved; callers ignore it',outer_carrier_installed=False)

def negatives(report,c,n,index,names,bindings):
 row,=report['functions'];at=row['compiled_va'];code=bytes.fromhex(row['code']);raw=bytes.fromhex(row['native']);results=[]
 def reject(label,fn):
  try:fn()
  except(ValueError,AssertionError,KeyError):results.append(label)
  else:raise AssertionError('Corruption accepted: '+label)
 reject('nested_body_truncated',lambda:replay_link(code[:-1],at,c,VA,build.old.old.proof(row)))
 bad=bytearray(code);bad[102]=12
 reject('hidden_static_link_changed',lambda:build.base.p.prove_body(bytes(bad),at,c,raw,VA,n,bindings))
 bad=bytearray(code);i=next(i for i in decode(code,at)if i.mnemonic=='call'and i.op_str=='dword ptr [ecx + 0x14]');bad[i.address-at+2]=24
 reject('address_setter_slot_changed',lambda:build.base.p.prove_body(bytes(bad),at,c,raw,VA,n,bindings))
 wrong=dict(bindings);wrong[names['Tx64Frames.TBlockFrameView.ChildAtNative']]+=4
 reject('wrong_child_lookup_identity',lambda:build.base.p.prove_body(code,at,c,raw,VA,n,wrong))
 wrong=copy.deepcopy(index);wrong['ranges']['1']={'chunks':[dict(start=VA,end=VA+1)]}
 reject('foreign_index_owner',lambda:ownership(report,wrong,n))
 return results

def install(report,n,update):
 p=D/'recovered/project.json';m=READ(p);q,=report['functions']
 function=dict(name=q['name'],map_symbol=q['map_symbol'],unit='Tx64Frames',va=VA,size=138,indexed_bytes=138,file_offset=n.get_offset_from_rva(VA-m['image_base']),baseline_sha256=q['native_sha256'],instructions=len(q['instruction_sizes']),link_proof=build.old.old.proof(q))
 sources=[dict(path=build.UNIT+'/'+k,sha256=v)for k,v in sorted(report['sources'].items())]+[dict(path='pascal-typed-lifecycle/C3TypeDescriptors.pas',sha256=sha((D/'recovered/pascal-typed-lifecycle/C3TypeDescriptors.pas').read_bytes()))]
 layer=dict(copy.deepcopy(m['pascal']),module=build.MODULE,origin='recovered_pascal',compiler_profile=build.base.carrier_compile.PROFILE,source_directory=build.UNIT,unit_directories=['pascal-typed-lifecycle'],entry_point='Tx64FramesProbe.dpr',output_image='Tx64FramesProbe.dll',functions=[function],sources=sources)
 layer.pop('skipped',None);layer['claim']='Exact nested block local-variable frame allocation, negative aligned offsets and genuine static-link ABI; outer source is an uninstalled carrier; original unspecified result preserved; source-edit/runtime pending'
 prior=[q for q in m['pascal_layers']if q.get('module')==build.MODULE]
 if update:
  assert len(prior)<=1;m['pascal_layers']=[q for q in m['pascal_layers']if q.get('module')!=build.MODULE]+[layer];p.write_bytes((json.dumps(m,indent=2)+'\n').encode())
 else:assert prior==[json.loads(ENC(layer))]

def main():
 p=argparse.ArgumentParser();p.add_argument('--freeze',action='store_true');p.add_argument('--install',action='store_true');a=p.parse_args()
 if not a.freeze:assert READ(EXP/'inputs-sha256.json')==inputs()
 before=inputs();report,c,n,index,names,bindings,out,cfg=build.run();assert not report['deferred']
 ownership(report,index,n);report.update(contracts(report,c,n,names,bindings));report['negative_checks']=negatives(report,c,n,index,names,bindings)
 report.update(schema=1,matched_count=1,indexed_bytes=138,full_native_bytes=138,outside_index_bytes=0,data_bytes=0,source_edit='pending',runtime='pending: no execution performed')
 assert inputs()==before;install(report,n,a.install)
 if a.freeze:
  assert not(EXP/'proof.json').exists();(EXP/'proof.json').write_bytes(ENC(report));(EXP/'inputs-sha256.json').write_bytes(ENC(inputs()))
 else:assert READ(EXP/'proof.json')==report
 archive=out/'archives'/str(time.time_ns());archive.mkdir(parents=True);shutil.copytree(out/build.UNIT,archive/build.UNIT);(archive/'proof.json').write_bytes(ENC(report))
 print(json.dumps(dict(passed=True,functions=1,indexed_bytes=138,negative_checks=len(report['negative_checks']))),flush=True)
if __name__=='__main__':main()
