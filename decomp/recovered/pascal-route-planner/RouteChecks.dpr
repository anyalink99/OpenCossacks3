program RouteChecks;
{$APPTYPE CONSOLE}
uses SysUtils,Math,C3TopologyStorage,C3RoutePlanner;
const ExpectedPlanFlags=6;
var P:TPlanner;ParentView:TPlannerParent;Ctx:TContext;List:TObjectList;
 Worker:TMovingWorkerView;Checks,ClipCalls,StopAfter,QueryCalls,SnapCalls,PlanCalls:Integer;
 UseSnap,CellClear,InHelpers:Boolean;ExpectedPoint,Snapped:TVector;
procedure Check(Value:Boolean);begin Inc(Checks);if not Value then raise Exception.CreateFmt('Check %d',[Checks]);end;
function Same(const A,B:TVector):Boolean;begin Result:=(A.X=B.X)and(A.Y=B.Y)and(A.Z=B.Z);end;
function Cell(C:TContext;X,Y:Integer):Boolean;
begin Check(C=Ctx);Check(X=Floor(2*ExpectedPoint.X)+ParentView.Width div 2);Check(Y=Floor(2*ExpectedPoint.Z)+ParentView.Height div 2);Inc(QueryCalls);Result:=CellClear;end;
function Snap(C:TContext;const Source:TVector;var Target:TVector;Mask:Integer):Boolean;
begin Check(C=Ctx);Check(Same(Source,ExpectedPoint));Check(Mask=17);Inc(SnapCalls);Target:=Snapped;Result:=UseSnap;end;
procedure Grid(Instance:Pointer;const Point:TVector;var G:TGrid);
begin Check(Instance=ParentView);Check(Same(Point,ExpectedPoint));G.X:=Floor(2*Point.X)+ParentView.Width div 2;G.Y:=Floor(2*Point.Z)+ParentView.Height div 2;end;
function Item(Instance:TObjectList;Index:Integer):TMovingWorkerView;
begin Check(Instance=List);Check(Index=0);Result:=Worker;end;
procedure Plan(Instance:TPlanner;Mode,Context:Integer;Flags:Byte);
begin Check(Instance=P);Check(Mode=31);Check(Context=-9);Check(Flags=ExpectedPlanFlags);Inc(PlanCalls);end;
function Clip(Instance:TPlanner;Mode:Integer;X0,Y0,X1,Y1:Single;var AX,AY,BX,BY:Single):Boolean;
begin Check(Instance=P);Check(Mode=23);
 if not InHelpers then begin Check(X0=ExpectedPoint.X);Check(Y0=ExpectedPoint.Z);Check(X1=ExpectedPoint.X-1);Check(Y1=ExpectedPoint.Z);end;
 Inc(ClipCalls);AX:=-100;AY:=-200;BX:=ClipCalls;BY:=ClipCalls+3;Result:=False;end;
function Walk(Operation:TStorageOperation;Instance,A,B,C,D:Pointer):Pointer;
begin Check(Operation=soWalkable);Check(Instance=Ctx);Check(Integer(A)=Floor(2*ClipCalls+ParentView.Width/2));
 if ClipCalls=0 then Check(Integer(B)=Floor(ParentView.Height/2))else Check(Integer(B)=Floor(2*(ClipCalls+3)+ParentView.Height/2));
 Result:=Pointer(Ord(ClipCalls>=StopAfter));end;
procedure Layouts;
begin Check(SizeOf(TVector)=12);Check(SizeOf(TGrid)=8);Check(SizeOf(TTrackPoint)=16);
 Check(TTopology.InstanceSize=84);Check(TPlanner.InstanceSize=84);
 Check(Integer(@ParentView.Context)-Integer(ParentView)=$54);
 Check(Integer(@Worker.Graphic)-Integer(Worker)=$44);Check(Integer(@Worker.Movement)-Integer(Worker)=$CC);
 Check(Integer(@Worker.Graphic.Position)-Integer(Worker.Graphic)=$1C);
 Check(Integer(@Worker.Movement.Position)-Integer(Worker.Movement)=$10);
 Check(Integer(@Worker.Movement.ExplicitPosition)-Integer(Worker.Movement)=$1C);
 Check(Integer(@List.FCount)-Integer(List)=$0C);
end;
procedure Relocations;
var E,C,S,Z,I:Integer;Original:TVector;Zone:TZone;
begin
 P.WorkA:=List;P.MaskMode:=17;Snapped:=MakeVector(9,8,7);
 for E:=0 to 1 do for C:=0 to 1 do for S:=0 to 1 do for Z:=0 to 2 do begin
  Worker.Graphic.Position:=MakeVector(1,2,3);Worker.Movement.Position:=MakeVector(4,5,6);
  Worker.Movement.ExplicitPosition:=Boolean(E);if E=0 then ExpectedPoint:=Worker.Graphic.Position else ExpectedPoint:=Worker.Movement.Position;
  Original:=Worker.Movement.Position;CellClear:=Boolean(C);UseSnap:=Boolean(S);QueryCalls:=0;SnapCalls:=0;ClipCalls:=0;
  SetLength(P.Zones,Z);for I:=0 to Z-1 do begin Zone:=TZone.Create(nil);Zone.CenterX:=ExpectedPoint.X-1+2*I;Zone.CenterY:=ExpectedPoint.Z;P.Zones[I]:=Zone;end;
  P.RelocateObjects(23);Check(QueryCalls=1);
  if C=1 then begin Check(SnapCalls=0);Check(Same(Worker.Movement.Position,Original));Check(Worker.Movement.ExplicitPosition=Boolean(E));end
  else begin Check(SnapCalls=1);if S=1 then begin Check(ClipCalls=0);Check(Same(Worker.Movement.Position,Snapped));Check(Worker.Movement.ExplicitPosition);end
   else if Z>0 then begin Check(ClipCalls=1);Check(Same(Worker.Movement.Position,MakeVector(1,0,4)));Check(Worker.Movement.ExplicitPosition);end
   else begin Check(ClipCalls=0);Check(Same(Worker.Movement.Position,Original));Check(Worker.Movement.ExplicitPosition=Boolean(E));end;end;
  for I:=0 to Z-1 do P.Zones[I].Free;SetLength(P.Zones,0);
 end;
 { Zero length is valid; NaN alone is skipped. }
 Worker.Graphic.Position:=MakeVector(0,0,0);ExpectedPoint:=Worker.Graphic.Position;Worker.Movement.ExplicitPosition:=False;CellClear:=True;QueryCalls:=0;P.RelocateObjects(23);Check(QueryCalls=1);
 PLongWord(@Worker.Graphic.Position.X)^:=$7FC00000;QueryCalls:=0;P.RelocateObjects(23);Check(QueryCalls=0);
 List.FCount:=0;P.RelocateObjects(23);Check(QueryCalls=0);List.FCount:=1;
end;
procedure Helpers;
var A,Original:TTrackPoints;N,Mask,Start,Stop,I,J,Next,Calls,ExpectedIndex,ExpectedLength:Integer;Point:TVector;BlockedNow:Boolean;
begin InHelpers:=True;
 for N:=1 to 7 do for Mask:=0 to(1 shl N)-1 do for Start:=0 to N-1 do for Stop:=0 to 3 do begin
  SetLength(A,N);for I:=0 to N-1 do begin FillChar(A[I],16,I+1);A[I].X:=I+10;A[I].Y:=I+20;A[I].Enabled:=(Mask and(1 shl I))<>0;end;
  Original:=Copy(A,0,N);ExpectedIndex:=Start;Calls:=0;BlockedNow:=Calls<Stop;
  while BlockedNow and(ExpectedIndex<N-2)do begin
   Next:=-1;for J:=ExpectedIndex+1 to N-1 do if Original[J].Enabled then begin Next:=J;Break;end;
   if Next<0 then Break;ExpectedIndex:=Next;
   Next:=-1;for J:=ExpectedIndex+1 to N-1 do if Original[J].Enabled then begin Next:=J;Break;end;
   if Next<0 then Break;Inc(Calls);BlockedNow:=Calls<Stop;
  end;
  ExpectedLength:=N;if not BlockedNow and(ExpectedIndex>Start)then begin ExpectedLength:=N-(ExpectedIndex-Start);for J:=Start+1 to ExpectedLength-1 do Original[J]:=Original[J+ExpectedIndex-Start];ExpectedIndex:=Start;end;
  I:=Start;Point:=MakeVector(0,99,0);ClipCalls:=0;StopAfter:=Stop;P.HelperHost(A,23,I,Point);
  Check(I=ExpectedIndex);Check(Length(A)=ExpectedLength);Check(ClipCalls=Calls);Check(Point.Y=99);
  if Calls=0 then begin Check(Point.X=0);Check(Point.Z=0);end else begin Check(Point.X=Calls);Check(Point.Z=Calls+3);end;
  for J:=0 to High(A)do Check(CompareMem(@A[J],@Original[J],16));
  SetLength(A,0);SetLength(Original,0);
 end;
end;
begin
 SetExceptionMask([exInvalidOp,exDenormalized,exZeroDivide,exOverflow,exUnderflow,exPrecision]);
 RouteModels:=True;StorageModels:=True;StorageHook:=Walk;
 RouteCell:=Cell;RouteSnap:=Snap;RouteGrid:=Grid;RouteList:=Item;RouteClip:=Clip;RoutePlan:=Plan;
 { These are synthetic fixture instances. Native prefixes grant no allocation rights. }
 P:=TPlanner.Create;ParentView:=TPlannerParent.Create;Ctx:=TContext.Create;List:=TObjectList.Create;Worker:=TMovingWorkerView.Create;
 Worker.Graphic:=TGraphic.Create;Worker.Movement:=TMovement.Create;
 try
  ParentView.Width:=15;ParentView.Height:=17;ParentView.Context:=Ctx;P.Parent:=TParent(ParentView);List.FCount:=1;
  Layouts;P.OtherIndex:=31;P.OtherValue:=-9;P.PlanDefault;Check(PlanCalls=1);Relocations;Helpers;
  WriteLn('checks ',Checks,' models ',RouteModelCalls+StorageModelCalls);
 finally Worker.Movement.Free;Worker.Graphic.Free;Worker.Free;List.Free;Ctx.Free;ParentView.Free;P.Free;end;
end.
