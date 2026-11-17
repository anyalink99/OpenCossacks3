"""Verify x86 emission/reset source, layout, borrowed constants and ownership."""
import argparse,copy,json,shutil,sys,time
from pathlib import Path
import build
from address_link import sha,image_bytes,decode,replay_link
EXP,D,ROOT,ENC=build.EXP,build.D,build.ROOT,build.ENC
READ=lambda p:json.loads(p.read_bytes())
SIZES=[653,92,12,12,16];SPANS=[(v,v+s)for v,s in zip(build.API.values(),SIZES)]
LAYOUTS={'SizeModRM':3,'SizeSIB':3,'SizeScalar':4,'SizeState':36,'OffsetPrefixByte':2,'OffsetOpcode':3,'OffsetModRM':4,'OffsetSIB':7,'OffsetDisplacement':10,'OffsetImmediate':14,'OffsetFlags':18,'OffsetDisplacementFixup':20,'OffsetDisplacementSymbol':24,'OffsetImmediateFixup':28,'OffsetImmediateSymbol':32,'OffsetStreamState':44}

def inputs():
 paths=set(EXP.glob('*.py'))|{EXP/'contracts.json',EXP/'deferred.json',D/'reference/delphi_metadata.json'}
 paths.update(p for p in (D/'recovered'/build.UNIT).iterdir()if p.suffix in('.pas','.dpr'))
 for module in list(sys.modules.values()):
  p=Path(getattr(module,'__file__','')or'.').resolve()
  if p.suffix=='.py'and p.is_relative_to(D.resolve()):paths.add(p)
 return {p.resolve().relative_to(D).as_posix():sha(p.read_bytes())for p in sorted(paths)}

def ownership(rows,index):
 assert [(r['va'],r['va']+r['size'])for r in rows]==SPANS
 assert all(b<=c for(a,b),(c,d)in zip(sorted(SPANS),sorted(SPANS)[1:]))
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

def contracts(report,c,n,names,bindings):
 layouts=[]
 for name,value in LAYOUTS.items():
  expected=(b'\x33\xc0\x83\xc0'+bytes([value])+b'\xc3')if name.startswith('Offset')else b'\xb8'+value.to_bytes(4,'little')+b'\xc3'
  raw=image_bytes(c,names['Tx64EncodingLayout.'+name],len(expected));assert raw==expected,(name,raw.hex());layouts.append(dict(symbol=name,value=value,code=raw.hex(),executed=False))
 cv,=build.base.meta.vmts(c,'TInstructionStreamView');assert int.from_bytes(image_bytes(c,cv-40,4),'little')==80
 cls,=[r for r in READ(D/'reference/delphi_metadata.json')['classes']if r['name']=='TX64_InstrStream']
 assert cls['size']==80 and int.from_bytes(image_bytes(n,cls['vmt']-40,4),'little')==80
 assert len(report['retained_constants'])==2
 assert [(q['owner'],q['native_va'])for q in report['retained_constants']]==[(0x52e02c,0x52e2bc),(0x52d820,0x52d87c)]
 rows={r['va']:r for r in report['functions']}
 for q in report['retained_constants']:
  assert q['size']==2 and q['value']==0 and not q['source_data_installed']
  assert image_bytes(c,q['compiled_va'],2)==image_bytes(n,q['native_va'],2)==bytes(2)
  assert bindings[q['compiled_va']]==q['native_va']
  for pe,at in[(c,q['compiled_va']),(n,q['native_va'])]:
   section=pe.get_section_by_rva(at-pe.OPTIONAL_HEADER.ImageBase);assert section is not None and not(section.Characteristics&0x80000000)
  for data,start,target in [(bytes.fromhex(rows[q['owner']]['code']),rows[q['owner']]['compiled_va'],q['compiled_va']),(bytes.fromhex(rows[q['owner']]['native']),q['owner'],q['native_va'])]:
   loads=[i for i in decode(data,start)if i.mnemonic=='mov'and i.op_str.startswith('ax, word ptr [0x')]
   assert loads and all(i.disp==target for i in loads)
 boundaries=READ(EXP/'contracts.json');seen=set()
 for q in boundaries:
  symbol,va=q['symbol'],q['va'];assert build.TARGETS[symbol]==va and bindings[names[symbol]]==va
  assert sha(image_bytes(n,va,q['prefix_size']))==q['prefix_sha256']and q['native_calls']
  for w in q['native_calls']:
   ins,=[i for i in decode(bytes.fromhex(rows[w['caller']]['native']),w['caller'])if i.address==w['site']]
   assert ins.mnemonic=='call'and ins.op_str==hex(va)and ins.bytes.hex()==w['bytes']
  seen.add(names[symbol])
 constants={q['compiled_va']for q in report['retained_constants']}
 for row in report['functions']:
  assert not row['graph']['frames']and not row['native_graph']['frames']
  for patch in row['patches']:
   if patch['compiled_target']in bindings:assert patch['compiled_target']in seen|constants or patch['native_target']in build.API.values()
 return dict(layouts=layouts,stream_class=dict(compiled_vmt=cv,native_vmt=cls['vmt'],source_borrowed_extent=80,native_extent=80,source_vmt_installed=False),native_boundaries=boundaries)

def negatives(report,c,n,index,names,bindings):
 results=[]
 def reject(label,fn):
  try:fn()
  except(ValueError,AssertionError,KeyError):results.append(label)
  else:raise AssertionError('Corruption accepted: '+label)
 row=report['functions'][0];at=row['compiled_va'];code=bytes.fromhex(row['code']);raw=bytes.fromhex(row['native'])
 reject('emitter_truncated',lambda:replay_link(code[:-1],at,c,row['va'],build.old.old.proof(row)))
 field=next(i for i in decode(code,at)if i.disp_size and i.disp==0x40);bad=bytearray(code);bad[field.address-at+field.disp_offset]^=4
 reject('wrong_displacement_fixup_offset',lambda:build.base.p.prove_body(bytes(bad),at,c,raw,row['va'],n,bindings))
 wrong=dict(bindings);wrong[names['Tx64Encoding.TInstructionStreamView.RecordFixupNative']]+=4
 reject('wrong_record_fixup_identity',lambda:build.base.p.prove_body(code,at,c,raw,row['va'],n,wrong))
 wrong=dict(bindings);wrong[report['retained_constants'][0]['compiled_va']]+=2
 reject('wrong_empty_prefix_set_cell',lambda:build.prove_bound_body(code,at,c,raw,row['va'],n,wrong,report['retained_constants']))
 wrong=copy.deepcopy(index);wrong['ranges']['1']={'chunks':[dict(start=SPANS[0][0],end=SPANS[0][0]+1)]}
 reject('foreign_index_owner',lambda:ownership(report['functions'],wrong))
 return results

def install(report,n,update):
 p=D/'recovered/project.json';m=READ(p);functions=[]
 for q in report['functions']:
  functions.append(dict(name=q['name'],map_symbol=q['map_symbol'],unit=q['map_symbol'].split('.')[0],va=q['va'],size=q['size'],indexed_bytes=q['indexed_bytes'],file_offset=n.get_offset_from_rva(q['va']-m['image_base']),baseline_sha256=q['native_sha256'],instructions=len(q['instruction_sizes']),link_proof=build.old.old.proof(q)))
 sources=[dict(path=build.UNIT+'/'+k,sha256=v)for k,v in sorted(report['sources'].items())]
 layer=dict(copy.deepcopy(m['pascal']),module=build.MODULE,origin='recovered_pascal',compiler_profile=build.base.carrier_compile.PROFILE,source_directory=build.UNIT,entry_point='Tx64EncodingProbe.dpr',output_image='Tx64EncodingProbe.dll',functions=functions,sources=sources)
 layer.pop('skipped',None);layer['claim']='Exact x86 prefix/opcode/ModRM/SIB/displacement/immediate emission, state reset and scalar/record clearing; two rejected packing kernels stay native; borrowed 80-byte stream and retained empty-set cells; source-edit/runtime pending'
 prior=[q for q in m['pascal_layers']if q.get('module')==build.MODULE]
 if update:
  assert len(prior)<=1;m['pascal_layers']=[q for q in m['pascal_layers']if q.get('module')!=build.MODULE]+[layer];p.write_bytes((json.dumps(m,indent=2)+'\n').encode())
 else:assert prior==[json.loads(ENC(layer))]

def main():
 p=argparse.ArgumentParser();p.add_argument('--draft',action='store_true');p.add_argument('--freeze',action='store_true');p.add_argument('--install',action='store_true');a=p.parse_args()
 if not(a.draft or a.freeze):assert READ(EXP/'inputs-sha256.json')==inputs()
 before=inputs();report,c,n,index,names,bindings,out,cfg=build.run();assert not report['deferred']
 ownership(report['functions'],index);report.update(contracts(report,c,n,names,bindings));report['negative_checks']=negatives(report,c,n,index,names,bindings)
 report.update(schema=1,matched_count=5,indexed_bytes=785,full_native_bytes=785,outside_index_bytes=0,data_bytes=0,source_edit='pending',runtime='pending: no execution performed')
 assert sum(r['size']for r in report['functions'])==sum(r['indexed_bytes']for r in report['functions'])==785
 assert before==inputs()
 if not a.draft or a.install:install(report,n,a.install)
 if a.freeze:
  assert not(EXP/'proof.json').exists();(EXP/'proof.json').write_bytes(ENC(report));(EXP/'inputs-sha256.json').write_bytes(ENC(inputs()))
 elif a.draft:(out/'verified-draft.json').write_bytes(ENC(report))
 else:assert READ(EXP/'proof.json')==report
 archive=out/'archives'/str(time.time_ns());archive.mkdir(parents=True);shutil.copytree(out/build.UNIT,archive/build.UNIT);(archive/'proof.json').write_bytes(ENC(report))
 print(json.dumps(dict(passed=True,functions=5,indexed_bytes=785,layout_checks=len(report['layouts']),negative_checks=len(report['negative_checks']))),flush=True)
if __name__=='__main__':main()
