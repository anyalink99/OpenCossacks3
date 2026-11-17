"""Fresh full width/address source proof including independently owned inline data."""
import argparse,copy,json,shutil,sys,time
from pathlib import Path
import build
from address_link import sha,image_bytes,decode,replay_link
EXP,D,ROOT,ENC=build.EXP,build.D,build.ROOT,build.ENC
READ=lambda p:json.loads(p.read_bytes())
SIZES=[94,82,12,32];SPANS=[(v,v+s)for v,s in zip(build.API.values(),SIZES)]
LAYOUTS={'SizeAddress':9,'SizeRegister':2,'SizeScalar':4,'OffsetBase':0,'OffsetIndex':2,'OffsetScale':4,'OffsetDisplacement':5}

def inputs():
 paths=set(EXP.glob('*.py'))|{EXP/'ownership.json',D/'recovered/pascal-tx64-encoding/Tx64State.pas',D/'recovered/pascal-tx64-operands/Tx64Operands.pas'}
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
 owned=READ(EXP/'ownership.json')
 assert owned['binary_sha256']==sha((D/'game/cossacks.exe').read_bytes())and owned['index_sha256']==sha((D/'reference/native_ranges.json').read_bytes())
 for source,row in zip(owned['rows'],rows):
  assert source['va']==row['va']and source['size']==row['size']and source['native']==row['native']and source['native_graph']==row['native_graph']
  assert source['indexed_chunks']==row['native_chunks']
 assert sum(q['outside_index_bytes']for q in rows)==28
 assert owned['rows'][1]['inline_data_ranges']==[[0x517ecf,0x517eeb]]

def contracts(report,c,n,names,bindings):
 layouts=[]
 for name,value in LAYOUTS.items():
  if name.startswith('Size'):expected=b'\xb8'+value.to_bytes(4,'little')+b'\xc3'
  elif value==0:expected=b'\x33\xc0\xc3'
  else:expected=b'\x33\xc0\x83\xc0'+bytes([value])+b'\xc3'
  raw=image_bytes(c,names['Tx64WidthsLayout.'+name],len(expected));assert raw==expected,(name,raw.hex())
  layouts.append(dict(symbol=name,value=value,code=raw.hex(),executed=False))
 reset=report['functions'][3];calls=[i for i in decode(bytes.fromhex(reset['native']),reset['va'])if i.mnemonic=='call']
 assert [i.op_str for i in calls]==[hex(0x51b298),hex(0x51b298),hex(0x51b4cc)]
 assert bindings[names['Tx64Operands.ClearRegisterNative']]==0x51b298 and bindings[names['Tx64State.ClearScalar']]==0x51b4cc
 assert image_bytes(n,0x51b298,8)==bytes.fromhex('c60000c6400100c3')and image_bytes(n,0x51b4cc,16)==bytes.fromhex('c60000c6400100c6400200c6400300c3')
 width=report['functions'][1];assert width['cfg_profile']==build.cases.PROFILE
 table,=width['native_graph']['tables'];assert table['count']==7 and table['offset']==15 and width['size']==82
 assert sum(width['instruction_sizes'])==54 and table['targets']==[79,43,49,55,61,67,73]
 return dict(layouts=layouts,accepted_boundaries=[dict(symbol=k,native_va=v,source_credit=0)for k,v in build.TARGETS.items()],generated_inline_data=dict(va=0x517ecf,size=28,table_cells=7,compiler_generated=True,also_counted_in_function_extent=True,standalone_install=False),unsigned_upper_half_note='Original unsigned mode uses a signed comparison for its 16-bit threshold; unchanged, not corrected')

def negatives(report,c,n,index,names,bindings):
 results=[]
 def reject(label,fn):
  try:fn()
  except(ValueError,AssertionError,KeyError):results.append(label)
  else:raise AssertionError('Corruption accepted: '+label)
 scalar=report['functions'][0];code=bytes.fromhex(scalar['code']);at=scalar['compiled_va'];raw=bytes.fromhex(scalar['native'])
 reject('scalar_truncated',lambda:replay_link(code[:-1],at,c,scalar['va'],build.proof(scalar)))
 ins=next(i for i in decode(code,at)if i.mnemonic=='cmp'and i.op_str=='edx, 0x80');bad=bytearray(code);bad[ins.address-at+ins.imm_offset]^=1
 reject('signed_byte_threshold_changed',lambda:build.base.p.prove_body(bytes(bad),at,c,raw,scalar['va'],n,bindings))
 def mutate(at,value):
  data=bytearray(n.__data__);off=n.get_offset_from_rva(at-n.OPTIONAL_HEADER.ImageBase);data[off:off+len(value)]=value;return build.base.p.load_pe(bytes(data))
 def bounded(pe):return build.cases.bounded(pe,0x517ec0,0x517f12)
 reject('table_cell_outside_owner',lambda:bounded(mutate(0x517ecf,(0x520000).to_bytes(4,'little'))))
 reject('table_cell_points_into_data',lambda:bounded(mutate(0x517ecf,(0x517ecf).to_bytes(4,'little'))))
 reject('unsigned_guard_changed',lambda:bounded(mutate(0x517ec6,b'\x72')))
 reject('table_truncated',lambda:build.cases.bounded(n,0x517ec0,0x517eea))
 reset=report['functions'][3];wrong=dict(bindings);wrong[names['Tx64State.ClearScalar']]+=4
 reject('wrong_scalar_clear_identity',lambda:build.base.p.prove_body(bytes.fromhex(reset['code']),reset['compiled_va'],c,bytes.fromhex(reset['native']),reset['va'],n,wrong))
 wrong=copy.deepcopy(index);wrong['ranges']['1']={'chunks':[dict(start=0x517ecf,end=0x517ed0)]}
 reject('foreign_owner_in_table_gap',lambda:ownership(report,wrong,n))
 return results

def install(report,n,update):
 p=D/'recovered/project.json';m=READ(p);functions=[]
 for q in report['functions']:
  functions.append(dict(name=q['name'],map_symbol=q['map_symbol'],unit='Tx64Widths',va=q['va'],size=q['size'],indexed_bytes=q['indexed_bytes'],file_offset=n.get_offset_from_rva(q['va']-m['image_base']),baseline_sha256=q['native_sha256'],instructions=len(q['instruction_sizes']),link_proof=build.proof(q)))
 sources=[dict(path=build.UNIT+'/'+k,sha256=v)for k,v in sorted(report['sources'].items())]
 for unit,name in [('pascal-tx64-encoding','Tx64State.pas'),('pascal-tx64-operands','Tx64Operands.pas')]:sources.append(dict(path=unit+'/'+name,sha256=sha((D/'recovered'/unit/name).read_bytes())))
 layer=dict(copy.deepcopy(m['pascal']),module=build.MODULE,origin='recovered_pascal',compiler_profile=build.base.carrier_compile.PROFILE,source_directory=build.UNIT,unit_directories=['pascal-tx64-encoding','pascal-tx64-operands'],entry_point='Tx64WidthsProbe.dpr',output_image='Tx64WidthsProbe.dll',functions=functions,sources=sources)
 layer.pop('skipped',None);layer['claim']='Exact scalar width decisions, masked width-to-byte switch with28 independently owned compiler-generated table bytes, scale validation and9-byte address reset; accepted register/scalar clear reused; source-edit/runtime pending'
 prior=[q for q in m['pascal_layers']if q.get('module')==build.MODULE]
 if update:
  assert len(prior)<=1;m['pascal_layers']=[q for q in m['pascal_layers']if q.get('module')!=build.MODULE]+[layer];p.write_bytes((json.dumps(m,indent=2)+'\n').encode())
 else:assert prior==[json.loads(ENC(layer))]

def main():
 p=argparse.ArgumentParser();p.add_argument('--freeze',action='store_true');p.add_argument('--install',action='store_true');a=p.parse_args()
 if not a.freeze:assert READ(EXP/'inputs-sha256.json')==inputs()
 before=inputs();report,c,n,index,names,bindings,out,cfg=build.run();assert not report['deferred']
 ownership(report,index,n);report.update(contracts(report,c,n,names,bindings));report['negative_checks']=negatives(report,c,n,index,names,bindings)
 report.update(schema=1,matched_count=4,indexed_bytes=192,full_native_bytes=220,outside_index_bytes=28,instruction_bytes=192,data_bytes=28,standalone_data_bytes=0,source_edit='pending',runtime='pending: no execution performed')
 assert inputs()==before;install(report,n,a.install)
 if a.freeze:
  assert not(EXP/'proof.json').exists();(EXP/'proof.json').write_bytes(ENC(report));(EXP/'inputs-sha256.json').write_bytes(ENC(inputs()))
 else:assert READ(EXP/'proof.json')==report
 archive=out/'archives'/str(time.time_ns());archive.mkdir(parents=True);shutil.copytree(out/build.UNIT,archive/build.UNIT);(archive/'proof.json').write_bytes(ENC(report))
 print(json.dumps(dict(passed=True,functions=4,indexed_bytes=192,instruction_bytes=192,inline_table_bytes=28,layout_checks=7,negative_checks=len(report['negative_checks']))),flush=True)
if __name__=='__main__':main()
