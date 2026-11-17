"""Verify fresh Pascal, MAP/CFG, ABI, named calls, ownership and exact replay."""
import argparse,copy,json,re,shutil,sys,time
from pathlib import Path
import build
from address_link import sha,image_bytes,decode,replay_link
EXP,D,ROOT,ENC=build.EXP,build.D,build.ROOT,build.ENC
READ=lambda p:json.loads(p.read_bytes())
SIZES=[108,60,60,60,54,42,11,9]
SPANS=[(va,va+size)for va,size in zip(build.API.values(),SIZES)]
LAYOUTS={'SizeFixup':16,'SizeCodeSymbol':12,'OffsetFixupKind':4,'OffsetFixupWidth':5,'OffsetFixupSymbol':8,'OffsetFixupTarget':12,'OffsetStreamFixups':28,'OffsetStreamFixupCount':32,'OffsetStreamSymbols':36,'OffsetStreamSymbolCount':40,'OffsetProgramObject':16,'OffsetLinkerPrograms':4}

def inputs():
 paths=set(EXP.glob('*.py'))|{EXP/'contracts.json',EXP/'deferred.json',D/'reference/delphi_metadata.json',D/'experiments/script-diagnostics-20261116/native-identities.map',D/'recovered/pascal-script-diagnostics/DsLocations.pas'}
 paths.update(p for p in (D/'recovered'/build.UNIT).iterdir()if p.suffix in ('.pas','.dpr'))
 for module in list(sys.modules.values()):
  p=Path(getattr(module,'__file__','')or'.').resolve()
  if p.suffix=='.py'and p.is_relative_to(D.resolve()):paths.add(p)
 return {p.resolve().relative_to(D).as_posix():sha(p.read_bytes())for p in sorted(paths)}

def ownership(rows,index):
 assert [(r['va'],r['va']+r['size'])for r in rows]==SPANS
 assert all(b<=c for (a,b),(c,d)in zip(sorted(SPANS),sorted(SPANS)[1:]))
 def overlap(a,b):return any(a<hi and lo<b for lo,hi in SPANS)
 for key,value in index['ranges'].items():
  for part in value['chunks']:
   if overlap(part['start'],part['end']):assert int(key)in build.API.values(),'Foreign indexed owner'
 for layer in [READ(D/'recovered/project.json')['pascal']]+READ(D/'recovered/project.json')['pascal_layers']:
  if layer.get('module')==build.MODULE:continue
  for row in layer.get('functions',[]):assert not overlap(row['va'],row['va']+row['size']),'Foreign installed interval'
 for row in READ(ROOT/'recovery/accepted.json')['functions']:
  if row['va']in build.API.values():assert 'decomp/experiments/'+build.MODULE+'/proof.json'in row['proof_sources']
  else:
   for a,b in row['ranges']:assert not overlap(a,b),'Accepted overlap'

def contracts(report,c,n,names,bindings):
 layouts=[]
 for name,value in LAYOUTS.items():
  expected=(b'\x33\xc0\x83\xc0'+bytes([value])+b'\xc3')if name.startswith('Offset')else b'\xb8'+value.to_bytes(4,'little')+b'\xc3'
  raw=image_bytes(c,names['Tx64Layout.'+name],len(expected));assert raw==expected,(name,raw.hex())
  layouts.append(dict(symbol=name,value=value,code=raw.hex(),executed=False))
 metadata=READ(D/'reference/delphi_metadata.json');classes=[]
 for source,native,extent in [('TInstructionStreamView','TX64_InstrStream',80),('TSymbolView','TDSBaseObject',24)]:
  cv,=build.base.meta.vmts(c,source);meta,=[r for r in metadata['classes']if r['name']==native]
  assert int.from_bytes(image_bytes(c,cv-40,4),'little')==extent<=meta['size']
  assert int.from_bytes(image_bytes(n,meta['vmt']-40,4),'little')==meta['size']
  classes.append(dict(source=source,native=native,borrowed_extent=extent,native_extent=meta['size'],compiled_vmt=cv,native_vmt=meta['vmt'],source_vmt_installed=False))
 marker=b'\x11\x07TFixups';positions=[i for i in range(len(c.__data__))if c.__data__.startswith(marker,i)];assert len(positions)==1
 ti=c.OPTIONAL_HEADER.ImageBase+c.get_rva_from_offset(positions[0]);native_ti=0x52d8bc
 assert image_bytes(c,ti-4,4)==ti.to_bytes(4,'little')and image_bytes(n,native_ti-4,4)==native_ti.to_bytes(4,'little')
 assert image_bytes(c,ti+9,16)==image_bytes(n,native_ti+4,16)==bytes.fromhex('1000000000000000ffffffff00000000')
 assert bindings[ti-4]==native_ti-4
 rows={r['va']:r for r in report['functions']};boundaries=READ(EXP/'contracts.json');seen=set()
 identities=(D/'experiments/script-diagnostics-20261116/native-identities.map').read_text()
 for q in boundaries:
  symbol,va=q['symbol'],q['va'];assert build.TARGETS[symbol]==va and bindings[names[symbol]]==va
  assert sha(image_bytes(n,va,q['prefix_size']))==q['prefix_sha256']and q['native_calls']
  for w in q['native_calls']:
   ins,=[i for i in decode(bytes.fromhex(rows[w['caller']]['native']),w['caller'])if i.address==w['site']]
   assert ins.mnemonic=='call'and ins.op_str==hex(va)and ins.bytes.hex()==w['bytes']
  if symbol.startswith('System.'):assert re.search(re.escape(symbol)+'_'+f'{va:08X}',identities,re.I)
  seen.add(names[symbol])
 for row in report['functions']:
  assert not row['graph']['frames']and not row['native_graph']['frames']
  for patch in row['patches']:
   if patch['compiled_target']in bindings:assert patch['compiled_target']in seen or patch['native_target']in build.API.values()or patch['native_target']==0x52d8b8
 return dict(layouts=layouts,classes=classes,native_boundaries=boundaries,fixup_array=dict(element_size=16,native_typeinfo_cell=0x52d8b8,source_typeinfo_installed=False))

def negatives(report,c,n,index,names,bindings):
 results=[]
 def reject(label,fn):
  try:fn()
  except(ValueError,AssertionError,KeyError):results.append(label)
  else:raise AssertionError('Corruption accepted: '+label)
 row=report['functions'][0];at=row['compiled_va'];code=bytes.fromhex(row['code']);raw=bytes.fromhex(row['native'])
 reject('fixup_truncation',lambda:replay_link(code[:-1],at,c,row['va'],build.old.old.proof(row)))
 field=next(i for i in decode(code,at)if i.disp_size and i.disp==0x20);bad=bytearray(code);bad[field.address-at+field.disp_offset]^=4
 reject('fixup_count_field',lambda:build.base.p.prove_body(bytes(bad),at,c,raw,row['va'],n,bindings))
 wrong=dict(bindings);wrong[names['System.@DynArrayHigh']]+=4
 reject('wrong_high_identity',lambda:build.base.p.prove_body(code,at,c,raw,row['va'],n,wrong))
 wrong=dict(bindings);wrong[next(k for k,v in bindings.items()if v==0x52d8b8)]+=4
 reject('wrong_fixup_typeinfo',lambda:build.base.p.prove_body(code,at,c,raw,row['va'],n,wrong))
 wrong=copy.deepcopy(index);wrong['ranges']['1']={'chunks':[dict(start=SPANS[0][0],end=SPANS[0][0]+1)]}
 reject('foreign_index_owner',lambda:ownership(report['functions'],wrong))
 return results

def install(report,n,update):
 p=D/'recovered/project.json';m=READ(p);functions=[]
 for q in report['functions']:
  functions.append(dict(name=q['name'],map_symbol=q['map_symbol'],unit=q['map_symbol'].split('.')[0],va=q['va'],size=q['size'],indexed_bytes=q['indexed_bytes'],file_offset=n.get_offset_from_rva(q['va']-m['image_base']),baseline_sha256=q['native_sha256'],instructions=len(q['instruction_sizes']),link_proof=build.old.old.proof(q)))
 sources=[dict(path=build.UNIT+'/'+k,sha256=v)for k,v in sorted(report['sources'].items())]
 sources.append(dict(path='pascal-script-diagnostics/DsLocations.pas',sha256=sha((D/'recovered/pascal-script-diagnostics/DsLocations.pas').read_bytes())))
 layer=dict(copy.deepcopy(m['pascal']),module=build.MODULE,origin='recovered_pascal',compiler_profile=build.base.carrier_compile.PROFILE,source_directory=build.UNIT,unit_directories=['pascal-script-diagnostics'],entry_point='Tx64LinkerProbe.dpr',output_image='Tx64LinkerProbe.dll',functions=functions,sources=sources)
 layer.pop('skipped',None);layer['claim']='Exact fixup recording and connected linker passes; borrowed native views, explicit native collection and program boundaries; source-edit/runtime pending'
 prior=[q for q in m['pascal_layers']if q.get('module')==build.MODULE]
 if update:
  assert len(prior)<=1;m['pascal_layers']=[q for q in m['pascal_layers']if q.get('module')!=build.MODULE]+[layer];p.write_bytes((json.dumps(m,indent=2)+'\n').encode())
 else:assert prior==[json.loads(ENC(layer))]

def main():
 p=argparse.ArgumentParser();p.add_argument('--draft',action='store_true');p.add_argument('--freeze',action='store_true');p.add_argument('--install',action='store_true');a=p.parse_args()
 if not(a.draft or a.freeze):assert READ(EXP/'inputs-sha256.json')==inputs()
 before=inputs();report,c,n,index,names,bindings,out,cfg=build.run();assert not report['deferred']
 ownership(report['functions'],index);report.update(contracts(report,c,n,names,bindings));report['negative_checks']=negatives(report,c,n,index,names,bindings)
 report.update(schema=1,matched_count=8,indexed_bytes=404,full_native_bytes=404,outside_index_bytes=0,data_bytes=0,source_edit='pending',runtime='pending: no execution performed')
 assert sum(r['size']for r in report['functions'])==sum(r['indexed_bytes']for r in report['functions'])==404
 assert before==inputs();install(report,n,a.install)
 if a.freeze:
  assert not(EXP/'proof.json').exists();(EXP/'proof.json').write_bytes(ENC(report));(EXP/'inputs-sha256.json').write_bytes(ENC(inputs()))
 elif a.draft:(out/'verified-draft.json').write_bytes(ENC(report))
 else:assert READ(EXP/'proof.json')==report
 archive=out/'archives'/str(time.time_ns());archive.mkdir(parents=True);shutil.copytree(out/build.UNIT,archive/build.UNIT);(archive/'proof.json').write_bytes(ENC(report))
 print(json.dumps(dict(passed=True,functions=8,indexed_bytes=404,layout_checks=len(report['layouts']),negative_checks=len(report['negative_checks']))),flush=True)
if __name__=='__main__':main()
