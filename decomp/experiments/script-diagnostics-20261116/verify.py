"""Compile-only diagnostics recovery verification. Never runs a DLL or game."""
import argparse,copy,json,re,shutil,sys,time
from pathlib import Path
import build
from address_link import sha,image_bytes,decode,replay_link,relocation_types
EXP,D,ROOT,ENC=build.EXP,build.D,build.ROOT,build.ENC
READ=lambda p:json.loads(p.read_bytes())
SIZES=[110,37,188,137,209,74,18,42,56,87,51,36,6,15,14,96,40,17,14,28,122,45,135,15,44,33]
SPANS=[(va,va+size)for va,size in zip(build.API.values(),SIZES)]
CLASSES=[('TTokenView','TDSToken',32),('TTokenizerView','TDSTokenizer',36),('TProgramView','TDSProgram',112),('TBlockView','TDSProgramBlock',104),('TWatcherView','TDSWatcher',20),('TManagerView','TDSManager',76),('TCompilerView','TDSCompiler',36),('TCommandStreamView','TX64_Commands',16),('TInstructionStreamView','TX64_InstrStream',80),('TLinkerView','TX64_Linker',16),('TScriptSourceView','TXDMScript',156)]

def inputs():
 paths=set(EXP.glob('*.py'))|{EXP/q for q in ['contracts.json','layouts.json','mechanism.json','deferred.json','native-identities.map']}
 paths.update((D/'recovered'/build.UNIT).glob('*.pas'));paths.update((D/'recovered'/build.UNIT).glob('*.dpr'))
 paths.update(D/p for p in ['recovered/pascal-regex/RegExpr.pas','reference/delphi_metadata.json','reference/library_matches.json','experiments/regex-62/targets.json','reference/delphi7/Source/Rtl/Sys/System.pas','reference/delphi7/Source/Rtl/Sys/Types.pas','reference/delphi7/Source/Rtl/Sys/SysUtils.pas','reference/delphi7/Source/Rtl/Common/Classes.pas'])
 for m in list(sys.modules.values()):
  p=Path(getattr(m,'__file__','')or'.').resolve()
  if p.suffix=='.py'and p.is_relative_to(D.resolve()):paths.add(p)
 return {p.resolve().relative_to(D).as_posix():sha(p.read_bytes())for p in sorted(paths)}

def ownership(rows,index):
 assert [(r['va'],r['va']+r['size'])for r in rows]==SPANS
 intervals=sorted(SPANS)
 assert all(a[1]<=b[0]for a,b in zip(intervals,intervals[1:]))
 def overlap(a,b):return any(a<hi and lo<b for lo,hi in intervals)
 for key,v in index['ranges'].items():
  for p in v['chunks']:
   if overlap(p['start'],p['end']):assert int(key)in build.API.values(),'Foreign native index owner'
 m=READ(D/'recovered/project.json')
 for layer in [m['pascal']]+m['pascal_layers']:
  if layer.get('module')==build.MODULE:continue
  for r in layer.get('functions',[]):assert not overlap(r['va'],r['va']+r['size']),'Existing source/DCU layer'
 for r in READ(ROOT/'recovery/accepted.json')['functions']:
  if r['va']in build.API.values():assert 'decomp/experiments/'+build.MODULE+'/proof.json'in r['proof_sources']
  else:
   for lo,hi in r['ranges']:assert not overlap(lo,hi),'Accepted interval overlap'

def contracts(report,c,n,names,bindings):
 layouts=[]
 for name,value in READ(EXP/'layouts.json').items():
  expected=(b'\x33\xc0'+(b'\x83\xc0'+bytes([value]) if value<128 else b'\x05'+value.to_bytes(4,'little'))+b'\xc3') if '.Offset'in name else b'\xb8'+value.to_bytes(4,'little')+b'\xc3'
  raw=image_bytes(c,names[name],len(expected))
  assert raw==expected,(name,raw.hex())
  layouts.append(dict(symbol=name,value=value,code=raw.hex(),executed=False))
 classes=[];metadata=READ(D/'reference/delphi_metadata.json')
 for source,native,extent in [('TScriptSymbolView','TDSBaseObject',24)]+CLASSES:
  cv,=build.base.meta.vmts(c,source);meta,=[r for r in metadata['classes']if r['name']==native];nv=meta['vmt']
  assert int.from_bytes(image_bytes(c,cv-40,4),'little')==extent<=meta['size']
  assert int.from_bytes(image_bytes(n,nv-40,4),'little')==meta['size']
  classes.append(dict(source=source,native=native,source_extent=extent,native_extent=meta['size'],compiled_vmt=cv,native_vmt=nv,source_vmt_installed=False))
 # Native VMT independently owns the source attachment body outside the fixed index.
 pv=next(q['compiled_vmt']for q in classes if q['source']=='TProgramView')
 native_base,=[r for r in metadata['classes']if r['name']=='TDSTypeCompileBase']
 assert int.from_bytes(image_bytes(n,native_base['vmt']+0x14,4),'little')==0x51fb6c
 for offset,symbol in [(0x48,'DsLocations.TProgramView.AttachSource'),(0x4c,'DsLocations.TProgramView.DetachCompileInfo')]:
  assert int.from_bytes(image_bytes(n,native_base['vmt']+offset,4),'little')==build.API[symbol]
  assert int.from_bytes(image_bytes(c,pv+offset,4),'little')==names[symbol]
 # The native debugger cell is a live interface reference, not copied storage.
 def initial_cell(pe,at):
  rva=at-pe.OPTIONAL_HEADER.ImageBase;s=pe.get_section_by_rva(rva)
  assert s is not None and s.Characteristics&0x80000000 and not s.Characteristics&0x20000000
  offset=rva-s.VirtualAddress;assert 0<=offset and offset+4<=s.Misc_VirtualSize
  return bytes(4) if offset>=s.SizeOfRawData else image_bytes(pe,at,4)
 global_at=names['DsDebugger.Debugger'];assert initial_cell(c,global_at)==initial_cell(n,0x902f64)==bytes(4)
 assert bindings[global_at]==0x902f64
 idr=(EXP/'native-identities.map').read_text();regex=READ(D/'experiments/regex-62/targets.json')
 rows={r['va']:r for r in report['functions']};boundaries=READ(EXP/'contracts.json');seen=set()
 for q in boundaries:
  name,va=q['symbol'],q['va'];assert build.TARGETS[name]==va and bindings[names[name]]==va
  assert sha(image_bytes(n,va,24))==q['prefix_sha256'];assert q['native_calls']
  for witness in q['native_calls']:
   row=rows[witness['caller']];i,=[i for i in decode(bytes.fromhex(row['native']),row['va'])if i.address==witness['site']]
   assert i.mnemonic=='call'and i.op_str==hex(va)and i.bytes.hex()==witness['bytes']
  if name.startswith(('System.','Types.','SysUtils.')):assert re.search(re.escape(name)+r'_'+f'{va:08X}',idr,re.I)
  if name.startswith('RegExpr.'):assert regex[name]==va
  seen.add(names[name])
 installed=set(build.API.values())
 from recovery_seh import native_finally_handlers
 assert native_finally_handlers(n)==(0x404d1c,)
 for row in report['functions']:
  for patch in row['patches']:
   if patch['compiled_target']in bindings:
    target=patch['native_target']
    assert target in installed or patch['compiled_target']in seen or target in (0x902f64,0x4aac98,0x52d908,0x404d1c,0x52d8e0),patch
 research=[]
 for q in READ(EXP/'mechanism.json'):
  raw=image_bytes(n,q['va'],q['size']);assert sha(raw)==q['sha256']
  assert [dict(va=i.address,bytes=i.bytes.hex(),op=i.mnemonic,args=i.op_str)for i in decode(raw,q['va'])]==q['disassembly']
  if q['va']in (0x51d010,0x51d0c4,0x51d174):
   code,graph=build.nested.bounded(n,q['va'],q['va']+q['size']+1,0x404d1c,2)
   assert code==raw;research.append(dict(va=q['va'],native_graph=graph,source_recovered=False))
 return dict(layouts=layouts,classes=classes,native_boundaries=boundaries,debugger_global=dict(native_va=0x902f64,compiled_va=global_at,installed=False),native_callback_CFG=research)

def negatives(report,c,n,index,names,bindings):
 results=[]
 def reject(name,f):
  try:f()
  except(ValueError,AssertionError,KeyError):results.append(name)
  else:raise AssertionError('Corruption accepted: '+name)
 rows={r['va']:r for r in report['functions']}
 row=rows[0x52e7bc];code=bytes.fromhex(row['code'])
 reject('link_finally_tail_truncated',lambda:replay_link(code[:-1],row['compiled_va'],c,row['va'],build.old.proof(row)))
 row=rows[0x51732c];code=bytearray.fromhex(row['code']);ins=next(i for i in decode(code,row['compiled_va'])if i.disp_size and i.disp==21);code[ins.address-row['compiled_va']+ins.disp_offset]^=1
 reject('token_column_offset_changed',lambda:build.base.p.prove_body(bytes(code),row['compiled_va'],c,bytes.fromhex(row['native']),row['va'],n,bindings))
 row=rows[0x51b6e8];bad=dict(bindings);bad[names['DsDebugger.Debugger']]+=4
 reject('wrong_live_debugger_cell',lambda:build.base.p.prove_body(bytes.fromhex(row['code']),row['compiled_va'],c,bytes.fromhex(row['native']),row['va'],n,bad))
 row=rows[0x534ed0];bad=dict(bindings);bad[names['SysUtils.Format']]+=4
 reject('wrong_format_identity',lambda:build.base.p.prove_body(bytes.fromhex(row['code']),row['compiled_va'],c,bytes.fromhex(row['native']),row['va'],n,bad,finally_handlers=(0x404d1c,)))
 wrong=copy.deepcopy(index);wrong['ranges']['1']={'chunks':[{'start':0x51f804,'end':0x51f805}]}
 reject('outside_index_foreign_owner',lambda:ownership(report['functions'],wrong))
 return results

def install(report,n,update):
 p=D/'recovered/project.json';m=READ(p);functions=[]
 for q in report['functions']:
  functions.append(dict(name=q['name'],map_symbol=q['map_symbol'],unit=q['map_symbol'].split('.')[0],va=q['va'],size=q['size'],indexed_bytes=q['indexed_bytes'],file_offset=n.get_offset_from_rva(q['va']-m['image_base']),baseline_sha256=q['native_sha256'],instructions=len(q['instruction_sizes']),link_proof=build.old.proof(q)))
 sources=[dict(path=build.UNIT+'/'+k,sha256=v)for k,v in sorted(report['sources'].items())]
 sources.append(dict(path='pascal-regex/RegExpr.pas',sha256=sha((D/'recovered/pascal-regex/RegExpr.pas').read_bytes())))
 layer=dict(copy.deepcopy(m['pascal']),module=build.MODULE,origin='recovered_pascal',compiler_profile=build.base.carrier_compile.PROFILE,source_directory=build.UNIT,unit_directories=['pascal-regex'],entry_point='ScriptDiagnosticsProbe.dpr',output_image='ScriptDiagnosticsProbe.dll',functions=functions,sources=sources)
 layer.pop('skipped',None);layer['claim']='26 exact diagnostic prerequisites: source/token locations, debugger registration, source filename markers, compile error formatting and linker finalization; native hooks and arbitrary-PC mapping remain open; no runtime claim'
 prior=[q for q in m['pascal_layers']if q.get('module')==build.MODULE]
 if update:
  assert len(prior)<=1;before=p.read_bytes();m['pascal_layers']=[q for q in m['pascal_layers']if q.get('module')!=build.MODULE]+[layer]
  temporary=p.with_name('project.diagnostics.tmp');temporary.write_bytes((json.dumps(m,indent=2)+'\n').encode())
  assert p.read_bytes()==before,'Concurrent manifest edit';temporary.replace(p)
 else:assert prior==[json.loads(ENC(layer))]

def main():
 p=argparse.ArgumentParser();p.add_argument('--freeze',action='store_true');p.add_argument('--install',action='store_true');p.add_argument('--draft',action='store_true');a=p.parse_args()
 if not(a.freeze or a.draft):assert READ(EXP/'inputs-sha256.json')==inputs()
 before=inputs();report,c,n,index,names,bindings,out,cfg=build.run()
 ownership(report['functions'],index);report.update(contracts(report,c,n,names,bindings));report['negative_checks']=negatives(report,c,n,index,names,bindings)
 report.update(schema=1,matched_count=26,indexed_bytes=1581,full_native_bytes=1669,outside_index_bytes=88,runtime='not run: user prohibited runtime experiments',source_edit='pending: no behavioral change authorized')
 assert sum(r['indexed_bytes']for r in report['functions'])==1581 and sum(r['size']for r in report['functions'])==1669
 assert before==inputs()
 install(report,n,a.install)
 if a.freeze:
  assert not(EXP/'proof.json').exists();(EXP/'proof.json').write_bytes(ENC(report));(EXP/'inputs-sha256.json').write_bytes(ENC(inputs()))
 elif a.draft:(out/'verified-draft.json').write_bytes(ENC(report))
 else:assert READ(EXP/'proof.json')==report
 archive=out/'archives'/str(time.time_ns());archive.mkdir(parents=True);shutil.copytree(out/build.UNIT,archive/build.UNIT);(archive/'proof.json').write_bytes(ENC(report))
 print(json.dumps(dict(passed=True,functions=26,indexed_bytes=1581,outside_index_bytes=88,layout_checks=len(report['layouts']),native_boundaries=len(report['native_boundaries']),runtime_executed=False)),flush=True)
if __name__=='__main__':main()
