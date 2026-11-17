"""Fresh real types, independent native owners and unchanged exact-body proofs."""
import argparse,copy,json,shutil,sys,time
from pathlib import Path
import build,importlib.util
spec=importlib.util.spec_from_file_location("_decl_unique_runtime",build.D/"experiments/ds-watcher-construction-20261117/runtime_abi.py");runtime_abi=importlib.util.module_from_spec(spec);spec.loader.exec_module(runtime_abi)
from address_link import sha,image_bytes,decode,replay_link
EXP,D,ROOT,ENC=build.EXP,build.D,build.ROOT,build.ENC
READ=lambda p:json.loads(p.read_bytes())
SIZES={0x51cd40:204,0x51cf88:126}

def inputs():
 paths=set(EXP.glob('*.py'))|{EXP/'ownership.json'}
 for folder,files in build.DEPENDENCIES.items():paths.update(D/'recovered'/folder/name for name in files)
 paths.update((D/'recovered'/build.UNIT).glob('*.pas'));paths.update((D/'recovered'/build.UNIT).glob('*.dpr'))
 paths.update(D/p for p in['reference/delphi_metadata.json','reference/library_matches.json','reference/delphi7/Source/Rtl/Sys/System.pas','experiments/ds-stream-growth-20261117/proof.json','experiments/save-replay-19/proof.json','experiments/save-replay-19/native-bindings.json','experiments/save-replay-13/copy_bounds.py','experiments/ds-watcher-construction-20261117/runtime_abi.py','experiments/save-replay-37/proof.json','experiments/save-replay-18/proof.json','experiments/glscene-lifecycle-20261025/constructor_bounds.py','experiments/save-replay-01/runtime_identity.py','experiments/script-diagnostics-20261116/build.py','experiments/script-object-api-65/build.py'])
 # Include explicitly loaded spec modules as well as ordinary imports.
 for obj in list(sys.modules.values())+[build.old,build.base,build.prior,build.copy_bounds]:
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
 for name,value in [('SizePoint',8),('SizeFlags',4),('OffsetScopeFlags',16),('OffsetArrayKind',44),('OffsetArrayLow',52),('OffsetArrayHigh',56),('OffsetArrayElement',60),('OffsetVariableType',24),('OffsetVariableTag',12),('OffsetVariablePosition',32),('TypedElementCell',60),('TypedPositionCell',32)]:
  expected=b'\xb8'+value.to_bytes(4,'little')+b'\xc3'if name.startswith('Size')else b'\x33\xc0\x83\xc0'+bytes([value])+b'\xc3'
  raw=image_bytes(c,names['BlockDeclarationsLayout.'+name],len(expected));assert raw==expected,(name,raw.hex())
  layouts.append(dict(symbol=name,value=value,code=raw.hex(),executed=False,typed_address_check=name in('TypedElementCell','TypedPositionCell')))
 refs={q['native_class']:q for q in report['class_references']}
 for name,cell,vmt,size in [('TDSTypeArray',0x517f4c,0x517f98,64),('TDSVariable',0x51ee74,0x51eec0,40),('TDSProgramBlock',0x51c9f8,0x51ca44,104)]:
  q=refs[name];assert(q['native_cell'],q['native_vmt'],q['source_borrowed_prefix'],q['native_owning_extent'])==(cell,vmt,size,size)and not q['source_vmt_installed']
  assert bindings[q['compiled_cell']]==cell and int.from_bytes(image_bytes(c,q['compiled_vmt']-40,4),'little')==size
 text=(out/build.UNIT/'build/DsBlockDeclarationsProbe.map').read_text();entries=build.base.b.b.b.map_entries(text,c)
 extra=[]
 for symbol,target,size in[('System.@LStrClr',0x405400,35),('System.@HandleFinally',0x404d1c,54)]:
  at=names[symbol];code=image_bytes(c,at,size);raw=image_bytes(n,target,size)
  assert min(q['address']for q in entries if q['segment']==1 and q['address']>at)-at==(size+3)//4*4
  extra.append(dict(symbol=symbol,compiled_va=at,native_va=target,size=size,compiled_code=code.hex(),native_code=raw.hex(),identity=runtime_abi.unique(code,at,c,n,target)))
 used=[];allrows={q['va']:q for q in report['functions']}
 accepted={q['va']for q in READ(ROOT/'recovery/accepted.json')['functions']}
 for q in READ(EXP/'ownership.json')['calls']:
  assert bindings[names[q['symbol']]]==q['target']
  if not q['symbol'].startswith('System.'):assert q['target']in accepted or q['target']in SIZES
  used.append(q)
 for q in report['functions']:q.update(compiled_cfg=cfg(bytes.fromhex(q['code']),q['compiled_va']),native_cfg=cfg(bytes.fromhex(q['native']),q['va']))
 return dict(layouts=layouts,runtime_abi=extra,native_boundaries=used,source_edit='pending',runtime='pending: no execution',source_vmt_installed=False)

def negatives(report,c,n,index,names,bindings):
 results=[]
 def reject(label,fn):
  try:fn()
  except(ValueError,AssertionError,KeyError):results.append(label)
  else:raise AssertionError('Corruption accepted: '+label)
 rows={q['va']:q for q in report['functions']}
 def prove(q,code=None,binding=None):return build.prove_bound(code or bytes.fromhex(q['code']),q['compiled_va'],c,bytes.fromhex(q['native']),q['va'],n,binding or bindings,report['retained_constants'])
 q=rows[0x51cf88];code=bytes.fromhex(q['code']);cells=report['retained_constants']
 for cell in cells:
  bad=dict(bindings);bad[cell['compiled_va']]+=4
  reject('wrong_original_flags_cell_'+hex(cell['value']),lambda q=q,bad=bad:prove(q,binding=bad))
 reject('truncated_point_copy_body',lambda:replay_link(code[:-1],q['compiled_va'],c,q['va'],build.old.old.proof(q)))
 raw=bytearray(code);ins=next(i for i in decode(code,q['compiled_va'])if i.mnemonic=='call'and i.op_str.endswith('+ 0x34]'));raw[ins.address-q['compiled_va']+ins.disp_offset]=0x30
 reject('wrong_variable_attachment_slot',lambda:prove(q,bytes(raw)))
 raw=bytearray(code);ins=next(i for i in decode(code,q['compiled_va'])if i.mnemonic=='movsd');raw[ins.address-q['compiled_va']]=0xa4
 reject('wrong_point_copy_width',lambda:prove(q,bytes(raw)))
 q=rows[0x51cd40];bad=dict(bindings);ref=next(q for q in report['class_references']if q['native_class']=='TDSTypeArray');bad[ref['compiled_cell']]+=4
 reject('wrong_array_factory_cell',lambda:prove(q,binding=bad))
 code=bytes.fromhex(q['code']);raw=bytearray(code);ins=next(i for i in decode(code,q['compiled_va'])if i.mnemonic=='mov'and '[ebx + 0x3c]'in i.op_str);raw[ins.address-q['compiled_va']+ins.disp_offset]=0x38
 reject('wrong_array_element_offset',lambda:prove(q,bytes(raw)))
 bad=dict(bindings);bad[names['System.@LStrClr']]+=4
 reject('wrong_managed_name_cleanup',lambda:prove(q,binding=bad))
 wrong=copy.deepcopy(index);wrong['ranges']['1']={'chunks':[dict(start=0x51cd40,end=0x51cd41)]}
 reject('foreign_array_declaration_owner',lambda:ownership(report,wrong,n))

 return results

def install(report,n,update):
 p=D/'recovered/project.json';m=READ(p);functions=[]
 for q in report['functions']:
  functions.append(dict(name=q['name'],map_symbol=q['map_symbol'],unit='DsBlockDeclarations',va=q['va'],size=q['size'],indexed_bytes=q['indexed_bytes'],file_offset=n.get_offset_from_rva(q['va']-m['image_base']),baseline_sha256=q['native_sha256'],instructions=len(q['instruction_sizes']),link_proof=build.old.old.proof(q)))
 layer=dict(copy.deepcopy(m['pascal']),module=build.MODULE,origin='recovered_pascal',compiler_profile=build.base.carrier_compile.PROFILE,source_directory=build.UNIT,unit_directories=list(build.DEPENDENCIES),entry_point='DsBlockDeclarationsProbe.dpr',output_image='DsBlockDeclarationsProbe.dll',functions=functions,sources=[dict(path=build.UNIT+'/'+k,sha256=v)for k,v in sorted(report['sources'].items())])
 layer.pop('skipped',None);layer['claim']='Two complete declaration builders330 outside-index instruction bytes; VMT+3C array reuse/create and+2C gated variable creation, actual64/40-byte native factories and104-byte borrowed block, accepted name/type/source APIs, full CFG/copy/managed cleanup/runtime ABI/relocation/replay; readonly masks retained0 data credit, source-edit/runtime pending'
 old=[q for q in m['pascal_layers']if q.get('module')==build.MODULE]
 if update:assert len(old)<=1;m['pascal_layers']=[q for q in m['pascal_layers']if q.get('module')!=build.MODULE]+[layer];p.write_bytes((json.dumps(m,indent=2)+'\n').encode())
 else:assert old==[json.loads(ENC(layer))]

def main():
 p=argparse.ArgumentParser();p.add_argument('--freeze',action='store_true');p.add_argument('--install',action='store_true');a=p.parse_args()
 if not a.freeze:assert READ(EXP/'inputs-sha256.json')==inputs()
 before=inputs();report,c,n,index,names,bindings,out,cfg=build.run();assert not report['deferred'];ownership(report,index,n)
 report.update(contracts(report,c,n,names,bindings,out));report['negative_checks']=negatives(report,c,n,index,names,bindings)
 report.update(schema=1,matched_count=2,indexed_bytes=0,full_native_bytes=330,outside_index_bytes=330,instruction_bytes=330,data_bytes=0)
 assert inputs()==before;install(report,n,a.install)
 if a.freeze:assert not(EXP/'proof.json').exists();(EXP/'proof.json').write_bytes(ENC(report));(EXP/'inputs-sha256.json').write_bytes(ENC(inputs()))
 else:assert READ(EXP/'proof.json')==report
 print(json.dumps(dict(passed=True,bodies=2,bytes=330,indexed=0,outside_index=330,layouts=12,negative_checks=len(report['negative_checks']))),flush=True)
if __name__=='__main__':main()
