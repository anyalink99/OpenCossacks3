"""Accept the genuine managed group constructor with strict original allocation ABI."""
import argparse,copy,json,shutil,sys,time
from pathlib import Path
import build,runtime_abi
from address_link import sha,image_bytes,decode,replay_link
EXP,D,ROOT,ENC=build.EXP,build.D,build.ROOT,build.ENC
READ=lambda p:json.loads(p.read_bytes())
VA=0x51b6fc;END=VA+59

def inputs():
 paths=set(EXP.glob('*.py'))|{EXP/'ownership.json',D/'reference/delphi_metadata.json',D/'reference/library_matches.json',D/'reference/delphi7/Source/Rtl/Sys/System.pas',D/'experiments/ds-stream-growth-20261117/proof.json',D/'experiments/tx64-command-markers-20261117/proof.json'}
 paths.update(p for p in(D/'recovered'/build.UNIT).iterdir()if p.suffix in('.pas','.dpr'))
 for module in list(sys.modules.values()):
  p=Path(getattr(module,'__file__','')or'.').resolve()
  if p.suffix=='.py'and p.is_relative_to(D.resolve()):paths.add(p)
 return {p.resolve().relative_to(D).as_posix():sha(p.read_bytes())for p in sorted(paths)}

def ownership(report,index,n):
 row,=report['functions'];assert row['va']==VA and row['size']==row['indexed_bytes']==59 and not row['outside_index_bytes']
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
 for name,value in [('SizeCoordinates',4),('OffsetFrame',4),('OffsetBlock',8),('OffsetLine',12),('OffsetColumn',16),('TypedFrameCell',4)]:
  expected=b'\xb8'+value.to_bytes(4,'little')+b'\xc3'if name.startswith('Size')else b'\x33\xc0\x83\xc0'+bytes([value])+b'\xc3'
  raw=image_bytes(c,names['WatcherConstructionLayout.'+name],len(expected));assert raw==expected,(name,raw.hex())
  layouts.append(dict(symbol=name,value=value,code=raw.hex(),executed=False,typed_address_check=name=='TypedFrameCell'))
 refs={q['native_class']:q for q in report['class_references']};owned=READ(EXP/'ownership.json');metadata=READ(D/'reference/delphi_metadata.json')
 for q in owned['class_cells']:
  ref=refs[q['class_name']];assert ref['native_cell']==q['cell']and ref['native_vmt']==q['vmt']and ref['native_owning_extent']==ref['source_borrowed_prefix']==q['extent']and not ref['source_vmt_installed']
  assert bindings[ref['compiled_cell']]==q['cell']and int.from_bytes(image_bytes(c,ref['compiled_vmt']-40,4),'little')==q['extent']
 watcher,=[q for q in metadata['classes']if q['name']=='TDSWatcher'];assert watcher['size']==20
 row,=report['functions'];code=bytes.fromhex(row['code']);raw=bytes.fromhex(row['native'])
 for q in owned['native_calls']:
  assert bindings[names[q['symbol']]]==q['native_va']==build.TARGETS[q['symbol']]
  assert sha(image_bytes(n,q['native_va'],q['prefix_size']))==q['prefix_sha256']
  ins,=[i for i in decode(raw,VA)if i.address==q['site']];assert ins.mnemonic=='call'and ins.op_str==hex(q['native_va'])and ins.bytes.hex()==q['bytes']
 abi=report['runtime_abi'];assert abi['constructor_frame_bytes']==16 and abi['handler_offset']==41 and abi['implicit_resume_offset']==46 and not abi['catalog_masks_used_as_proof']
 assert [(q['native_va'],q['size'])for q in abi['spans']]==[(0x4048ec,77),(0x404944,14),(0x404a68,300)]
 assert all(q['unique_native_correspondence']and not q['source_credit']for q in abi['spans'])
 assert row['graph']['kind']==row['native_graph']['kind']=='d7_plain_ebp_constructor_cleanup'
 return dict(layouts=layouts,native_boundaries=owned['native_calls'],watcher_fields=dict(frame=4,block=8,line=12,column=16,source_storage_bytes_installed=0),compiled_cfg=cfg(code,row['compiled_va']),native_cfg=cfg(raw,VA),native_object_factories_only=True,source_vmt_installed=False)

def negatives(report,c,n,index,names,bindings):
 results=[]
 def reject(label,fn):
  try:fn()
  except(ValueError,AssertionError,KeyError):results.append(label)
  else:raise AssertionError('Corruption accepted: '+label)
 def mutate(pe,at,value):
  data=bytearray(pe.__data__);off=pe.get_offset_from_rva(at-pe.OPTIONAL_HEADER.ImageBase);data[off:off+len(value)]=value;return build.base.p.load_pe(bytes(data))
 row,=report['functions'];at=row['compiled_va'];code=bytes.fromhex(row['code']);raw=bytes.fromhex(row['native']);helpers=(names['System.@ClassCreate'],names['System.@AfterConstruction'])
 reject('constructor_truncated',lambda:replay_link(code[:-1],at,c,VA,build.old.old.proof(row)))
 guard=row['graph']['allocation_guard'];reject('wrong_reserved_frame_size',lambda:build.ctor.constructor_body(mutate(c,guard+6,b'\xf4'),at,at+59,helpers))
 unlink=row['graph']['fs_unlink'];reject('changed_fs_unlink_segment',lambda:build.ctor.constructor_body(mutate(c,unlink,b'\x65'),at,at+59,helpers))
 ins=next(i for i in decode(code,at)if i.mnemonic=='mov'and i.op_str=='dword ptr [eax + 8], ecx');bad=bytearray(code);bad[ins.address-at+ins.disp_offset]^=4
 reject('wrong_block_field_offset',lambda:build.base.p.prove_body(bytes(bad),at,c,raw,VA,n,bindings))
 wrong=dict(bindings);wrong[names['System.@ClassCreate']]+=4
 reject('wrong_constructor_runtime_binding',lambda:build.base.p.prove_body(code,at,c,raw,VA,n,wrong))
 span=report['runtime_abi']['spans'][0];bad=mutate(c,span['compiled_va']+15,b'\x0c')
 reject('runtime_frame_store_abi_changed',lambda:runtime_abi.unique(image_bytes(bad,span['compiled_va'],77),span['compiled_va'],bad,n,0x4048ec))
 wrong=copy.deepcopy(index);wrong['ranges']['1']={'chunks':[dict(start=VA,end=VA+1)]}
 reject('foreign_constructor_owner',lambda:ownership(report,wrong,n))
 return results

def install(report,n,update):
 p=D/'recovered/project.json';m=READ(p);q,=report['functions']
 function=dict(name=q['name'],map_symbol=q['map_symbol'],unit='DsWatcherConstruction',va=VA,size=59,indexed_bytes=59,file_offset=n.get_offset_from_rva(VA-m['image_base']),baseline_sha256=q['native_sha256'],instructions=len(q['instruction_sizes']),link_proof=build.old.old.proof(q))
 sources=[dict(path=build.UNIT+'/'+k,sha256=v)for k,v in sorted(report['sources'].items())]
 layer=dict(copy.deepcopy(m['pascal']),module=build.MODULE,origin='recovered_pascal',compiler_profile=build.base.carrier_compile.PROFILE,source_directory=build.UNIT,unit_directories=[],entry_point='DsWatcherConstructionProbe.dpr',output_image='DsWatcherConstructionProbe.dll',functions=[function],sources=sources)
 layer.pop('skipped',None);layer['claim']='Exact watcher constructor; original20-byte native class factory, Frame4/Block8/Line12/Column16 and left-to-right three stack arguments, unchanged strict plain-EBP constructor envelope and unique complete77/14/300-byte stock-runtime ABI spans; no source VMT/runtime/data credit; source-edit/runtime pending'
 prior=[q for q in m['pascal_layers']if q.get('module')==build.MODULE]
 if update:
  assert len(prior)<=1;m['pascal_layers']=[q for q in m['pascal_layers']if q.get('module')!=build.MODULE]+[layer];p.write_bytes((json.dumps(m,indent=2)+'\n').encode())
 else:assert prior==[json.loads(ENC(layer))]

def main():
 p=argparse.ArgumentParser();p.add_argument('--freeze',action='store_true');p.add_argument('--install',action='store_true');a=p.parse_args()
 if not a.freeze:assert READ(EXP/'inputs-sha256.json')==inputs()
 before=inputs();report,c,n,index,names,bindings,out,cfg=build.run();assert not report['deferred']
 ownership(report,index,n);report.update(contracts(report,c,n,names,bindings));report['negative_checks']=negatives(report,c,n,index,names,bindings)
 report.update(schema=1,matched_count=1,indexed_bytes=59,full_native_bytes=59,outside_index_bytes=0,instruction_bytes=59,data_bytes=0,source_edit='pending',runtime='pending: no execution performed')
 assert inputs()==before;install(report,n,a.install)
 if a.freeze:
  assert not(EXP/'proof.json').exists();(EXP/'proof.json').write_bytes(ENC(report));(EXP/'inputs-sha256.json').write_bytes(ENC(inputs()))
 else:assert READ(EXP/'proof.json')==report
 archive=out/'archives'/str(time.time_ns());archive.mkdir(parents=True);shutil.copytree(out/build.UNIT,archive/build.UNIT);(archive/'proof.json').write_bytes(ENC(report))
 print(json.dumps(dict(passed=True,functions=1,indexed_bytes=59,layout_checks=6,negative_checks=len(report['negative_checks']),runtime_abi_spans=3,runtime_source_credit=0)),flush=True)
if __name__=='__main__':main()
