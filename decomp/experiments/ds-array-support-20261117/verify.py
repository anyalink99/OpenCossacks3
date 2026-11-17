"""Fresh real types, independent native owners and unchanged exact-body proofs."""
import argparse,copy,json,shutil,sys,time
from pathlib import Path
import build,runtime_abi
from address_link import sha,image_bytes,decode,replay_link
EXP,D,ROOT,ENC=build.EXP,build.D,build.ROOT,build.ENC
READ=lambda p:json.loads(p.read_bytes())
SIZES={0x5184ac:67,0x5185dc:202,0x5186e8:26}

def inputs():
 paths=set(EXP.glob('*.py'))|{EXP/'ownership.json'}
 for folder,files in build.DEPENDENCIES.items():paths.update(D/'recovered'/folder/name for name in files)
 paths.update((D/'recovered'/build.UNIT).glob('*.pas'));paths.update((D/'recovered'/build.UNIT).glob('*.dpr'))
 paths.update(D/p for p in ['reference/delphi_metadata.json','reference/library_matches.json','reference/delphi7/Source/Rtl/Sys/System.pas','experiments/ds-stream-growth-20261117/proof.json','experiments/save-replay-19/proof.json','experiments/save-replay-19/native-bindings.json','experiments/save-replay-19/framed_constructor.py','experiments/ds-array-construction-20261117/proof.json','experiments/glscene-lifecycle-20261025/constructor_bounds.py','experiments/save-replay-01/runtime_identity.py','experiments/script-diagnostics-20261116/build.py','experiments/script-object-api-65/build.py'])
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
  assert int.from_bytes(image_bytes(n,0x517f98+q['offset'],4),'little')==q['target']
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
 for name,value in [('SizeFlags',4),('OffsetName',4),('OffsetOwner',8),('OffsetFlags',16),('OffsetKind',44),('OffsetLow',52),('OffsetHigh',56),('OffsetElement',60),('TypedElementCell',60)]:
  expected=b'\xb8'+value.to_bytes(4,'little')+b'\xc3'if name.startswith('Size')else b'\x33\xc0\x83\xc0'+bytes([value])+b'\xc3'
  raw=image_bytes(c,names['ArraySupportLayout.'+name],len(expected));assert raw==expected,(name,raw.hex());layouts.append(dict(symbol=name,value=value,code=raw.hex(),executed=False,typed_address_check=name=='TypedElementCell'))
 ref,=report['class_references'];assert(ref['native_cell'],ref['native_vmt'],ref['source_borrowed_prefix'],ref['native_owning_extent'])==(0x517f4c,0x517f98,64,64)and not ref['source_vmt_installed'];assert bindings[ref['compiled_cell']]==0x517f4c
 assert int.from_bytes(image_bytes(c,ref['compiled_vmt']-40,4),'little')==64
 for off,symbol in [(16,'Create'),(28,'TypeText'),(32,'Prepare')]:assert int.from_bytes(image_bytes(c,ref['compiled_vmt']+off,4),'little')==names['DsArraySupport.TArraySupport.'+symbol]
 text=(out/build.UNIT/'build/DsArraySupportProbe.map').read_text();entries=build.base.b.b.b.map_entries(text,c);abi=runtime_abi.verify(c,n,names,entries);extra=[]
 for symbol,target,size in [('System.@LStrArrayClr',0x405424,47),('System.@LStrCatN',0x405780,138),('System.@HandleFinally',0x404d1c,54)]:
  at=names[symbol];code=image_bytes(c,at,size);assert min(q['address']for q in entries if q['segment']==1 and q['address']>at)-at==(size+3)//4*4
  extra.append(dict(symbol=symbol,compiled_va=at,native_va=target,size=size,identity=runtime_abi.unique(code,at,c,n,target)))
 integer,=report['rtl_overloads'];assert integer['overload']=='Integer'and integer['size']==29 and integer['map_upper']-integer['compiled_va']==32 and bindings[integer['compiled_va']]==integer['native_va']==0x40c758 and names['SysUtils.IntToStr']==integer['compiled_va'];assert integer['identity']['unique_native_correspondence']
 literals=[];row=next(q for q in report['functions']if q['va']==0x5185dc)
 for address,value in [(0x5186b0,'array ['),(0x5186c0,'..'),(0x5186cc,'] of '),(0x5186dc,'] of void')]:
  raw=b'\xff'*4+len(value).to_bytes(4,'little')+value.encode()+b'\0';assert image_bytes(n,address-8,len(raw))==raw
  patches=[q for q in row['patches']if q['native_target']==address];assert patches
  for patch in patches:
   dep=patch['dependency'];assert dep['size']==len(raw)and dep['sha256']==sha(raw)and dep['va']==patch['compiled_target']-8;assert image_bytes(c,dep['va'],len(raw))==raw
   for pe,at in [(c,dep['va']),(n,address-8)]:section=pe.get_section_by_rva(at-pe.OPTIONAL_HEADER.ImageBase);assert section is not None and not section.Characteristics&0x80000000
  literals.append(dict(native_va=address,size=len(raw),value=value,sha256=sha(raw),source_data_installed=False))
 accepted={q['va']for q in READ(ROOT/'recovery/accepted.json')['functions']}
 for q in READ(EXP/'ownership.json')['calls']:
  assert bindings[names[q['symbol']]]==q['target']
  if not q['symbol'].startswith(('System.','SysUtils.')):assert q['target']in accepted
 for q in report['functions']:q.update(compiled_cfg=cfg(bytes.fromhex(q['code']),q['compiled_va']),native_cfg=cfg(bytes.fromhex(q['native']),q['va']))
 return dict(layouts=layouts,runtime_abi=abi,additional_runtime_abi=extra,retained_literals=literals,source_edit='pending',runtime='pending: no execution',source_vmt_installed=False)

def negatives(report,c,n,index,names,bindings):
 results=[]
 def reject(label,fn):
  try:fn()
  except(ValueError,AssertionError,KeyError):results.append(label)
  else:raise AssertionError('Corruption accepted: '+label)
 def mutate(pe,at,value):
  data=bytearray(pe.__data__);off=pe.get_offset_from_rva(at-pe.OPTIONAL_HEADER.ImageBase);data[off:off+len(value)]=value;return build.base.p.load_pe(bytes(data))
 rows={q['va']:q for q in report['functions']}
 def prove(q,code=None,binding=None,pe=None):return build.base.p.prove_body(code or bytes.fromhex(q['code']),q['compiled_va'],pe or c,bytes.fromhex(q['native']),q['va'],n,binding or bindings,finally_handlers=(0x404d1c,))
 q=rows[0x5184ac];at=q['compiled_va'];helpers=(names['System.@ClassCreate'],names['System.@AfterConstruction']);guard=q['graph']['allocation_guard'];unlink=q['graph']['fs_unlink']
 reject('wrong_constructor_frame_reservation',lambda:build.ctor.constructor_body(mutate(c,guard+6,b'\xf4'),at,at+67,helpers))
 reject('foreign_constructor_fs_segment',lambda:build.ctor.constructor_body(mutate(c,unlink,b'\x65'),at,at+67,helpers))
 q=rows[0x5186e8];code=bytes.fromhex(q['code']);raw=bytearray(code);ins=next(i for i in decode(code,q['compiled_va'])if i.mnemonic=='mov'and '[ebx + 0x3c]'in i.op_str);raw[ins.address-q['compiled_va']+ins.disp_offset]=0x38
 reject('wrong_prepared_element_field',lambda:prove(q,bytes(raw)))
 raw=bytearray(code);ins=next(i for i in decode(code,q['compiled_va'])if i.mnemonic=='call'and i.op_str.endswith('+ 0x20]'));raw[ins.address-q['compiled_va']+ins.disp_offset]=0x1c
 reject('wrong_element_prepare_slot',lambda:prove(q,bytes(raw)))
 q=rows[0x5185dc];code=bytes.fromhex(q['code']);raw=bytearray(code);ins=next(i for i in decode(code,q['compiled_va'])if i.mnemonic=='mov'and i.op_str=='edx, 5');raw[ins.address-q['compiled_va']+ins.imm_offset]=4
 reject('wrong_managed_temp_finalize_count',lambda:prove(q,bytes(raw)))
 wrong=dict(bindings);integer,=report['rtl_overloads'];wrong[integer['compiled_va']]+=4
 reject('wrong_integer_conversion_binding',lambda:prove(q,binding=wrong))
 literal=next(p for p in q['patches']if p['native_target']==0x5186b0)
 reject('changed_retained_display_literal',lambda:prove(q,pe=mutate(c,literal['compiled_target'],b'A')))
 reject('truncated_display_finally_body',lambda:replay_link(code[:-1],q['compiled_va'],c,q['va'],build.old.old.proof(q)))
 wrong=copy.deepcopy(index);wrong['ranges']['1']={'chunks':[dict(start=0x518699,end=0x51869a)]}
 reject('foreign_display_finally_owner',lambda:ownership(report,wrong,n))
 return results

def install(report,n,update):
 p=D/'recovered/project.json';m=READ(p);functions=[]
 for q in report['functions']:
  functions.append(dict(name=q['name'],map_symbol=q['map_symbol'],unit='DsArraySupport',va=q['va'],size=q['size'],indexed_bytes=q['indexed_bytes'],file_offset=n.get_offset_from_rva(q['va']-m['image_base']),baseline_sha256=q['native_sha256'],instructions=len(q['instruction_sizes']),link_proof=build.old.old.proof(q)))
 layer=dict(copy.deepcopy(m['pascal']),module=build.MODULE,origin='recovered_pascal',compiler_profile=build.base.carrier_compile.PROFILE,source_directory=build.UNIT,unit_directories=list(build.DEPENDENCIES),entry_point='DsArraySupportProbe.dpr',output_image='DsArraySupportProbe.dll',functions=functions,sources=[dict(path=build.UNIT+'/'+k,sha256=v)for k,v in sorted(report['sources'].items())])
 layer.pop('skipped',None);layer['claim']='Three complete array virtual lifecycle/text/completion bodies295 outside-index instruction bytes, original64-byte class and accepted source base APIs; full CFG/constructor/managed cleanup/strict Integer overload ABI/relocation/replay, readonly display literals retained0 data credit; source-edit/runtime pending'
 old=[q for q in m['pascal_layers']if q.get('module')==build.MODULE]
 if update:assert len(old)<=1;m['pascal_layers']=[q for q in m['pascal_layers']if q.get('module')!=build.MODULE]+[layer];p.write_bytes((json.dumps(m,indent=2)+'\n').encode())
 else:assert old==[json.loads(ENC(layer))]

def main():
 p=argparse.ArgumentParser();p.add_argument('--freeze',action='store_true');p.add_argument('--install',action='store_true');a=p.parse_args()
 if not a.freeze:assert READ(EXP/'inputs-sha256.json')==inputs()
 before=inputs();report,c,n,index,names,bindings,out,cfg=build.run();assert not report['deferred'];ownership(report,index,n)
 report.update(contracts(report,c,n,names,bindings,out));report['negative_checks']=negatives(report,c,n,index,names,bindings)
 report.update(schema=1,matched_count=3,indexed_bytes=0,full_native_bytes=295,outside_index_bytes=295,instruction_bytes=295,data_bytes=0)
 assert inputs()==before;install(report,n,a.install)
 if a.freeze:assert not(EXP/'proof.json').exists();(EXP/'proof.json').write_bytes(ENC(report));(EXP/'inputs-sha256.json').write_bytes(ENC(inputs()))
 else:assert READ(EXP/'proof.json')==report
 print(json.dumps(dict(passed=True,bodies=3,bytes=295,indexed=0,outside_index=295,layouts=9,negative_checks=len(report['negative_checks']))),flush=True)
if __name__=='__main__':main()
