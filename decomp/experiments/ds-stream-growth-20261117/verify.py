"""Complete Grow source/SEH/runtime-ABI/ownership/replay acceptance."""
import argparse,copy,json,shutil,sys,time
from pathlib import Path
import build
from address_link import sha,image_bytes,decode
EXP,D,ROOT,ENC=build.EXP,build.D,build.ROOT,build.ENC
READ=lambda p:json.loads(p.read_bytes())
VA=0x52dfe4;END=0x52e02a
def inputs():
 paths=set(EXP.glob('*.py'))|{EXP/'ownership.json',D/'reference/delphi_metadata.json',D/'experiments/save-replay-38/proof.json',D/'reference/delphi7/Source/Rtl/Sys/System.pas',D/'recovered/pascal-ds-code-buffer/DsCodeBuffer.pas'}
 paths.update(p for p in(D/'recovered'/build.UNIT).iterdir()if p.suffix in('.pas','.dpr'))
 for module in list(sys.modules.values()):
  p=Path(getattr(module,'__file__','')or'.').resolve()
  if p.suffix=='.py'and p.is_relative_to(D.resolve()):paths.add(p)
 return {p.resolve().relative_to(D).as_posix():sha(p.read_bytes())for p in sorted(paths)}
def ownership(report,index,n):
 row,=report['functions'];assert row['va']==VA and row['size']==70 and row['indexed_bytes']==60 and row['outside_index_bytes']==10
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
 assert owned['extra_owned_ranges']==[[0x52e01b,0x52e025]]and owned['size']==70 and owned['end']==END
 assert owned['binary_sha256']==sha((D/'game/cossacks.exe').read_bytes())and owned['index_sha256']==sha((D/'reference/native_ranges.json').read_bytes())
 assert owned['runtime_prior_sha256']==sha((ROOT/owned['runtime_prior_report']).read_bytes())
 for q in owned['runtime_native_spans']:assert sha(image_bytes(n,q['va'],q['size']))==q['sha256']
 for q in owned['entry_witnesses']:
  ins,=decode(image_bytes(n,q['site'],5),q['site']);assert ins.mnemonic=='call'and ins.op_str==hex(VA)and ins.bytes.hex()==q['bytes']
def contracts(report,c,n,names,bindings):
 cv,=build.base.meta.vmts(c,'TStreamGrowthView');assert int.from_bytes(image_bytes(c,cv-40,4),'little')==28
 cls,=[r for r in READ(D/'reference/delphi_metadata.json')['classes']if r['name']=='TX64_InstrStream'];assert cls['size']==80 and int.from_bytes(image_bytes(n,cls['vmt']-40,4),'little')==80
 layouts=[]
 for symbol,value in[('OffsetBuffer',16),('OffsetBufferSize',20),('OffsetPosition',24)]:
  expected=b'\x33\xc0\x83\xc0'+bytes([value])+b'\xc3';raw=image_bytes(c,names['DsGrowthLayout.'+symbol],len(expected));assert raw==expected
  layouts.append(dict(symbol=symbol,value=value,code=raw.hex(),executed=False))
 row,=report['functions'];native_calls=[i for i in decode(bytes.fromhex(row['native']),VA)if i.mnemonic=='call'and i.op_str==hex(0x51f1c0)];assert len(native_calls)==1 and bindings[names['DsCodeBuffer.ResizeCode']]==0x51f1c0
 assert {q['role']for q in report['runtime_identity']}=={'any_except','done_except'}
 assert all(q['unique_native_correspondence']and not q['source_credit']for q in report['runtime_identity'])
 assert row['native_graph']['implicit_resume']==row['native_graph']['handler']+5
 return dict(layouts=layouts,stream_class=dict(source_prefix=28,native_extent=80,compiled_vmt=cv,native_vmt=cls['vmt'],source_vmt_installed=False),resize_boundary=dict(symbol='DsCodeBuffer.ResizeCode',native_va=0x51f1c0,call_site=native_calls[0].address,call_bytes=native_calls[0].bytes.hex(),prefix_sha256=sha(image_bytes(n,0x51f1c0,37)),source_credit=0,already_installed=True))
def negatives(report,c,n,index,names,bindings):
 row,=report['functions'];at=row['compiled_va'];code=bytes.fromhex(row['code']);raw=bytes.fromhex(row['native']);results=[]
 def reject(label,fn):
  try:fn()
  except(ValueError,AssertionError,KeyError):results.append(label)
  else:raise AssertionError('Corruption accepted: '+label)
 reject('full_except_body_truncated',lambda:build.empty.replay(code[:-1],at,c,VA,build.proof(row),n))
 field=next(i for i in decode(code,at)if i.mnemonic=='cmp'and i.disp_size and i.disp==24);bad=bytearray(code);bad[field.address-at+field.disp_offset]^=4
 reject('position_guard_changed',lambda:build.empty.prove(bytes(bad),at,c,raw,VA,n,bindings,row['compiled_runtimes'],row['native_runtimes']))
 handler_push=next(i for i in decode(code,at)if i.mnemonic=='push'and i.op_str==hex(row['graph']['handler']));bad=bytearray(code);bad[handler_push.address-at+handler_push.imm_offset]^=1
 reject('handler_resume_target_changed',lambda:build.empty.prove(bytes(bad),at,c,raw,VA,n,bindings,row['compiled_runtimes'],row['native_runtimes']))
 wrong=dict(bindings);wrong[names['DsCodeBuffer.ResizeCode']]+=4
 reject('wrong_resize_identity',lambda:build.empty.prove(code,at,c,raw,VA,n,wrong,row['compiled_runtimes'],row['native_runtimes']))
 proof=copy.deepcopy(build.proof(row));proof['runtime_native_spans'][0]['sha256']='00'*32
 reject('runtime_resume_proof_changed',lambda:build.empty.replay(code,at,c,VA,proof,n))
 wrong=copy.deepcopy(index);wrong['ranges']['1']={'chunks':[dict(start=0x52e01b,end=0x52e01c)]}
 reject('foreign_owner_in_except_gap',lambda:ownership(report,wrong,n))
 return results
def install(report,n,update):
 p=D/'recovered/project.json';m=READ(p);q,=report['functions']
 function=dict(name=q['name'],map_symbol=q['map_symbol'],unit='DsStreamGrowth',va=VA,size=70,indexed_bytes=60,file_offset=n.get_offset_from_rva(VA-m['image_base']),baseline_sha256=q['native_sha256'],instructions=len(q['instruction_sizes']),link_proof=build.proof(q))
 sources=[dict(path=build.UNIT+'/'+k,sha256=v)for k,v in sorted(report['sources'].items())]+[dict(path='pascal-ds-code-buffer/DsCodeBuffer.pas',sha256=sha((D/'recovered/pascal-ds-code-buffer/DsCodeBuffer.pas').read_bytes()))]
 layer=dict(copy.deepcopy(m['pascal']),module=build.MODULE,origin='recovered_pascal',compiler_profile=build.base.carrier_compile.PROFILE,source_directory=build.UNIT,unit_directories=['pascal-ds-code-buffer'],entry_point='DsStreamGrowthProbe.dpr',output_image='DsStreamGrowthProbe.dll',functions=[function],sources=sources)
 layer.pop('skipped',None);layer['claim']='Exact 70-byte stream Grow including independently owned 10-byte catch tail; unchanged strict empty-except/runtime-resume ABI profile; existing source ResizeCode; original Position guard and swallowed exceptions preserved; source-edit/runtime pending'
 prior=[q for q in m['pascal_layers']if q.get('module')==build.MODULE]
 if update:
  assert len(prior)<=1;m['pascal_layers']=[q for q in m['pascal_layers']if q.get('module')!=build.MODULE]+[layer];p.write_bytes((json.dumps(m,indent=2)+'\n').encode())
 else:assert prior==[json.loads(ENC(layer))]
def main():
 p=argparse.ArgumentParser();p.add_argument('--freeze',action='store_true');p.add_argument('--install',action='store_true');a=p.parse_args()
 if not a.freeze:assert READ(EXP/'inputs-sha256.json')==inputs()
 before=inputs();report,c,n,index,names,bindings,out,cfg=build.run();assert not report['deferred']
 ownership(report,index,n);report.update(contracts(report,c,n,names,bindings));report['negative_checks']=negatives(report,c,n,index,names,bindings)
 report.update(schema=1,matched_count=1,indexed_bytes=60,full_native_bytes=70,outside_index_bytes=10,data_bytes=0,source_edit='pending',runtime='pending: no execution performed')
 assert inputs()==before;install(report,n,a.install)
 if a.freeze:
  assert not(EXP/'proof.json').exists();(EXP/'proof.json').write_bytes(ENC(report));(EXP/'inputs-sha256.json').write_bytes(ENC(inputs()))
 else:assert READ(EXP/'proof.json')==report
 archive=out/'archives'/str(time.time_ns());archive.mkdir(parents=True);shutil.copytree(out/build.UNIT,archive/build.UNIT);(archive/'proof.json').write_bytes(ENC(report))
 print(json.dumps(dict(passed=True,functions=1,indexed_bytes=60,outside_index_bytes=10,layout_checks=3,negative_checks=len(report['negative_checks']))),flush=True)
if __name__=='__main__':main()
