"""Accept the genuine managed group constructor with strict original allocation ABI."""
import argparse,copy,json,shutil,sys,time
from pathlib import Path
import build,runtime_abi
from address_link import sha,image_bytes,decode,replay_link
EXP,D,ROOT,ENC=build.EXP,build.D,build.ROOT,build.ENC
READ=lambda p:json.loads(p.read_bytes())
VA=0x5184f0;END=VA+204

def inputs():
 paths=set(EXP.glob('*.py'))|{EXP/'ownership.json',D/'reference/delphi_metadata.json',D/'reference/library_matches.json',D/'reference/delphi7/Source/Rtl/Sys/System.pas',D/'experiments/ds-stream-growth-20261117/proof.json',D/'experiments/save-replay-38/managed_constructor_bounds.py',EXP/'bounds-origin.json',D/'experiments/save-replay-19/proof.json'}
 paths.update(D/'recovered'/unit/name for unit,files in build.DEPENDENCIES.items()for name in files)
 paths.update(D/q for q in ['experiments/script-diagnostics-20261116/build.py','experiments/script-object-api-65/build.py','experiments/save-replay-01/runtime_identity.py'])
 paths.update(p for p in(D/'recovered'/build.UNIT).iterdir()if p.suffix in('.pas','.dpr'))
 for module in list(sys.modules.values())+[build.old,build.base,build.prior,build.array_ctor_bounds]:
  p=Path(getattr(module,'__file__','')or'.').resolve()
  if p.suffix=='.py'and p.is_relative_to(D.resolve()):paths.add(p)
 return {p.resolve().relative_to(D).as_posix():sha(p.read_bytes())for p in sorted(paths)}

def ownership(report,index,n):
 row,=report['functions'];assert row['va']==VA and row['size']==204 and row['indexed_bytes']==163 and row['outside_index_bytes']==41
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
 owned=READ(EXP/'ownership.json');assert owned['native']==row['native']and owned['native_graph']==row['native_graph']and owned['indexed_chunks']==row['native_chunks']
 assert owned['binary_sha256']==sha((D/'game/cossacks.exe').read_bytes())and owned['index_sha256']==sha((D/'reference/native_ranges.json').read_bytes())
 witness=owned['entry_witness'];ins,=decode(image_bytes(n,witness['site'],5),witness['site']);assert ins.mnemonic=='call'and ins.op_str==hex(VA)and ins.bytes.hex()==witness['bytes']

def cfg(code,at):
 ins=list(decode(code,at));edges=[]
 for i in ins:
  if i.mnemonic.startswith('j')or i.mnemonic=='call':edges.append(dict(site=i.address,target=int(i.op_str,16)if i.op_str.startswith('0x')else i.op_str,kind=i.mnemonic))
  if not(i.mnemonic.startswith('ret')or i.mnemonic=='jmp'):edges.append(dict(site=i.address,target=i.address+i.size,kind='fallthrough'))
 return dict(instructions=[dict(va=i.address,bytes=i.bytes.hex(),mnemonic=i.mnemonic,operands=i.op_str)for i in ins],edges=edges,implicit_exception_runtime='runtime_abi spans and16-byte ClassCreate frame; no helper installed')

def contracts(report,c,n,names,bindings):
 layouts=[]
 for name,value in [('SizeFlags',4),('OffsetName',4),('OffsetOwner',8),('OffsetFlags',16),('OffsetKind',44),('OffsetLow',52),('OffsetHigh',56),('OffsetElement',60),('TypedElementCell',60)]:
  expected=b'\xb8'+value.to_bytes(4,'little')+b'\xc3'if name.startswith('Size')else b'\x33\xc0\x83\xc0'+bytes([value])+b'\xc3'
  raw=image_bytes(c,names['ArrayConstructionLayout.'+name],len(expected));assert raw==expected,(name,raw.hex())
  layouts.append(dict(symbol=name,value=value,code=raw.hex(),executed=False,typed_address_check=name=='TypedElementCell'))
 refs={q['native_class']:q for q in report['class_references']};owned=READ(EXP/'ownership.json');metadata=READ(D/'reference/delphi_metadata.json')
 for q in owned['class_cells']:
  ref=refs[q['class_name']];assert ref['native_cell']==q['cell']and ref['native_vmt']==q['vmt']and ref['native_owning_extent']==ref['source_borrowed_prefix']==q['extent']and not ref['source_vmt_installed']
  assert bindings[ref['compiled_cell']]==q['cell']and int.from_bytes(image_bytes(c,ref['compiled_vmt']-40,4),'little')==q['extent']
 array,=[q for q in metadata['classes']if q['name']=='TDSTypeArray'];assert array['size']==64
 row,=report['functions'];code=bytes.fromhex(row['code']);raw=bytes.fromhex(row['native'])
 for q in owned['native_calls']:
  assert bindings[names[q['symbol']]]==q['native_va']==build.TARGETS[q['symbol']]
  assert sha(image_bytes(n,q['native_va'],q['prefix_size']))==q['prefix_sha256']
  ins,=[i for i in decode(raw,VA)if i.address==q['site']];assert ins.mnemonic=='call'and ins.op_str==hex(q['native_va'])and ins.bytes.hex()==q['bytes']
 text=(ROOT/'.local/ds-array-construction-20261117'/build.UNIT/'build/DsArrayConstructionProbe.map').read_text();entries=build.base.b.b.b.map_entries(text,c)
 abi=runtime_abi.verify(c,n,names,entries);assert abi['constructor_frame_bytes']==16 and abi['handler_offset']==41 and abi['implicit_resume_offset']==46 and not abi['catalog_masks_used_as_proof']
 assert [(q['native_va'],q['size'])for q in abi['spans']]==[(0x4048ec,77),(0x404944,14),(0x404a68,300)]
 assert all(q['unique_native_correspondence']and not q['source_credit']for q in abi['spans'])
 assert row['graph']['profile']==row['native_graph']['profile']==build.array_ctor_bounds.PROFILE
 text=(ROOT/'.local/ds-array-construction-20261117'/build.UNIT/'build/DsArrayConstructionProbe.map').read_text();entries=build.base.b.b.b.map_entries(text,c)
 extra=[]
 for symbol,target,size in [('System.@LStrClr',0x405400,35),('System.@LStrLAsg',0x405498,44),('System.@HandleFinally',0x404d1c,54)]:
  at=names[symbol];helper_code=image_bytes(c,at,size);assert min(q['address']for q in entries if q['segment']==1 and q['address']>at)-at==(size+3)//4*4
  extra.append(dict(symbol=symbol,native_va=target,compiled_va=at,size=size,identity=runtime_abi.unique(helper_code,at,c,n,target)))
 origin=READ(EXP/'bounds-origin.json');assert sha((D/origin['source']).read_bytes())==origin['sha256']
 old=(D/origin['source']).read_text();new=(EXP/'array_ctor_bounds.py').read_text();marker='    if not epilogue or epilogue[-1].mnemonic'
 assert old[old.index(marker):old.index('\ndef replay(')].strip()==new[new.index(marker):].strip(),'Shared strict CFG/relocation/FS checks changed'
 return dict(layouts=layouts,runtime_abi=abi,additional_runtime_abi=extra,strict_bounds_origin=origin,native_boundaries=owned['native_calls'],array_fields=dict(low=52,high=56,element=60,source_storage_bytes_installed=0),compiled_cfg=cfg(code,row['compiled_va']),native_cfg=cfg(raw,VA),native_object_factories_only=True,source_vmt_installed=False)

def negatives(report,c,n,index,names,bindings):
 results=[]
 def reject(label,fn):
  try:fn()
  except(ValueError,AssertionError,KeyError):results.append(label)
  else:raise AssertionError('Corruption accepted: '+label)
 def mutate(pe,at,value):
  data=bytearray(pe.__data__);off=pe.get_offset_from_rva(at-pe.OPTIONAL_HEADER.ImageBase);data[off:off+len(value)]=value;return build.base.p.load_pe(bytes(data))
 row,=report['functions'];at=row['compiled_va'];code=bytes.fromhex(row['code']);raw=bytes.fromhex(row['native'])
 def bound(pe,start):return build.array_ctor_bounds.bounded(pe,start,start+204,names['System.@HandleFinally'],1,(names['System.@ClassCreate'],names['System.@AfterConstruction']))
 reject('truncated_constructor',lambda:replay_link(code[:-1],at,c,VA,build.old.old.proof(row)))
 reject('wrong_allocation_frame_reservation',lambda:bound(mutate(c,at+20,b'\xf4'),at))
 reject('wrong_saved_flag_home',lambda:bound(mutate(c,at+30,b'\xfe'),at))
 unlink=next(i.address for i in decode(code,at)if i.bytes==bytes.fromhex('648f0500000000'))
 reject('foreign_constructor_unlink_segment',lambda:bound(mutate(c,unlink,b'\x65'),at))
 reject('wrong_ret20_pop',lambda:bound(mutate(c,at+202,b'\x10'),at))
 wrong=dict(bindings);wrong[names['C3DescriptorCore.TType.CreateTyped']]+=4
 reject('wrong_base_type_constructor',lambda:build.base.p.prove_body(code,at,c,raw,VA,n,wrong,finally_handlers=(0x404d1c,)))
 ins=next(i for i in decode(code,at)if i.mnemonic=='call'and i.op_str.endswith('+ 0x20]'));bad=bytearray(code);bad[ins.address-at+ins.disp_offset]=0x24
 reject('wrong_prepare_virtual_slot',lambda:build.base.p.prove_body(bytes(bad),at,c,raw,VA,n,bindings,finally_handlers=(0x404d1c,)))
 wrong=copy.deepcopy(index);wrong['ranges']['1']={'chunks':[dict(start=0x518593,end=0x518594)]}
 reject('foreign_finally_tail_owner',lambda:ownership(report,wrong,n))

 return results

def install(report,n,update):
 p=D/'recovered/project.json';m=READ(p);q,=report['functions']
 function=dict(name=q['name'],map_symbol=q['map_symbol'],unit='DsArrayConstruction',va=VA,size=204,indexed_bytes=163,file_offset=n.get_offset_from_rva(VA-m['image_base']),baseline_sha256=q['native_sha256'],instructions=len(q['instruction_sizes']),link_proof=build.old.old.proof(q))
 sources=[dict(path=build.UNIT+'/'+k,sha256=v)for k,v in sorted(report['sources'].items())]
 layer=dict(copy.deepcopy(m['pascal']),module=build.MODULE,origin='recovered_pascal',compiler_profile=build.base.carrier_compile.PROFILE,source_directory=build.UNIT,unit_directories=list(build.DEPENDENCIES),entry_point='DsArrayConstructionProbe.dpr',output_image='DsArrayConstructionProbe.dll',functions=[function],sources=sources)
 layer.pop('skipped',None);layer['claim']='Exact array constructor; original64-byte factory, derived managed-finally grammar preserves unchanged strict38 CFG/relocation/FS checks, complete204-byte ownership including41 outside-index tail bytes and unique complete77/14/300-byte stock-runtime ABI spans; no source VMT/runtime/data credit; source-edit/runtime pending'
 prior=[q for q in m['pascal_layers']if q.get('module')==build.MODULE]
 if update:
  assert len(prior)<=1;m['pascal_layers']=[q for q in m['pascal_layers']if q.get('module')!=build.MODULE]+[layer];p.write_bytes((json.dumps(m,indent=2)+'\n').encode())
 else:assert prior==[json.loads(ENC(layer))]

def main():
 p=argparse.ArgumentParser();p.add_argument('--freeze',action='store_true');p.add_argument('--install',action='store_true');a=p.parse_args()
 if not a.freeze:assert READ(EXP/'inputs-sha256.json')==inputs()
 before=inputs();report,c,n,index,names,bindings,out,cfg=build.run();assert not report['deferred']
 ownership(report,index,n);report.update(contracts(report,c,n,names,bindings));report['negative_checks']=negatives(report,c,n,index,names,bindings)
 report.update(schema=1,matched_count=1,indexed_bytes=163,full_native_bytes=204,outside_index_bytes=41,instruction_bytes=204,data_bytes=0,source_edit='pending',runtime='pending: no execution performed')
 assert inputs()==before;install(report,n,a.install)
 if a.freeze:
  assert not(EXP/'proof.json').exists();(EXP/'proof.json').write_bytes(ENC(report));(EXP/'inputs-sha256.json').write_bytes(ENC(inputs()))
 else:assert READ(EXP/'proof.json')==report
 archive=out/'archives'/str(time.time_ns());archive.mkdir(parents=True);shutil.copytree(out/build.UNIT,archive/build.UNIT);(archive/'proof.json').write_bytes(ENC(report))
 print(json.dumps(dict(passed=True,functions=1,indexed_bytes=163,outside_index_bytes=41,layout_checks=9,negative_checks=len(report['negative_checks']),runtime_abi_spans=3,runtime_source_credit=0)),flush=True)
if __name__=='__main__':main()
