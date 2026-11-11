"""Strict body/ownership proofs, actual source layout/RTL checks and refusals."""
from pathlib import Path
import argparse,copy,json,subprocess,sys
if sys.flags.optimize:raise RuntimeError('Texture86 requires enabled assertions')
import build
from address_link import sha,replay_link
EXP=build.EXP;D=build.D;ROOT=build.ROOT;ENC=build.ENC

LAYOUT=r'''program TextureUsersLayouts86;
{$APPTYPE CONSOLE}{$IMAGEBASE $10000000}
uses Classes,SysUtils,TextureUsers86;
var N,I:Integer;Raw:array[0..47]of Byte;View:TTextureUsersView;List:TList;
procedure Check(B:Boolean);begin Inc(N);if not B then Halt(N);end;
begin
Check(SizeOf(Pointer)=4);Check(TCollectionItem.InstanceSize=12);
Check(TTextureUsersView.InstanceSize=16);
Check(Cardinal(@TTextureUsersView(Pointer($10000)).Users)-$10000=12);
FillChar(Raw,SizeOf(Raw),$A5);View:=TTextureUsersView(@Raw[16]);List:=TList.Create;
try
View.Users:=List;View.AddUser(nil);View.AddUser(Pointer($1234));View.AddUser(Pointer($1234));
Check(List.Count=3);Check(List[0]=nil);Check(List[1]=Pointer($1234));Check(List[2]=Pointer($1234));
View.RemoveUser(Pointer($1234));Check(List.Count=2);Check(List[1]=Pointer($1234));
View.RemoveUser(Pointer($9876));Check(List.Count=2);View.RemoveUser(nil);Check(List.Count=1);
View.RemoveUser(Pointer($1234));Check(List.Count=0);Check(View.Users=List);
for I:=0 to 15 do Check(Raw[I]=$A5);for I:=32 to 47 do Check(Raw[I]=$A5);
finally List.Free;end;
WriteLn('{"checks":',N,',"borrowed_view_constructed":false}');end.
'''

def ownership(rows,index):
 intervals=[(q['va'],q['va']+q['size'])for q in rows]
 assert len(intervals)==len(set(intervals))==2 and sum(b-a for a,b in intervals)==18<=200
 def overlaps(lo,hi):return any(lo<b and a<hi for a,b in intervals)
 for key,value in index['ranges'].items():
  for part in value['chunks']:
   if overlaps(part['start'],part['end']):assert int(key)in {a for a,b in intervals}
 manifest=json.loads((D/'recovered/project.json').read_bytes())
 for layer in [manifest['pascal']]+manifest['pascal_layers']:
  if layer.get('module')!=build.MODULE:
   for row in layer.get('functions',[]):assert not overlaps(row['va'],row['va']+row['size'])
 for row in json.loads((ROOT/'recovery/accepted.json').read_bytes())['functions']:
  if overlaps(row['va'],row['va']+1):
   assert 'decomp/experiments/texture-users-86/proof.json'in row['proof_sources']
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
  reject(row['symbol']+'_opcode',lambda:replay_link(bytes([code[0]^1])+code[1:],at,c,va,pr))
  wrong=bytearray(code);wrong[2]^=4
  reject(row['symbol']+'_field_offset',lambda:build.base.p.prove_body(bytes(wrong),at,c,raw,va,n,bindings,spans=[]))
  bad=dict(bindings);bad[names['Classes.TList.Add'if va==0x4f051c else'Classes.TList.Remove']]+=4
  reject(row['symbol']+'_callee_binding',lambda:build.base.p.prove_body(code,at,c,raw,va,n,bad,spans=[]))
  reject(row['symbol']+'_MAP_cutoff',lambda:build.prior.bound(c,at,at+8,names['System.@HandleFinally']))
 wrong=copy.deepcopy(index);wrong['ranges']['1']={'chunks':[dict(start=0x4f051c,end=0x4f051d)]}
 reject('foreign_index_owner',lambda:ownership(report['functions'],wrong))
 guard=build.load('_texture86_guard_negative',D/'experiments/asset-libraries-83/fixture_contracts.py')
 reject('model_cannot_patch_installed_body',lambda:guard.protect('procedure PatchEntry;begin Check(RVA+5<ImageSize);end;PatchEntry($F051C,@Model);',ROOT,report['functions']))
 return checks

def sources():
 return {p.relative_to(D/'recovered').as_posix():sha(p.read_bytes())for p in sorted((D/'recovered'/build.UNIT).iterdir())if p.suffix in('.pas','.dpr')}
def inputs():
 paths=set(EXP.glob('*.py'))|{EXP/'README.md',D/'recovered'/build.UNIT/'README.md'}
 paths.update(p for p in EXP.glob('*.json')if p.name not in ('proof.json','inputs-sha256.json'))
 paths.update(D/'recovered'/p for p in sources())
 paths.update([D/'experiments/asset-libraries-83/fixture_contracts.py',D/'experiments/scene-profiles-62/mapped_fixture.py'])
 for module in list(sys.modules.values()):
  value=getattr(module,'__file__',None)
  if value:
   p=Path(value).resolve()
   if p.suffix=='.py'and p.is_relative_to(D.resolve()):paths.add(p)
 return {p.relative_to(D).as_posix():sha(p.read_bytes())for p in sorted(paths)}
def install(report,n,update):
 p=D/'recovered/project.json';m=json.loads(p.read_bytes());functions=[]
 for q in report['functions']:
  functions.append(dict(name=q['name'],map_symbol=q['map_symbol'],unit='TextureUsers86',va=q['va'],size=q['size'],indexed_bytes=q['indexed_bytes'],
      file_offset=n.get_offset_from_rva(q['va']-m['image_base']),baseline_sha256=q['native_sha256'],instructions=len(q['instruction_sizes']),link_proof=build.proof(q)))
 layer=dict(copy.deepcopy(m['pascal']),module=build.MODULE,origin='recovered_pascal',compiler_profile=build.base.carrier_compile.PROFILE,
     source_directory=build.UNIT,entry_point='TextureUsersProbe86.dpr',output_image='TextureUsersProbe86.dll',functions=functions,
     sources=[dict(path=k,sha256=v)for k,v in sorted(report['sources'].items())])
 old=[q for q in m['pascal_layers']if q.get('module')==build.MODULE]
 if update:
  assert len(old)<=1;m['pascal_layers']=[q for q in m['pascal_layers']if q.get('module')!=build.MODULE]+[layer];p.write_bytes((json.dumps(m,indent=2)+'\n').encode())
 else:assert old==[json.loads(ENC(layer))]

def produce():
 report,c,n,index,names,bindings,out,cfg=build.run()
 try:
  ownership(report['functions'],index)
  report.update(schema=1,module=build.MODULE,accepted_count=2,indexed_bytes=18,full_native_bytes=18,outside_index_bytes=0,sources=sources(),
      negative_checks=negatives(report,c,n,names,bindings,index))
  if(EXP/'edit-demo.json').exists():
   edit=json.loads((EXP/'edit-demo.json').read_bytes());assert edit['changed_bytes']==2 and len(edit['mapped_CPU']['results'])==2
   report['source_edit_demonstration']='decomp/experiments/texture-users-86/edit-demo.json'
  directory=out/build.UNIT;(directory/'TextureUsersLayouts86.dpr').write_bytes(LAYOUT.encode())
  probe=copy.deepcopy(cfg);probe.update(entry_point='TextureUsersLayouts86.dpr',output_image='TextureUsersLayouts86.exe')
  build.base.carrier_compile.compile_carrier(out,probe)
  value=subprocess.run([str(directory/'build/TextureUsersLayouts86.exe')],capture_output=True,text=True,timeout=30)
  assert value.returncode==0,(value.stdout,value.stderr);report['real_source_layouts_and_RTL']=json.loads(value.stdout)
  return report,n
 finally:build.cleanup(out)

def main():
 p=argparse.ArgumentParser();p.add_argument('--draft',action='store_true');p.add_argument('--install',action='store_true');p.add_argument('--freeze',action='store_true');a=p.parse_args()
 before=inputs()
 if not(a.draft or a.freeze):assert json.loads((EXP/'inputs-sha256.json').read_bytes())==before
 report,n=produce();assert inputs()==before
 if a.draft:
  folder=ROOT/'.local/micro86';folder.mkdir(exist_ok=True);(folder/'draft-proof.json').write_bytes(ENC(report))
  if a.install:install(report,n,True)
 elif a.freeze:
  install(report,n,False);assert not(EXP/'proof.json').exists();(EXP/'proof.json').write_bytes(ENC(report));(EXP/'inputs-sha256.json').write_bytes(ENC(inputs()))
 else:
  install(report,n,False);assert json.loads((EXP/'proof.json').read_bytes())==report
 print(json.dumps(dict(passed=True,functions=2,indexed_bytes=18,full_bytes=18,negatives=len(report['negative_checks']),layout_RTL_checks=report['real_source_layouts_and_RTL']['checks'])),flush=True)
if __name__=='__main__':main()
