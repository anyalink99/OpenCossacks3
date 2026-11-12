"""Strict fresh full source proof using existing ownership/link/CFG checkers."""
from pathlib import Path
import argparse,copy,json,subprocess,sys
import build
from address_link import sha,replay_link
from capstone.x86_const import X86_OP_MEM,X86_OP_IMM,X86_REG_EBP
D=build.D;ROOT=build.ROOT;EXP=build.EXP;ENC=build.ENC
LAYOUT=r'''program Texture90SourceABI;
{$APPTYPE CONSOLE}
uses TextureControl90;
var N:Integer;
procedure Check(Value:Boolean);begin Inc(N);if not Value then begin WriteLn('ABI check failed: ',N);Halt(73);end;end;
begin
 Check(TShaderView.InstanceSize=72);Check(THandleView.InstanceSize=32);
 Check(TMipmapView.InstanceSize=24);Check(TTextureView.InstanceSize=224);
 Check(SizeOf(TRenderContext)=104);
 Check(Cardinal(@TShaderView(Pointer($10000)).Enabled)-$10000=$30);
 Check(Cardinal(@TShaderView(Pointer($10000)).Handle)-$10000=$38);
 Check(Cardinal(@TShaderView(Pointer($10000)).Applied)-$10000=$44);
 Check(Cardinal(@TShaderView(Pointer($10000)).Dirty)-$10000=$45);
 Check(Cardinal(@THandleView(Pointer($10000)).Context)-$10000=4);
 Check(Cardinal(@THandleView(Pointer($10000)).Handle)-$10000=8);
 Check(Cardinal(@TMethod(THandleView(Pointer($10000)).OnAllocate).Code)-$10000=16);
 Check(Cardinal(@TMethod(THandleView(Pointer($10000)).OnDestroy).Code)-$10000=24);
 Check(Cardinal(@TMipmapView(Pointer($10000)).Owner)-$10000=4);
 Check(Cardinal(@TMipmapView(Pointer($10000)).BaseLevel)-$10000=8);
 Check(Cardinal(@TMipmapView(Pointer($10000)).MaxLevel)-$10000=12);
 Check(Cardinal(@TMipmapView(Pointer($10000)).MinLOD)-$10000=16);
 Check(Cardinal(@TMipmapView(Pointer($10000)).MaxLOD)-$10000=20);
 WriteLn('{"checks":',N,',"pointer_bits":32,"borrowed_view_constructed":false}');
end.
'''
def ownership(rows,index):
 intervals=sorted((q['va'],q['va']+q['size'])for q in rows);owners={a for a,b in intervals}
 assert len(intervals)==len(set(intervals))
 assert all(b<=c for (a,b),(c,d)in zip(intervals,intervals[1:]))
 def overlaps(lo,hi):return any(lo<b and a<hi for a,b in intervals)
 for key,value in index['ranges'].items():
  for part in value['chunks']:
   if overlaps(part['start'],part['end']):assert int(key)in owners,'foreign native index owner'
 manifest=json.loads((D/'recovered/project.json').read_bytes())
 for layer in [manifest['pascal']]+manifest['pascal_layers']:
  if layer.get('module')!=build.MODULE:
   for row in layer.get('functions',[]):assert not overlaps(row['va'],row['va']+row['size'])
 for row in json.loads((ROOT/'recovery/accepted.json').read_bytes())['functions']:
  if row['va']in owners:assert 'decomp/experiments/texture-controls-90/proof.json'in row['proof_sources']
  else:
   for lo,hi in row['ranges']:assert not overlaps(lo,hi)
def negatives(report,c,n,names,bindings,index):
 checks=[]
 def reject(label,fn):
  try:fn()
  except(ValueError,AssertionError,KeyError):checks.append(dict(case=label,rejected=True))
  else:raise AssertionError('Corrupt input accepted: '+label)
 for row in report['functions']:
  code=bytes.fromhex(row['code']);raw=bytes.fromhex(row['native']);at=row['compiled_va'];va=row['va'];pr=build.proof(row)
  reject(row['symbol']+'_truncation',lambda:replay_link(code[:-1],at,c,va,pr))
  reject(row['symbol']+'_opcode',lambda:build.base.p.prove_body(bytes([code[0]^1])+code[1:],at,c,raw,va,n,bindings,spans=[]))
  slots=[i for i in build.decode(code,at)if i.disp_size and any(op.type==X86_OP_MEM and op.mem.base for op in i.operands)]
  if slots:
   ins=next((i for i in slots if any(op.type==X86_OP_MEM and op.mem.base==X86_REG_EBP for op in i.operands)),slots[0])
   wrong=bytearray(code);wrong[ins.address-at+ins.disp_offset]^=4
   reject(row['symbol']+'_memory_slot',lambda:build.base.p.prove_body(bytes(wrong),at,c,raw,va,n,bindings,spans=[]))
  globals=[op.mem.disp for i in build.decode(code,at)for op in i.operands if op.type==X86_OP_MEM and not op.mem.base and op.mem.disp in bindings]
  if globals:
   bad=dict(bindings);bad[globals[0]]+=4
   reject(row['symbol']+'_global_binding',lambda:build.base.p.prove_body(code,at,c,raw,va,n,bad,spans=[]))
  reject(row['symbol']+'_MAP_cutoff',lambda:build.prior.bound(c,at,at+len(code)-1,names['System.@HandleFinally']))
  calls=[i.operands[0].imm for i in build.decode(code,at)if i.mnemonic=='call'and i.operands[0].type==X86_OP_IMM]
  if calls:
   bad=dict(bindings);bad[calls[0]]+=4
   reject(row['symbol']+'_callee_binding',lambda:build.base.p.prove_body(code,at,c,raw,va,n,bad,spans=[]))
 wrong=copy.deepcopy(index);first=report['functions'][0]['va'];wrong['ranges']['1']={'chunks':[dict(start=first,end=first+1)]}
 reject('foreign_index_owner',lambda:ownership(report['functions'],wrong))
 for row in build.read('class-refs.json'):
  for field,value in [('native_cell',row['native_cell']+1),('native_class',row['native_class']+'!'),('native_owning_extent',row['native_owning_extent']+4),('source_borrowed_prefix',row['source_borrowed_prefix']+4)]:
   bad=copy.deepcopy(row);bad[field]=value
   reject(row['class_name']+'_'+field,lambda:build.prior.class_reference(c,n,bad,{}))
 for row in build.read('enum-tables.json'):
  bad=copy.deepcopy(row);bad['strings'][0]+='!'
  reject(row['symbol']+'_enum_name',lambda:build.bind_enum_tables(c,n,names,{},[bad]))
  bad=copy.deepcopy(row);bad['width']+=4
  reject(row['symbol']+'_enum_extent',lambda:build.bind_enum_tables(c,n,names,{},[bad]))
  bad=copy.deepcopy(row);bad['native_variable']+=4
  reject(row['symbol']+'_enum_address',lambda:build.bind_enum_tables(c,n,names,{},[bad]))
  if'native_cell'in row:
   bad=copy.deepcopy(row);bad['native_cell']+=1
   reject(row['symbol']+'_enum_cell_alignment',lambda:build.bind_enum_tables(c,n,names,{},[bad]))
   bad=copy.deepcopy(row);bad['native_cell']+=4
   reject(row['symbol']+'_enum_cell_target',lambda:build.bind_enum_tables(c,n,names,{},[bad]))
 for row in build.read('direct-globals.json'):
  bad=copy.deepcopy(row);bad['width']=3
  reject(row['symbol']+'_variable_width',lambda:build.bind_globals(c,n,names,{},[bad]))
  if'native_cell'not in row:continue
  at=names[row['symbol']];va=row['native_variable'];cell=row['native_cell']
  reject(row['symbol']+'_cell_alignment',lambda:build.bind_import_cell(c,n,at,va,cell+1,{}))
  reject(row['symbol']+'_cell_target',lambda:build.bind_import_cell(c,n,at,va+1,cell,{}))
 for table in report.get('tables',[]):
  if'native_cell'in table:
   at=names[table['symbol']];va=table['native_va'];cell=table['native_cell']
   reject(table['symbol']+'_table_cell_alignment',lambda:build.bind_import_cell(c,n,at,va,cell+1,{}))
   reject(table['symbol']+'_table_cell_target',lambda:build.bind_import_cell(c,n,at,va+4,cell,{}))
  config=[{k:v for k,v in table.items()if k in('symbol','native_va','width','hex','role','storage')}]
  config[0]['hex']='01'+config[0]['hex'][2:]
  if config[0]['hex']==table['hex']:config[0]['hex']='02'+config[0]['hex'][2:]
  reject(table['symbol']+'_table_payload',lambda:build.bind_tables(c,n,index,names,{},config))
  config[0]['width']=71
  reject(table['symbol']+'_table_width',lambda:build.bind_tables(c,n,index,names,{},config))
 return checks
def sources():
 paths={p for p in(build.D/'recovered'/build.UNIT).iterdir()if p.suffix in('.pas','.dpr')}
 paths.update(D/'recovered'/name for name in(build.read('imported-units.json')if(EXP/'imported-units.json').exists()else[]))
 return {p.relative_to(D/'recovered').as_posix():sha(p.read_bytes())for p in sorted(paths)}
def inputs():
 paths=set(EXP.glob('*.py'))|{EXP/'README.md',D/'recovered'/build.UNIT/'README.md'}
 paths.update(p for p in EXP.glob('*.json')if p.name not in ('proof.json','inputs-sha256.json'))
 paths.update(D/'recovered'/p for p in sources())
 paths.add(D/'experiments/scene-profiles-62/mapped_fixture.py')
 for module in list(sys.modules.values()):
  value=getattr(module,'__file__',None)
  if value:
   p=Path(value).resolve()
   if p.suffix=='.py'and p.is_relative_to(D.resolve()):paths.add(p)
 return {p.relative_to(D).as_posix():sha(p.read_bytes())for p in sorted(paths)}
def install(report,n,update):
 p=D/'recovered/project.json';m=json.loads(p.read_bytes());functions=[]
 for q in report['functions']:
  functions.append(dict(name=q['name'],map_symbol=q['map_symbol'],unit=q['symbol'].split('.')[0],va=q['va'],size=q['size'],indexed_bytes=q['indexed_bytes'],
   file_offset=n.get_offset_from_rva(q['va']-m['image_base']),baseline_sha256=q['native_sha256'],instructions=len(q['instruction_sizes']),link_proof=build.proof(q)))
 layer=dict(copy.deepcopy(m['pascal']),module=build.MODULE,origin='recovered_pascal',compiler_profile=build.base.carrier_compile.PROFILE,
  source_directory=build.UNIT,entry_point=build.ENTRY+'.dpr',output_image=build.ENTRY+'.dll',functions=functions,
  sources=[dict(path=k,sha256=v)for k,v in sorted(report['sources'].items())])
 if(EXP/'unit-directories.json').exists():layer['unit_directories']=build.read('unit-directories.json')
 old=[q for q in m['pascal_layers']if q.get('module')==build.MODULE]
 if update:
  assert len(old)<=1;m['pascal_layers']=[q for q in m['pascal_layers']if q.get('module')!=build.MODULE]+[layer];p.write_bytes((json.dumps(m,indent=2)+'\n').encode())
 else:assert old==[json.loads(ENC(layer))]
def produce():
 report,c,n,index,names,bindings,out,cfg=build.run()
 try:
  ownership(report['functions'],index);rows=report['functions']
  report.update(schema=1,module=build.MODULE,accepted_count=len(rows),indexed_bytes=sum(q['indexed_bytes']for q in rows),full_native_bytes=sum(q['size']for q in rows),
   outside_index_bytes=sum(q['outside_index_bytes']for q in rows),sources=sources(),negative_checks=negatives(report,c,n,names,bindings,index))
  if(EXP/'edit-demo.json').exists():report['source_edit_demonstration']='decomp/experiments/texture-controls-90/edit-demo.json'
  directory=out/build.UNIT;(directory/'Texture90SourceABI.dpr').write_bytes(LAYOUT.encode())
  probe=copy.deepcopy(cfg);probe.update(entry_point='Texture90SourceABI.dpr',output_image='Texture90SourceABI.exe');build.base.carrier_compile.compile_carrier(out,probe)
  value=subprocess.run([str(directory/'build/Texture90SourceABI.exe')],capture_output=True,text=True,timeout=30)
  assert value.returncode==0,(value.returncode,value.stdout,value.stderr);report['real_source_abi']=json.loads(value.stdout)
  return report,n
 finally:build.cleanup(out)
def main():
 p=argparse.ArgumentParser();p.add_argument('--draft',action='store_true');p.add_argument('--install',action='store_true');p.add_argument('--freeze',action='store_true');a=p.parse_args();before=inputs()
 if not(a.draft or a.freeze):assert json.loads((EXP/'inputs-sha256.json').read_bytes())==before
 report,n=produce();assert inputs()==before
 if a.draft:
  folder=ROOT/'.local/probe90';folder.mkdir(exist_ok=True);(folder/'draft-proof.json').write_bytes(ENC(report))
  if a.install:install(report,n,True)
 elif a.freeze:
  install(report,n,False);assert not(EXP/'proof.json').exists();(EXP/'proof.json').write_bytes(ENC(report));(EXP/'inputs-sha256.json').write_bytes(ENC(inputs()))
 else:install(report,n,False);assert json.loads((EXP/'proof.json').read_bytes())==report
 print(json.dumps(dict(passed=True,functions=report['accepted_count'],indexed_bytes=report['indexed_bytes'],full_bytes=report['full_native_bytes'],negatives=len(report['negative_checks']))),flush=True)
if __name__=='__main__':main()
