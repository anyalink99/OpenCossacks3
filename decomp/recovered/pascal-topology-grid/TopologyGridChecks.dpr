program TopologyGridChecks;
{$APPTYPE CONSOLE}
uses SysUtils,Math,C3TopologyGrid;
const ExpectedResetCost=$7FFF;
var W:TWorld;Calls,Checks:Integer;Added:TCell;
procedure Check(OK:Boolean;const Name:string);
begin Inc(Checks);if not OK then raise Exception.Create(Name);end;
function Hook(Operation:TGridOperation;Instance:Pointer;A,B:Integer):Boolean;
var C:TContext;Cell:TCell;
begin Inc(Calls);Result:=False;
case Operation of
goPassable:begin C:=TContext(Instance);Cell:=W.Cells[B,A];Result:=(Cell.Height<=C.Limit)and((Cell.Count=0)or C.Mode);end;
goAdd:begin Added:=TCell(Instance);Inc(Added.Count);Result:=True;end;
goDelete:begin Cell:=TCell(Instance);Check((Cell=Added)and(A=Cell.Count-1),'temporary object tail');Dec(Cell.Count);Result:=True;end;
end;end;
procedure Layout;
var C:TCell;P:TPathCell;D:TDirtyCell;R:TProfile;Ctx:TContext;
begin W:=TWorld.Create;C:=TCell.Create;Ctx:=TContext.Create;
Check(W.InstanceSize=108,'world view width');Check(C.InstanceSize=32,'cell view width');
Check(Integer(@C.Height)-Integer(C)=28,'cell height offset');Check(Integer(@C.Count)-Integer(C)=12,'cell list count');
Check(Integer(@W.Cells)-Integer(W)=12,'world cell references');Check(Integer(@W.Paths)-Integer(W)=16,'path rows');
Check(Integer(@W.Scale)-Integer(W)=20,'scale word');Check(SizeOf(W.Scale)=2,'scale width');
Check(Integer(@W.TileSize)-Integer(W)=28,'tile size');Check(Integer(@W.Dirty)-Integer(W)=32,'dirty rows');
Check(Integer(@W.Context)-Integer(W)=84,'context view');Check(Integer(@W.NeedsUpdate)-Integer(W)=100,'pending flag');
Check(Integer(@W.Profiles)-Integer(W)=104,'profile array');Check(SizeOf(P)=12,'path memory width');
Check(Integer(@P.Cost)-Integer(@P)=4,'path cost');Check(Integer(@P.Closed)-Integer(@P)=8,'closed flag');
Check(Integer(@P.Direction)-Integer(@P)=9,'direction byte');Check(SizeOf(D)=2,'dirty cell width');
Check(SizeOf(R)=12,'profile memory width');Check(Integer(@R.Mode)-Integer(@R)=4,'profile mode');
Check(Integer(@R.Levels)-Integer(@R)=8,'nested pyramid array');
Check(Integer(@Ctx.Limit)-Integer(Ctx)=20,'context limit');Check(Integer(@Ctx.Mode)-Integer(Ctx)=40,'context mode');
C.Free;W.Context:=Ctx;end;
procedure Setup;
var X,Y,I,L,S:Integer;
begin W.Width:=8;W.Height:=6;W.Scale:=1;W.TileSize:=2;
SetLength(W.Cells,6,8);SetLength(W.Paths,6,8);SetLength(W.Dirty,3,4);SetLength(W.Profiles,3);
for Y:=0 to 5 do for X:=0 to 7 do begin W.Cells[Y,X]:=TCell.Create;W.Cells[Y,X].Height:=(X+3*Y)mod 8;W.Cells[Y,X].Count:=Ord((X+Y)mod 5=0);end;
for I:=0 to 2 do begin W.Profiles[I].Limit:=1+I*2;W.Profiles[I].Mode:=I=1;SetLength(W.Profiles[I].Levels,3);
for L:=0 to 2 do begin S:=1 shl(L+1);SetLength(W.Profiles[I].Levels[L],Ceil(6/S),Ceil(8/S));end;end;
W.Context.Limit:=123;W.Context.Mode:=True;end;
function Expected(I,L,GX,GY:Integer):Integer;
var X,Y,S:Integer;Cell:TCell;
begin Result:=0;S:=1 shl(L+1);for Y:=0 to W.Height-1 do for X:=0 to W.Width-1 do
if(X div S=GX)and(Y div S=GY)then begin Cell:=W.Cells[Y,X];
if(Cell.Height>W.Profiles[I].Limit)or((Cell.Count<>0)and not W.Profiles[I].Mode)then Inc(Result);end;end;
procedure CheckPyramids;
var I,L,Y,X:Integer;
begin for I:=0 to High(W.Profiles)do for L:=0 to High(W.Profiles[I].Levels)do
for Y:=0 to High(W.Profiles[I].Levels[L])do for X:=0 to High(W.Profiles[I].Levels[L,Y])do
Check(W.Profiles[I].Levels[L,Y,X]=Expected(I,L,X,Y),'independent pyramid oracle');end;
procedure Coordinates;
var I:Integer;G,H:TGridPoint;V,A:TVector;
begin for I:=-8 to 12 do begin G.X:=I;G.Y:=I+2;W.GridToWorld(G,V);W.CellToWorld(G.Y,G.X,A);
Check((V.X=A.X)and(V.Y=0)and(V.Z=A.Z),'coordinate overload agreement');
Check(V.X=I*0.5-2+0.25,'world X quarter offset');Check(V.Z=(I+2)*0.5-1+0.25,'world Z quarter offset');
W.WorldToGrid(V,H);Check(H.X=G.X,'grid X roundtrip');
Check(H.Y=G.Y+1,'height div4 truncation retained on six cells');end;
Check(W.GridWidth=8,'grid width scale1');W.Scale:=2;Check(W.GridWidth=4,'grid width scale2');W.Scale:=1;end;
procedure Dirty;
var X,Y:Integer;
begin for Y:=0 to 5 do for X:=0 to 7 do with W.Paths[Y,X]do begin Value:=79;Cost:=99;Closed:=True;Direction:=2;end;
W.Paths[2,2].Cost:=-2;W.Dirty[1,1].Changed:=True;W.Dirty[1,1].Other:=55;W.ResetDirty;
for Y:=0 to 5 do for X:=0 to 7 do with W.Paths[Y,X]do begin
if(X>=2)and(X<4)and(Y>=2)and(Y<4)then begin
if(X=2)and(Y=2)then Check((Cost=-2)and Closed and(Direction=2),'blocked sentinel retained')
else Check((Cost=ExpectedResetCost)and not Closed and(Direction=8),'dirty reset tuple');end
else Check((Cost=99)and Closed and(Direction=2),'clean tile unchanged');Check(Value=79,'path opaque field retained');end;
Check(not W.Dirty[1,1].Changed,'dirty cleared');Check(W.Dirty[1,1].Other=55,'second dirty byte retained');
W.ResetRect(-1,4,0,3);for Y:=0 to 3 do for X:=0 to 4 do
if W.Cells[Y,X].Height>1 then Check(W.Paths[Y,X].Cost=-2,'height rectangle blocked')else Check(W.Paths[Y,X].Cost=$7FFF,'height rectangle open');end;
procedure Updates;
var OldHeight,I,Before:Integer;
begin W.NeedsUpdate:=True;W.RebuildAll;Check(not W.NeedsUpdate,'rebuild all pending cleared');CheckPyramids;
Check((W.Context.Limit=123)and W.Context.Mode,'context restored after rebuild');
OldHeight:=W.Cells[2,3].Height;W.HeightDelta(2,3,0);Check(W.Cells[2,3].Height=OldHeight,'height is temporary');
W.Cells[2,3].Height:=0;CheckPyramids;W.Cells[2,3].Height:=OldHeight;W.RebuildAll;CheckPyramids;
Before:=W.Cells[1,2].Count;W.ObjectDelta(1,2,Pointer(1),True);Check(W.Cells[1,2].Count=Before,'object list restored after query');
Inc(W.Cells[1,2].Count);CheckPyramids;
Dec(W.Cells[1,2].Count);W.ObjectDelta(1,2,Pointer(1),False);CheckPyramids;W.RebuildAll;
for I:=0 to High(W.Profiles[0].Levels)do W.Profiles[0].Levels[I,0,0]:=77;
W.Rebuild(0);CheckPyramids;
Before:=Calls;W.NeedsUpdate:=True;W.Rebuild(-1);Check((Calls=Before)and not W.NeedsUpdate,'invalid profile clears pending only');
W.NeedsUpdate:=True;W.Rebuild(3);Check((Calls=Before)and not W.NeedsUpdate,'high invalid profile');
W.Profiles[0].Levels[0,1,1]:=0;W.Profiles[0].Levels[1,0,0]:=0;W.Profiles[0].Levels[2,0,0]:=0;
W.Accumulate(0,3,2,-3);Check(W.Profiles[0].Levels[0,1,1]=-3,'signed delta level1');
Check(W.Profiles[0].Levels[1,0,0]=-3,'signed delta level2');Check(W.Profiles[0].Levels[2,0,0]=-3,'signed delta level3');
end;
procedure Cleanup;
var X,Y:Integer;
begin for Y:=0 to High(W.Cells)do for X:=0 to High(W.Cells[Y])do W.Cells[Y,X].Free;W.Context.Free;W.Free;end;
var V:Integer;Rejected:Boolean;
begin try
Rejected:=False;try V:=GridRound(0);except on E:Exception do Rejected:=True;end;Check(Rejected,'native model gate closed');
Layout;Setup;GridModels:=True;GridHook:=Hook;Coordinates;Dirty;Updates;Cleanup;
WriteLn('checks ',Checks,' model_calls ',GridModelCalls,' hook_calls ',Calls);
except on E:Exception do begin WriteLn(E.ClassName,': ',E.Message);Halt(1);end;end;end.
