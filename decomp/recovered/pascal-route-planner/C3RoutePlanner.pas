unit C3RoutePlanner;
interface
uses SysUtils,Math,C3TopologyStorage;
type
 TVector=record X,Y,Z:Single;end;
 TGrid=packed record X,Y:Integer;end;
 TContext=class
 function CellBlocked(X,Y:Integer):Boolean;
 function Snap(const Source:TVector;var Target:TVector;Mask:Integer):Boolean;
 end;
 TParentPrefix=record VMT:Pointer;Width,Height:Integer;Gap00C:array[0..71]of Byte;Context:TContext;end;PParentPrefix=^TParentPrefix;
 TPlannerParent=class Width,Height:Integer;Gap00C:array[0..71]of Byte;Context:TContext;end;
 TGraphic=class Gap004:array[0..23]of Byte;Position:TVector;function GetPosition:TVector;end;
 TMovement=class Gap004:array[0..11]of Byte;Position:TVector;ExplicitPosition:Boolean;
 procedure SetPosition(const Point:TVector);procedure SetExplicitPosition(Value:Boolean);
 end;
 TMovingWorkerView=class Gap004:array[0..63]of Byte;Graphic:TGraphic;Gap048:array[0..131]of Byte;Movement:TMovement;end;
 TObjectList=class Gap004:array[0..7]of Byte;FCount:Integer;function Get(Index:Integer):TMovingWorkerView;property Count:Integer read FCount;property Items[Index:Integer]:TMovingWorkerView read Get;default;end;
 TPlanner=class(TTopology)
 function Clip(AMode:Integer;X0,Y0,X1,Y1:Single;var AX,AY,BX,BY:Single):Boolean;
 procedure Plan(AMode,Context:Integer;Flags:Byte);
 procedure PlanDefault;
 procedure RelocateObjects(AMode:Integer);
 { Compiler/CPU host only. Its two nested bodies alone are installed. }
 procedure HelperHost(var Points:TTrackPoints;AMode:Integer;var Index:Integer;var Point:TVector);
 end;
 TCellQuery=function(Context:TContext;X,Y:Integer):Boolean;
 TSnapQuery=function(Context:TContext;const Source:TVector;var Target:TVector;Mask:Integer):Boolean;
 TClipQuery=function(Instance:TPlanner;Mode:Integer;X0,Y0,X1,Y1:Single;var AX,AY,BX,BY:Single):Boolean;
 TGridQuery=procedure(Instance:Pointer;const Point:TVector;var Grid:TGrid);
 TListQuery=function(Instance:TObjectList;Index:Integer):TMovingWorkerView;
 TPlanQuery=procedure(Instance:TPlanner;Mode,Context:Integer;Flags:Byte);
var RouteModels:Boolean=False;RouteModelCalls:Integer;
 RouteCell:TCellQuery;RouteSnap:TSnapQuery;RouteClip:TClipQuery;
 RouteGrid:TGridQuery;RouteList:TListQuery;RoutePlan:TPlanQuery;
procedure ParentWorldToGrid(Instance:Integer;const Point:TVector;var Grid:TGrid);
function MakeVector(X,Y,Z:Single):TVector;
function VectorLength(const A:TVector):Single;
function IsNaNValue(Value:Single):Boolean;
function PlanarDistance(const A,B:TVector):Single;
implementation
procedure Gate;begin if not RouteModels then raise Exception.Create('Retained native route service');Inc(RouteModelCalls);end;
function TContext.CellBlocked(X,Y:Integer):Boolean;begin Gate;if not Assigned(RouteCell)then raise Exception.Create('Missing cell callback');Result:=RouteCell(Self,X,Y);end;
function TContext.Snap(const Source:TVector;var Target:TVector;Mask:Integer):Boolean;begin Gate;if not Assigned(RouteSnap)then raise Exception.Create('Missing snap callback');Result:=RouteSnap(Self,Source,Target,Mask);end;
function TGraphic.GetPosition:TVector;begin Gate;Result:=Position;end;
procedure TMovement.SetPosition(const Point:TVector);begin Gate;Position:=Point;end;
procedure TMovement.SetExplicitPosition(Value:Boolean);begin Gate;ExplicitPosition:=Value;end;
function TObjectList.Get(Index:Integer):TMovingWorkerView;begin Gate;if not Assigned(RouteList)then raise Exception.Create('Missing list callback');Result:=RouteList(Self,Index);end;
procedure ParentWorldToGrid(Instance:Integer;const Point:TVector;var Grid:TGrid);begin Gate;if not Assigned(RouteGrid)then raise Exception.Create('Missing grid callback');RouteGrid(Pointer(Instance),Point,Grid);end;
function MakeVector(X,Y,Z:Single):TVector;begin Result.X:=X;Result.Y:=Y;Result.Z:=Z;end;
function VectorLength(const A:TVector):Single;begin Result:=Sqrt(Sqr(A.X)+Sqr(A.Y)+Sqr(A.Z));end;
function IsNaNValue(Value:Single):Boolean;begin Result:=((PLongWord(@Value)^and $7F800000)=$7F800000)and((PLongWord(@Value)^and $7FFFFF)<>0);end;
function PlanarDistance(const A,B:TVector):Single;begin Result:=Sqrt(Sqr(A.X-B.X)+Sqr(A.Z-B.Z));end;
function TPlanner.Clip(AMode:Integer;X0,Y0,X1,Y1:Single;var AX,AY,BX,BY:Single):Boolean;begin Gate;if not Assigned(RouteClip)then raise Exception.Create('Missing clip callback');Result:=RouteClip(Self,AMode,X0,Y0,X1,Y1,AX,AY,BX,BY);end;
procedure TPlanner.Plan(AMode,Context:Integer;Flags:Byte);begin Gate;if not Assigned(RoutePlan)then raise Exception.Create('Missing plan callback');RoutePlan(Self,AMode,Context,Flags);end;
procedure TPlanner.PlanDefault;begin Plan(OtherIndex,OtherValue,6);end;
procedure TPlanner.RelocateObjects(AMode:Integer);
{ Cursor is one native word: borrowed parent address before the search, then
  a zone index inside the for loop. Prefix casts never own or allocate a parent. }
var Worker:TMovingWorkerView;I,Nearest,Cursor:Integer;Distance,BestDistance,AX,AY,BX,BY:Single;Grid:TGrid;Found:Boolean;Point,Target:TVector;
begin for I:=0 to Pred(TObjectList(WorkA).Count)do begin Worker:=TMovingWorkerView(TObjectList(WorkA)[I]);
with Worker.Movement do if ExplicitPosition then Point:=Position else Point:=Worker.Graphic.GetPosition;
if not IsNaNValue(VectorLength(Point))then begin Cursor:=Integer(Parent);ParentWorldToGrid(Cursor,Point,Grid);
if not PParentPrefix(Cursor)^.Context.CellBlocked(Grid.X,Grid.Y)then begin Found:=False;
if TPlannerParent(Cursor).Context.Snap(Point,Target,MaskMode)then Found:=True else begin BestDistance:=MaxInt;Nearest:=-1;
for Cursor:=0 to High(Zones)do begin Distance:=PlanarDistance(Point,MakeVector(Zones[Cursor].CenterX,0,Zones[Cursor].CenterY));if Distance<BestDistance then begin BestDistance:=Distance;Nearest:=Cursor;Found:=True;end;end;
if Found then begin Clip(AMode,Point.X,Point.Z,Zones[Nearest].CenterX,Zones[Nearest].CenterY,AX,AY,BX,BY);Target:=MakeVector(BX,0,BY);end;end;
if Found then begin with Worker.Movement do SetPosition(Target);Worker.Movement.SetExplicitPosition(True);end;end;end;end;end;
procedure TPlanner.HelperHost(var Points:TTrackPoints;AMode:Integer;var Index:Integer;var Point:TVector);
var ScratchX,ScratchY:Single;N:Integer;
 function NextEnabled(Index:Integer):Integer;
 var K:Integer;
 begin Result:=-1;for K:=Index+1 to High(Points)do if Points[K].Enabled then begin Result:=K;Exit;end;end;
 procedure Advance(var APoints:TTrackPoints;var Index:Integer;var Point:TVector);
 var Following,K,IX,IY:Integer;EX,EY,PX,PY:Single;Original:Integer;BlockedHere:Boolean;
 begin Original:=Index;
 IX:=Floor(2*Point.X+TPlannerParent(Parent).Width/2);IY:=Floor(2*Point.Z+TPlannerParent(Parent).Height/2);BlockedHere:=Blocked(IX,IY);
 while BlockedHere and(Index<High(APoints)-1)do begin
 Following:=NextEnabled(Index);if Following<0 then Break;Index:=Following;
 PX:=APoints[Index].X;PY:=APoints[Index].Y;
 Following:=NextEnabled(Index);if Following<0 then Break;
 EX:=APoints[Following].X;EY:=APoints[Following].Y;Clip(AMode,PX,PY,EX,EY,ScratchX,ScratchY,Point.X,Point.Z);
 IX:=Floor(2*Point.X+TPlannerParent(Parent).Width/2);IY:=Floor(2*Point.Z+TPlannerParent(Parent).Height/2);BlockedHere:=Blocked(IX,IY);
 end;
 if not BlockedHere and(Index>Original)then begin N:=High(APoints);
 for K:=Original+1 to N-(Index-Original)do APoints[K]:=APoints[K+Index-Original];
 SetLength(APoints,N+1-(Index-Original));Index:=Original;end;
 end;
begin Advance(Points,Index,Point);end;
end.
