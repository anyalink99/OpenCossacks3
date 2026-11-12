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
 paths.update([D/'experiments/scene-profiles-62/mapped_fixture.py',D/'experiments/script-api-58/edit_demo.py',D/'experiments/sector-geometry-94/sector_contracts.py'])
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
  if q['va']in owners:assert 'decomp/experiments/terrain-preparation-96/proof.json'in q['proof_sources']
  else:
   for lo,hi in q['ranges']:assert not overlap(lo,hi)
def install(report,n,update):
 p=D/'recovered/project.json';m=json.loads(p.read_bytes());fs=[]
 for q in report['functions']:fs.append(dict(name=q['name'],map_symbol=q['map_symbol'],unit=q['symbol'].split('.')[0],va=q['va'],size=q['size'],indexed_bytes=q['indexed_bytes'],file_offset=n.get_offset_from_rva(q['va']-m['image_base']),baseline_sha256=q['native_sha256'],instructions=len(q['instruction_sizes']),link_proof=build.proof(q)))
 layer=dict(copy.deepcopy(m['pascal']),module=build.MODULE,origin='recovered_pascal',compiler_profile=build.base.carrier_compile.PROFILE,source_directory=build.UNIT,entry_point=build.ENTRY+'.dpr',output_image=build.ENTRY+'.dll',functions=fs,sources=[dict(path=k,sha256=v)for k,v in sorted(report['sources'].items())],unit_directories=build.read('unit-directories.json'))
 if update:m['pascal_layers']=[q for q in m['pascal_layers']if q.get('module')!=build.MODULE]+[layer];p.write_bytes((json.dumps(m,indent=2)+'\n').encode())
 else:assert [q for q in m['pascal_layers']if q.get('module')==build.MODULE]==[json.loads(ENC(layer))]
LAYOUT=r'''program Terrain96ABI;
{$APPTYPE CONSOLE}
uses TerrainPreparation96,TerrainTriangles96,TerrainContext96,TerrainEvents96,TerrainLinks96,SectorGeometry94;
var N:Integer;
procedure Check(B:Boolean);begin Inc(N);if not B then begin WriteLn('Failed layout check ',N);Halt(73);end;end;
begin
 Check(SizeOf(Pointer)=4);Check(SizeOf(Single)=4);
 Check(SizeOf(TVector3)=12);Check(SizeOf(TVector2)=8);Check(SizeOf(TVector4)=16);
 Check(SizeOf(TPattern96)=13);Check(SizeOf(THeightQuery96)=8);Check(SizeOf(TDataChanged96)=8);
 Check(THeightLayer96.InstanceSize=32);
 Check(Cardinal(@THeightLayer96(Pointer($10000)).Height)-$10000=$1C);
 Check(TTerrainPreparation96.InstanceSize=28);
 Check(Cardinal(@TTerrainPreparation96(Pointer($10000)).SourceOwner)-$10000=$8);
 Check(Cardinal(@TTerrainPreparation96(Pointer($10000)).LayersA)-$10000=$14);
 Check(Cardinal(@TTerrainPreparation96(Pointer($10000)).LayersB)-$10000=$18);
 Check(TLayerBound96.InstanceSize=124);
 Check(Cardinal(@TLayerBound96(Pointer($10000)).Maximum)-$10000=$78);
 Check(TBoundOwner96.InstanceSize=32);
 Check(Cardinal(@TBoundOwner96(Pointer($10000)).Bounds)-$10000=$1C);
 Check(TBorderGrid96.InstanceSize=12);
 Check(Cardinal(@TBorderGrid96(Pointer($10000)).Rows)-$10000=$4);
 Check(Cardinal(@TBorderGrid96(Pointer($10000)).Columns)-$10000=$8);
 Check(TBorderTiles96.InstanceSize=200);
 Check(Cardinal(@TBorderTiles96(Pointer($10000)).TopLeft)-$10000=$A8);
 Check(Cardinal(@TBorderTiles96(Pointer($10000)).Top)-$10000=$AC);
 Check(Cardinal(@TBorderTiles96(Pointer($10000)).TopRight)-$10000=$B0);
 Check(Cardinal(@TBorderTiles96(Pointer($10000)).Left)-$10000=$B4);
 Check(Cardinal(@TBorderTiles96(Pointer($10000)).Right)-$10000=$B8);
 Check(Cardinal(@TBorderTiles96(Pointer($10000)).BottomLeft)-$10000=$BC);
 Check(Cardinal(@TBorderTiles96(Pointer($10000)).Bottom)-$10000=$C0);
 Check(Cardinal(@TBorderTiles96(Pointer($10000)).BottomRight)-$10000=$C4);
 Check(TTerrainTriangles96.InstanceSize=236);
 Check(Cardinal(@TTerrainTriangles96(Pointer($10000)).Cells)-$10000=$C8);
 Check(Cardinal(@TTerrainTriangles96(Pointer($10000)).Field)-$10000=$CC);
 Check(Cardinal(@TTerrainTriangles96(Pointer($10000)).Width)-$10000=$D4);
 Check(Cardinal(@TTerrainTriangles96(Pointer($10000)).Height)-$10000=$D8);
 Check(Cardinal(@TTerrainTriangles96(Pointer($10000)).Borders)-$10000=$E8);
 Check(THeightQueryView96.InstanceSize=192);
 Check(Cardinal(@TMethod(THeightQueryView96(Pointer($10000)).OnHeight).Code)-$10000=$B8);
 Check(TBuildPreparation96.InstanceSize=460);
 Check(Cardinal(@TBuildPreparation96(Pointer($10000)).Mode)-$10000=$C);
 Check(Cardinal(@TBuildPreparation96(Pointer($10000)).Options)-$10000=$10);
 Check(Cardinal(@TBuildPreparation96(Pointer($10000)).EndX)-$10000=$14);
 Check(Cardinal(@TBuildPreparation96(Pointer($10000)).StartX)-$10000=$18);
 Check(Cardinal(@TBuildPreparation96(Pointer($10000)).EndY)-$10000=$1C);
 Check(Cardinal(@TBuildPreparation96(Pointer($10000)).StartY)-$10000=$20);
 Check(Cardinal(@TBuildPreparation96(Pointer($10000)).Vertices)-$10000=$1B8);
 Check(Cardinal(@TBuildPreparation96(Pointer($10000)).VertexCount)-$10000=$1BC);
 Check(Cardinal(@TBuildPreparation96(Pointer($10000)).Buckets)-$10000=$1C0);
 Check(Cardinal(@TBuildPreparation96(Pointer($10000)).BucketCount)-$10000=$1C4);
 Check(Cardinal(@TBuildPreparation96(Pointer($10000)).Owner)-$10000=$1C8);
 Check(THeightFieldEvents96.InstanceSize=204);
 Check(Cardinal(@TMethod(THeightFieldEvents96(Pointer($10000)).OnFace).Code)-$10000=$B0);
 Check(Cardinal(@TMethod(THeightFieldEvents96(Pointer($10000)).OnHeight).Code)-$10000=$B8);
 Check(Cardinal(@THeightFieldEvents96(Pointer($10000)).HasFace)-$10000=$C8);
 Check(TTerrainDataEvents96.InstanceSize=72);
 Check(Cardinal(@TMethod(TTerrainDataEvents96(Pointer($10000)).OnChanging).Code)-$10000=$38);
 Check(Cardinal(@TMethod(TTerrainDataEvents96(Pointer($10000)).OnChanged).Code)-$10000=$40);
 Check(THeightFieldLinks96.InstanceSize=168);
 Check(Cardinal(@THeightFieldLinks96(Pointer($10000)).Data)-$10000=$A0);
 Check(Cardinal(@THeightFieldLinks96(Pointer($10000)).LibraryRef)-$10000=$A4);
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
  contracts=[]
  # Mutate independent native metadata; the existing sector checker must reject it.
  import context_contracts
  from address_link import load_pe
  u=lambda pe,at:int.from_bytes(build.image_bytes(pe,at,4),'little')
  for slot in [0x8122a8,0x8122e8,0x812354]:
   at=u(n,slot);data=at+2+build.image_bytes(n,at+1,1)[0]
   bad=load_pe(bytes(n.__data__));bad.set_bytes_at_offset(bad.get_offset_from_rva(data-bad.OPTIONAL_HEADER.ImageBase),(999).to_bytes(4,'little'))
   reject('array_width_'+hex(slot),lambda:context_contracts.bind(build,c,bad,names,dict(bindings)))
   bad=load_pe(bytes(n.__data__));bad._c3_relocation_types=dict(build.prior.relocation_types(bad));del bad._c3_relocation_types[slot]
   reject('array_HIGHLOW_'+hex(slot),lambda:context_contracts.bind(build,c,bad,names,dict(bindings)))
  # The half-height constant is read from the image, not an unconstrained binding.
  q=next(q for q in report['functions']if q['symbol'].endswith('.PatternHeightAt'))
  bad=load_pe(bytes(n.__data__));at=0x811280
  assert build.image_bytes(n,at,4)==bytes.fromhex('0000003f')
  bad.set_bytes_at_offset(bad.get_offset_from_rva(at-bad.OPTIONAL_HEADER.ImageBase),bytes.fromhex('0000803f'))
  reject('height_half_literal',lambda:build.base.p.prove_body(bytes.fromhex(q['code']),q['compiled_va'],c,bytes.fromhex(q['native']),q['va'],bad,bindings,spans=[]))
  q=next(q for q in report['functions']if q['symbol'].endswith('.SetHeightQuery'));code=bytes.fromhex(q['code'])
  calls=[i for i in build.decode(code,q['compiled_va'])if i.mnemonic=='call'and i.disp_size==4 and i.disp==0xa0];assert len(calls)==1
  ins=calls[0];bad=bytearray(code);bad[ins.address-q['compiled_va']+ins.disp_offset]^=4
  reject('changed_virtual_slot',lambda:build.base.p.prove_body(bytes(bad),q['compiled_va'],c,bytes.fromhex(q['native']),q['va'],n,bindings,spans=[]))
  directory=out/build.UNIT;(directory/'Terrain96ABI.dpr').write_bytes(LAYOUT.encode());probe=copy.deepcopy(cfg);probe.update(entry_point='Terrain96ABI.dpr',output_image='Terrain96ABI.exe');build.base.carrier_compile.compile_carrier(out,probe);result=subprocess.run([str(directory/'build/Terrain96ABI.exe')],capture_output=True,text=True,timeout=30);assert result.returncode==0,(result.stdout,result.stderr)
  report.update(schema=1,module=build.MODULE,accepted_count=len(report['functions']),indexed_bytes=sum(q['indexed_bytes']for q in report['functions']),full_native_bytes=sum(q['size']for q in report['functions']),outside_index_bytes=sum(q['outside_index_bytes']for q in report['functions']),sources=sources(),negative_checks=checks,source_abi=json.loads(result.stdout),borrowed_class_contracts=contracts,frame_contracts=[])
  if(EXP/'edit-demo.json').exists():report['source_edit_demonstration']='decomp/experiments/terrain-preparation-96/edit-demo.json'
  return report,n
 finally:build.cleanup(out)
def main():
 p=argparse.ArgumentParser();p.add_argument('--draft',action='store_true');p.add_argument('--install',action='store_true');p.add_argument('--freeze',action='store_true');a=p.parse_args();before=inputs()
 if not(a.draft or a.freeze):assert json.loads((EXP/'inputs-sha256.json').read_bytes())==before
 report,n=produce();assert before==inputs()
 if a.draft:
  folder=ROOT/'.local/terrain96';folder.mkdir(exist_ok=True);(folder/'draft-proof.json').write_bytes(ENC(report))
  if a.install:install(report,n,True)
 elif a.freeze:
  install(report,n,False);assert not(EXP/'proof.json').exists();(EXP/'proof.json').write_bytes(ENC(report));(EXP/'inputs-sha256.json').write_bytes(ENC(inputs()))
 else:install(report,n,False);assert json.loads((EXP/'proof.json').read_bytes())==report
 print(json.dumps(dict(passed=True,functions=report['accepted_count'],indexed_bytes=report['indexed_bytes'],negative_checks=len(report['negative_checks']))))
if __name__=='__main__':main()
