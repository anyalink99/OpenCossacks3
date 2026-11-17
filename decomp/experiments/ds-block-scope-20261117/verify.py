"""Fresh real types, independent native owners and unchanged exact-body proofs."""
import argparse,copy,json,shutil,sys,time
from pathlib import Path
import build,runtime_abi
from address_link import sha,image_bytes,decode,replay_link
EXP,D,ROOT,ENC=build.EXP,build.D,build.ROOT,build.ENC
READ=lambda p:json.loads(p.read_bytes())
SIZES={0x51cb88:92,0x51cc38:45,0x51cbe4:78,0x51cca0:65,0x51cd14:42,0x51cc80:19}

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
 for q in owned['vmt_roots']:
  assert int.from_bytes(image_bytes(n,0x51ca44+q['offset'],4),'little')==q['target']
 for q in owned['calls']:
  ins,=decode(image_bytes(n,q['site'],5),q['site']);assert ins.mnemonic=='call'and ins.op_str==hex(q['target'])and ins.bytes.hex()==q['bytes']

def cfg(raw,at):
 rows=list(decode(raw,at));edges=[]
 for i in rows:
  if i.mnemonic.startswith('j')or i.mnemonic=='call':edges.append(dict(site=i.address,target=int(i.op_str,16)if i.op_str.startswith('0x')else i.op_str,kind=i.mnemonic))
  if not(i.mnemonic.startswith('ret')or i.mnemonic=='jmp'):edges.append(dict(site=i.address,target=i.address+i.size,kind='fallthrough'))
 return dict(instructions=[dict(va=i.address,bytes=i.bytes.hex(),mnemonic=i.mnemonic,operands=i.op_str)for i in rows],edges=edges)

def contracts(report,c,n,names,bindings,out):
 layouts=[]
 for name,value in [('SizeFlags',4),('OffsetName',4),('OffsetOwner',8),('OffsetFlags',16),('OffsetMembers',80),('OffsetChildren',96),('OffsetProgram',100),('TypedProgramCell',100)]:
  expected=b'\xb8'+value.to_bytes(4,'little')+b'\xc3'if name.startswith('Size')else b'\x33\xc0\x83\xc0'+bytes([value])+b'\xc3'
  raw=image_bytes(c,names['BlockScopeLayout.'+name],len(expected));assert raw==expected,(name,raw.hex())
  layouts.append(dict(symbol=name,value=value,code=raw.hex(),executed=False,typed_address_check=name=='TypedProgramCell'))
 refs={q['native_class']:q for q in report['class_references']}
 for name,cell,vmt,size in [('TDSProgramBlock',0x51c9f8,0x51ca44,104),('TDSBaseObjectList',0x51eb0c,0x51eb58,36)]:
  q=refs[name];assert(q['native_cell'],q['native_vmt'],q['source_borrowed_prefix'],q['native_owning_extent'])==(cell,vmt,size,size)and not q['source_vmt_installed']
  assert bindings[q['compiled_cell']]==cell and int.from_bytes(image_bytes(c,q['compiled_vmt']-40,4),'little')==size
 block=refs['TDSProgramBlock']
 for off,symbol in[(-4,'Destroy'),(12,'Notify'),(16,'Create')]:assert int.from_bytes(image_bytes(c,block['compiled_vmt']+off,4),'little')==names['DsBlockScope.TProgramBlock.'+symbol]
 text=(out/build.UNIT/'build/DsBlockScopeProbe.map').read_text();entries=build.base.b.b.b.map_entries(text,c)
 abi=runtime_abi.verify(c,n,names,entries)
 extra=[]
 for symbol,target,size in[('System.@IsClass',0x40470c,33),('System.@BeforeDestruction',0x404954,15),('System.@ClassDestroy',0x40493c,6)]:
  at=names[symbol];code=image_bytes(c,at,size);raw=image_bytes(n,target,size)
  assert min(q['address']for q in entries if q['segment']==1 and q['address']>at)-at==(size+3)//4*4
  if size>=8:identity=runtime_abi.unique(code,at,c,n,target)
  else:
   assert code==raw==bytes.fromhex('8b10ff52f8c3')
   candidates=[]
   for section in n.sections:
    if section.Characteristics&0x20000000:
     data=section.get_data();pos=data.find(code)
     while pos>=0:candidates.append(n.OPTIONAL_HEADER.ImageBase+section.VirtualAddress+pos);pos=data.find(code,pos+1)
   assert candidates==[target];identity=dict(unique_native_correspondence=True,source_credit=0,sha256=sha(code))
  extra.append(dict(symbol=symbol,compiled_va=at,native_va=target,size=size,identity=identity))
 used=[];allrows={q['va']:q for q in report['functions']}
 accepted={q['va']for q in READ(ROOT/'recovery/accepted.json')['functions']}
 for q in READ(EXP/'ownership.json')['calls']:
  assert bindings[names[q['symbol']]]==q['target']
  if not q['symbol'].startswith('System.'):assert q['target']in accepted or q['target']in SIZES
  used.append(q)
 for q in report['functions']:q.update(compiled_cfg=cfg(bytes.fromhex(q['code']),q['compiled_va']),native_cfg=cfg(bytes.fromhex(q['native']),q['va']))
 return dict(layouts=layouts,runtime_abi=abi,additional_runtime_abi=extra,native_boundaries=used,source_edit='pending',runtime='pending: no execution',source_vmt_installed=False)

def negatives(report,c,n,index,names,bindings):
 results=[]
 def reject(label,fn):
  try:fn()
  except(ValueError,AssertionError,KeyError):results.append(label)
  else:raise AssertionError('Corruption accepted: '+label)
 rows={q['va']:q for q in report['functions']}
 def prove(q,code=None,binding=None):return build.prove_bound(code or bytes.fromhex(q['code']),q['compiled_va'],c,bytes.fromhex(q['native']),q['va'],n,binding or bindings,report['retained_constants'])
 q=rows[0x51cbe4];at=q['compiled_va'];code=bytes.fromhex(q['code']);cell,=report['retained_constants'];bad=dict(bindings);bad[cell['compiled_va']]+=4
 reject('wrong_original_empty_flags_cell',lambda:prove(q,binding=bad))
 reject('truncated_constructor',lambda:replay_link(code[:-1],at,c,q['va'],build.old.old.proof(q)))
 ins=next(i for i in decode(code,at)if i.op_str=='dword ptr [esi + 0x64], eax');raw=bytearray(code);raw[ins.address-at+ins.disp_offset]^=4
 reject('wrong_program_field_offset',lambda:prove(q,bytes(raw)))
 q=rows[0x51cca0];bad=dict(bindings);ref=next(q for q in report['class_references']if q['native_class']=='TDSProgramBlock');bad[ref['compiled_cell']]+=4
 reject('wrong_is_block_class_cell',lambda:prove(q,binding=bad))
 q=rows[0x51cd14];raw=bytearray.fromhex(q['code']);ins=next(i for i in decode(raw,q['compiled_va'])if i.mnemonic=='call'and i.op_str.endswith('+ 0x58]'));raw[ins.address-q['compiled_va']+ins.disp_offset]=0x5c
 reject('wrong_child_attach_slot',lambda:prove(q,bytes(raw)))
 q=rows[0x51cc38];bad=dict(bindings);bad[names['C3DescriptorCore.CleanFree']]+=4
 reject('wrong_child_list_release',lambda:prove(q,binding=bad))
 wrong=copy.deepcopy(index);wrong['ranges']['1']={'chunks':[dict(start=0x51cb88,end=0x51cb89)]}
 reject('foreign_outside_index_constructor_owner',lambda:ownership(report,wrong,n))
 return results

def install(report,n,update):
 p=D/'recovered/project.json';m=READ(p);functions=[]
 for q in report['functions']:
  functions.append(dict(name=q['name'],map_symbol=q['map_symbol'],unit='DsBlockScope',va=q['va'],size=q['size'],indexed_bytes=q['indexed_bytes'],file_offset=n.get_offset_from_rva(q['va']-m['image_base']),baseline_sha256=q['native_sha256'],instructions=len(q['instruction_sizes']),link_proof=build.old.old.proof(q)))
 layer=dict(copy.deepcopy(m['pascal']),module=build.MODULE,origin='recovered_pascal',compiler_profile=build.base.carrier_compile.PROFILE,source_directory=build.UNIT,unit_directories=list(build.DEPENDENCIES),entry_point='DsBlockScopeProbe.dpr',output_image='DsBlockScopeProbe.dll',functions=functions,sources=[dict(path=build.UNIT+'/'+k,sha256=v)for k,v in sorted(report['sources'].items())])
 layer.pop('skipped',None);layer['claim']='Six complete scope-block lifecycle/notification/child bodies,341 instruction bytes including137 independently VMT-owned outside-index constructor/destructor bytes; actual104-byte derived class and36-byte original owned list, accepted base APIs, strict full CFG/runtime ABI/relocation/replay; no metadata/data/runtime credit, source-edit/runtime pending'
 old=[q for q in m['pascal_layers']if q.get('module')==build.MODULE]
 if update:assert len(old)<=1;m['pascal_layers']=[q for q in m['pascal_layers']if q.get('module')!=build.MODULE]+[layer];p.write_bytes((json.dumps(m,indent=2)+'\n').encode())
 else:assert old==[json.loads(ENC(layer))]

def main():
 p=argparse.ArgumentParser();p.add_argument('--freeze',action='store_true');p.add_argument('--install',action='store_true');a=p.parse_args()
 if not a.freeze:assert READ(EXP/'inputs-sha256.json')==inputs()
 before=inputs();report,c,n,index,names,bindings,out,cfg=build.run();assert not report['deferred'];ownership(report,index,n)
 report.update(contracts(report,c,n,names,bindings,out));report['negative_checks']=negatives(report,c,n,index,names,bindings)
 report.update(schema=1,matched_count=6,indexed_bytes=204,full_native_bytes=341,outside_index_bytes=137,instruction_bytes=341,data_bytes=0)
 assert inputs()==before;install(report,n,a.install)
 if a.freeze:assert not(EXP/'proof.json').exists();(EXP/'proof.json').write_bytes(ENC(report));(EXP/'inputs-sha256.json').write_bytes(ENC(inputs()))
 else:assert READ(EXP/'proof.json')==report
 print(json.dumps(dict(passed=True,bodies=6,bytes=341,indexed=204,outside_index=137,layouts=8,negative_checks=len(report['negative_checks']))),flush=True)
if __name__=='__main__':main()
