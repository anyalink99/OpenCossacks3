"""Admit only exact name-group APIs; deferred overload selection gets no credit."""
import argparse,copy,json,shutil,sys,time
from pathlib import Path
import build
from address_link import sha,image_bytes,decode,replay_link
from graph_link import code_symbols
EXP,D,ROOT,ENC=build.EXP,build.D,build.ROOT,build.ENC
READ=lambda p:json.loads(p.read_bytes())
SIZES=[63,54];SPANS=[(v,v+s)for v,s in zip(build.API.values(),SIZES)]
LAYOUTS={'SizeShape':5,'SizePattern':6,'SizeArgument':25,'OffsetOwner':4,'OffsetShape':8,'OffsetLeft':13,'OffsetRight':19,'OffsetLeftWidth':15,'OffsetRightWidth':21,'OffsetName':4,'OffsetOverloads':8,'OffsetGroups':4}

def inputs():
 paths=set(EXP.glob('*.py'))|{EXP/'ownership.json',EXP/'deferred.json',D/'reference/delphi_metadata.json',D/'experiments/ds-token-consumption-20261117/proof.json',D/'experiments/ds-token-consumption-20261117/inputs-sha256.json',D/'reference/delphi7/Source/Rtl/Sys/SysUtils.pas'}
 for unit,files in build.DEPENDENCIES.items():paths.update(D/'recovered'/unit/name for name in files)
 paths.update(p for p in(D/'recovered'/build.UNIT).iterdir()if p.suffix in('.pas','.dpr'))
 for module in list(sys.modules.values()):
  p=Path(getattr(module,'__file__','')or'.').resolve()
  if p.suffix=='.py'and p.is_relative_to(D.resolve()):paths.add(p)
 return {p.resolve().relative_to(D).as_posix():sha(p.read_bytes())for p in sorted(paths)}

def ownership(report,index,n):
 rows=report['functions'];assert [(r['va'],r['va']+r['size'])for r in rows]==SPANS
 def overlap(a,b):return any(a<hi and lo<b for lo,hi in SPANS)
 for key,value in index['ranges'].items():
  for part in value['chunks']:
   if overlap(part['start'],part['end']):assert int(key)in build.API.values(),'Foreign indexed owner'
 m=READ(D/'recovered/project.json')
 for layer in[m['pascal']]+m['pascal_layers']:
  if layer.get('module')==build.MODULE:continue
  for q in layer.get('functions',[]):assert not overlap(q['va'],q['va']+q['size'])
 for q in READ(ROOT/'recovery/accepted.json')['functions']:
  if q['va']in build.API.values():assert 'decomp/experiments/'+build.MODULE+'/proof.json'in q['proof_sources']
  else:
   for a,b in q['ranges']:assert not overlap(a,b)
 owned=READ(EXP/'ownership.json');original={q['va']:q for q in owned['rows']}
 assert owned['binary_sha256']==sha((D/'game/cossacks.exe').read_bytes())and owned['index_sha256']==sha((D/'reference/native_ranges.json').read_bytes())
 for row in rows:
  q=original[row['va']];assert q['size']==row['size']and q['native']==row['native']and q['native_graph']==row['native_graph']and q['indexed_chunks']==row['native_chunks']and not row['outside_index_bytes']
 assert 0x52260c not in build.API.values()

def contracts(report,c,n,names,bindings):
 layouts=[]
 for name,value in LAYOUTS.items():
  expected=(b'\x33\xc0\x83\xc0'+bytes([value])+b'\xc3')if name.startswith('Offset')else b'\xb8'+value.to_bytes(4,'little')+b'\xc3'
  raw=image_bytes(c,names['MnemonicLayout.'+name],len(expected));assert raw==expected,(name,raw.hex())
  layouts.append(dict(symbol=name,value=value,code=raw.hex(),executed=False))
 metadata=READ(D/'reference/delphi_metadata.json');classes=[]
 for source,native,size in [('TNameGroupView','TX64_LibMnemonics',12),('TMnemonicLibraryView','TX64_Library',8),('TMnemonicView','TX64_Mnemonic',28)]:
  cv,=build.base.meta.vmts(c,source);cls,=[q for q in metadata['classes']if q['name']==native]
  assert int.from_bytes(image_bytes(c,cv-40,4),'little')==size==cls['size']
  assert int.from_bytes(image_bytes(n,cls['vmt']-40,4),'little')==size
  if native=='TX64_LibMnemonics':assert cls['managed_fields']==[dict(offset=4,type='String',type_ref=0x401118)]
  classes.append(dict(source=source,native=native,extent=size,compiled_vmt=cv,native_vmt=cls['vmt'],source_vmt_installed=False))
 ref=report['group_class_reference'];assert bindings[ref['compiled_cell']]==ref['native_cell']==0x52202c and ref['native_owning_extent']==ref['source_borrowed_prefix']==12 and not ref['source_vmt_installed']
 rows={q['va']:q for q in report['functions']};owned=READ(EXP/'ownership.json');boundaries=[]
 for q in owned['native_boundaries']:
  calls=[w for w in q['native_calls']if w['caller']in rows]
  if not calls:continue
  symbol,va=q['symbol'],q['native_va'];assert bindings[names[symbol]]==va==build.TARGETS[symbol]
  assert sha(image_bytes(n,va,q['prefix_size']))==q['prefix_sha256']
  for w in calls:
   ins,=[i for i in decode(bytes.fromhex(rows[w['caller']]['native']),w['caller'])if i.address==w['site']]
   assert ins.mnemonic=='call'and ins.op_str==hex(va)and ins.bytes.hex()==w['bytes']
  boundaries.append(dict(q,native_calls=calls))
 # Reuse the prior complete35-byte stock RTL identity; never source credit ASM.
 prior=ROOT/owned['same_text_prior_report'];assert sha(prior.read_bytes())==owned['same_text_prior_sha256']
 rtl=READ(prior)['rtl_identity'];assert rtl['size']==35 and rtl['source_credit']==0 and rtl['native']==image_bytes(n,0x40be30,35).hex()
 syms=code_symbols((ROOT/'.local/tx64-mnemonics-20261117'/build.UNIT/'build/Tx64MnemonicsProbe.map').read_text(),c,'SysUtils',allow_methods=True)
 at=names['SysUtils.SameText'];cc,cg=build.prior.bound(c,at,syms[at]['upper_bound'],names.get('System.@HandleFinally',0));nn,ng=build.prior.bound(n,0x40be30,0x40be30+35,0x404d1c)
 bs=dict(bindings);bs[names['SysUtils.CompareText']]=0x40bddc;patches=build.base.p.prove_body(cc,at,c,nn,0x40be30,n,bs);assert len(cc)==35
 return dict(layouts=layouts,classes=classes,native_boundaries=boundaries,same_text_identity=dict(prior_report=owned['same_text_prior_report'],prior_sha256=owned['same_text_prior_sha256'],compiled=cc.hex(),native=nn.hex(),patches=patches,graph=cg,native_graph=ng,source_credit=0),native_group_creation=dict(class_cell=0x52202c,constructor=0x522108,list_add=0x89dd90,source_class_allocated=False),overload_resolution_installed=False)

def negatives(report,c,n,index,names,bindings):
 results=[]
 def reject(label,fn):
  try:fn()
  except(ValueError,AssertionError,KeyError):results.append(label)
  else:raise AssertionError('Corruption accepted: '+label)
 find,group=report['functions'];at=find['compiled_va'];code=bytes.fromhex(find['code']);raw=bytes.fromhex(find['native'])
 reject('name_search_truncated',lambda:replay_link(code[:-1],at,c,find['va'],build.old.old.proof(find)))
 wrong=dict(bindings);wrong[names['SysUtils.SameText']]+=4
 reject('wrong_name_comparison_identity',lambda:build.base.p.prove_body(code,at,c,raw,find['va'],n,wrong))
 i=next(i for i in decode(code,at)if i.mnemonic=='mov'and i.op_str=='eax, dword ptr [esi + 4]');bad=bytearray(code);bad[i.address-at+i.disp_offset]^=4
 reject('wrong_managed_name_field',lambda:build.base.p.prove_body(bytes(bad),at,c,raw,find['va'],n,bindings))
 at=group['compiled_va'];code=bytes.fromhex(group['code']);raw=bytes.fromhex(group['native']);wrong=dict(bindings);wrong[report['group_class_reference']['compiled_cell']]+=4
 reject('wrong_native_group_class',lambda:build.base.p.prove_body(code,at,c,raw,group['va'],n,wrong))
 wrong=dict(bindings);wrong[names['Tx64Mnemonics.TNativeListView.AddNative']]+=4
 reject('wrong_collection_add_identity',lambda:build.base.p.prove_body(code,at,c,raw,group['va'],n,wrong))
 wrong=copy.deepcopy(index);wrong['ranges']['1']={'chunks':[dict(start=0x5225d4,end=0x5225d5)]}
 reject('foreign_name_group_owner',lambda:ownership(report,wrong,n))
 return results

def install(report,n,update):
 p=D/'recovered/project.json';m=READ(p);functions=[]
 for q in report['functions']:
  functions.append(dict(name=q['name'],map_symbol=q['map_symbol'],unit='Tx64Mnemonics',va=q['va'],size=q['size'],indexed_bytes=q['indexed_bytes'],file_offset=n.get_offset_from_rva(q['va']-m['image_base']),baseline_sha256=q['native_sha256'],instructions=len(q['instruction_sizes']),link_proof=build.old.old.proof(q)))
 sources=[dict(path=build.UNIT+'/'+k,sha256=v)for k,v in sorted(report['sources'].items())]
 for unit,files in build.DEPENDENCIES.items():sources.extend(dict(path=unit+'/'+name,sha256=sha((D/'recovered'/unit/name).read_bytes()))for name in files)
 layer=dict(copy.deepcopy(m['pascal']),module=build.MODULE,origin='recovered_pascal',compiler_profile=build.base.carrier_compile.PROFILE,source_directory=build.UNIT,unit_directories=list(build.DEPENDENCIES),entry_point='Tx64MnemonicsProbe.dpr',output_image='Tx64MnemonicsProbe.dll',functions=functions,sources=sources)
 layer.pop('skipped',None);layer['claim']='Exact reverse case-insensitive mnemonic-name search and get/create name group; real managed-name/group/library/descriptor layouts, native constructor/class/list boundaries, reused full SameText ABI; overload resolution deferred; source-edit/runtime pending'
 prior=[q for q in m['pascal_layers']if q.get('module')==build.MODULE]
 if update:
  assert len(prior)<=1;m['pascal_layers']=[q for q in m['pascal_layers']if q.get('module')!=build.MODULE]+[layer];p.write_bytes((json.dumps(m,indent=2)+'\n').encode())
 else:assert prior==[json.loads(ENC(layer))]

def main():
 p=argparse.ArgumentParser();p.add_argument('--freeze',action='store_true');p.add_argument('--install',action='store_true');a=p.parse_args()
 if not a.freeze:assert READ(EXP/'inputs-sha256.json')==inputs()
 before=inputs();report,c,n,index,names,bindings,out,cfg=build.run();assert not report['deferred']
 ownership(report,index,n);report.update(contracts(report,c,n,names,bindings));report['negative_checks']=negatives(report,c,n,index,names,bindings)
 report.update(schema=1,matched_count=2,indexed_bytes=117,full_native_bytes=117,outside_index_bytes=0,instruction_bytes=117,data_bytes=0,source_edit='pending',runtime='pending: no execution performed')
 assert inputs()==before;install(report,n,a.install)
 if a.freeze:
  assert not(EXP/'proof.json').exists();(EXP/'proof.json').write_bytes(ENC(report));(EXP/'inputs-sha256.json').write_bytes(ENC(inputs()))
 else:assert READ(EXP/'proof.json')==report
 archive=out/'archives'/str(time.time_ns());archive.mkdir(parents=True);shutil.copytree(out/build.UNIT,archive/build.UNIT);(archive/'proof.json').write_bytes(ENC(report))
 print(json.dumps(dict(passed=True,functions=2,indexed_bytes=117,layout_checks=12,negative_checks=len(report['negative_checks']))),flush=True)
if __name__=='__main__':main()
