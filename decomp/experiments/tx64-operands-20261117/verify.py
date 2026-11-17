"""Verify packed operand normalization without admitting the deferred selector."""
import argparse,copy,json,shutil,sys,time
from pathlib import Path
import build
from address_link import sha,image_bytes,decode,replay_link
EXP,D,ROOT,ENC=build.EXP,build.D,build.ROOT,build.ENC
READ=lambda p:json.loads(p.read_bytes())
VA=0x52d9fc;END=VA+74

def inputs():
 paths=set(EXP.glob('*.py'))|{EXP/'ownership.json',EXP/'deferred.json',D/'reference/delphi_metadata.json',D/'recovered/pascal-tx64-encoding/Tx64State.pas'}
 paths.update(p for p in(D/'recovered'/build.UNIT).iterdir()if p.suffix in('.pas','.dpr'))
 for module in list(sys.modules.values()):
  p=Path(getattr(module,'__file__','')or'.').resolve()
  if p.suffix=='.py'and p.is_relative_to(D.resolve()):paths.add(p)
 return {p.resolve().relative_to(D).as_posix():sha(p.read_bytes())for p in sorted(paths)}

def ownership(report,index,n):
 row,=report['functions'];assert row['va']==VA and row['size']==row['indexed_bytes']==74 and not row['outside_index_bytes']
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
 for call in owned['selector_calls']:
  ins,=decode(image_bytes(n,call['site'],5),call['site']);assert ins.mnemonic=='call'and ins.op_str==hex(VA)and ins.bytes.hex()==call['bytes']
 assert image_bytes(n,0x52da66,3)==bytes.fromhex('8d4319')and owned['operand_stride']==25

LAYOUTS={'SizeRegister':2,'SizeOperand':25,'OffsetBase':4,'OffsetIndex':6,'OffsetScale':8,'OffsetDisplacement':9,'OffsetImmediate':13,'OffsetSymbol':20,'OffsetFixup':24}
def contracts(report,c,n,names,bindings):
 row,=report['functions'];layouts=[]
 for name,value in LAYOUTS.items():
  expected=(b'\x33\xc0\x83\xc0'+bytes([value])+b'\xc3')if name.startswith('Offset')else b'\xb8'+value.to_bytes(4,'little')+b'\xc3'
  raw=image_bytes(c,names['Tx64OperandsLayout.'+name],len(expected));assert raw==expected
  layouts.append(dict(symbol=name,value=value,code=raw.hex(),executed=False))
 assert bindings[names['Tx64Operands.ClearRegisterNative']]==0x51b298
 assert image_bytes(n,0x51b298,8)==bytes.fromhex('c60000c6400100c3')
 calls=[i for i in decode(bytes.fromhex(row['native']),VA)if i.mnemonic=='call']
 assert len(calls)==2 and all(i.op_str==hex(0x51b298)for i in calls)
 assert not row['graph']['frames']and not row['native_graph']['frames']
 return dict(layouts=layouts,register_clear=dict(native_va=0x51b298,size=8,already_accepted=True,source_credit=0,native_calls=[i.address for i in calls]),borrowed_operand_storage=True,selector_installed=False)

def negatives(report,c,n,index,names,bindings):
 row,=report['functions'];at=row['compiled_va'];code=bytes.fromhex(row['code']);raw=bytes.fromhex(row['native']);results=[]
 def reject(label,fn):
  try:fn()
  except(ValueError,AssertionError,KeyError):results.append(label)
  else:raise AssertionError('Corruption accepted: '+label)
 reject('body_truncated',lambda:replay_link(code[:-1],at,c,VA,build.old.old.proof(row)))
 for label,offset in [('wrong_index_presence_field',6),('wrong_scale_field',8)]:
  ins=next(i for i in decode(code,at)if i.mnemonic=='cmp'and i.disp_size and i.disp==offset);bad=bytearray(code);bad[ins.address-at+ins.disp_offset]^=1
  reject(label,lambda:build.base.p.prove_body(bytes(bad),at,c,raw,VA,n,bindings))
 wrong=dict(bindings);wrong[names['Tx64Operands.ClearRegisterNative']]+=4
 reject('wrong_register_clear_identity',lambda:build.base.p.prove_body(code,at,c,raw,VA,n,wrong))
 wrong=copy.deepcopy(index);wrong['ranges']['1']={'chunks':[dict(start=VA,end=VA+1)]}
 reject('foreign_index_owner',lambda:ownership(report,wrong,n))
 return results

def install(report,n,update):
 p=D/'recovered/project.json';m=READ(p);q,=report['functions']
 function=dict(name=q['name'],map_symbol=q['map_symbol'],unit='Tx64Operands',va=VA,size=74,indexed_bytes=74,file_offset=n.get_offset_from_rva(VA-m['image_base']),baseline_sha256=q['native_sha256'],instructions=len(q['instruction_sizes']),link_proof=build.old.old.proof(q))
 sources=[dict(path=build.UNIT+'/'+k,sha256=v)for k,v in sorted(report['sources'].items())]+[dict(path='pascal-tx64-encoding/Tx64State.pas',sha256=sha((D/'recovered/pascal-tx64-encoding/Tx64State.pas').read_bytes()))]
 layer=dict(copy.deepcopy(m['pascal']),module=build.MODULE,origin='recovered_pascal',compiler_profile=build.base.carrier_compile.PROFILE,source_directory=build.UNIT,unit_directories=['pascal-tx64-encoding'],entry_point='Tx64OperandsProbe.dpr',output_image='Tx64OperandsProbe.dll',functions=[function],sources=sources)
 layer.pop('skipped',None);layer['claim']='Exact packed operand base/index normalization; real25-byte operand and2-byte register layout; accepted register clear reused; full selector deferred; source-edit/runtime pending'
 prior=[q for q in m['pascal_layers']if q.get('module')==build.MODULE]
 if update:
  assert len(prior)<=1;m['pascal_layers']=[q for q in m['pascal_layers']if q.get('module')!=build.MODULE]+[layer];p.write_bytes((json.dumps(m,indent=2)+'\n').encode())
 else:assert prior==[json.loads(ENC(layer))]

def main():
 p=argparse.ArgumentParser();p.add_argument('--freeze',action='store_true');p.add_argument('--install',action='store_true');a=p.parse_args()
 if not a.freeze:assert READ(EXP/'inputs-sha256.json')==inputs()
 before=inputs();report,c,n,index,names,bindings,out,cfg=build.run();assert not report['deferred']
 ownership(report,index,n);report.update(contracts(report,c,n,names,bindings));report['negative_checks']=negatives(report,c,n,index,names,bindings)
 report.update(schema=1,matched_count=1,indexed_bytes=74,full_native_bytes=74,outside_index_bytes=0,data_bytes=0,source_edit='pending',runtime='pending: no execution performed')
 assert inputs()==before;install(report,n,a.install)
 if a.freeze:
  assert not(EXP/'proof.json').exists();(EXP/'proof.json').write_bytes(ENC(report));(EXP/'inputs-sha256.json').write_bytes(ENC(inputs()))
 else:assert READ(EXP/'proof.json')==report
 archive=out/'archives'/str(time.time_ns());archive.mkdir(parents=True);shutil.copytree(out/build.UNIT,archive/build.UNIT);(archive/'proof.json').write_bytes(ENC(report))
 print(json.dumps(dict(passed=True,functions=1,indexed_bytes=74,negative_checks=len(report['negative_checks']))),flush=True)
if __name__=='__main__':main()
