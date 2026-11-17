"""Strict buffer source, Win32 identities, native ownership and full replay."""
import argparse,copy,json,shutil,sys,time
from pathlib import Path
import build
from address_link import sha,image_bytes,decode,replay_link
EXP,D,ROOT,ENC=build.EXP,build.D,build.ROOT,build.ENC
READ=lambda p:json.loads(p.read_bytes())
SIZES=[86,29,37,91];SPANS=[(v,v+s)for v,s in zip(build.API.values(),SIZES)]
LAYOUTS={'OffsetCodeBuffer':0x4c,'OffsetProtection':0x54,'OffsetApplied':0x58,'OffsetCodeSize':0x5c}

def inputs():
 paths=set(EXP.glob('*.py'))|{EXP/'contracts.json',EXP/'ownership.json',EXP/'deferred.json',D/'reference/delphi_metadata.json',D/'reference/delphi7/Source/Rtl/Sys/System.pas',D/'reference/delphi7/Source/Rtl/Sys/SysUtils.pas'}
 paths.update(p for p in (D/'recovered'/build.UNIT).iterdir()if p.suffix in('.pas','.dpr'))
 for module in list(sys.modules.values()):
  p=Path(getattr(module,'__file__','')or'.').resolve()
  if p.suffix=='.py'and p.is_relative_to(D.resolve()):paths.add(p)
 return {p.resolve().relative_to(D).as_posix():sha(p.read_bytes())for p in sorted(paths)}

def ownership(rows,index,n):
 assert [(r['va'],r['va']+r['size'])for r in rows]==SPANS
 def overlap(a,b):return any(a<hi and lo<b for lo,hi in SPANS)
 for key,value in index['ranges'].items():
  for part in value['chunks']:
   if overlap(part['start'],part['end']):assert int(key)in build.API.values(),'Foreign indexed owner'
 m=READ(D/'recovered/project.json')
 for layer in [m['pascal']]+m['pascal_layers']:
  if layer.get('module')==build.MODULE:continue
  for row in layer.get('functions',[]):assert not overlap(row['va'],row['va']+row['size']),'Foreign installed interval'
 for row in READ(ROOT/'recovery/accepted.json')['functions']:
  if row['va']in build.API.values():assert 'decomp/experiments/'+build.MODULE+'/proof.json'in row['proof_sources']
  else:
   for a,b in row['ranges']:assert not overlap(a,b),'Accepted overlap'
 owned=READ(EXP/'ownership.json');assert owned['binary_sha256']==sha((D/'game/cossacks.exe').read_bytes())and owned['index_sha256']==sha((D/'reference/native_ranges.json').read_bytes())
 row=rows[-1];spec,=owned['functions'];assert(spec['va'],spec['end'])==(row['va'],row['va']+row['size'])
 assert spec['native']==row['native']and spec['sha256']==row['native_sha256']and spec['native_graph']==row['native_graph']
 assert spec['next_independent_entry']==0x51f904 and len(spec['entry_witnesses'])==4
 metadata=READ(D/'reference/delphi_metadata.json')
 for w in spec['entry_witnesses']:
  cls,=[r for r in metadata['classes']if r['name']==w['class_name']]
  assert cls['vmt']==w['vmt']and w['slot']==w['vmt']+w['offset']and w['offset']==0x54
  assert int.from_bytes(image_bytes(n,w['slot'],4),'little')==w['target']==row['va']

def contracts(report,c,n,names,bindings):
 layouts=[]
 for name,value in LAYOUTS.items():
  expected=b'\x33\xc0\x83\xc0'+bytes([value])+b'\xc3';raw=image_bytes(c,names['DsBufferLayout.'+name],len(expected));assert raw==expected,(name,raw.hex())
  layouts.append(dict(symbol=name,value=value,code=raw.hex(),executed=False))
 cv,=build.base.meta.vmts(c,'TProgramBufferView');assert int.from_bytes(image_bytes(c,cv-40,4),'little')==96
 metadata=READ(D/'reference/delphi_metadata.json');classes=[]
 for name in ['TDSTypeCompileBase','TDSProgram','TDSProgramBlock','TDSTypeClass']:
  cls,=[r for r in metadata['classes']if r['name']==name];assert cls['size']>=96
  assert int.from_bytes(image_bytes(n,cls['vmt']-40,4),'little')==cls['size']
  classes.append(dict(name=name,native_vmt=cls['vmt'],native_extent=cls['size'],source_borrowed_prefix=96,source_vmt_installed=False))
 def initial_cell(pe,at):
  rva=at-pe.OPTIONAL_HEADER.ImageBase;section=pe.get_section_by_rva(rva)
  assert section is not None and section.Characteristics&0x80000000 and not section.Characteristics&0x20000000
  return bytes(4)if rva-section.VirtualAddress>=section.SizeOfRawData else image_bytes(pe,at,4)
 assert initial_cell(c,names['DsCodeBuffer.BufferErrors'])==initial_cell(n,0x8f6130)==bytes(4)
 assert bindings[names['DsCodeBuffer.BufferErrors']]==0x8f6130
 rows={r['va']:r for r in report['functions']};boundaries=READ(EXP/'contracts.json');seen=set();imports=[]
 for q in boundaries:
  symbol,va=q['symbol'],q['va'];assert build.TARGETS[symbol]==va and bindings[names[symbol]]==va
  assert sha(image_bytes(n,va,q['prefix_size']))==q['prefix_sha256']and q['native_calls']
  for w in q['native_calls']:
   ins,=[i for i in decode(bytes.fromhex(rows[w['caller']]['native']),w['caller'])if i.address==w['site']]
   assert ins.mnemonic=='call'and ins.op_str==hex(va)and ins.bytes.hex()==w['bytes']
  if 'import_name'in q:
   pair=[]
   for pe,at in [(c,names[symbol]),(n,va)]:
    raw=image_bytes(pe,at,6);assert raw[:2]==bytes.fromhex('ff25');slot=int.from_bytes(raw[2:6],'little')
    (dll,entry),=[(d.dll,i.name)for d in pe.DIRECTORY_ENTRY_IMPORT for i in d.imports if i.address==slot]
    assert dll.lower()==b'kernel32.dll'and entry.decode()==q['import_name'];pair.append(dict(thunk=at,iat=slot,dll=dll.decode(),name=entry.decode()))
   imports.append(dict(symbol=symbol,compiled=pair[0],native=pair[1],source_credit=0))
  seen.add(names[symbol])
 for row in report['functions']:
  assert not row['graph']['frames']and not row['native_graph']['frames']
  for patch in row['patches']:
   if patch['compiled_target']in bindings:assert patch['compiled_target']in seen or patch['native_target']in build.API.values()or patch['native_target']==0x8f6130
 return dict(layouts=layouts,classes=classes,native_boundaries=boundaries,win32_imports=imports,error_counter=dict(native_va=0x8f6130,source_storage_installed=False),empty_install_path='Original native uninitialized old-protection/applied local flow is preserved; no runtime validation or robustness improvement claimed')

def negatives(report,c,n,index,names,bindings):
 results=[]
 def reject(label,fn):
  try:fn()
  except(ValueError,AssertionError,KeyError):results.append(label)
  else:raise AssertionError('Corruption accepted: '+label)
 row=report['functions'][-1];at=row['compiled_va'];code=bytes.fromhex(row['code']);raw=bytes.fromhex(row['native'])
 reject('outside_body_truncated',lambda:replay_link(code[:-1],at,c,row['va'],build.old.old.proof(row)))
 field=next(i for i in decode(code,at)if i.disp_size and i.disp==0x4c);bad=bytearray(code);bad[field.address-at+field.disp_offset]^=4
 reject('wrong_code_buffer_field',lambda:build.base.p.prove_body(bytes(bad),at,c,raw,row['va'],n,bindings))
 wrong=dict(bindings);wrong[names['DsCodeBuffer.BufferErrors']]+=4
 reject('wrong_error_counter_cell',lambda:build.base.p.prove_body(code,at,c,raw,row['va'],n,wrong))
 row=report['functions'][0];at=row['compiled_va'];code=bytes.fromhex(row['code']);raw=bytes.fromhex(row['native']);wrong=dict(bindings);wrong[names['SysUtils.Sleep']]+=4
 reject('wrong_sleep_identity',lambda:build.base.p.prove_body(code,at,c,raw,row['va'],n,wrong))
 wrong=copy.deepcopy(index);wrong['ranges']['1']={'chunks':[dict(start=SPANS[-1][0],end=SPANS[-1][0]+1)]}
 reject('outside_foreign_index_owner',lambda:ownership(report['functions'],wrong,n))
 return results

def install(report,n,update):
 p=D/'recovered/project.json';m=READ(p);functions=[]
 for q in report['functions']:
  functions.append(dict(name=q['name'],map_symbol=q['map_symbol'],unit=q['map_symbol'].split('.')[0],va=q['va'],size=q['size'],indexed_bytes=q['indexed_bytes'],file_offset=n.get_offset_from_rva(q['va']-m['image_base']),baseline_sha256=q['native_sha256'],instructions=len(q['instruction_sizes']),link_proof=build.old.old.proof(q)))
 sources=[dict(path=build.UNIT+'/'+k,sha256=v)for k,v in sorted(report['sources'].items())]
 layer=dict(copy.deepcopy(m['pascal']),module=build.MODULE,origin='recovered_pascal',compiler_profile=build.base.carrier_compile.PROFILE,source_directory=build.UNIT,entry_point='DsCodeBufferProbe.dpr',output_image='DsCodeBufferProbe.dll',functions=functions,sources=sources)
 layer.pop('skipped',None);layer['claim']='Exact executable-buffer cache flush/protection, free, resize and program ownership transfer; independently owned 91-byte outside-index setter; native memory manager, error cell and metadata remain; source-edit/runtime pending'
 prior=[q for q in m['pascal_layers']if q.get('module')==build.MODULE]
 if update:
  assert len(prior)<=1;m['pascal_layers']=[q for q in m['pascal_layers']if q.get('module')!=build.MODULE]+[layer];p.write_bytes((json.dumps(m,indent=2)+'\n').encode())
 else:assert prior==[json.loads(ENC(layer))]

def main():
 p=argparse.ArgumentParser();p.add_argument('--draft',action='store_true');p.add_argument('--freeze',action='store_true');p.add_argument('--install',action='store_true');a=p.parse_args()
 if not(a.draft or a.freeze):assert READ(EXP/'inputs-sha256.json')==inputs()
 before=inputs();report,c,n,index,names,bindings,out,cfg=build.run();assert not report['deferred']
 ownership(report['functions'],index,n);report.update(contracts(report,c,n,names,bindings));report['negative_checks']=negatives(report,c,n,index,names,bindings)
 report.update(schema=1,matched_count=4,indexed_bytes=152,full_native_bytes=243,outside_index_bytes=91,data_bytes=0,source_edit='pending',runtime='pending: no execution performed')
 assert sum(r['size']for r in report['functions'])==243 and sum(r['indexed_bytes']for r in report['functions'])==152
 assert before==inputs()
 if not a.draft or a.install:install(report,n,a.install)
 if a.freeze:
  assert not(EXP/'proof.json').exists();(EXP/'proof.json').write_bytes(ENC(report));(EXP/'inputs-sha256.json').write_bytes(ENC(inputs()))
 elif a.draft:(out/'verified-draft.json').write_bytes(ENC(report))
 else:assert READ(EXP/'proof.json')==report
 archive=out/'archives'/str(time.time_ns());archive.mkdir(parents=True);shutil.copytree(out/build.UNIT,archive/build.UNIT);(archive/'proof.json').write_bytes(ENC(report))
 print(json.dumps(dict(passed=True,functions=4,indexed_bytes=152,outside_index_bytes=91,layout_checks=len(report['layouts']),negative_checks=len(report['negative_checks']))),flush=True)
if __name__=='__main__':main()
