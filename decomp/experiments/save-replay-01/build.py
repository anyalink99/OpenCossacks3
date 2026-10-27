import copy,json,shutil,sys,tempfile
from pathlib import Path
EXP=Path(__file__).resolve().parent; D=EXP.parents[1]; ROOT=D.parent; PROJECT=D/'recovered'
sys.path.insert(0,str(D/'toolchain/c3'))
import ghidra_rpc_pilot as p
from fixed_image import compile_pascal
from graph_link import bounded_body,code_symbols
from library_batch import map_entries
from rtl_catalog import canonical
from recovery_seh import native_finally_handlers

def run():
 native,index,manifest,pins=p.inputs()
 settings=copy.deepcopy(manifest['pascal'])
 for key in ['compiler','library_directory']:settings[key]=str((PROJECT/settings[key]).resolve())
 for key in ['libraries','compiler_support']:
  for x in settings.get(key,[]):x['path']=str((PROJECT/x['path']).resolve())
 settings.update(source_directory='src',entry_point='APIProbe.dpr',output_image='APIProbe.dll')
 out=Path(tempfile.mkdtemp(prefix='c3api-')); (out/'src').mkdir()
 for src in (PROJECT/'pascal-save-replay').glob('*'):
  if src.suffix in ['.pas','.dpr']:shutil.copy2(src,out/'src'/src.name)
 compiled=compile_pascal(out,settings);text=(out/'src/build/APIProbe.map').read_text()
 entries=map_entries(text,compiled)
 names={r['symbol']:r['address']for r in entries if r['segment'] in [1,2]}
 binding_names=json.loads((EXP/'bindings.json').read_text())
 binding_names.update({'C3ReplayPackages.TXPackageView.Capacity':0x5b3dd4,'C3ReplayPackages.TXPackageView.CanWrite':0x5b3e48,'C3ReplayPackages.TXPackageView.Reserve':0x5b4334})
 bindings={names[k]:v for k,v in binding_names.items() if k in names}
 catalog=json.loads((D/'reference/library_matches.json').read_text())
 assert catalog['input_sha256']==pins['binary_sha256']
 rtlnames={canonical(k):v for k,v in names.items()}
 for r in catalog['matches']+catalog['identities']:
  key=canonical(r['symbol'])
  if key in rtlnames:bindings[rtlnames[key]]=int(r['address'],16)
 handlers=native_finally_handlers(native)
 from runtime_identity import verify as runtime_identity
 from nested_save_link import bounded as nested_bounded,prove as nested_prove,PROFILE
 compiled_runtimes,native_runtimes,runtime_evidence=runtime_identity(compiled,native,entries)
 runtime_spans=[]
 for role in ['finally','array_clear']:
  va=native_runtimes[role];chunks=index['ranges'][str(va)]['chunks']
  if len(chunks)!=1 or chunks[0]['start']!=va:raise ValueError('Expected one pinned runtime interval')
  size=chunks[0]['end']-va
  runtime_spans.append({'role':role,'va':va,'size':size,'sha256':p.sha(p.image_bytes(native,va,size))})
 for identity in runtime_evidence:
  runtime_spans.append({'role':identity['role'],'va':identity['native_entry'],
                        'size':identity['named_compiled_map_span'],'sha256':identity['native_span_sha256']})
 all_symbols={}
 for unit in ['C3ReplayAPI','C3ReplayPackages','C3ReplayNative']:
  for at,s in code_symbols(text,compiled,unit,allow_methods=True).items():all_symbols[unit+'.'+s['name']]=(at,s)
 selection=json.loads((EXP/'selection.json').read_text())['functions']
 tasks={r['name']:(r, 'C3ReplayAPI.'+r['name'])for r in selection if 'C3ReplayAPI.'+r['name']in names}
 for name,target in [('BeginBitFields',0x5b4568),('EndBitFields',0x5b4574),('WriteBytes',0x5b4620),('WriteFloat',0x5b468c),('WriteBoolean',0x5b4760),('WriteInteger',0x5b4774),('WriteInt24',0x5b4788),('WriteByte',0x5b4838),('WriteBit',0x5b4874)]:
  r=next(r for r in selection if int(r['va'],16)==target);tasks[name]=(r,'C3ReplayPackages.TXPackageView.'+name)
 for label,symbol,va in [('SaveReplayToFile','C3ReplayNative.TXReplaySubView.SaveReplayToFile',0x7145d4),('SaveRecordToStream','C3ReplayNative.TXReplayManagerView.SaveRecordToStream',0x735d44),('ResolveMap','C3ReplayNative.TXProfileView.ResolveMap',0x738764),('ResolveReplay','C3ReplayNative.TXProfileView.ResolveReplay',0x738834),('ResolveCustom','C3ReplayNative.TXProfileView.ResolveCustom',0x738908),('ReadPackedFloat','C3ReplayNative.TXScriptPackageView.ReadPackedFloat',0x5b40f4),('WritePackedFloat','C3ReplayNative.TXScriptPackageView.WritePackedFloat',0x5b46e0)]:
  r=next(r for r in selection if int(r['va'],16)==va);tasks[label]=(r,symbol)
 rows=[];dump=[]
 for label,(r,symbol) in tasks.items():
  target=int(r['va'],16);at,s=all_symbols[symbol]
  row={'name':r['name'],'map_symbol':symbol,'native_va':target,'compiled_va':at}
  try:
   nested=r['name'].startswith('UserProfileSave') and r['name']!='UserProfileSaveMapIndex'
   if nested:
    code,graph=nested_bounded(compiled,at,s['upper_bound'],compiled_runtimes)
   else:
    code,graph=bounded_body(compiled,at,s['upper_bound'],profile='recovery',finally_handlers=tuple(a for a,b in bindings.items()if b in handlers))
   chunks=index['ranges'][str(target)]['chunks'];end=max(c['end']for c in chunks)
   if nested:
    upper=min(int(k)for k in index['ranges']if int(k)>target)
    original,native_nested_shape=nested_bounded(native,target,upper,native_runtimes)
    row.update(cfg_profile=PROFILE,compiled_runtimes=compiled_runtimes,native_runtimes=native_runtimes,
               runtime_native_spans=runtime_spans,
               native_bounds_evidence={'method':PROFILE,'upper_bound':upper,'shape':native_nested_shape})
   else:
    if sum(c['end']-c['start']for c in chunks)!=end-target:raise ValueError('native ownership is not a complete contiguous body')
    original=p.image_bytes(native,target,end-target)
   if target in [0x738764,0x738834,0x738908]:
    upper=min(int(k)for k in index['ranges']if int(k)>target)
    original,native_graph=bounded_body(native,target,upper,profile='recovery',finally_handlers=handlers)
    row['supplemental_native_range']=[end,target+len(original)]
    row['native_bounds_evidence']={'method':'independent native CFG, single finally frame, pinned RTL handler, next-index upper bound','upper_bound':upper,'graph':native_graph}
   row.update(size=len(code),native_size=len(original),
              compiled_map_bounds={'symbol':symbol,'unit':symbol.split('.')[0],
                                   'start':at,'upper_bound':s['upper_bound'],
                                   'method':'named detailed MAP ownership and complete reachable CFG'},
              compiled_code_hex=code.hex(),native_code_hex=original.hex())
   try:
    if nested:
     row['patches'],row['compiled_nested_shape'],row['native_nested_shape']=nested_prove(code,at,compiled,original,target,native,bindings,compiled_runtimes,native_runtimes)
    else:
     row['patches']=p.prove_body(code,at,compiled,original,target,native,bindings,finally_handlers=handlers)
    row.update(status='proved',compiled_sha256=p.sha(code),native_sha256=p.sha(original),instruction_sizes=[x.size for x in p.decode(code,at)],compiled_graph=graph,native_chunks=chunks,compiled_finally_handlers=tuple(a for a,b in bindings.items()if b in handlers))
   except ValueError as e:row.update(status='refused',reason=str(e))
   dump.append('\n'+label+' '+str({k:v for k,v in row.items()if k not in ['patches','compiled_graph']}))
   for ins in p.decode(code,at):dump.append(f'{ins.address:08x} {ins.mnemonic:8} {ins.op_str}')
  except ValueError as e:row.update(status='refused',reason=str(e))
  print(label,row['status'],row.get('size'),row.get('native_size'),row.get('reason',''));rows.append(row)
 report={'functions':rows,'temporary_directory':str(out),'input_pins':pins,'bindings':binding_names,'runtime_identities':runtime_evidence}
 (ROOT/'.local/api-probe.json').write_text(json.dumps(report,indent=2,default=lambda x:vars(x)))
 (ROOT/'.local/api-disassembly.txt').write_text('\n'.join(dump))
 print('Proved',sum(r['status']=='proved'for r in rows),'of',len(rows),'attempted')

 return report, compiled, native, index, names, bindings, all_symbols, out, settings

if __name__ == "__main__": run()
