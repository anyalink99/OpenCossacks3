"""Accept exact entry claiming/program marker; debug emitter remains deferred."""
import argparse,copy,json,shutil,sys,time
from pathlib import Path
import build
from address_link import sha,image_bytes,decode,replay_link
from graph_link import code_symbols
EXP,D,ROOT,ENC=build.EXP,build.D,build.ROOT,build.ENC
READ=lambda p:json.loads(p.read_bytes())
SIZES=[17,88];SPANS=[(v,v+s)for v,s in zip(build.API.values(),SIZES)]
LAYOUTS={'OffsetEntryState':52,'SizeEntryState':1,'SizeCommand':57,'OffsetCommandKind':56,'OffsetCommandSymbol':20}

def inputs():
 paths=set(EXP.glob('*.py'))|{EXP/'ownership.json',EXP/'deferred.json',D/'reference/delphi_metadata.json',D/'experiments/ds-token-consumption-20261117/proof.json',D/'experiments/ds-token-consumption-20261117/inputs-sha256.json',D/'reference/delphi7/Source/Rtl/Sys/SysUtils.pas'}
 for unit,files in build.DEPENDENCIES.items():paths.update(D/'recovered'/unit/name for name in files)
 paths.update(p for p in(D/'recovered'/build.UNIT).iterdir()if p.suffix in('.pas','.dpr'))
 for module in list(sys.modules.values()):
  p=Path(getattr(module,'__file__','')or'.').resolve()
  if p.suffix=='.py'and p.is_relative_to(D.resolve()):paths.add(p)
 return {p.resolve().relative_to(D).as_posix():sha(p.read_bytes())for p in sorted(paths)}

def ownership(report,index,n):
 rows=report['functions'];assert [(r['va'],r['va']+r['size'])for r in rows]==SPANS
 def overlap(a,b):return any(a<hi and lo<b for lo,hi in SPANS)
 for key,value in index['ranges'].items():
  for part in value['chunks']:
   if overlap(part['start'],part['end']):assert int(key)in build.API.values(),'Foreign indexed owner'
 m=READ(D/'recovered/project.json')
 for layer in[m['pascal']]+m['pascal_layers']:
  if layer.get('module')==build.MODULE:continue
  for q in layer.get('functions',[]):assert not overlap(q['va'],q['va']+q['size'])
 for q in READ(ROOT/'recovery/accepted.json')['functions']:
  if q['va']in build.API.values():assert 'decomp/experiments/'+build.MODULE+'/proof.json'in q['proof_sources']
  else:
   for a,b in q['ranges']:assert not overlap(a,b)
 owned=READ(EXP/'ownership.json');original={q['va']:q for q in owned['rows']}
 assert owned['binary_sha256']==sha((D/'game/cossacks.exe').read_bytes())and owned['index_sha256']==sha((D/'reference/native_ranges.json').read_bytes())
 for row in rows:
  q=original[row['va']];assert q['size']==row['size']and q['native']==row['native']and q['native_graph']==row['native_graph']and q['indexed_chunks']==row['native_chunks']and not row['outside_index_bytes']
 assert 0x52ad2c not in build.API.values()

def contracts(report,c,n,names,bindings):
 layouts=[]
 for name,value in LAYOUTS.items():
  expected=(b'\x33\xc0\x83\xc0'+bytes([value])+b'\xc3')if name.startswith('Offset')else b'\xb8'+value.to_bytes(4,'little')+b'\xc3'
  raw=image_bytes(c,names['MarkerLayout.'+name],len(expected));assert raw==expected,(name,raw.hex())
  layouts.append(dict(symbol=name,value=value,code=raw.hex(),executed=False))
 owned=READ(EXP/'ownership.json');rows={q['va']:q for q in report['functions']};boundaries=[]
 for q in owned['native_boundaries']:
  refs=[w for w in q['native_references']if w['caller']in rows]
  if not refs:continue
  symbol,va=q['symbol'],q['native_va'];assert bindings[names[symbol]]==va==build.TARGETS[symbol]
  assert sha(image_bytes(n,va,q['prefix_size']))==q['prefix_sha256']
  for w in refs:
   ins,=[i for i in decode(bytes.fromhex(rows[w['caller']]['native']),w['caller'])if i.address==w['site']]
   assert ins.mnemonic=='call'and ins.op_str==hex(va)and ins.bytes.hex()==w['bytes']
  boundaries.append(dict(q,native_references=refs))
 for source,size in [('TMarkerStreamView',16),('TEntryStateView',56)]:
  cv,=build.base.meta.vmts(c,source);assert int.from_bytes(image_bytes(c,cv-40,4),'little')==size
 program=owned['native_program'];assert program['name']=='TDSProgram'and program['size']==128
 bridge=owned['bridge_abi'];assert bridge['source_credit']==0 and bridge['return_pop_bytes']==16 and len(bridge['graph']['frames'])==2
 assert image_bytes(n,bridge['va'],bridge['size']).hex()==bridge['native']
 # Validate field extent for every baseline script class with a literal kind3/7
 # getter at the actual virtual+18 slot, not a descriptive recovered type name.
 kind_owners=[]
 for cls in READ(D/'reference/delphi_metadata.json')['classes']:
  if not cls['name'].startswith('TDS')or not any(q.get('offset')==24 for q in cls.get('virtual_methods',[])):continue
  getter=int.from_bytes(image_bytes(n,cls['vmt']+24,4),'little');code=image_bytes(n,getter,6);tag=None
  if code[:1]==b'\xb0'and code[2:3]==b'\xc3':tag=code[1]
  elif code[:1]==b'\xb8'and code[5:6]==b'\xc3':tag=int.from_bytes(code[1:5],'little')
  if tag in(3,7):
   assert cls['size']>=56;kind_owners.append(dict(name=cls['name'],size=cls['size'],vmt=cls['vmt'],kind=tag,getter=getter,prefix=code.hex()))
 assert {q['kind']for q in kind_owners}=={3,7}
 return dict(layouts=layouts,native_boundaries=boundaries,native_kind_owners=kind_owners,entry_state=dict(offset=52,width=1,zero_to_one=True,source_storage_installed=False),debug_emitter_installed=False,bridge_source_credit=0,source_vmts_installed=False)

def negatives(report,c,n,index,names,bindings):
 results=[]
 def reject(label,fn):
  try:fn()
  except(ValueError,AssertionError,KeyError):results.append(label)
  else:raise AssertionError('Corruption accepted: '+label)
 claim,marker=report['functions'];at=claim['compiled_va'];code=bytes.fromhex(claim['code']);raw=bytes.fromhex(claim['native'])
 reject('claim_truncated',lambda:replay_link(code[:-1],at,c,claim['va'],build.old.old.proof(claim)))
 ins=next(i for i in decode(code,at)if i.mnemonic=='mov'and i.disp_size and i.disp==52);bad=bytearray(code);bad[ins.address-at+ins.disp_offset]^=1
 reject('wrong_claim_state_byte',lambda:build.base.p.prove_body(bytes(bad),at,c,raw,claim['va'],n,bindings))
 at=marker['compiled_va'];code=bytes.fromhex(marker['code']);raw=bytes.fromhex(marker['native']);wrong=dict(bindings);wrong[names['Tx64CommandMarkers.IsKind7Native']]+=4
 reject('wrong_kind_gate_identity',lambda:build.base.p.prove_body(code,at,c,raw,marker['va'],n,wrong))
 wrong=dict(bindings);wrong[names['Tx64CommandMarkers.TMarkerStreamView.AppendNative']]+=4
 reject('wrong_command_append_identity',lambda:build.base.p.prove_body(code,at,c,raw,marker['va'],n,wrong))
 ins=next(i for i in decode(code,at)if i.mnemonic=='mov'and i.op_str=='byte ptr [ebp - 1], 2');bad=bytearray(code);bad[ins.address-at+ins.imm_offset]^=1
 reject('wrong_program_pseudo_kind',lambda:build.base.p.prove_body(bytes(bad),at,c,raw,marker['va'],n,bindings))
 wrong=copy.deepcopy(index);wrong['ranges']['1']={'chunks':[dict(start=0x520b9c,end=0x520b9d)]}
 reject('foreign_entry_owner',lambda:ownership(report,wrong,n))
 return results

def install(report,n,update):
 p=D/'recovered/project.json';m=READ(p);functions=[]
 for q in report['functions']:
  functions.append(dict(name=q['name'],map_symbol=q['map_symbol'],unit='Tx64CommandMarkers',va=q['va'],size=q['size'],indexed_bytes=q['indexed_bytes'],file_offset=n.get_offset_from_rva(q['va']-m['image_base']),baseline_sha256=q['native_sha256'],instructions=len(q['instruction_sizes']),link_proof=build.old.old.proof(q)))
 sources=[dict(path=build.UNIT+'/'+k,sha256=v)for k,v in sorted(report['sources'].items())]
 for unit,files in build.DEPENDENCIES.items():sources.extend(dict(path=unit+'/'+name,sha256=sha((D/'recovered'/unit/name).read_bytes()))for name in files)
 layer=dict(copy.deepcopy(m['pascal']),module=build.MODULE,origin='recovered_pascal',compiler_profile=build.base.carrier_compile.PROFILE,source_directory=build.UNIT,unit_directories=list(build.DEPENDENCIES),entry_point='Tx64CommandMarkersProbe.dpr',output_image='Tx64CommandMarkersProbe.dll',functions=functions,sources=sources)
 layer.pop('skipped',None);layer['claim']='Exact byte34 claim-once state and kind2 program entry pseudo-command; real57-byte command and gated native symbol extents; source append/initializers reused; debug emitter deferred and bridge ABI only; source-edit/runtime pending'
 prior=[q for q in m['pascal_layers']if q.get('module')==build.MODULE]
 if update:
  assert len(prior)<=1;m['pascal_layers']=[q for q in m['pascal_layers']if q.get('module')!=build.MODULE]+[layer];p.write_bytes((json.dumps(m,indent=2)+'\n').encode())
 else:assert prior==[json.loads(ENC(layer))]

def main():
 p=argparse.ArgumentParser();p.add_argument('--freeze',action='store_true');p.add_argument('--install',action='store_true');a=p.parse_args()
 if not a.freeze:assert READ(EXP/'inputs-sha256.json')==inputs()
 before=inputs();report,c,n,index,names,bindings,out,cfg=build.run();assert not report['deferred']
 ownership(report,index,n);report.update(contracts(report,c,n,names,bindings));report['negative_checks']=negatives(report,c,n,index,names,bindings)
 report.update(schema=1,matched_count=2,indexed_bytes=105,full_native_bytes=105,outside_index_bytes=0,instruction_bytes=105,data_bytes=0,source_edit='pending',runtime='pending: no execution performed')
 assert inputs()==before;install(report,n,a.install)
 if a.freeze:
  assert not(EXP/'proof.json').exists();(EXP/'proof.json').write_bytes(ENC(report));(EXP/'inputs-sha256.json').write_bytes(ENC(inputs()))
 else:assert READ(EXP/'proof.json')==report
 archive=out/'archives'/str(time.time_ns());archive.mkdir(parents=True);shutil.copytree(out/build.UNIT,archive/build.UNIT);(archive/'proof.json').write_bytes(ENC(report))
 print(json.dumps(dict(passed=True,functions=2,indexed_bytes=105,layout_checks=5,negative_checks=len(report['negative_checks']))),flush=True)
if __name__=='__main__':main()
