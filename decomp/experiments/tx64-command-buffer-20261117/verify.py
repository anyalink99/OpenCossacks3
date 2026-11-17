"""Full command-buffer source/ownership/RTTI/ABI/copy/replay acceptance."""
import argparse,copy,json,re,shutil,sys,time
from pathlib import Path
import build
from address_link import sha,image_bytes,decode,replay_link
EXP,D,ROOT,ENC=build.EXP,build.D,build.ROOT,build.ENC
READ=lambda p:json.loads(p.read_bytes())
SIZES=[50,6,11,115,93,43];SPANS=[(v,v+s)for v,s in zip(build.API.values(),SIZES)]
LAYOUTS={'SizeCommand':57,'SizeArgument':25,'OffsetCommands':4,'OffsetCount':8,'OffsetNative0C':12,'OffsetLeftKind':13,'OffsetRightKind':19,'OffsetCommandRight':25,'OffsetCommandInstruction':52,'OffsetCommandKind':56}

def inputs():
 paths=set(EXP.glob('*.py'))|{EXP/'ownership.json',D/'reference/delphi_metadata.json',D/'reference/library_matches.json',D/'experiments/script-diagnostics-20261116/native-identities.map',D/'reference/delphi7/Source/Rtl/Sys/System.pas'}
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
 owned=READ(EXP/'ownership.json')
 assert owned['binary_sha256']==sha((D/'game/cossacks.exe').read_bytes())and owned['index_sha256']==sha((D/'reference/native_ranges.json').read_bytes())
 for source,row in zip(owned['rows'],rows):
  assert source['va']==row['va']and source['size']==row['size']and source['native']==row['native']and source['native_graph']==row['native_graph']
  assert source['indexed_chunks']==row['native_chunks']and not row['outside_index_bytes']

def contracts(report,c,n,names,bindings):
 layouts=[]
 for name,value in LAYOUTS.items():
  expected=(b'\x33\xc0\x83\xc0'+bytes([value])+b'\xc3')if name.startswith('Offset')else b'\xb8'+value.to_bytes(4,'little')+b'\xc3'
  raw=image_bytes(c,names['CommandBufferLayout.'+name],len(expected));assert raw==expected,(name,raw.hex())
  layouts.append(dict(symbol=name,value=value,code=raw.hex(),executed=False))
 metadata=READ(D/'reference/delphi_metadata.json');classes=[]
 for source,native,prefix,extent in [('TCommandBufferView','TX64_Commands',16,16),('TMnemonicSignatureView','TX64_Mnemonic',20,28)]:
  cv,=build.base.meta.vmts(c,source);cls,=[q for q in metadata['classes']if q['name']==native]
  assert int.from_bytes(image_bytes(c,cv-40,4),'little')==prefix<=extent==cls['size']
  assert int.from_bytes(image_bytes(n,cls['vmt']-40,4),'little')==extent
  classes.append(dict(source=source,native=native,source_prefix=prefix,native_extent=extent,compiled_vmt=cv,native_vmt=cls['vmt'],source_vmt_installed=False))
 info=report['array_typeinfo'];assert info['native_cell']==0x528ef4 and info['native_ti']==0x528ef8 and not info['source_typeinfo_installed']
 for pe,cell,ti in[(c,info['compiled_cell'],info['compiled_ti']),(n,info['native_cell'],info['native_ti'])]:
  assert int.from_bytes(image_bytes(pe,cell,4),'little')==ti
  kind,length=image_bytes(pe,ti,2);assert kind==17
  assert image_bytes(pe,ti+2+length,16)==bytes.fromhex('3900000000000000ffffffff00000000')
 assert bindings[info['compiled_cell']]==info['native_cell']
 owned=READ(EXP/'ownership.json');cls=owned['native_class'];assert cls['managed_fields']==[dict(offset=4,type='TX64_CommandsArray',type_ref=0x528ef4)]
 rows={q['va']:q for q in report['functions']};boundaries=owned['native_boundaries']
 for q in boundaries:
  symbol,va=q['symbol'],q['native_va'];assert bindings[names[symbol]]==va==build.TARGETS[symbol]
  assert sha(image_bytes(n,va,q['prefix_size']))==q['prefix_sha256']
  for call in q['native_calls']:
   ins,=[i for i in decode(bytes.fromhex(rows[call['caller']]['native']),call['caller'])if i.address==call['site']]
   assert ins.mnemonic=='call'and ins.op_str==hex(va)and ins.bytes.hex()==call['bytes']
 move=owned['move_runtime_identity'];assert move['size']==64 and move['proof']=='raw_and_complete_reference_free_cfg'
 assert sha(image_bytes(c,names['System.Move'],64))==sha(image_bytes(n,0x403104,64))==move['code_sha256']
 identity_map=(D/'experiments/script-diagnostics-20261116/native-identities.map').read_text()
 for name in ['System.@DynArrayHigh','System.@DynArraySetLength']:assert re.search(re.escape(name)+'_'+f'{build.TARGETS[name]:08X}',identity_map,re.I)
 for row in report['functions']:
  assert not row['graph']['frames']and not row['native_graph']['frames']
  for patch in row['patches']:
   if patch['compiled_target']in bindings:assert patch['native_target']in set(build.API.values())|set(build.TARGETS.values())|{info['native_cell']}
 put=rows[0x529268];copies=[(i.mnemonic,i.bytes.hex())for i in decode(bytes.fromhex(put['native']),put['va'])if i.mnemonic in('rep movsd','movsb')]
 assert copies==[('rep movsd','f3a5'),('movsb','a4')]
 return dict(layouts=layouts,classes=classes,native_boundaries=boundaries,array_element=dict(size=57,managed_element_type=0,retained_typeinfo_cell=0x528ef4,source_data_credit=0),move_runtime_identity=dict(move,source_credit=0,reused_existing_identity=True),record_copy=dict(bytes=57,dwords=14,tail_bytes=1,checker='unchanged save-replay-13/copy_bounds.py'))

def negatives(report,c,n,index,names,bindings):
 results=[]
 def reject(label,fn):
  try:fn()
  except(ValueError,AssertionError,KeyError):results.append(label)
  else:raise AssertionError('Corruption accepted: '+label)
 rows={q['va']:q for q in report['functions']};put=rows[0x529268];at=put['compiled_va'];code=bytes.fromhex(put['code']);raw=bytes.fromhex(put['native'])
 reject('full_command_copy_truncated',lambda:replay_link(code[:-1],at,c,put['va'],build.old.old.proof(put)))
 i=next(i for i in decode(code,at)if i.mnemonic=='mov'and i.op_str=='ecx, 0xe');bad=bytearray(code);bad[i.address-at+i.imm_offset]^=1
 reject('copy_dword_count_changed',lambda:build.base.p.prove_body(bytes(bad),at,c,raw,put['va'],n,bindings))
 grow=rows[0x52914c];at=grow['compiled_va'];code=bytes.fromhex(grow['code']);raw=bytes.fromhex(grow['native'])
 i=next(i for i in decode(code,at)if i.mnemonic=='add'and i.op_str=='esi, 0x200');bad=bytearray(code);bad[i.address-at+i.imm_offset]^=1
 reject('growth_increment_changed',lambda:build.base.p.prove_body(bytes(bad),at,c,raw,grow['va'],n,bindings))
 wrong=dict(bindings);wrong[names['System.@DynArrayHigh']]+=4
 reject('wrong_high_identity',lambda:build.base.p.prove_body(code,at,c,raw,grow['va'],n,wrong))
 wrong=dict(bindings);wrong[report['array_typeinfo']['compiled_cell']]+=4
 reject('wrong_array_typeinfo_cell',lambda:build.base.p.prove_body(code,at,c,raw,grow['va'],n,wrong))
 append=rows[0x529208];at=append['compiled_va'];code=bytes.fromhex(append['code']);raw=bytes.fromhex(append['native']);i=next(i for i in decode(code,at)if i.mnemonic=='mov'and i.disp_size and i.disp==13);bad=bytearray(code);bad[i.address-at+i.disp_offset]^=1
 reject('wrong_mnemonic_left_kind_field',lambda:build.base.p.prove_body(bytes(bad),at,c,raw,append['va'],n,bindings))
 wrong=copy.deepcopy(index);wrong['ranges']['1']={'chunks':[dict(start=0x529268,end=0x529269)]}
 reject('foreign_command_owner',lambda:ownership(report,wrong,n))
 return results

def install(report,n,update):
 p=D/'recovered/project.json';m=READ(p);functions=[]
 for q in report['functions']:
  functions.append(dict(name=q['name'],map_symbol=q['map_symbol'],unit='Tx64CommandBuffer',va=q['va'],size=q['size'],indexed_bytes=q['indexed_bytes'],file_offset=n.get_offset_from_rva(q['va']-m['image_base']),baseline_sha256=q['native_sha256'],instructions=len(q['instruction_sizes']),link_proof=build.old.old.proof(q)))
 sources=[dict(path=build.UNIT+'/'+k,sha256=v)for k,v in sorted(report['sources'].items())]
 for unit,files in build.DEPENDENCIES.items():sources.extend(dict(path=unit+'/'+name,sha256=sha((D/'recovered'/unit/name).read_bytes()))for name in files)
 layer=dict(copy.deepcopy(m['pascal']),module=build.MODULE,origin='recovered_pascal',compiler_profile=build.base.carrier_compile.PROFILE,source_directory=build.UNIT,unit_directories=list(build.DEPENDENCIES),entry_point='Tx64CommandBufferProbe.dpr',output_image='Tx64CommandBufferProbe.dll',functions=functions,sources=sources)
 layer.pop('skipped',None);layer['claim']='Exact command dynamic-array grow/clear/append-range/insert/validated append/full57-byte Put; real unmanaged command layout and native retained RTTI/allocator; existing strict A4/A5 copy CFG; source-edit/runtime pending'
 prior=[q for q in m['pascal_layers']if q.get('module')==build.MODULE]
 if update:
  assert len(prior)<=1;m['pascal_layers']=[q for q in m['pascal_layers']if q.get('module')!=build.MODULE]+[layer];p.write_bytes((json.dumps(m,indent=2)+'\n').encode())
 else:assert prior==[json.loads(ENC(layer))]

def main():
 p=argparse.ArgumentParser();p.add_argument('--freeze',action='store_true');p.add_argument('--install',action='store_true');a=p.parse_args()
 if not a.freeze:assert READ(EXP/'inputs-sha256.json')==inputs()
 before=inputs();report,c,n,index,names,bindings,out,cfg=build.run();assert not report['deferred']
 ownership(report,index,n);report.update(contracts(report,c,n,names,bindings));report['negative_checks']=negatives(report,c,n,index,names,bindings)
 report.update(schema=1,matched_count=6,indexed_bytes=318,full_native_bytes=318,outside_index_bytes=0,instruction_bytes=318,data_bytes=0,source_edit='pending',runtime='pending: no execution performed')
 assert inputs()==before;install(report,n,a.install)
 if a.freeze:
  assert not(EXP/'proof.json').exists();(EXP/'proof.json').write_bytes(ENC(report));(EXP/'inputs-sha256.json').write_bytes(ENC(inputs()))
 else:assert READ(EXP/'proof.json')==report
 archive=out/'archives'/str(time.time_ns());archive.mkdir(parents=True);shutil.copytree(out/build.UNIT,archive/build.UNIT);(archive/'proof.json').write_bytes(ENC(report))
 print(json.dumps(dict(passed=True,functions=6,indexed_bytes=318,layout_checks=10,negative_checks=len(report['negative_checks']))),flush=True)
if __name__=='__main__':main()
