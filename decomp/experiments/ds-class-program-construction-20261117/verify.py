"""Fresh real types, independent native owners and unchanged exact-body proofs."""
import argparse,copy,json,shutil,sys,time
from pathlib import Path
import build,runtime_abi
from address_link import sha,image_bytes,decode,replay_link
EXP,D,ROOT,ENC=build.EXP,build.D,build.ROOT,build.ENC
READ=lambda p:json.loads(p.read_bytes())
SIZES={0x51d350:106,0x51d888:77}

def inputs():
 paths=set(EXP.glob('*.py'))|{EXP/'ownership.json'}
 for folder,files in build.DEPENDENCIES.items():paths.update(D/'recovered'/folder/name for name in files)
 paths.update((D/'recovered'/build.UNIT).glob('*.pas'));paths.update((D/'recovered'/build.UNIT).glob('*.dpr'))
 paths.update(D/p for p in ['reference/delphi_metadata.json','reference/library_matches.json','reference/delphi7/Source/Rtl/Sys/System.pas','experiments/ds-stream-growth-20261117/proof.json','experiments/save-replay-19/proof.json','experiments/save-replay-19/native-bindings.json','experiments/save-replay-19/framed_constructor.py','experiments/glscene-lifecycle-20261025/constructor_bounds.py','experiments/save-replay-01/runtime_identity.py','experiments/script-diagnostics-20261116/build.py','experiments/script-object-api-65/build.py'])
 # Include explicitly loaded spec modules as well as ordinary imports.
 for obj in list(sys.modules.values())+[build.old,build.base,build.prior,build.ctor]:
  p=Path(getattr(obj,'__file__','')or'.').resolve()
  if p.suffix=='.py'and p.is_relative_to(D.resolve()):paths.add(p)
 return {p.resolve().relative_to(D).as_posix():sha(p.read_bytes())for p in sorted(paths)}

def ownership(report,index,n):
 assert {q['va']:q['size']for q in report['functions']}==SIZES
 intervals=[(va,va+size)for va,size in SIZES.items()]
 for a,b in intervals:
  for key,row in index['ranges'].items():
   for q in row['chunks']:
    if a<q['end']and q['start']<b:assert int(key)==a,'Foreign fixed-index owner'
 m=READ(D/'recovered/project.json')
 for layer in[m['pascal']]+m['pascal_layers']:
  if layer.get('module')==build.MODULE:continue
  for q in layer.get('functions',[]):assert not any(a<q['va']+q['size']and q['va']<b for a,b in intervals),'Foreign installed owner'
 for q in READ(ROOT/'recovery/accepted.json')['functions']:
  if q['va']in SIZES:assert 'decomp/experiments/'+build.MODULE+'/proof.json'in q['proof_sources']
  else:assert not any(a<d and c<b for a,b in intervals for c,d in q['ranges']),'Foreign accepted owner'
 owned=READ(EXP/'ownership.json');assert owned['binary_sha256']==sha((D/'game/cossacks.exe').read_bytes())and owned['index_sha256']==sha((D/'reference/native_ranges.json').read_bytes())
 for q in report['functions']:
  o=owned['bodies'][str(q['va'])];assert o['native']==q['native']and o['native_graph']==q['native_graph']and o['indexed_chunks']==q['native_chunks']
 for q in owned['calls']:
  ins,=decode(image_bytes(n,q['site'],5),q['site']);assert ins.mnemonic=='call'and ins.op_str==hex(q['target'])and ins.bytes.hex()==q['bytes']
 for q in owned['entry_witnesses']:
  ins,=decode(image_bytes(n,q['site'],5),q['site']);assert ins.mnemonic=='call'and ins.op_str==hex(q['target'])and ins.bytes.hex()==q['bytes']

def cfg(raw,at):
 rows=list(decode(raw,at));edges=[]
 for i in rows:
  if i.mnemonic.startswith('j')or i.mnemonic=='call':edges.append(dict(site=i.address,target=int(i.op_str,16)if i.op_str.startswith('0x')else i.op_str,kind=i.mnemonic))
  if not(i.mnemonic.startswith('ret')or i.mnemonic=='jmp'):edges.append(dict(site=i.address,target=i.address+i.size,kind='fallthrough'))
 return dict(instructions=[dict(va=i.address,bytes=i.bytes.hex(),mnemonic=i.mnemonic,operands=i.op_str)for i in rows],edges=edges)

def contracts(report,c,n,names,bindings,out):
 layouts=[]
 for name,value in [('SizeFlags',4),('SizeKind',1),('OffsetClassKind',96),('OffsetRoot',100),('OffsetCurrent',104),('OffsetParent',108),('OffsetFrameSize',120),('OffsetArgumentSize',124),('TypedParentCell',108),('TypedKindCell',96)]:
  expected=b'\xb8'+value.to_bytes(4,'little')+b'\xc3'if name.startswith('Size')else b'\x33\xc0\x83\xc0'+bytes([value])+b'\xc3';raw=image_bytes(c,names['ConstructionLayout.'+name],len(expected));assert raw==expected,(name,raw.hex());layouts.append(dict(symbol=name,value=value,code=raw.hex(),executed=False,typed_address_check=name.startswith('Typed')))
 refs={q['native_class']:q for q in report['class_references']}
 for name,cell,vmt,size in [('TDSTypeClass',0x51d758,0x51d7a4,108),('TDSProgram',0x51cab0,0x51cafc,128)]:
  q=refs[name];assert(q['native_cell'],q['native_vmt'],q['source_borrowed_prefix'],q['native_owning_extent'])==(cell,vmt,size,size)and not q['source_vmt_installed'];assert bindings[q['compiled_cell']]==cell;assert int.from_bytes(image_bytes(c,q['compiled_vmt']-40,4),'little')==size
 accepted={q['va']for q in READ(ROOT/'recovery/accepted.json')['functions']}
 for q in READ(EXP/'ownership.json')['calls']:
  assert bindings[names[q['symbol']]]==q['target']
  if not q['symbol'].startswith('System.'):assert q['target']in accepted
 text=(out/build.UNIT/'build/DsClassProgramConstructionProbe.map').read_text();entries=build.base.b.b.b.map_entries(text,c);abi=runtime_abi.verify(c,n,names,entries)
 for q in report['functions']:q.update(compiled_cfg=cfg(bytes.fromhex(q['code']),q['compiled_va']),native_cfg=cfg(bytes.fromhex(q['native']),q['va']))
 cls=next(q for q in report['functions']if q['va']==0x51d888)
 assert not any('[ebp + 8]'in i.op_str for i in decode(bytes.fromhex(cls['native']),cls['va']))
 return dict(layouts=layouts,runtime_abi=abi,class_context_unused=True,source_edit='pending',runtime='pending: no execution',source_vmt_installed=False)

def negatives(report,c,n,index,names,bindings):
 results=[]
 def reject(label,fn):
  try:fn()
  except(ValueError,AssertionError,KeyError):results.append(label)
  else:raise AssertionError('Corruption accepted: '+label)
 def mutate(pe,at,value):
  data=bytearray(pe.__data__);off=pe.get_offset_from_rva(at-pe.OPTIONAL_HEADER.ImageBase);data[off:off+len(value)]=value;return build.base.p.load_pe(bytes(data))
 rows={q['va']:q for q in report['functions']}
 def prove(q,raw=None,bb=bindings):return build.base.p.prove_body(raw or bytes.fromhex(q['code']),q['compiled_va'],c,bytes.fromhex(q['native']),q['va'],n,bb)
 q=rows[0x51d350];at=q['compiled_va'];code=bytes.fromhex(q['code']);guard=q['graph']['allocation_guard'];helpers=(names['System.@ClassCreate'],names['System.@AfterConstruction'])
 reject('wrong_ctor_frame_reservation',lambda:build.ctor.constructor_body(mutate(c,guard+6,b'\xf4'),at,at+106,helpers))
 reject('wrong_saved_flag_segment',lambda:build.ctor.constructor_body(mutate(c,q['graph']['fs_unlink'],b'\x65'),at,at+106,helpers))
 raw=bytearray(code);ins=next(i for i in decode(code,at)if i.mnemonic=='and'and i.op_str.startswith('esi,'));raw[ins.address-at+ins.imm_offset]=0xbf
 reject('wrong_flag7_clear_mask',lambda:prove(q,bytes(raw)))
 raw=bytearray(code);ins=next(i for i in decode(code,at)if i.mnemonic=='mov'and i.op_str=='dword ptr [ebx + 0x6c], eax');raw[ins.address-at+ins.disp_offset]=0x68
 reject('wrong_parent_program_field',lambda:prove(q,bytes(raw)))
 q=rows[0x51d888];at=q['compiled_va'];code=bytes.fromhex(q['code']);raw=bytearray(code);ins=next(i for i in decode(code,at)if i.mnemonic=='mov'and i.op_str=='byte ptr [esi + 0x60], al');raw[ins.address-at+ins.disp_offset]=0x64
 reject('wrong_class_kind_byte_field',lambda:prove(q,bytes(raw)))
 wrong=dict(bindings);wrong[names['C3DescriptorCore.TCompileType.CreateFunction']]+=4
 reject('wrong_base_function_constructor',lambda:prove(q,bb=wrong))
 reject('truncated_class_constructor',lambda:replay_link(code[:-1],at,c,q['va'],build.old.old.proof(q)))
 wrong=copy.deepcopy(index);wrong['ranges']['1']={'chunks':[dict(start=0x51d350,end=0x51d351)]}
 reject('foreign_program_constructor_owner',lambda:ownership(report,wrong,n))
 return results

def install(report,n,update):
 p=D/'recovered/project.json';m=READ(p);functions=[]
 for q in report['functions']:
  functions.append(dict(name=q['name'],map_symbol=q['map_symbol'],unit='DsClassProgramConstruction',va=q['va'],size=q['size'],indexed_bytes=q['indexed_bytes'],file_offset=n.get_offset_from_rva(q['va']-m['image_base']),baseline_sha256=q['native_sha256'],instructions=len(q['instruction_sizes']),link_proof=build.old.old.proof(q)))
 layer=dict(copy.deepcopy(m['pascal']),module=build.MODULE,origin='recovered_pascal',compiler_profile=build.base.carrier_compile.PROFILE,source_directory=build.UNIT,unit_directories=list(build.DEPENDENCIES),entry_point='DsClassProgramConstructionProbe.dpr',output_image='DsClassProgramConstructionProbe.dll',functions=functions,sources=[dict(path=build.UNIT+'/'+k,sha256=v)for k,v in sorted(report['sources'].items())])
 layer.pop('skipped',None);layer['claim']='Two complete indexed class77/program106 constructors, original108/128-byte factories, actual kind byte96 and parent pointer108, Flags6 clears7, unused class context slot, accepted base constructor API, unchanged exact constructor/full CFG/runtime ABI/relocation/replay; source VMT/data/runtime0 credit; source-edit/runtime pending'
 old=[q for q in m['pascal_layers']if q.get('module')==build.MODULE]
 if update:assert len(old)<=1;m['pascal_layers']=[q for q in m['pascal_layers']if q.get('module')!=build.MODULE]+[layer];p.write_bytes((json.dumps(m,indent=2)+'\n').encode())
 else:assert old==[json.loads(ENC(layer))]

def main():
 p=argparse.ArgumentParser();p.add_argument('--freeze',action='store_true');p.add_argument('--install',action='store_true');a=p.parse_args()
 if not a.freeze:assert READ(EXP/'inputs-sha256.json')==inputs()
 before=inputs();report,c,n,index,names,bindings,out,cfg=build.run();assert not report['deferred'];ownership(report,index,n)
 report.update(contracts(report,c,n,names,bindings,out));report['negative_checks']=negatives(report,c,n,index,names,bindings)
 report.update(schema=1,matched_count=2,indexed_bytes=183,full_native_bytes=183,outside_index_bytes=0,instruction_bytes=183,data_bytes=0)
 assert inputs()==before;install(report,n,a.install)
 if a.freeze:assert not(EXP/'proof.json').exists();(EXP/'proof.json').write_bytes(ENC(report));(EXP/'inputs-sha256.json').write_bytes(ENC(inputs()))
 else:assert READ(EXP/'proof.json')==report
 print(json.dumps(dict(passed=True,bodies=2,bytes=183,indexed=183,outside_index=0,layouts=10,negative_checks=len(report['negative_checks']))),flush=True)
if __name__=='__main__':main()
