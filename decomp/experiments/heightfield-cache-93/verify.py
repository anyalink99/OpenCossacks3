"""Fresh strict terrain proofs, ownership, real-source ABI and negative mutations."""
import argparse,copy,json,subprocess,sys,types,tempfile
import build
EXP=build.EXP;D=build.D;ROOT=build.ROOT;ENC=build.ENC
def sources():
 paths={p for p in (D/'recovered'/build.UNIT).iterdir()if p.suffix in ('.pas','.dpr')};paths.update(D/'recovered'/p for p in build.read('imported-units.json'))
 return {p.relative_to(D/'recovered').as_posix():build.sha(p.read_bytes())for p in sorted(paths)}
def inputs():
 paths=set(EXP.glob('*.py'))|{EXP/'README.md',D/'recovered'/build.UNIT/'README.md'}
 paths.update(p for p in EXP.glob('*.json')if p.name not in ('proof.json','inputs-sha256.json'))
 paths.update(D/'recovered'/p for p in sources())
 for module in list(sys.modules.values()):
  value=getattr(module,'__file__',None)
  if value:
   p=build.Path(value).resolve()
   if p.suffix=='.py'and p.is_relative_to(D.resolve()):paths.add(p)
 queue=[build];seen=set()
 while queue:
  module=queue.pop()
  if id(module)in seen:continue
  seen.add(id(module));value=getattr(module,'__file__',None)
  if not value:continue
  p=build.Path(value).resolve()
  if p.suffix!='.py'or not p.is_relative_to(D.resolve()):continue
  paths.add(p);queue.extend(q for q in vars(module).values()if isinstance(q,types.ModuleType))
 paths.update([D/'experiments/scene-profiles-62/mapped_fixture.py',D/'experiments/script-api-58/edit_demo.py'])
 paths.update(D/p for p in ['experiments/save-replay-40/contracts.py','experiments/save-replay-13/abi_types.py','experiments/save-replay-18/metadata_contract.py'])
 return {p.relative_to(D).as_posix():build.sha(p.read_bytes())for p in sorted(paths)}
def ownership(rows,index):
 spans=sorted((q['va'],q['va']+q['size'])for q in rows);owners={a for a,b in spans};assert len(owners)==len(spans);assert all(b<=c for (a,b),(c,d)in zip(spans,spans[1:]))
 overlap=lambda lo,hi:any(lo<b and a<hi for a,b in spans)
 for key,value in index['ranges'].items():
  for part in value['chunks']:
   if overlap(part['start'],part['end']):assert int(key)in owners
 m=json.loads((D/'recovered/project.json').read_bytes())
 for layer in [m['pascal']]+m['pascal_layers']:
  if layer.get('module')!=build.MODULE:
   for q in layer.get('functions',[]):assert not overlap(q['va'],q['va']+q['size'])
 for q in json.loads((ROOT/'recovery/accepted.json').read_bytes())['functions']:
  if q['va']in owners:assert 'decomp/experiments/heightfield-cache-93/proof.json'in q['proof_sources']
  else:
   for lo,hi in q['ranges']:assert not overlap(lo,hi)
def install(report,n,update):
 p=D/'recovered/project.json';m=json.loads(p.read_bytes());fs=[]
 for q in report['functions']:fs.append(dict(name=q['name'],map_symbol=q['map_symbol'],unit=q['symbol'].split('.')[0],va=q['va'],size=q['size'],indexed_bytes=q['indexed_bytes'],file_offset=n.get_offset_from_rva(q['va']-m['image_base']),baseline_sha256=q['native_sha256'],instructions=len(q['instruction_sizes']),link_proof=build.proof(q)))
 layer=dict(copy.deepcopy(m['pascal']),module=build.MODULE,origin='recovered_pascal',compiler_profile=build.base.carrier_compile.PROFILE,source_directory=build.UNIT,entry_point=build.ENTRY+'.dpr',output_image=build.ENTRY+'.dll',functions=fs,sources=[dict(path=k,sha256=v)for k,v in sorted(report['sources'].items())],unit_directories=build.read('unit-directories.json'))
 if update:m['pascal_layers']=[q for q in m['pascal_layers']if q.get('module')!=build.MODULE]+[layer];p.write_bytes((json.dumps(m,indent=2)+'\n').encode())
 else:assert [q for q in m['pascal_layers']if q.get('module')==build.MODULE]==[json.loads(ENC(layer))]
LAYOUT=r'''program Cache93ABI;
{$APPTYPE CONSOLE}
uses HeightFieldCache93;
var N:Integer;
procedure Check(B:Boolean);begin Inc(N);if not B then Halt(73);end;
begin
 Check(SizeOf(Pointer)=4);Check(SizeOf(TCacheFlags93)=1);
 Check(THeightFieldCache93.InstanceSize=364);Check(TSectorView93.InstanceSize=40);Check(TGridDimensions93.InstanceSize=12);
 Check(Cardinal(@THeightFieldCache93(Pointer($10000)).Data)-$10000=$A0);
 Check(Cardinal(@THeightFieldCache93(Pointer($10000)).Sectors)-$10000=$130);
 Check(Cardinal(@THeightFieldCache93(Pointer($10000)).Columns)-$10000=$134);
 Check(Cardinal(@THeightFieldCache93(Pointer($10000)).Rows)-$10000=$138);
 Check(Cardinal(@THeightFieldCache93(Pointer($10000)).Step)-$10000=$13C);
 Check(Cardinal(@THeightFieldCache93(Pointer($10000)).CornerHeights)-$10000=$140);
 Check(Cardinal(@THeightFieldCache93(Pointer($10000)).CornerMarks)-$10000=$144);
 Check(Cardinal(@THeightFieldCache93(Pointer($10000)).Flags)-$10000=$148);
 Check(Cardinal(@THeightFieldCache93(Pointer($10000)).CacheDirty)-$10000=$169);
 Check(Cardinal(@TSectorView93(Pointer($10000)).Dirty)-$10000=$24);
 Check(SizeOf(SmallInt)=2);Check(Low(SmallInt)=-32768);Check(High(SmallInt)=32767);
 Check(SizeOf(ShortInt)=1);Check(Low(ShortInt)=-128);Check(High(ShortInt)=127);
 WriteLn('{"checks":',N,'}');end.
'''

def produce():
 report,c,n,index,names,bindings,out,cfg=build.run()
 try:
  ownership(report['functions'],index);checks=[]
  def reject(label,fn):
   try:fn()
   except(ValueError,AssertionError,KeyError):checks.append(dict(case=label,rejected=True))
   else:raise AssertionError('Corruption accepted: '+label)
  for q in report['functions']:
   code=bytes.fromhex(q['code']);raw=bytes.fromhex(q['native']);at=q['compiled_va'];va=q['va']
   reject(q['symbol']+'_truncate',lambda:build.replay_link(code[:-1],at,c,va,build.proof(q)))
   reject(q['symbol']+'_opcode',lambda:build.base.p.prove_body(bytes([code[0]^1])+code[1:],at,c,raw,va,n,bindings,spans=[]))
   reject(q['symbol']+'_MAP_cutoff',lambda:build.prior.bound(c,at,at+len(code)-1,names['System.@HandleFinally']))
   for ins in build.decode(code,at):
    if ins.disp_size:
     bad=bytearray(code);bad[ins.address-at+ins.disp_offset]^=4;reject(q['symbol']+'_memory_slot',lambda:build.base.p.prove_body(bytes(bad),at,c,raw,va,n,bindings,spans=[]));break
   for target in [p['compiled_target']for p in q['patches']if p['compiled_target']in bindings][:1]:
    bad=dict(bindings);bad[target]+=4;reject(q['symbol']+'_binding',lambda:build.base.p.prove_body(code,at,c,raw,va,n,bad,spans=[]))
  wrong=copy.deepcopy(index);v=report['functions'][0]['va'];wrong['ranges']['1']={'chunks':[dict(start=v,end=v+1)]};reject('foreign_owner',lambda:ownership(report['functions'],wrong))
  import cache_contracts
  u=lambda at:int.from_bytes(build.image_bytes(n,at,4),'little')
  def data(slot):
   at=u(slot);return at+2+build.image_bytes(n,at+1,1)[0]
  mutations=[]
  for slot,width in [(0x812598,4),(0x8125e8,2),(0x812638,1)]:
   root=data(slot);leaf_slot=u(root+4);leaf=data(leaf_slot)
   mutations.extend([(hex(slot)+'_root_width',root,(8).to_bytes(4,'little')),(hex(slot)+'_row_width',leaf,(width+1).to_bytes(4,'little')),(hex(slot)+'_managed_child',root+4,bytes(4)),(hex(slot)+'_variant',leaf+8,(123).to_bytes(4,'little'))])
   if width!=4:
    ordinal=u(u(leaf+12));payload=ordinal+2+build.image_bytes(n,ordinal+1,1)[0]
    mutations.append((hex(slot)+'_signed_ordinal',payload+1,bytes([build.image_bytes(n,payload+1,1)[0]^1])))
  mutations.append(('sector_native_allocation_extent',u(0x8124dc)-40,(40).to_bytes(4,'little')))
  for label,at,value in mutations:
   from address_link import load_pe
   bad=load_pe(bytes(n.__data__))
   assert bad.set_bytes_at_offset(bad.get_offset_from_rva(at-bad.OPTIONAL_HEADER.ImageBase),value)
   reject('cache_ABI_'+label,lambda:cache_contracts.bind(build,c,bad,names,dict(bindings)))
  for slot in [0x812598,0x8125e8,0x812638]:
   from address_link import load_pe
   bad=load_pe(bytes(n.__data__));bad._c3_relocation_types=dict(build.prior.relocation_types(bad));del bad._c3_relocation_types[slot]
   reject('cache_ABI_missing_HIGHLOW_'+hex(slot),lambda:cache_contracts.bind(build,c,bad,names,dict(bindings)))
  classes=json.loads((D/'reference/delphi_metadata.json').read_bytes())['classes']
  contracts=build.read('borrowed-classes.json')
  for contract in contracts:
   native=next(q for q in classes if q['name']==contract['native_class']);assert native['size']==contract['native_extent']>=contract['source_prefix'];assert int.from_bytes(build.image_bytes(n,native['vmt']-40,4),'little')==native['size']
  directory=out/build.UNIT;(directory/'Cache93ABI.dpr').write_bytes(LAYOUT.encode());probe=copy.deepcopy(cfg);probe.update(entry_point='Cache93ABI.dpr',output_image='Cache93ABI.exe');build.base.carrier_compile.compile_carrier(out,probe);result=subprocess.run([str(directory/'build/Cache93ABI.exe')],capture_output=True,text=True,timeout=30);assert result.returncode==0,(result.stdout,result.stderr)
  report.update(schema=1,module=build.MODULE,accepted_count=len(report['functions']),indexed_bytes=sum(q['indexed_bytes']for q in report['functions']),full_native_bytes=sum(q['size']for q in report['functions']),outside_index_bytes=sum(q['outside_index_bytes']for q in report['functions']),sources=sources(),negative_checks=checks,source_abi=json.loads(result.stdout),borrowed_class_contracts=contracts,frame_contracts=[])
  if(EXP/'edit-demo.json').exists():report['source_edit_demonstration']='decomp/experiments/heightfield-cache-93/edit-demo.json'
  return report,n
 finally:build.cleanup(out)
def main():
 p=argparse.ArgumentParser();p.add_argument('--draft',action='store_true');p.add_argument('--install',action='store_true');p.add_argument('--freeze',action='store_true');a=p.parse_args();before=inputs()
 if not(a.draft or a.freeze):assert json.loads((EXP/'inputs-sha256.json').read_bytes())==before
 report,n=produce();assert before==inputs()
 if a.draft:
  folder=ROOT/'.local/cache93';folder.mkdir(exist_ok=True);(folder/'draft-proof.json').write_bytes(ENC(report))
  if a.install:install(report,n,True)
 elif a.freeze:
  install(report,n,False);assert not(EXP/'proof.json').exists();(EXP/'proof.json').write_bytes(ENC(report));(EXP/'inputs-sha256.json').write_bytes(ENC(inputs()))
 else:install(report,n,False);assert json.loads((EXP/'proof.json').read_bytes())==report
 print(json.dumps(dict(passed=True,functions=report['accepted_count'],indexed_bytes=report['indexed_bytes'],negative_checks=len(report['negative_checks']))))
if __name__=='__main__':main()
