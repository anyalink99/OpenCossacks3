"""Fresh sector-body proofs, fixed native data ABI and negative mutations."""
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
 paths.add(D/'experiments/glscene-lifecycle-20261025/constructor_bounds.py')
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
  if q['va']in owners:assert 'decomp/experiments/sector-geometry-94/proof.json'in q['proof_sources']
  else:
   for lo,hi in q['ranges']:assert not overlap(lo,hi)
def install(report,n,update):
 p=D/'recovered/project.json';m=json.loads(p.read_bytes());fs=[]
 for q in report['functions']:fs.append(dict(name=q['name'],map_symbol=q['map_symbol'],unit=q['symbol'].split('.')[0],va=q['va'],size=q['size'],indexed_bytes=q['indexed_bytes'],file_offset=n.get_offset_from_rva(q['va']-m['image_base']),baseline_sha256=q['native_sha256'],instructions=len(q['instruction_sizes']),link_proof=build.proof(q)))
 layer=dict(copy.deepcopy(m['pascal']),module=build.MODULE,origin='recovered_pascal',compiler_profile=build.base.carrier_compile.PROFILE,source_directory=build.UNIT,entry_point=build.ENTRY+'.dpr',output_image=build.ENTRY+'.dll',functions=fs,sources=[dict(path=k,sha256=v)for k,v in sorted(report['sources'].items())],unit_directories=build.read('unit-directories.json'))
 if update:m['pascal_layers']=[q for q in m['pascal_layers']if q.get('module')!=build.MODULE]+[layer];p.write_bytes((json.dumps(m,indent=2)+'\n').encode())
 else:assert [q for q in m['pascal_layers']if q.get('module')==build.MODULE]==[json.loads(ENC(layer))]
LAYOUT=r'''program Sector94ABI;
{$APPTYPE CONSOLE}
uses SectorGeometry94;
type PVIn=^TSourceVertex;PVOut=^TVertex;PQuad=^TQuad;PDesc=^TFaceDescription;PBucket=^TFaceBucket;
var N:Integer;
procedure Check(B:Boolean);begin Inc(N);if not B then begin WriteLn('ABI check failed ',N);Halt(73);end;end;
begin
 Check(SizeOf(Pointer)=4);Check(SizeOf(TVector2)=8);Check(SizeOf(TVector3)=12);Check(SizeOf(TVector4)=16);
 Check(SizeOf(TSourceVertex)=48);Check(SizeOf(TVertex)=44);Check(SizeOf(TQuad)=80);Check(SizeOf(TFaceDescription)=72);Check(SizeOf(TFaceBucket)=16);Check(SizeOf(TFaceQuery)=8);
 Check(Cardinal(@PVIn(nil)^.Color)=12);Check(Cardinal(@PVIn(nil)^.UV)=28);Check(Cardinal(@PVIn(nil)^.Normal)=36);
 Check(Cardinal(@PVOut(nil)^.Color)=16);Check(Cardinal(@PVOut(nil)^.Normal)=32);
 Check(Cardinal(@PQuad(nil)^.UV)=16);Check(Cardinal(@PQuad(nil)^.UV2)=48);
 Check(Cardinal(@PDesc(nil)^.Flag)=4);Check(Cardinal(@PDesc(nil)^.UV)=5);Check(Cardinal(@PDesc(nil)^.UV2)=37);
 Check(Cardinal(@PBucket(nil)^.Quads)=8);Check(Cardinal(@PBucket(nil)^.Count)=12);
 Check(TSector94.InstanceSize=48);Check(TFaceGroup94.InstanceSize=16);Check(TBuildContext94.InstanceSize=460);Check(TNativeList94.InstanceSize=28);Check(TNativeDisplayList94.InstanceSize=12);
 Check(Cardinal(@TMethod(TBuildContext94(Pointer($10000)).OnFaceQuery).Code)-$10000=$40);
 Check(Cardinal(@TBuildContext94(Pointer($10000)).Faces)-$10000=$50);
 Check(Cardinal(@TBuildContext94(Pointer($10000)).Vertices)-$10000=$1B8);
 Check(Cardinal(@TBuildContext94(Pointer($10000)).VertexCount)-$10000=$1BC);
 Check(Cardinal(@TBuildContext94(Pointer($10000)).Buckets)-$10000=$1C0);
 Check(Cardinal(@TBuildContext94(Pointer($10000)).BucketCount)-$10000=$1C4);
 Check(Cardinal(@TBuildContext94(Pointer($10000)).Owner)-$10000=$1C8);
 Check(Cardinal(@TSector94(Pointer($10000)).Groups)-$10000=$1C);
 Check(Cardinal(@TSector94(Pointer($10000)).DisplayList)-$10000=$20);
 Check(Cardinal(@TSector94(Pointer($10000)).Dirty)-$10000=$24);
 Check(Cardinal(@TSector94(Pointer($10000)).Triangles)-$10000=$28);
 Check(Cardinal(@TSector94(Pointer($10000)).VertexCount)-$10000=$2C);
 Check(Cardinal(@TFaceGroup94(Pointer($10000)).Material)-$10000=4);
 Check(Cardinal(@TFaceGroup94(Pointer($10000)).DisplayList)-$10000=8);
 Check(Cardinal(@TFaceGroup94(Pointer($10000)).Sector)-$10000=12);
 Check(Cardinal(@TNativeList94(Pointer($10000)).OwnsObjects)-$10000=$18);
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
   if va not in (0x818738,0x81a87c):reject(q['symbol']+'_MAP_cutoff',lambda:build.prior.bound(c,at,at+len(code)-1,names['System.@HandleFinally']))
   for ins in build.decode(code,at):
    if ins.disp_size:
     bad=bytearray(code);bad[ins.address-at+ins.disp_offset]^=4;reject(q['symbol']+'_memory_slot',lambda:build.base.p.prove_body(bytes(bad),at,c,raw,va,n,bindings,spans=[]));break
   for target in [p['compiled_target']for p in q['patches']if p['compiled_target']in bindings][:1]:
    bad=dict(bindings);bad[target]+=4;reject(q['symbol']+'_binding',lambda:build.base.p.prove_body(code,at,c,raw,va,n,bad,spans=[]))
  wrong=copy.deepcopy(index);v=report['functions'][0]['va'];wrong['ranges']['1']={'chunks':[dict(start=v,end=v+1)]};reject('foreign_owner',lambda:ownership(report['functions'],wrong))
  import sector_contracts as contracts
  u=lambda pe,at:int.from_bytes(build.image_bytes(pe,at,4),'little')
  def data(slot):
   at=u(n,slot);return at+2+build.image_bytes(n,at+1,1)[0]
  mutations=[]
  for slot in [0x8122a8,0x8122e8,0x812354]:
   at=data(slot);mutations.extend([(hex(slot)+'_width',at,(999).to_bytes(4,'little')),(hex(slot)+'_variant',at+8,(123).to_bytes(4,'little'))])
  root=data(0x812354);rec=u(n,u(n,root+12));rd=rec+2+build.image_bytes(n,rec+1,1)[0]
  mutations.extend([('bucket_managed_offset',rd+12,(4).to_bytes(4,'little')),('bucket_managed_count',rd+4,bytes(4)),('sector_extent',u(n,0x8124dc)-40,(40).to_bytes(4,'little'))])
  from address_link import load_pe
  for label,at,value in mutations:
   bad=load_pe(bytes(n.__data__));assert bad.set_bytes_at_offset(bad.get_offset_from_rva(at-bad.OPTIONAL_HEADER.ImageBase),value)
   reject('data_ABI_'+label,lambda:contracts.bind(build,c,bad,names,dict(bindings)))
  for slot in [0x8122a8,0x8122e8,0x812354]:
   bad=load_pe(bytes(n.__data__));bad._c3_relocation_types=dict(build.prior.relocation_types(bad));del bad._c3_relocation_types[slot]
   reject('data_ABI_missing_HIGHLOW_'+hex(slot),lambda:contracts.bind(build,c,bad,names,dict(bindings)))
  ctor=build.load('_sector94_ctor_negative',D/'experiments/glscene-lifecycle-20261025/constructor_bounds.py');pairs=ctor.runtime_pairs((out/build.UNIT/'build/SectorProbe94.map').read_text(),c,n,D)
  for q in report['functions']:
   if q['va']not in (0x818738,0x81a87c):continue
   at=q['compiled_va'];g=q['graph'];helpers=tuple(pairs[k][0]for k in ('System.@ClassCreate','System.@AfterConstruction'))
   for field,byte in [('allocation_guard',1),('fs_unlink',0x65)]:
    bad=load_pe(bytes(c.__data__));pos=g[field];raw=bytes([byte]);assert bad.set_bytes_at_offset(bad.get_offset_from_rva(pos-bad.OPTIONAL_HEADER.ImageBase),raw)
    reject(q['symbol']+'_'+field,lambda:ctor.constructor_body(bad,at,g['end'],helpers))
   reject(q['symbol']+'_wrong_ClassCreate',lambda:ctor.constructor_body(c,at,g['end'],(helpers[0]+1,helpers[1])))
   reject(q['symbol']+'_truncated_return',lambda:ctor.constructor_body(c,at,g['end']-1,helpers))
  classes=json.loads((D/'reference/delphi_metadata.json').read_bytes())['classes']
  contracts=build.read('borrowed-classes.json')
  for contract in contracts:
   native=next(q for q in classes if q['name']==contract['native_class']);assert native['size']==contract['native_extent']>=contract['source_prefix'];assert int.from_bytes(build.image_bytes(n,native['vmt']-40,4),'little')==native['size']
  directory=out/build.UNIT;(directory/'Sector94ABI.dpr').write_bytes(LAYOUT.encode());probe=copy.deepcopy(cfg);probe.update(entry_point='Sector94ABI.dpr',output_image='Sector94ABI.exe');build.base.carrier_compile.compile_carrier(out,probe);result=subprocess.run([str(directory/'build/Sector94ABI.exe')],capture_output=True,text=True,timeout=30);assert result.returncode==0,(result.stdout,result.stderr)
  report.update(schema=1,module=build.MODULE,accepted_count=len(report['functions']),indexed_bytes=sum(q['indexed_bytes']for q in report['functions']),full_native_bytes=sum(q['size']for q in report['functions']),outside_index_bytes=sum(q['outside_index_bytes']for q in report['functions']),sources=sources(),negative_checks=checks,source_abi=json.loads(result.stdout),borrowed_class_contracts=contracts,frame_contracts=[])
  if(EXP/'edit-demo.json').exists():report['source_edit_demonstration']='decomp/experiments/sector-geometry-94/edit-demo.json'
  return report,n
 finally:build.cleanup(out)
def main():
 p=argparse.ArgumentParser();p.add_argument('--draft',action='store_true');p.add_argument('--install',action='store_true');p.add_argument('--freeze',action='store_true');a=p.parse_args();before=inputs()
 if not(a.draft or a.freeze):assert json.loads((EXP/'inputs-sha256.json').read_bytes())==before
 report,n=produce();assert before==inputs()
 if a.draft:
  folder=ROOT/'.local/sector94';folder.mkdir(exist_ok=True);(folder/'draft-proof.json').write_bytes(ENC(report))
  if a.install:install(report,n,True)
 elif a.freeze:
  install(report,n,False);assert not(EXP/'proof.json').exists();(EXP/'proof.json').write_bytes(ENC(report));(EXP/'inputs-sha256.json').write_bytes(ENC(inputs()))
 else:install(report,n,False);assert json.loads((EXP/'proof.json').read_bytes())==report
 print(json.dumps(dict(passed=True,functions=report['accepted_count'],indexed_bytes=report['indexed_bytes'],negative_checks=len(report['negative_checks']))))
if __name__=='__main__':main()
