"""Owned whole-image CPU geometry cases, using real retained math callees."""
from pathlib import Path
import copy,json,shutil,subprocess,tempfile
import build

HEADER=r'''program Assets88GeometryOwned;
{$APPTYPE CONSOLE}{$IMAGEBASE $10000000}{$R-}{$Q-}
uses Windows,Classes,SysUtils,OctreeGeometry88;
type
 PCard=^Cardinal;
 TTriTest=function(const A,B,C,D,E,F:TAffineVector):Integer;
 TCoplanarTest=function(const N,A,B,C,D,E,F:TAffineVector):Integer;
 TPointTest=function(Point,A,B,C:TAffineVector):Boolean;
 TLinePoint=function(const A,B,P:TAffineVector):TAffineVector;
 TEdgePoint=function(const A,B,C,P:TAffineVector):TAffineVector;
 TBoxRay=function(const Lo,Hi:TAffineVector;const Origin,Direction:TVector;var Coord:TVector):Boolean;
 TNodePoint=function(const Lo,Hi,P:TAffineVector):Boolean of object;
 TNodeSphere=function(const Lo,Hi:TAffineVector;const C:TVector;Radius:Single):Boolean of object;
 TNodeTri=function(const Lo,Hi,A,B,C:TAffineVector):Boolean of object;
 TNodeExtent=function(const Flags:array of Byte;Node:POctreeNode):TAffineVector of object;
 TMidpoint=function(Lo,Hi:Single):Single of object;
var Raw:TMemoryStream;Image,ImageSaved:Pointer;ImageSize:Cardinal;
 Checks,Calls,I,J,K,Axis,Seed,S,Sign,X,Y,Z,Mode:Integer;
 A,B,C,D,E,F,P,Q,Lo,Hi,Expected,Normal:TAffineVector;
 Origin,Direction,Coord:TVector;
 Node:TOctreeNode;Flags:array[0..2]of Byte;
 ObjectRaw:array[0..87]of Byte;View:TOctreeGeometryView;
 Tri:TTriTest;Coplanar:TCoplanarTest;PointTest:TPointTest;LinePoint:TLinePoint;EdgePoint:TEdgePoint;BoxRay:TBoxRay;
 NodePoint:TNodePoint;NodeSphere:TNodeSphere;NodeTri:TNodeTri;NodeExtent:TNodeExtent;Midpoint:TMidpoint;
 V,Radius,Distance:Single;ExpectedBool,Actual:Boolean;BeforeSP,BeforeFS:Cardinal;
procedure Check(B:Boolean);begin Inc(Checks);if not B then begin WriteLn('Geometry88 check ',Checks,' seed ',Seed,' mode ',Mode,' actual ',Actual,' expected ',ExpectedBool,' axis ',Axis,' scale ',S);Halt(1);end;end;
function StackValue:Cardinal;assembler;asm mov eax,esp end;
function FrameValue:Cardinal;assembler;asm mov eax,fs:[0]end;
procedure ABIFailure;begin WriteLn('Geometry88 SP/FS ABI failure at call ',Calls);Halt(1);end;
procedure StartCall;assembler;
asm mov BeforeSP,esp;mov eax,fs:[0];mov BeforeFS,eax end;
procedure EndCall;assembler;
asm
 cmp esp,BeforeSP
 jne @bad
 mov eax,fs:[0]
 cmp eax,BeforeFS
 jne @bad
 add Checks,2
 inc Calls
 jmp @done
@bad:call ABIFailure
@done:
end;
procedure VectorCheck(const Got,Want:TAffineVector);
var N:Integer;
begin for N:=0 to 2 do Check(Abs(Got[N]-Want[N])<0.0002);end;
procedure Set3(var R:TAffineVector;X,Y,Z:Single);
begin R[0]:=X;R[1]:=Y;R[2]:=Z;end;
procedure Transform(var R:TAffineVector);
var T:TAffineVector;N:Integer;
begin T:=R;for N:=0 to 2 do R[(N+Axis)mod 3]:=T[N]*S+Seed-20;end;
procedure TriangleCases;
begin
 Set3(A,0,0,0);Set3(B,4,0,0);Set3(C,0,4,0);
 case Mode of
  0:begin Set3(D,0.5,0.5,0);Set3(E,1.5,0.5,0);Set3(F,0.5,1.5,0);ExpectedBool:=True;end;
  1:begin Set3(D,6,6,0);Set3(E,8,6,0);Set3(F,6,8,0);ExpectedBool:=False;end;
  2:begin Set3(D,0.5,0.5,1);Set3(E,1.5,0.5,1);Set3(F,0.5,1.5,1);ExpectedBool:=False;end;
  else begin Set3(D,1,1,-2);Set3(E,1,1,2);Set3(F,2,1,0);ExpectedBool:=True;end;
 end;
 Transform(A);Transform(B);Transform(C);Transform(D);Transform(E);Transform(F);
 // The legacy general routine ignores the coplanar return and then reads
 // uninitialized interval locals. Exercise the defined coplanar API directly.
 if Mode<2 then begin
  FillChar(Normal,SizeOf(Normal),0);Normal[(2+Axis)mod 3]:=1;
  StartCall;Actual:=Coplanar(Normal,A,B,C,D,E,F)<>0;EndCall;Check(Actual=ExpectedBool);
  StartCall;Actual:=Coplanar(Normal,D,E,F,A,B,C)<>0;EndCall;Check(Actual=ExpectedBool);
 end else begin
  StartCall;Actual:=Tri(A,B,C,D,E,F)<>0;EndCall;Check(Actual=ExpectedBool);
  StartCall;Actual:=Tri(D,E,F,A,B,C)<>0;EndCall;Check(Actual=ExpectedBool);
 end;
end;
procedure PointAndEdges;
begin
 Set3(A,0,0,0);Set3(B,4,0,0);Set3(C,0,4,0);
 if Mode=0 then begin Set3(P,1,1,0);ExpectedBool:=True;end
 else begin Set3(P,6,6,0);ExpectedBool:=False;end;
 Transform(A);Transform(B);Transform(C);Transform(P);
 StartCall;Actual:=PointTest(P,A,B,C);EndCall;Check(Actual=ExpectedBool);
 Set3(A,0,0,0);Set3(B,4,0,0);Set3(C,0,4,0);
 if Mode=0 then begin Set3(P,2,-1,0);Set3(Expected,2,0,0);end
 else begin Set3(P,4,4,0);Set3(Expected,2,2,0);end;
 Transform(A);Transform(B);Transform(C);Transform(P);Transform(Expected);
 StartCall;Q:=EdgePoint(A,B,C,P);EndCall;VectorCheck(Q,Expected);
end;
'''

TAIL=r'''
begin
 LoadOwnedImage;GetMem(ImageSaved,ImageSize);Move(Image^,ImageSaved^,ImageSize);
 FillChar(ObjectRaw,SizeOf(ObjectRaw),$A5);View:=TOctreeGeometryView(@ObjectRaw[16]);
 Tri:=Pointer(Cardinal(Image)+$F3E98);PointTest:=Pointer(Cardinal(Image)+$F33E0);
 Coplanar:=Pointer(Cardinal(Image)+$F3C14);
 LinePoint:=Pointer(Cardinal(Image)+$F34E8);EdgePoint:=Pointer(Cardinal(Image)+$F35AC);
 BoxRay:=Pointer(Cardinal(Image)+$F3698);
 TMethod(NodePoint).Code:=Pointer(Cardinal(Image)+$F45EC);TMethod(NodePoint).Data:=View;
 TMethod(NodeSphere).Code:=Pointer(Cardinal(Image)+$F463C);TMethod(NodeSphere).Data:=View;
 TMethod(NodeTri).Code:=Pointer(Cardinal(Image)+$F47E0);TMethod(NodeTri).Data:=View;
 TMethod(NodeExtent).Code:=Pointer(Cardinal(Image)+$F437C);TMethod(NodeExtent).Data:=View;
 TMethod(Midpoint).Code:=Pointer(Cardinal(Image)+$F4354);TMethod(Midpoint).Data:=View;
 for Seed:=0 to 39 do for Axis:=0 to 2 do for S:=1 to 4 do begin
  for Mode:=0 to 3 do TriangleCases;
  for Mode:=0 to 1 do PointAndEdges;
  for X:=-2 to 6 do begin
   Set3(A,0,0,0);Set3(B,4,0,0);Set3(P,X,2,1);
   Set3(Expected,X,0,0);if X<0 then Expected[0]:=0 else if X>4 then Expected[0]:=4;
   Transform(A);Transform(B);Transform(P);Transform(Expected);
   StartCall;Q:=LinePoint(A,B,P);EndCall;VectorCheck(Q,Expected);
  end;
 end;
 Set3(Lo,-1,-1,-1);Set3(Hi,1,1,1);
 for X:=-2 to 2 do for Y:=-2 to 2 do for Z:=-2 to 2 do begin
  Set3(P,X,Y,Z);Origin[0]:=X;Origin[1]:=Y;Origin[2]:=Z;Origin[3]:=1;
  ExpectedBool:=(Abs(X)<=1)and(Abs(Y)<=1)and(Abs(Z)<=1);
  StartCall;Actual:=NodePoint(Lo,Hi,P);EndCall;Check(Actual=ExpectedBool);
  Distance:=0;for I:=0 to 2 do if P[I]<-1 then Distance:=Distance+Sqr(P[I]+1)else if P[I]>1 then Distance:=Distance+Sqr(P[I]-1);
  for J:=0 to 4 do begin Radius:=J*0.5;StartCall;Actual:=NodeSphere(Lo,Hi,Origin,Radius);EndCall;Check(Actual=(Distance<=Radius*Radius));end;
 end;
 for Axis:=0 to 2 do for Sign:=-1 to 1 do if Sign<>0 then for Mode:=0 to 2 do begin
  FillChar(Origin,SizeOf(Origin),0);Origin[3]:=1;Origin[Axis]:=Sign*(Mode*2);
  FillChar(Direction,SizeOf(Direction),0);Direction[Axis]:=-Sign;
  FillChar(Coord,SizeOf(Coord),$A5);StartCall;Actual:=BoxRay(Lo,Hi,Origin,Direction,Coord);EndCall;Check(Actual);
  for I:=0 to 2 do if I<>Axis then Check(Coord[I]=0);
  if Mode=0 then Check(Coord[Axis]=0)else Check(Coord[Axis]=Sign);
  Direction[Axis]:=Sign;StartCall;Actual:=BoxRay(Lo,Hi,Origin,Direction,Coord);EndCall;Check(Actual=(Mode=0));
 end;
 FillChar(Node,SizeOf(Node),0);Set3(Node.MinExtent,-2,-4,-6);Set3(Node.MaxExtent,2,4,6);
 for X:=0 to 2 do for Y:=0 to 2 do for Z:=0 to 2 do begin
  Flags[0]:=X;Flags[1]:=Y;Flags[2]:=Z;
  for I:=0 to 2 do case Flags[I]of 0:Expected[I]:=Node.MinExtent[I];1:Expected[I]:=0;2:Expected[I]:=Node.MaxExtent[I];end;
  StartCall;Q:=NodeExtent(Flags,@Node);EndCall;VectorCheck(Q,Expected);
 end;
 for I:=-20 to 20 do begin StartCall;V:=Midpoint(I,I+4);EndCall;Check(V=I+2);end;
 // The original face-only triangle predicate does not report complete containment.
 Set3(A,-0.5,-0.5,0);Set3(B,0.5,-0.5,0);Set3(C,0,0.5,0);
 StartCall;Actual:=NodeTri(Lo,Hi,A,B,C);EndCall;Check(not Actual);
 Set3(A,-2,0,0);Set3(B,2,0,0);Set3(C,0,2,0);
 StartCall;Actual:=NodeTri(Lo,Hi,A,B,C);EndCall;Check(Actual);
 for I:=0 to High(ObjectRaw)do Check(ObjectRaw[I]=$A5);
 Check(CompareMem(Image,ImageSaved,ImageSize));Check(VirtualFree(Image,0,MEM_RELEASE));FreeMem(ImageSaved);Raw.Free;
 WriteLn('{"checks":',Checks,',"calls":',Calls,',"native_boundary_models":0,"installed_function_patches":0,"entry_executed":false}');
end.
'''

def program():
 old=build.load('_assets88_geom_loader',build.D/'experiments/scene-profiles-62/mapped_fixture.py').PROGRAM
 words=old[old.index('function U16'):old.index('procedure PatchEntry')]
 loader=old[old.index('procedure RelocateImage'):old.index(' ReaderAddress:=')]
 loader+=' Check(FlushInstructionCache(GetCurrentProcess,Image,ImageSize));\nend;\n'
 return HEADER+words+loader+TAIL

def run(project,cfg,images):
 out=Path(tempfile.mkdtemp(prefix='c3-assets88-'));success=False
 try:
  directory=out/build.UNIT;build.stage_sources(project,out,cfg)
  (directory/'Assets88GeometryOwned.dpr').write_bytes(program().encode())
  settings=copy.deepcopy(cfg);settings.update(entry_point='Assets88GeometryOwned.dpr',output_image='Assets88GeometryOwned.exe')
  build.base.carrier_compile.compile_carrier(out,settings);results=[]
  for path,flag in images:
   result=subprocess.run([str(directory/'build/Assets88GeometryOwned.exe'),str(path)],cwd=directory,capture_output=True,text=True,timeout=60)
   assert result.returncode==0,(result.stdout,result.stderr)
   row=json.loads(result.stdout);assert row['calls']>10000 and row['native_boundary_models']==0;results.append(row)
  success=True
  return dict(results=results,scope='Owned mapped whole EXE, real native math callees: translated/rotated/scaled noncoplanar triangle pairs and separate coplanar API, point and closest-edge tests, clamped line projection, AABB rays, box-point/sphere predicates, midpoint and all27 child extent flags. Legacy general-triangle coplanar route has uninitialized interval locals and is excluded from a defined-result claim; original face-only containment behavior retained. SP/FS, borrowed-view guards and unchanged entire mapped image. No allocation/lifetime/game/rendering claim.')
 finally:
  if success:build.cleanup(out)
  else:
   folder=build.ROOT/'.local/assets88';folder.mkdir(exist_ok=True);(folder/'last-failed-geometry-fixture.json').write_bytes(build.ENC(dict(directory=str(out))))
