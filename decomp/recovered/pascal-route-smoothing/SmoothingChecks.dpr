program SmoothingChecks;
{$APPTYPE CONSOLE}
uses SysUtils,Math,C3TopologyStorage,C3RouteSmoothing;
const ExpectedStepCap=1.0;
 Direct=0;Bypass=1;ClearBlocked=2;ClearRecut=3;ZeroDirection=4;CandidateEqual=5;AdvanceBlocked=6;ContourThrows=7;
var P:TPlanner;Parent:TPlannerParent;Context:TObject;A,Original,Generated,Observer:TTrackPoints;
 Checks,Scenario,ClipCalls,ClearCalls,ContourCalls,GridCalls,IntersectionCalls,WalkCalls,ContourSize,GridPolicy,HitPolicy:Integer;
 ContourSuccess:Boolean;NearX,NearY,FarX,FarY:Single;Target,First:TTrackPoint;
procedure Check(Value:Boolean);begin Inc(Checks);if not Value then raise Exception.CreateFmt('check %d scenario %d',[Checks,Scenario]);end;
procedure Close(A,B:Single);begin Check(Abs(A-B)<0.00001);end;
procedure RecordPoint(var Point:TTrackPoint;Index:Integer;X,Y:Single;Enabled:Boolean);
begin FillChar(Point,16,Index+41);Point.X:=X;Point.Y:=Y;PLongWord(@Point.Z)^:=$7FC00010+Index;Point.Enabled:=Enabled;end;
procedure Reset;
begin ClipCalls:=0;ClearCalls:=0;ContourCalls:=0;GridCalls:=0;IntersectionCalls:=0;WalkCalls:=0;MinimumCalls:=0;SetLength(Observer,0);SetLength(Generated,0);NearX:=0.25;NearY:=0.25;FarX:=1;FarY:=0.25;end;
function Clip(Instance:TPlanner;Mode:Integer;X0,Y0,X1,Y1:Single;var AX,AY,BX,BY:Single):Boolean;
var DX,DY,L:Single;
begin
 Check(Instance=P);Check(Mode=23);Inc(ClipCalls);AX:=X0;AY:=Y0;BX:=X1;BY:=Y1;
 if(Scenario=Direct)or(ContourCalls>0)then begin Result:=True;Exit;end;
 if ClipCalls=1 then begin
  Close(X0,First.X);Close(Y0,First.Y);
  if Scenario=AdvanceBlocked then begin Close(X1,3);Close(Y1,0);end else begin Close(X1,Target.X);Close(Y1,Target.Y);end;
  if Scenario=ZeroDirection then NearX:=FarX;
  AX:=NearX;AY:=NearY;BX:=FarX;BY:=FarY;Result:=False;Exit;
 end;
 if Scenario=ClearRecut then begin Close(X0,FarX);Close(Y0,FarY);Close(X1,Target.X);Close(Y1,Target.Y);Result:=True;Exit;end;
 if(Scenario=AdvanceBlocked)and(ClipCalls=2)then begin
  Close(X0,3);Close(Y0,0);Close(X1,6);Close(Y1,0);AX:=3.5;AY:=0.125;BX:=4;BY:=0;FarX:=4;FarY:=0;Result:=False;Exit;
 end;
 DX:=FarX-NearX;DY:=FarY-NearY;L:=Sqrt(Sqr(DX)+Sqr(DY));
 Close(X0,FarX);Close(Y0,FarY);Close(X1,FarX+DX/L*ExpectedStepCap);Close(Y1,FarY+DY/L*ExpectedStepCap);
 Close(LastMinimumCap,ExpectedStepCap);Check(MinimumCalls=1);
 AX:=FarX+1;AY:=FarY;
 if Scenario=CandidateEqual then begin BX:=X1;BY:=Y1;end else begin BX:=X1+2;BY:=Y1;end;
 Result:=False;
end;
function Clear(Instance:TPlanner;X,Y:Single):Boolean;
begin Check(Instance=P);Close(X,NearX);Close(Y,NearY);Inc(ClearCalls);Result:=(Scenario=ClearBlocked)or(Scenario=ClearRecut);end;
function Walk(Operation:TStorageOperation;Instance,B,C,D,E:Pointer):Pointer;
begin Check(Operation=soWalkable);Check(Instance=Context);Inc(WalkCalls);
 if Scenario=ClearBlocked then Result:=nil
 else if(Scenario=AdvanceBlocked)and(WalkCalls=1)then Result:=nil
 else Result:=Pointer(1);
end;
function Contour(Instance:TPlanner;var Points:TTrackPoints;SX,SY,EX,EY:Single):Boolean;
var I:Integer;
begin Check(Instance=P);Inc(ContourCalls);Check(ContourCalls=1);Close(SX,NearX);Close(SY,NearY);Close(EX,FarX);Close(EY,FarY);
 SetLength(Points,ContourSize);for I:=0 to High(Points)do RecordPoint(Points[I],20+I,2+I,3+I,True);
 Generated:=Copy(Points,0,Length(Points));Observer:=Points;
 if Scenario=ContourThrows then raise Exception.Create('owned contour failure');Result:=ContourSuccess;
end;
procedure Grid(Instance:TPlannerParent;const Point:TVector;var Result:TGrid);
begin Check(Instance=Parent);Inc(GridCalls);Check(GridCalls<=4);
 case GridCalls of
  1:begin Close(Point.X,NearX);Close(Point.Z,NearY);end;
  2:begin Close(Point.X,First.X);Close(Point.Z,First.Y);Close(Point.Y,0);end;
  3:begin Close(Point.X,FarX);Close(Point.Z,FarY);end;
  4:begin Close(Point.X,Target.X);Close(Point.Z,Target.Y);Close(Point.Y,0);end;
 end;
 { Explicit geometry model: equal cells, or distinct endpoint cells. }
 Result.X:=0;Result.Y:=0;if(GridPolicy<>0)and not Odd(GridCalls)then begin Result.X:=1;Result.Y:=1;end;
end;
function Intersection(var X,Y:Single;AX,AY,BX,BY,CX,CY,DX,DY:Single):Boolean;
var Endpoint,Attempt:Integer;PX,PY,EX,EY,BaseX,BaseY,OX,OY:Single;
begin Inc(IntersectionCalls);Endpoint:=(IntersectionCalls-1)div(2-Ord(HitPolicy=1));Attempt:=(IntersectionCalls-1)mod(2-Ord(HitPolicy=1));
 if Endpoint=0 then begin PX:=NearX;PY:=NearY;EX:=First.X;EY:=First.Y;end else begin PX:=FarX;PY:=FarY;EX:=Target.X;EY:=Target.Y;end;
 Close(AX,PX);Close(AY,PY);Close(BX,EX);Close(BY,EY);BaseX:=Floor(2*PX)/2;BaseY:=Floor(2*PY)/2;
 if EX>PX then OX:=0.4999 else OX:=0.0001;if EY>PY then OY:=0.4999 else OY:=0.0001;
 if Attempt=0 then begin Close(CX,BaseX);Close(CY,BaseY+OY);Close(DX,BaseX+0.5);Close(DY,BaseY+OY);end
 else begin Close(CX,BaseX+OX);Close(CY,BaseY);Close(DX,BaseX+OX);Close(DY,BaseY+0.5);end;
 Result:=(HitPolicy=1)or((HitPolicy=2)and(Attempt=1));
 if Result then begin X:=100+Endpoint*10+Attempt;Y:=200+Endpoint*10+Attempt;end;
end;
procedure Layouts;
begin Check(SizeOf(TTrackPoint)=16);Check(SizeOf(TPointLane)=8);Check(SizeOf(TTrackPoint)div SizeOf(TPointLane)=2);
 Check(SizeOf(TVector)=12);Check(SizeOf(TGrid)=8);Check(TPlanner.InstanceSize=84);
 Check(Integer(@Parent.Context)-Integer(Parent)=$54);Check(Integer(@Parent.Width)-Integer(Parent)=4);Check(Integer(@Parent.Height)-Integer(Parent)=8);end;
procedure DirectRoutes;
var N,Mask,I,EnabledCount,SameCoordinates:Integer;
begin Scenario:=Direct;
 for N:=0 to 7 do for Mask:=0 to(1 shl N)-1 do if(Mask=0)or((Mask and(1 shl(N-1)))<>0)then
 for SameCoordinates:=0 to 1 do begin
  Reset;SetLength(A,N);EnabledCount:=0;
  for I:=0 to N-1 do begin
   if SameCoordinates=0 then RecordPoint(A[I],I,I*3,I*2,(Mask and(1 shl I))<>0)
   else RecordPoint(A[I],I,1,1,(Mask and(1 shl I))<>0);
   if A[I].Enabled then Inc(EnabledCount);
  end;
  Original:=Copy(A,0,N);Check(P.Smooth(A,23));Check(Length(A)=N);for I:=0 to N-1 do Check(CompareMem(@A[I],@Original[I],16));
  if(SameCoordinates<>0)or(EnabledCount<2)then Check(ClipCalls=0)else Check(ClipCalls=EnabledCount-1);
  Check(ContourCalls=0);Check(ClearCalls=0);Check(MinimumCalls=0);Check(WalkCalls=0);Check(GridCalls=0);
  SetLength(A,0);SetLength(Original,0);
 end;
end;
procedure BypassRoute(CaseValue,GapCount,Inserted,CellPolicy,IntersectionPolicy:Integer;Success:Boolean);
var I,ExpectedClip,BaseClip,Remaining:Integer;Expected:TTrackPoints;ExpectedResult:Boolean;
begin
 Scenario:=CaseValue;Reset;ContourSize:=Inserted;GridPolicy:=CellPolicy;HitPolicy:=IntersectionPolicy;ContourSuccess:=Success;
 if Scenario=AdvanceBlocked then begin
  SetLength(A,4);RecordPoint(A[0],0,0,0,True);RecordPoint(A[1],1,3,0,True);RecordPoint(A[2],2,6,0,True);RecordPoint(A[3],3,10,0,True);Target:=A[2];
 end else begin
  SetLength(A,GapCount+2);for I:=0 to High(A)do RecordPoint(A[I],I,I*2,I*3,False);
  RecordPoint(A[0],0,0,0,True);RecordPoint(A[High(A)],High(A),10,0,True);Target:=A[High(A)];
 end;
 First:=A[0];Original:=Copy(A,0,Length(A));ExpectedResult:=P.Smooth(A,23);Check(ExpectedResult=Success);Check(ContourCalls=1);Check(ClearCalls=1);
 if Scenario=ZeroDirection then begin Check(MinimumCalls=0);BaseClip:=1;end else begin Check(MinimumCalls=1);Close(LastMinimumCap,ExpectedStepCap);BaseClip:=2;end;
 if Scenario=AdvanceBlocked then begin BaseClip:=3;Check(WalkCalls=3);Remaining:=2;end
 else begin Remaining:=1;if Scenario=CandidateEqual then Check(WalkCalls=3)else Check(WalkCalls=2);end;
 Check(Length(Generated)=Inserted);
 if Inserted>2 then begin
  Check(GridCalls=4);
  if CellPolicy=0 then begin Generated[0].X:=First.X;Generated[0].Y:=First.Y;Generated[Inserted-1].X:=Target.X;Generated[Inserted-1].Y:=Target.Y;Check(IntersectionCalls=0);end
  else begin
   if HitPolicy=1 then begin Generated[0].X:=100;Generated[0].Y:=200;Generated[Inserted-1].X:=110;Generated[Inserted-1].Y:=210;Check(IntersectionCalls=2);end
   else if HitPolicy=2 then begin Generated[0].X:=101;Generated[0].Y:=201;Generated[Inserted-1].X:=111;Generated[Inserted-1].Y:=211;Check(IntersectionCalls=4);end
   else Check(IntersectionCalls=4);
  end;
 end else begin Check(GridCalls=0);Check(IntersectionCalls=0);end;
 SetLength(Expected,1+Inserted+Remaining);Expected[0]:=First;for I:=0 to Inserted-1 do Expected[I+1]:=Generated[I];Expected[Inserted+1]:=Target;
 if Remaining=2then Expected[Inserted+2]:=Original[3];Check(Length(A)=Length(Expected));
 for I:=0 to High(A)do Check(CompareMem(@A[I],@Expected[I],16));
 ExpectedClip:=BaseClip+Remaining-1;
 if(Inserted>0)and((Generated[Inserted-1].X<>Target.X)or(Generated[Inserted-1].Y<>Target.Y))then Inc(ExpectedClip);
 Check(ClipCalls=ExpectedClip);
 if Inserted>0 then begin Check(Observer<>nil);Check(PInteger(Integer(Pointer(Observer))-8)^=1);end else Check(Observer=nil);
 SetLength(A,0);SetLength(Original,0);SetLength(Expected,0);SetLength(Generated,0);SetLength(Observer,0);
end;
procedure ClearCases;
var I,Kind:Integer;
begin for Kind:=ClearBlocked to ClearRecut do begin
 Scenario:=Kind;Reset;SetLength(A,2);RecordPoint(A[0],0,0,0,True);RecordPoint(A[1],1,10,0,True);First:=A[0];Target:=A[1];Original:=Copy(A,0,2);
 Check(P.Smooth(A,23));Check(Length(A)=2);for I:=0 to 1 do Check(CompareMem(@A[I],@Original[I],16));Check(ClearCalls=1);Check(WalkCalls=1);Check(ContourCalls=0);Check(MinimumCalls=0);
 if Kind=ClearBlocked then Check(ClipCalls=1)else Check(ClipCalls=2);SetLength(A,0);SetLength(Original,0);
 end;end;
procedure Failures;
var I:Integer;Raised:Boolean;
begin
 Scenario:=ContourThrows;Reset;ContourSize:=2;ContourSuccess:=True;SetLength(A,3);RecordPoint(A[0],0,0,0,True);RecordPoint(A[1],1,8,2,False);RecordPoint(A[2],2,10,0,True);First:=A[0];Target:=A[2];Original:=Copy(A,0,3);Raised:=False;
 try P.Smooth(A,23);except on E:Exception do begin Check(E.Message='owned contour failure');Raised:=True;end;end;
 Check(Raised);Check(Length(A)=3);for I:=0 to 2 do Check(CompareMem(@A[I],@Original[I],16));Check(Observer<>nil);Check(PInteger(Integer(Pointer(Observer))-8)^=1);
 SetLength(Observer,0);SetLength(Generated,0);SetLength(A,2);RecordPoint(A[0],0,0,0,True);RecordPoint(A[1],1,10,0,True);
 Scenario:=Direct;SmoothingModels:=False;Raised:=False;try P.Smooth(A,23);except on E:Exception do begin Check(E.Message='Retained native smoothing service');Raised:=True;end;end;Check(Raised);SmoothingModels:=True;SetLength(A,0);SetLength(Original,0);
end;
var G,N,Policy,Hit,Success:Integer;
begin
 SetExceptionMask([exInvalidOp,exDenormalized,exZeroDivide,exOverflow,exUnderflow,exPrecision]);
 SmoothingModels:=True;StorageModels:=True;SmoothingClip:=Clip;SmoothingClear:=Clear;SmoothingContour:=Contour;SmoothingGrid:=Grid;SmoothingIntersect:=Intersection;StorageHook:=Walk;
 P:=TPlanner.Create;Parent:=TPlannerParent.Create;Context:=TObject.Create;
 try Parent.Width:=15;Parent.Height:=17;Parent.Context:=Context;P.Parent:=TParent(Parent);Layouts;DirectRoutes;ClearCases;
  for G:=0 to 4 do for N:=0 to 5 do for Policy:=0 to 1 do for Hit:=0 to 2 do for Success:=0 to 1 do BypassRoute(Bypass,G,N,Policy,Hit,Boolean(Success));
  BypassRoute(ZeroDirection,1,2,0,0,True);BypassRoute(CandidateEqual,2,2,0,0,True);
  for N:=0 to 4 do BypassRoute(AdvanceBlocked,0,N,1,2,True);
  Failures;WriteLn('checks ',Checks,' models ',SmoothingModelCalls+StorageModelCalls);
 finally SetLength(A,0);SetLength(Original,0);SetLength(Generated,0);SetLength(Observer,0);Context.Free;Parent.Free;P.Free;end;
end.
