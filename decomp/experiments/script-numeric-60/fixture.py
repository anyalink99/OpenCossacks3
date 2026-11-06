"""Owned CPU checks of actual production bodies; native services are models."""
import json,re,subprocess
from pathlib import Path
EXP=Path(__file__).resolve().parent;UNIT='pascal-script-numeric'
def declaration(h):
 first=1 if h.get('method')else 0;name='T'+h['name']+'.Invoke'if first else h['name']
 result='NumericViews.TVector3'if h['result']=='TVector3'else h['result']
 return('function 'if result else'procedure ')+name+'('+ ';'.join(('const 'if t=='AnsiString'else'')+'A%d:%s'%(i,t)for i,t in enumerate(h['args'])if i>=first)+')'+(':'+result if result else'')+';'+('stdcall;'if h.get('cc')=='stdcall'else'')
RUNTIME='''unit NumericFixture;
interface
uses SysUtils,GroupGeometry;
type PFloat=^Single;PPtr=^Pointer;
var Checks,DiscardedCalls:Integer;Gold:Single;Missing,UseGroup,Edited:Boolean;Tag:Byte;CaseName:String;
 Buffer:array[0..4095]of Byte;GroupBytes,FormationBytes:array[0..1023]of Byte;
 G:PGroup;F:PFormation;
procedure Check(Value:Boolean);
procedure Near(A,B:Single);
procedure PutPointer(Offset:Cardinal);
procedure PutFloat(Offset:Cardinal);
procedure Reset;
function Expected(Corner:Integer):GroupGeometry.TVector3;
implementation
procedure Check(Value:Boolean);begin Inc(Checks);if not Value then raise Exception.Create('Numeric fixture check '+IntToStr(Checks)+' '+CaseName);end;
procedure Near(A,B:Single);begin Check(Abs(A-B)<0.0003*(1+Abs(B)));end;
procedure PutPointer(Offset:Cardinal);begin PPtr(Cardinal(@Buffer)+Offset)^:=@Buffer;end;
procedure PutFloat(Offset:Cardinal);begin PFloat(Cardinal(@Buffer)+Offset)^:=Gold;end;
procedure Reset;
begin FillChar(Buffer,SizeOf(Buffer),0);FillChar(GroupBytes,SizeOf(GroupBytes),0);FillChar(FormationBytes,SizeOf(FormationBytes),0);
 G:=PGroup(@GroupBytes);F:=PFormation(@FormationBytes);G^.Formation:=F;
 G^.Position.X:=11;G^.Position.Y:=-3;G^.Position.Z:=7;
 G^.Direction.X:=3;G^.Direction.Y:=1;G^.Direction.Z:=4;
 G^.FallbackDirection.X:=-4;G^.FallbackDirection.Y:=2;G^.FallbackDirection.Z:=3;
 G^.WidthScale:=1.25;G^.DepthScale:=2;G^.DirectionCount:=0;
 F^.Left:=2;F^.Right:=4;F^.Front:=3;F^.Back:=5;
 Missing:=False;UseGroup:=False;DiscardedCalls:=0;Tag:=1;
end;
function Expected(Corner:Integer):GroupGeometry.TVector3;
var D,S:GroupGeometry.TVector3;LengthValue,Width,Depth,FrontSign:Single;
begin
 if (Corner>=4) or (G^.DirectionCount>0) or (Edited and (Corner=0) and (G^.DirectionCount=0)) then D:=G^.Direction else D:=G^.FallbackDirection;
 LengthValue:=Sqrt(Sqr(D.X)+Sqr(D.Y)+Sqr(D.Z));D.X:=D.X/LengthValue;D.Y:=D.Y/LengthValue;D.Z:=D.Z/LengthValue;
 if (Corner=1)or(Corner=3)then begin S.X:=-D.Z;S.Y:=D.Y;S.Z:=D.X end
 else begin S.X:=D.Z;S.Y:=D.Y;S.Z:=-D.X end;
 if Corner>=4 then Width:=0 else Width:=0.5*(F^.Left+F^.Right)*G^.WidthScale;
 Depth:=0.5*(F^.Front+F^.Back)*G^.DepthScale;
 if (Corner=2)or(Corner=3)or(Corner=5)then FrontSign:=-1 else FrontSign:=1;
 Result.X:=G^.Position.X+FrontSign*Depth*D.X+Width*S.X;
 Result.Y:=G^.Position.Y+FrontSign*Depth*D.Y+Width*S.Y;
 Result.Z:=G^.Position.Z+FrontSign*Depth*D.Z+Width*S.Z;
end;
end.
'''
MATH_BODIES={
 'Normalize':"var L:Single;begin L:=Sqrt(Sqr(V.X)+Sqr(V.Y)+Sqr(V.Z));Check(L>0);Result.X:=V.X/L;Result.Y:=V.Y/L;Result.Z:=V.Z/L;end;",
 'RotateY':"begin Result.X:=V.X*Cos(Angle)+V.Z*Sin(Angle);Result.Y:=V.Y;Result.Z:=-V.X*Sin(Angle)+V.Z*Cos(Angle);end;",
 'Scale':"begin Result.X:=V.X*Factor;Result.Y:=V.Y*Factor;Result.Z:=V.Z*Factor;end;",
 'Add':"begin Result.X:=A.X+B.X;Result.Y:=A.Y+B.Y;Result.Z:=A.Z+B.Z;end;",
 'Subtract':"begin Result.X:=A.X-B.X;Result.Y:=A.Y-B.Y;Result.Z:=A.Z-B.Z;end;",
 'Lerp':"begin Result.X:=A.X+(B.X-A.X)*Factor;Result.Y:=A.Y+(B.Y-A.Y)*Factor;Result.Z:=A.Z+(B.Z-A.Z)*Factor;end;"}
def models(project,spec,kernels):
 directory=project/UNIT;path=directory/'NumericNative.pas';source=path.read_text();head=source.split('\nimplementation\n')[0]+'\nimplementation\n';impl='uses NumericFixture,GroupGeometry,SysUtils;\n';byva={q['va']:q['name']for q in kernels}
 for h in spec['helpers']:
  va=h['va'];body="raise Exception.Create('Unmodeled retained native service');";locals=''
  if va==0x705944:body='Result:=@Buffer;'
  elif va in [0x706090,0x7060d8,0x7061c8,0x7063ac]:
   body='Check(A0=@Buffer);Check(A1=42);if Missing then Result:=nil else '+('if UseGroup then Result:=G else 'if va==0x7060d8 else'')+'Result:=@Buffer;'
  elif va==0x705d48:body='Check(A0=@Buffer);Result:=not Missing;'
  elif va==0x705d38:body='Check(A0=@Buffer);Result:=@Buffer;'
  elif va==0x76046c:body="Check(A0=@Buffer);Check(A1='fixture-key');if Missing then Result:=nil else Result:=@Buffer;"
  elif va in byva:
   assert h.get('method')and h['result']=='TVector3'and h['args']==['Pointer'];locals='var V:GroupGeometry.TVector3;'
   body='Check(Pointer(Self)=G);V:=GroupGeometry.%s(G);Result.X:=V.X;Result.Y:=V.Y;Result.Z:=V.Z;'%byva[va]
  elif h['result']=='TVector3':body='Check(Pointer(Self)=@Buffer);Result.X:=Gold;Result.Y:=Gold+1;Result.Z:=Gold+2;'
  elif va==0x739bf8:
   assert h['args']==['Pointer'];body='Check(Pointer(Self)=@Buffer);Result:=@Buffer;'
  elif va in [0x811e70,0x811ed4]:
   assert h['args']==['Pointer','Single','Single','Single'];body='Check(Pointer(Self)=@Buffer);Near(A1,1.25);Near(A2,2.5);Near(A3,3.75);Result:=Gold;'
  elif h['result']=='Pointer':body=('Inc(DiscardedCalls);'if va==0x7e5fa8 else'')+'Result:=@Buffer;'
  elif h['result']=='Single':body='Result:=Gold;'
  elif h['result']=='Byte':body='Result:=Tag;'
  impl+=declaration(h)+locals+'begin '+body+'end;\n'
 path.write_text(head+impl+'end.\n')
 path=directory/'GroupGeometry.pas';source=path.read_text();source=source.replace('implementation\nuses SysUtils;','implementation\nuses SysUtils,NumericFixture;')
 for name,body in MATH_BODIES.items():
  pattern=r'(function '+name+r'\([^\n]+;)(?:begin raise Exception.Create\(\x27Uninstalled native vector boundary\x27\);end;)'
  source,count=re.subn(pattern,lambda m:m[1]+body,source);assert count==1,name
 path.write_bytes(source.encode())
 (directory/'NumericFixture.pas').write_text(RUNTIME)
def program(api,spec,kernels,edited):
 body='''program NumericChecks;
{$APPTYPE CONSOLE}
uses SysUtils,NumericAPI,NumericNative,NumericViews,GroupGeometry,NumericFixture;
var I,J,K:Integer;V,W:GroupGeometry.TVector3;
begin
 Edited:=%s;
 Check(SizeOf(NumericViews.TVector3)=12);Check(SizeOf(GroupGeometry.TVector3)=12);
 Reset;
'''%('True'if edited else'False')
 widths={'Boolean':1,'Byte':1,'Word':2,'Integer':4,'Cardinal':4,'Pointer':4,'Single':4,'Double':8,'AnsiString':4}
 for v in spec['views']:
  body+='Check(SizeOf(T%s)=%d);Check(Cardinal(@%s(@Buffer)^.Value)-Cardinal(@Buffer)=%d);\n'%(v['name'][1:],v['offset']+widths[v['type']],v['name'],v['offset'])
 for q in api:
  for f in q.get('typed_root',{}).get('fields',[]):body+='Check(Cardinal(@%s(@Buffer)^.At%X)-Cardinal(@Buffer)=%d);Check(SizeOf(%s(@Buffer)^.At%X)=%d);\n'%(q['typed_root']['name'],f['offset'],f['offset'],q['typed_root']['name'],f['offset'],widths.get(f['type'],4))
 body+='Check(SizeOf(TGroup)=$14C);Check(SizeOf(TFormation)=$4C);\n'
 for name,offset in [('Formation',0x14),('Position',0x48),('Direction',0x54),('FallbackDirection',0x70),('WidthScale',0x88),('DepthScale',0x8c),('DirectionCount',0x148)]:body+='Check(Cardinal(@G^.%s)-Cardinal(G)=$%X);\n'%(name,offset)
 for name,offset in [('Left',0x3c),('Right',0x40),('Front',0x44),('Back',0x48)]:body+='Check(Cardinal(@F^.%s)-Cardinal(F)=$%X);\n'%(name,offset)
 # Every API runs with valid fixture owners. Mutable native classes/VM are absent.
 body+='for I:=0 to 63 do begin Gold:=(I-31)*0.375;\n'
 for q in api:
  source=q['source'];body+="Reset;CaseName:='"+q['name']+"';\n";pointers=set();scalars=set();booleans=set()
  for v in spec['views']:
   if re.search(r'\b'+v['name']+r'\b',source):(pointers if v['type']=='Pointer'else booleans if v['type']=='Boolean'else scalars).add(v['offset'])
  for f in q.get('typed_root',{}).get('fields',[]):(pointers if f['type']=='Pointer'or f['type'].startswith('T')else booleans if f['type']=='Boolean'else scalars).add(f['offset'])
  assert not pointers&scalars,(q['name'],pointers&scalars)
  body+=''.join('PutPointer(%d);'%off for off in sorted(pointers))+''.join('PutFloat(%d);'%off for off in sorted(scalars))+''.join('Buffer[%d]:=1;'%off for off in sorted(booleans))+'\n'
  tag=re.search(r'Byte_\w+\([^;]+\)=([12])',source)
  if tag:body+='Tag:=%s;\n'%tag[1]
  args=[];fp=0
  for param in q['params']:
   assert not param.get('byref')
   if param['type']=='Integer':args.append('42')
   elif param['type']=='AnsiString':args.append("'fixture-key'")
   elif param['type']=='Single':fp+=1;args.append(str(fp*1.25))
   else:raise AssertionError(param)
  call=q['name']+'('+','.join(args)+')';expect='Gold'
  corner=next((i for i,k in enumerate(kernels)if k['name']in q['name']),None)
  if q['name'].startswith('GroupGetCenterFirstRow'):corner=4
  if q['name'].startswith('GroupGetCenterLastRow'):corner=5
  if corner is not None:
   body+='UseGroup:=True;G^.DirectionCount:=I mod 3-1;W:=Expected(%d);\n'%corner;axis=re.search(r'([XYZ])ByHandle$',q['name'])[1];expect='W.'+axis
  elif 'VectorValue.'in source:expect='Gold'+({'X':'','Y':'+1','Z':'+2'}[re.search(r'Result:=VectorValue\.([XYZ])',source)[1]])
  body+='Near(%s,%s);\n'%(call,expect)
  if q['name']=='GetTrackNodeDistFactorByHandle':body+='Check(DiscardedCalls=1);\n'
  fallback=re.search(r'else Result:=(-?\d+(?:\.\d+)?);',source)
  if fallback and ('Obj<>nil'in source or 'N00705D48_Boolean'in source):body+='Missing:=True;Near(%s,%s);\n'%(call,fallback[1])
 body+='end;\n'
 # Sweep the actual six geometry bodies through signed counts, orientation,
 # asymmetric formation bounds, non-unit scales and nonzero 3D directions.
 body+='for I:=-2 to 3 do for J:=-8 to 8 do for K:=0 to 4 do begin Reset;G^.DirectionCount:=I;G^.Direction.X:=J+0.25;G^.Direction.Z:=4.5-J;G^.FallbackDirection.X:=J-2.5;G^.FallbackDirection.Z:=6.25+J;G^.WidthScale:=K*0.5;G^.DepthScale:=2.25-K*0.125;F^.Left:=J;F^.Right:=J+9;F^.Front:=K;F^.Back:=K+6;\n'
 for i,k in enumerate(kernels):body+='V:=%s(G);W:=Expected(%d);Near(V.X,W.X);Near(V.Y,W.Y);Near(V.Z,W.Z);\n'%(k['name'],i)
 body+="end;WriteLn('checks ',Checks);end.\n";return body
def run(out,cfg,compiler,spec,api,kernels,edited=False):
 directory=out/UNIT;original_api=(directory/'NumericAPI.pas').read_bytes();old_group=(directory/'GroupGeometry.pas').read_text();kernel_bodies={k['name']:old_group[old_group.index('function '+k['name'],old_group.index('implementation')):].split('\nend;',1)[0]for k in kernels}
 models(out,spec,kernels);new_group=(directory/'GroupGeometry.pas').read_text()
 assert (directory/'NumericAPI.pas').read_bytes()==original_api
 assert all(new_group[new_group.index('function '+name,new_group.index('implementation')):].split('\nend;',1)[0]==code for name,code in kernel_bodies.items())
 (directory/'NumericChecks.dpr').write_text(program(api,spec,kernels,edited));settings=dict(cfg,entry_point='NumericChecks.dpr',output_image='NumericChecks.exe');pe=compiler(out,settings)
 result=subprocess.run([str(directory/'build/NumericChecks.exe')],capture_output=True,text=True,timeout=120)
 assert result.returncode==0 and re.fullmatch(r'checks \d+\s*',result.stdout),result.stdout+result.stderr
 return dict(checks=int(result.stdout.split()[1]),API_bodies_exercised=len(api),geometry_bodies_exercised=len(kernels),production_bodies_unchanged=True,game_executed=False,native_math_and_services='Explicit uninstalled fixture models; valid finite nonzero vectors, ordinary integer sums, owned raw storage. No original VM, natural game frame, renderer or native object lifetime.'),pe
