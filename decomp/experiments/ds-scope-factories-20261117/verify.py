"""Fresh real types, independent native owners and unchanged exact-body proofs."""
import argparse,copy,json,shutil,sys,time
from pathlib import Path
import build
from address_link import sha,image_bytes,decode,replay_link
EXP,D,ROOT,ENC=build.EXP,build.D,build.ROOT,build.ENC
READ=lambda p:json.loads(p.read_bytes())
SIZES={0x51ce0c:85}

def inputs():
 paths=set(EXP.glob('*.py'))|{EXP/'ownership.json'}
 for folder,files in build.DEPENDENCIES.items():paths.update(D/'recovered'/folder/name for name in files)
 paths.update((D/'recovered'/build.UNIT).glob('*.pas'));paths.update((D/'recovered'/build.UNIT).glob('*.dpr'))
 paths.update(D/p for p in ['reference/delphi_metadata.json','reference/library_matches.json','reference/delphi7/Source/Rtl/Sys/System.pas','experiments/ds-stream-growth-20261117/proof.json','experiments/save-replay-19/proof.json','experiments/save-replay-19/native-bindings.json','experiments/save-replay-19/framed_constructor.py','experiments/glscene-lifecycle-20261025/constructor_bounds.py','experiments/save-replay-01/runtime_identity.py','experiments/script-diagnostics-20261116/build.py','experiments/script-object-api-65/build.py'])
 # Include explicitly loaded spec modules as well as ordinary imports.
 for obj in list(sys.modules.values())+[build.old,build.base,build.prior]:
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
 for name,value in [('SizeFlags',4),('SizeKind',1),('OffsetScopeFlags',16),('OffsetScopeProgram',100),('OffsetClassName',4),('OffsetClassFlags',16),('OffsetClassReturn',60),('TypedProgramCell',100)]:
  expected=b'\xb8'+value.to_bytes(4,'little')+b'\xc3'if name.startswith('Size')else b'\x33\xc0\x83\xc0'+bytes([value])+b'\xc3';raw=image_bytes(c,names['ClassFactoryLayout.'+name],len(expected));assert raw==expected,(name,raw.hex());layouts.append(dict(symbol=name,value=value,code=raw.hex(),executed=False,typed_address_check=name=='TypedProgramCell'))
 refs={q['native_class']:q for q in report['class_references']}
 for name,cell,vmt,size in [('TDSTypeClass',0x51d758,0x51d7a4,108),('TDSProgramBlock',0x51c9f8,0x51ca44,104)]:
  q=refs[name];assert(q['native_cell'],q['native_vmt'],q['source_borrowed_prefix'],q['native_owning_extent'])==(cell,vmt,size,size)and not q['source_vmt_installed'];assert bindings[q['compiled_cell']]==cell;assert int.from_bytes(image_bytes(c,q['compiled_vmt']-40,4),'little')==size
 accepted={q['va']for q in READ(ROOT/'recovery/accepted.json')['functions']};boundaries=[]
 for q in READ(EXP/'ownership.json')['calls']:
  assert bindings[names[q['symbol']]]==q['target']
  if q['target']==0x51d888:assert q['symbol']=='DsScopeFactories.TClassFactory.CreateClass';boundaries.append(dict(symbol=q['symbol'],native_va=q['target'],retained_native_constructor=True,source_credit=0))
  else:assert q['target']in accepted
 assert len(boundaries)==1
 for q in report['functions']:q.update(compiled_cfg=cfg(bytes.fromhex(q['code']),q['compiled_va']),native_cfg=cfg(bytes.fromhex(q['native']),q['va']))
 return dict(layouts=layouts,retained_factory_boundaries=boundaries,source_edit='pending',runtime='pending: no execution',source_vmt_installed=False)

def negatives(report,c,n,index,names,bindings):
 results=[]
 def reject(label,fn):
  try:fn()
  except(ValueError,AssertionError,KeyError):results.append(label)
  else:raise AssertionError('Corruption accepted: '+label)
 q,=report['functions'];code=bytes.fromhex(q['code']);raw=bytes.fromhex(q['native']);at=q['compiled_va']
 def prove(data=code,bb=bindings):return build.base.p.prove_body(data,at,c,raw,q['va'],n,bb)
 reject('truncated_factory_body',lambda:replay_link(code[:-1],at,c,q['va'],build.old.old.proof(q)))
 wrong=dict(bindings);ref=next(q for q in report['class_references']if q['native_class']=='TDSTypeClass');wrong[ref['compiled_cell']]+=4
 reject('wrong_original_class_factory_cell',lambda:prove(bb=wrong))
 wrong=dict(bindings);wrong[names['DsScopeFactories.TClassFactory.CreateClass']]+=4
 reject('wrong_native_class_constructor',lambda:prove(bb=wrong))
 wrong=dict(bindings);wrong[names['C3TypeDescriptors.TDescriptor.AddType']]+=4
 reject('wrong_type_table_insertion',lambda:prove(bb=wrong))
 bad=bytearray(code);ins=next(i for i in decode(code,at)if i.mnemonic=='mov'and i.op_str=='al, byte ptr [ebp + 0xc]');bad[ins.address-at+ins.disp_offset]=8
 reject('wrong_byte_kind_stack_slot',lambda:prove(bytes(bad)))
 wrong=copy.deepcopy(index);wrong['ranges']['1']={'chunks':[dict(start=0x51ce0c,end=0x51ce0d)]}
 reject('foreign_class_declaration_owner',lambda:ownership(report,wrong,n))
 return results

def install(report,n,update):
 p=D/'recovered/project.json';m=READ(p);functions=[]
 for q in report['functions']:
  functions.append(dict(name=q['name'],map_symbol=q['map_symbol'],unit='DsScopeFactories',va=q['va'],size=q['size'],indexed_bytes=q['indexed_bytes'],file_offset=n.get_offset_from_rva(q['va']-m['image_base']),baseline_sha256=q['native_sha256'],instructions=len(q['instruction_sizes']),link_proof=build.old.old.proof(q)))
 layer=dict(copy.deepcopy(m['pascal']),module=build.MODULE,origin='recovered_pascal',compiler_profile=build.base.carrier_compile.PROFILE,source_directory=build.UNIT,unit_directories=list(build.DEPENDENCIES),entry_point='DsScopeFactoriesProbe.dpr',output_image='DsScopeFactoriesProbe.dll',functions=functions,sources=[dict(path=build.UNIT+'/'+k,sha256=v)for k,v in sorted(report['sources'].items())])
 layer.pop('skipped',None);layer['claim']='Complete85-byte indexed class declaration factory, actual108-byte original class and104-byte borrowed scope, typed Byte kind/Flags/parent parameters, accepted FindAny/AddType and explicit retained native constructor boundary; full CFG/ABI/relocation/replay, no factory-stub/VMT/data credit; source-edit/runtime pending'
 old=[q for q in m['pascal_layers']if q.get('module')==build.MODULE]
 if update:assert len(old)<=1;m['pascal_layers']=[q for q in m['pascal_layers']if q.get('module')!=build.MODULE]+[layer];p.write_bytes((json.dumps(m,indent=2)+'\n').encode())
 else:assert old==[json.loads(ENC(layer))]

def main():
 p=argparse.ArgumentParser();p.add_argument('--freeze',action='store_true');p.add_argument('--install',action='store_true');a=p.parse_args()
 if not a.freeze:assert READ(EXP/'inputs-sha256.json')==inputs()
 before=inputs();report,c,n,index,names,bindings,out,cfg=build.run();assert not report['deferred'];ownership(report,index,n)
 report.update(contracts(report,c,n,names,bindings,out));report['negative_checks']=negatives(report,c,n,index,names,bindings)
 report.update(schema=1,matched_count=1,indexed_bytes=85,full_native_bytes=85,outside_index_bytes=0,instruction_bytes=85,data_bytes=0)
 assert inputs()==before;install(report,n,a.install)
 if a.freeze:assert not(EXP/'proof.json').exists();(EXP/'proof.json').write_bytes(ENC(report));(EXP/'inputs-sha256.json').write_bytes(ENC(inputs()))
 else:assert READ(EXP/'proof.json')==report
 print(json.dumps(dict(passed=True,bodies=1,bytes=85,indexed=85,outside_index=0,layouts=8,negative_checks=len(report['negative_checks']))),flush=True)
if __name__=='__main__':main()
