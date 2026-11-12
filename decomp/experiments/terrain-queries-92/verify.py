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
  if q['va']in owners:assert 'decomp/experiments/terrain-queries-92/proof.json'in q['proof_sources']
  else:
   for lo,hi in q['ranges']:assert not overlap(lo,hi)
def install(report,n,update):
 p=D/'recovered/project.json';m=json.loads(p.read_bytes());fs=[]
 for q in report['functions']:fs.append(dict(name=q['name'],map_symbol=q['map_symbol'],unit=q['symbol'].split('.')[0],va=q['va'],size=q['size'],indexed_bytes=q['indexed_bytes'],file_offset=n.get_offset_from_rva(q['va']-m['image_base']),baseline_sha256=q['native_sha256'],instructions=len(q['instruction_sizes']),link_proof=build.proof(q)))
 layer=dict(copy.deepcopy(m['pascal']),module=build.MODULE,origin='recovered_pascal',compiler_profile=build.base.carrier_compile.PROFILE,source_directory=build.UNIT,entry_point=build.ENTRY+'.dpr',output_image=build.ENTRY+'.dll',functions=fs,sources=[dict(path=k,sha256=v)for k,v in sorted(report['sources'].items())],unit_directories=build.read('unit-directories.json'))
 if update:m['pascal_layers']=[q for q in m['pascal_layers']if q.get('module')!=build.MODULE]+[layer];p.write_bytes((json.dumps(m,indent=2)+'\n').encode())
 else:assert [q for q in m['pascal_layers']if q.get('module')==build.MODULE]==[json.loads(ENC(layer))]
LAYOUT=r'''program Terrain92ABI;
{$APPTYPE CONSOLE}
uses TerrainQueries92,BrushQueries92,TerrainCoordinates92,HeightCells92,HeightSlope92,ScriptMapNative81,ScriptMapGlobals81;
var N:Integer;
procedure Check(B:Boolean);begin Inc(N);if not B then Halt(73);end;
begin
 Check(SizeOf(Pointer)=4);Check(SizeOf(TTerrainTile92)=13);
 Check(Cardinal(@PTerrainTile92(nil)^.Occupied)=4);
 Check(TTerrainQueries92.InstanceSize=220);
 Check(Cardinal(@TTerrainQueries92(Pointer($10000)).Cells)-$10000=$C8);
 Check(Cardinal(@TTerrainQueries92(Pointer($10000)).Width)-$10000=$D4);
 Check(Cardinal(@TTerrainQueries92(Pointer($10000)).Height)-$10000=$D8);
 Check(SizeOf(TMapPatternCell)=13);Check(SizeOf(TMapVector3)=12);
 Check(TTerrainCells92.InstanceSize=4);Check(TBrushCells92.InstanceSize=12);
 Check(TBrushOverlay92.InstanceSize=4);Check(TBrushScene92.InstanceSize=4);
 Check(TBrushQueries92.InstanceSize=236);Check(TCoordinateCells92.InstanceSize=12);
 Check(TTerrainCoordinates92.InstanceSize=220);Check(THeightCoordinates92.InstanceSize=320);
 Check(THeightCells92.InstanceSize=92);Check(THeightSlope92.InstanceSize=104);
 Check(Cardinal(@TBrushQueries92(Pointer($10000)).Cells)-$10000=$C8);
 Check(Cardinal(@TBrushQueries92(Pointer($10000)).Overlay)-$10000=$CC);
 Check(Cardinal(@TBrushQueries92(Pointer($10000)).Scene)-$10000=$E8);
 Check(Cardinal(@TBrushCells92(Pointer($10000)).Width)-$10000=4);
 Check(Cardinal(@TBrushCells92(Pointer($10000)).Height)-$10000=8);
 Check(Cardinal(@TTerrainCoordinates92(Pointer($10000)).Cells)-$10000=$C8);
 Check(Cardinal(@TTerrainCoordinates92(Pointer($10000)).Width)-$10000=$D4);
 Check(Cardinal(@TTerrainCoordinates92(Pointer($10000)).Height)-$10000=$D8);
 Check(Cardinal(@THeightCoordinates92(Pointer($10000)).Cells)-$10000=$A0);
 Check(Cardinal(@THeightCoordinates92(Pointer($10000)).Columns)-$10000=$134);
 Check(Cardinal(@THeightCoordinates92(Pointer($10000)).Rows)-$10000=$138);
 Check(Cardinal(@THeightCoordinates92(Pointer($10000)).Step)-$10000=$13C);
 Check(Cardinal(@THeightCells92(Pointer($10000)).Width)-$10000=4);
 Check(Cardinal(@THeightCells92(Pointer($10000)).Height)-$10000=8);
 Check(Cardinal(@THeightCells92(Pointer($10000)).Texture)-$10000=$58);
 Check(Cardinal(@THeightSlope92(Pointer($10000)).Patterns)-$10000=$20);
 Check(Cardinal(@THeightSlope92(Pointer($10000)).Vertices)-$10000=$18);
 Check(SizeOf(XAxis)=12);Check(XAxis.X=1);Check(XAxis.Y=0);Check(XAxis.Z=0);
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
  classes=json.loads((D/'reference/delphi_metadata.json').read_bytes())['classes']
  contracts=build.read('borrowed-classes.json')
  for contract in contracts:
   native=next(q for q in classes if q['name']==contract['native_class']);assert native['size']==contract['native_extent']>=contract['source_prefix'];assert int.from_bytes(build.image_bytes(n,native['vmt']-40,4),'little')==native['size']
  frame=build.read('frame-contracts.json');by_va={q['va']:q for q in report['functions']}
  for contract in frame:
   assert contract==dict(parent=0x82fd6c,child=0x82fc74,parent_self=-4,static_link_stack=8,caller_removes_link=True,parent_and_child_installed=True)
   parent=by_va[contract['parent']];child=by_va[contract['child']]
   for image,at,raw in [(n,parent['va'],bytes.fromhex(parent['native'])),(c,parent['compiled_va'],bytes.fromhex(parent['code']))]:
    target=child['va']if image is n else child['compiled_va'];ins=list(build.decode(raw,at));sites=[i for i,x in enumerate(ins)if x.mnemonic=='call'and x.op_str==hex(target)];assert len(sites)==2
    assert any(x.mnemonic=='mov'and x.op_str=='dword ptr [ebp - 4], eax'for x in ins)
    for i in sites:assert ins[i-3].mnemonic=='push'and ins[i-3].op_str=='ebp'and ins[i+1].mnemonic=='pop'and ins[i+1].op_str=='ecx'
  for row in build.read('global-abi.json'):
   for field,value in [('native_cell',row['native_cell']+1),('native_variable',row['native_variable']+4),('hex','00'*12)]:
    with tempfile.TemporaryDirectory(prefix='c3-terrain92-global-')as folder:
     wrong=copy.deepcopy(row);wrong[field]=value;path=build.Path(folder);(path/'global-abi.json').write_bytes(ENC([wrong]));old_exp=build.old.globals62.EXP
     try:
      build.old.globals62.EXP=path;reject('global_'+field,lambda:build.old.globals62.pin_globals(c,n,names))
     finally:build.old.globals62.EXP=old_exp
  directory=out/build.UNIT;(directory/'Terrain92ABI.dpr').write_bytes(LAYOUT.encode());probe=copy.deepcopy(cfg);probe.update(entry_point='Terrain92ABI.dpr',output_image='Terrain92ABI.exe');build.base.carrier_compile.compile_carrier(out,probe);result=subprocess.run([str(directory/'build/Terrain92ABI.exe')],capture_output=True,text=True,timeout=30);assert result.returncode==0,(result.stdout,result.stderr)
  report.update(schema=1,module=build.MODULE,accepted_count=len(report['functions']),indexed_bytes=sum(q['indexed_bytes']for q in report['functions']),full_native_bytes=sum(q['size']for q in report['functions']),outside_index_bytes=sum(q['outside_index_bytes']for q in report['functions']),sources=sources(),negative_checks=checks,source_abi=json.loads(result.stdout),borrowed_class_contracts=contracts,frame_contracts=frame)
  if(EXP/'edit-demo.json').exists():report['source_edit_demonstration']='decomp/experiments/terrain-queries-92/edit-demo.json'
  return report,n
 finally:build.cleanup(out)
def main():
 p=argparse.ArgumentParser();p.add_argument('--draft',action='store_true');p.add_argument('--install',action='store_true');p.add_argument('--freeze',action='store_true');a=p.parse_args();before=inputs()
 if not(a.draft or a.freeze):assert json.loads((EXP/'inputs-sha256.json').read_bytes())==before
 report,n=produce();assert before==inputs()
 if a.draft:
  folder=ROOT/'.local/terrain92';folder.mkdir(exist_ok=True);(folder/'draft-proof.json').write_bytes(ENC(report))
  if a.install:install(report,n,True)
 elif a.freeze:
  install(report,n,False);assert not(EXP/'proof.json').exists();(EXP/'proof.json').write_bytes(ENC(report));(EXP/'inputs-sha256.json').write_bytes(ENC(inputs()))
 else:install(report,n,False);assert json.loads((EXP/'proof.json').read_bytes())==report
 print(json.dumps(dict(passed=True,functions=report['accepted_count'],indexed_bytes=report['indexed_bytes'],negative_checks=len(report['negative_checks']))))
if __name__=='__main__':main()
