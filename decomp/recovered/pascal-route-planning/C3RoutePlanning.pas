unit C3RoutePlanning;
interface
uses SysUtils,Math,C3TopologyStorage;
type
 TVector=record X,Y,Z:Single;end;
 TGrid=packed record X,Y:Integer;end;
 TContext=class
 Gap004:array[0..15]of Byte;Current:Integer;Gap018:array[0..15]of Byte;Flags:Byte;
 function CellBlocked(X,Y:Integer):Boolean;
 function Snap(const Source:TVector;var Target:TVector;Mask:Integer):Boolean;
 end;
 TPlannerParent=class Width,Height:Integer;Gap00C:array[0..71]of Byte;Context:TContext;Gap058:array[0..11]of Byte;NeedsUpdate:Boolean;
 procedure RebuildAll;
 procedure WorldToGrid(const Point:TVector;var Grid:TGrid);
 end;
 TGraphic=class Gap004:array[0..23]of Byte;Position:TVector;end;
 TMovePoint=record Flags:Integer;Position:TVector;end;PMovePoint=^TMovePoint;
 TMovement=class Gap004:array[0..11]of Byte;Position:TVector;ExplicitPosition:Boolean;

 function GetPoint(Index:Integer):PMovePoint;function PathCount:Integer;
 procedure AppendPoint(const Point:TVector);procedure InsertPoint(Index:Integer;const Point:TVector);
 procedure DeletePoint(Index:Integer);procedure ClearPath;procedure SetPathState(Value:Integer);
 end;
 TMovingWorkerView=class Gap004:array[0..7]of Byte;Status:Integer;Gap010:array[0..51]of Byte;
 Graphic:TGraphic;Gap048:array[0..111]of Byte;Target:TVector;Gap0C4:array[0..7]of Byte;Movement:TMovement;
 procedure SetTarget(const Point:TVector);function Category:Byte;end;
 TZoneGroup=class Gap004:array[0..23]of Byte;AssignedCount,FirstAssigned:Integer;Gap024:array[0..7]of Byte;Flag02C,Flag02D:Boolean;end;
 TZoneGroups=array of TZoneGroup;
 TDistributionSettings=record Gap000:array[0..19]of Byte;Distribution:Byte;end;PDistributionSettings=^TDistributionSettings;
 TPlannerGame=record Gap000:array[0..91]of Byte;Settings:PDistributionSettings;end;PPlannerGame=^TPlannerGame;PPPlannerGame=^PPlannerGame;
 TObjectList=class Gap004:array[0..7]of Byte;FCount:Integer;function Get(Index:Integer):TMovingWorkerView;procedure Exchange(A,B:Integer);property Count:Integer read FCount;property Items[Index:Integer]:TMovingWorkerView read Get;default;end;
 TPlanner=class(TTopology)
 function Clip(AMode:Integer;X0,Y0,X1,Y1:Single;var AX,AY,BX,BY:Single):Boolean;
 function Smooth(var Points:TTrackPoints;AMode:Integer):Boolean;
 function NativeContext:TContext;
 function CanConnect(AMode:Integer;X0,Y0,X1,Y1:Single):Boolean;
 function HopSearch(Start:Integer;ExpandPortals:Boolean):Boolean;
 procedure Simplify(var Points:TTrackPoints);
 procedure FilterVisible(var Points:TTrackPoints;AMode:Integer;Compact:Boolean);
 procedure BuildAlternative(X,Y,Zone:Integer;var Points:TTrackPoints);
 procedure ClearRoutes;
 procedure Plan(AMode,Context:Integer;Flags:Byte);
 procedure RelocateObjects(AMode:Integer);
 end;
function MakeVector(X,Y,Z:Single):TVector;
function PlanarDistance(const A,B:TVector):Single;
var PlannerGame:PPPlannerGame;
function NativeRound(Value:Single):Integer;
function FloorValue(Value:Single):Integer;
function RandomValue:Extended;
function AddVector(const A,B:TVector):TVector;
function VectorDistance(const A,B:TVector):Single;
type
 TPlanningOperation=(poCell,poSnap,poGrid,poRebuild,poGet,poExchange,poTarget,poCategory,
 poPoint,poCount,poAppend,poInsert,poDelete,poClearPath,poState,poContext,poConnect,
 poHop,poSimplify,poFilter,poAlternative,poClearRoutes,poRelocate,poSmooth,poClip,poRandom);
 TPlanningHook=function(Operation:TPlanningOperation;Instance,A,B,C,D:Pointer):Pointer;
 TConnectInput=record Mode:Integer;X0,Y0,X1,Y1:Single;end;
 TClipInput=record Query:TConnectInput;AX,AY,BX,BY:PSingle;end;
var PlanningModels:Boolean=False;PlanningModelCalls:Integer;PlanningHook:TPlanningHook;
implementation
const RouteEpsilon=0.000001;
procedure Boundary;begin raise Exception.Create('Retained native route service');end;
procedure Gate(Operation:TPlanningOperation;Instance:Pointer);
begin if not PlanningModels then Boundary;Inc(PlanningModelCalls);end;
function Model(Operation:TPlanningOperation;Instance,A,B,C,D:Pointer):Pointer;
begin Gate(Operation,Instance);if not Assigned(PlanningHook)then Boundary;Result:=PlanningHook(Operation,Instance,A,B,C,D);end;

function TContext.CellBlocked(X,Y:Integer):Boolean;begin Result:=Boolean(Model(poCell,Self,Pointer(X),Pointer(Y),nil,nil));end;
function TContext.Snap(const Source:TVector;var Target:TVector;Mask:Integer):Boolean;begin Result:=Boolean(Model(poSnap,Self,@Source,@Target,Pointer(Mask),nil));end;
procedure TPlannerParent.WorldToGrid(const Point:TVector;var Grid:TGrid);begin Model(poGrid,Self,@Point,@Grid,nil,nil);end;
function TObjectList.Get(Index:Integer):TMovingWorkerView;begin Result:=TMovingWorkerView(Model(poGet,Self,Pointer(Index),nil,nil,nil));end;
function MakeVector(X,Y,Z:Single):TVector;begin Result.X:=X;Result.Y:=Y;Result.Z:=Z;end;
function PlanarDistance(const A,B:TVector):Single;begin Result:=Sqrt(Sqr(A.X-B.X)+Sqr(A.Z-B.Z));end;
function TPlanner.Clip(AMode:Integer;X0,Y0,X1,Y1:Single;var AX,AY,BX,BY:Single):Boolean;
var Q:TClipInput;begin Q.Query.Mode:=AMode;Q.Query.X0:=X0;Q.Query.Y0:=Y0;Q.Query.X1:=X1;Q.Query.Y1:=Y1;Q.AX:=@AX;Q.AY:=@AY;Q.BX:=@BX;Q.BY:=@BY;Result:=Boolean(Model(poClip,Self,@Q,nil,nil,nil));end;
procedure TPlannerParent.RebuildAll;begin Model(poRebuild,Self,nil,nil,nil,nil);end;
procedure TObjectList.Exchange(A,B:Integer);begin Model(poExchange,Self,Pointer(A),Pointer(B),nil,nil);end;
procedure TMovingWorkerView.SetTarget(const Point:TVector);begin Model(poTarget,Self,@Point,nil,nil,nil);end;
function TMovingWorkerView.Category:Byte;begin Result:=Byte(Model(poCategory,Self,nil,nil,nil,nil));end;
function TMovement.GetPoint(Index:Integer):PMovePoint;begin Result:=PMovePoint(Model(poPoint,Self,Pointer(Index),nil,nil,nil));end;
function TMovement.PathCount:Integer;begin Result:=Integer(Model(poCount,Self,nil,nil,nil,nil));end;
procedure TMovement.AppendPoint(const Point:TVector);begin Model(poAppend,Self,@Point,nil,nil,nil);end;
procedure TMovement.InsertPoint(Index:Integer;const Point:TVector);begin Model(poInsert,Self,Pointer(Index),@Point,nil,nil);end;
procedure TMovement.DeletePoint(Index:Integer);begin Model(poDelete,Self,Pointer(Index),nil,nil,nil);end;
procedure TMovement.ClearPath;begin Model(poClearPath,Self,nil,nil,nil,nil);end;
procedure TMovement.SetPathState(Value:Integer);begin Model(poState,Self,Pointer(Value),nil,nil,nil);end;
function TPlanner.NativeContext:TContext;begin Result:=TContext(Model(poContext,Self,nil,nil,nil,nil));end;
function TPlanner.CanConnect(AMode:Integer;X0,Y0,X1,Y1:Single):Boolean;
var Q:TConnectInput;begin Q.Mode:=AMode;Q.X0:=X0;Q.Y0:=Y0;Q.X1:=X1;Q.Y1:=Y1;Result:=Boolean(Model(poConnect,Self,@Q,nil,nil,nil));end;
function TPlanner.HopSearch(Start:Integer;ExpandPortals:Boolean):Boolean;begin Result:=Boolean(Model(poHop,Self,Pointer(Start),Pointer(ExpandPortals),nil,nil));end;
procedure TPlanner.Simplify(var Points:TTrackPoints);begin Model(poSimplify,Self,@Points,nil,nil,nil);end;
procedure TPlanner.FilterVisible(var Points:TTrackPoints;AMode:Integer;Compact:Boolean);begin Model(poFilter,Self,@Points,Pointer(AMode),Pointer(Compact),nil);end;
procedure TPlanner.BuildAlternative(X,Y,Zone:Integer;var Points:TTrackPoints);begin Model(poAlternative,Self,Pointer(X),Pointer(Y),Pointer(Zone),@Points);end;
procedure TPlanner.ClearRoutes;begin Model(poClearRoutes,Self,nil,nil,nil,nil);end;
function NativeRound(Value:Single):Integer;begin Result:=System.Round(Value);end;
function FloorValue(Value:Single):Integer;begin Result:=Floor(Value);end;
function RandomValue:Extended;
var Bits:record case Boolean of False:(Word:LongWord);True:(Value:Single);end;
begin Bits.Word:=LongWord(Model(poRandom,nil,nil,nil,nil,nil));Result:=Bits.Value;end;
function AddVector(const A,B:TVector):TVector;begin Result.X:=A.X+B.X;Result.Y:=A.Y+B.Y;Result.Z:=A.Z+B.Z;end;
function VectorDistance(const A,B:TVector):Single;begin Result:=Sqrt(Sqr(A.X-B.X)+Sqr(A.Y-B.Y)+Sqr(A.Z-B.Z));end;
procedure TPlanner.Plan(AMode,Context:Integer;Flags:Byte);
var I,J,SegmentIndex,X,Y,First,AfterGroup,AltEnd,AX,AY,StartZone,GroupZone:Integer;
 { Native EBP-$34 is a reserved, unreferenced private frame word. }
 NativeZoneFrame:array[0..3]of Byte;
 CurrentZone,HeadLimit,TailLimit,SavedContext,RouteHigh,SearchPoint,LastPathCount,Anchor,Total,Count:Integer;
 SX,SY,EX,EY:Single;
 { Four unreferenced native frame bytes immediately below endpoint scalars.
   This preserves the observed private frame reservation; no semantic field or
   dummy executable operation is inferred from those bytes. }
 NativeEndpointScratch:array[0..3]of Byte;
 AnyTarget,UnusedFlag,UnusedTailFlag,AllowHead,AllowTail:Boolean;
 Grid:TGrid;SavedFlags,CategoryValue:Byte;
 RoutePoint,InsertedPoint,StartPoint,CurrentPoint,NearPoint,FarPoint,Point:TVector;
begin
 if TObjectList(WorkA).Count>0then begin
 SavedContext:=NativeContext.Current;SavedFlags:=NativeContext.Flags;
 NativeContext.Current:=Context;NativeContext.Flags:=Flags;
 for J:=0to TObjectList(WorkA).Count-1do TMovingWorkerView(TObjectList(WorkA)[J]).Status:=0;
 AnyTarget:=False;
 for J:=0to TObjectList(WorkA).Count-1do begin
 Point:=TMovingWorkerView(TObjectList(WorkA)[J]).Target;
 with TPlannerParent(Parent)do begin WorldToGrid(Point,Grid);
 if not Context.CellBlocked(Grid.X,Grid.Y)then begin
 if Context.Snap(TMovingWorkerView(TObjectList(WorkA)[J]).Target,Point,MaskMode)then begin
 TMovingWorkerView(TObjectList(WorkA)[J]).SetTarget(Point);AnyTarget:=True;
 end else TMovingWorkerView(TObjectList(WorkA)[J]).Status:=-1;
 end else AnyTarget:=True;
 end;end;
 if not AnyTarget then if TPlannerParent(Parent).Context.Snap(TMovingWorkerView(TObjectList(WorkA)[0]).Target,Point,-1)then begin
 Count:=NativeRound(Sqrt(PlannerGame^^.Settings^.Distribution));
 Point.X:=Floor(Count*Point.X)/Count;Point.Z:=Floor(Count*Point.Z)/Count;
 for J:=0to TObjectList(WorkA).Count-1do with TMovingWorkerView(TObjectList(WorkA)[J])do begin
 SetTarget(AddVector(Point,MakeVector(RandomValue/Count,0,RandomValue/Count)));Status:=0;
 end;end;
 First:=-1;Total:=TObjectList(WorkA).Count;
 for J:=0to Total-1do begin with TMovingWorkerView(TObjectList(WorkA)[J])do begin if Status=-1then
 for I:=First+1to First+Total do begin CategoryValue:=Category;if (CategoryValue<=0)or(TMovingWorkerView(TObjectList(WorkA)[I mod Total]).Category=CategoryValue)then
 if TMovingWorkerView(TObjectList(WorkA)[I mod Total]).Status=0then begin
 TMovingWorkerView(TObjectList(WorkA)[J]).SetTarget(TMovingWorkerView(TObjectList(WorkA)[I mod Total]).Target);
 First:=I mod Total;Break;end;end;end;end;
 RelocateObjects(AMode);
 with TPlannerParent(Parent)do if NeedsUpdate then RebuildAll;
 for J:=0to High(Zones)do with TZoneGroups(Zones)[J]do begin
 Flag02C:=False;Flag02D:=False;FirstAssigned:=0;AssignedCount:=0;end;
 { Group objects by their target zone. Negative targets advance singly. }
 First:=0;
 repeat
 with TMovingWorkerView(TObjectList(WorkA)[First])do begin SX:=Target.X;SY:=Target.Z;end;
 X:=FloorValue(2*SX)+Width div 2;Y:=FloorValue(2*SY)+Height div 2;StartZone:=GetZone(X,Y);
 if StartZone>=0then begin
 TZoneGroups(Zones)[StartZone].AssignedCount:=1;TZoneGroups(Zones)[StartZone].FirstAssigned:=First;AfterGroup:=First+1;
 for J:=First+1to TObjectList(WorkA).Count-1do begin
 with TMovingWorkerView(TObjectList(WorkA)[J])do begin SX:=Target.X;SY:=Target.Z;end;
 X:=FloorValue(2*SX)+Width div 2;Y:=FloorValue(2*SY)+Height div 2;GroupZone:=GetZone(X,Y);
 if GroupZone=StartZone then begin if J<>AfterGroup then TObjectList(WorkA).Exchange(AfterGroup,J);
 Inc(AfterGroup);Inc(TZoneGroups(Zones)[StartZone].AssignedCount);end;end;end else AfterGroup:=First+1;
 First:=AfterGroup;
 until First>TObjectList(WorkA).Count-1;
 { Within each target group, sort by the current graphical position's zone. }
 First:=0;
 repeat
 with TMovingWorkerView(TObjectList(WorkA)[First])do begin SX:=Target.X;SY:=Target.Z;end;
 X:=FloorValue(2*SX)+Width div 2;Y:=FloorValue(2*SY)+Height div 2;AfterGroup:=GetZone(X,Y);
 if AfterGroup>=0then begin
 for J:=0to TZoneGroups(Zones)[AfterGroup].AssignedCount-1do begin
 with TMovingWorkerView(TObjectList(WorkA)[First+J])do begin SX:=Graphic.Position.X;SY:=Graphic.Position.Z;end;
 X:=FloorValue(2*SX)+Width div 2;Y:=FloorValue(2*SY)+Height div 2;StartZone:=GetZone(X,Y);
 for I:=J+1to TZoneGroups(Zones)[AfterGroup].AssignedCount-1do begin
 with TMovingWorkerView(TObjectList(WorkA)[First+I])do begin SX:=Graphic.Position.X;SY:=Graphic.Position.Z;end;
 X:=FloorValue(2*SX)+Width div 2;Y:=FloorValue(2*SY)+Height div 2;GroupZone:=GetZone(X,Y);
 if GroupZone<StartZone then begin TObjectList(WorkA).Exchange(First+J,First+I);StartZone:=GroupZone;end;end;end;
 Inc(First,TZoneGroups(Zones)[AfterGroup].AssignedCount);end else Inc(First);
 until First>TObjectList(WorkA).Count-1;
 for J:=0to TObjectList(WorkA).Count-1do with TMovingWorkerView(TObjectList(WorkA)[J])do begin
 Movement.ClearPath;SX:=Target.X;SY:=Target.Z;X:=Floor(2*SX)+Width div 2;Y:=Floor(2*SY)+Height div 2;
 StartZone:=GetZone(X,Y);if StartZone>=0then Zones[StartZone].Flag02C:=True;end;
 NativeContext.Flags:=SavedFlags;
 { A target zone builds one shared route; per-object paths retain native ownership. }
 for StartZone:=0to High(Zones)do if Zones[StartZone].Flag02C then begin
 HeadLimit:=-1;TailLimit:=-1;I:=-1;
 for J:=0to High(Zones)do with Zones[J]do begin Flag02D:=False;Flag030:=False;end;
 for J:=TZoneGroups(Zones)[StartZone].FirstAssigned to TZoneGroups(Zones)[StartZone].FirstAssigned+TZoneGroups(Zones)[StartZone].AssignedCount-1do begin
 with TMovingWorkerView(TObjectList(WorkA)[J])do begin
 if not Movement.ExplicitPosition then begin SX:=Graphic.Position.X;SY:=Graphic.Position.Z;end else
 begin SX:=Movement.Position.X;SY:=Movement.Position.Z;end;end;
 X:=FloorValue(2*SX)+Width div 2;Y:=FloorValue(2*SY)+Height div 2;First:=GetZone(X,Y);
 if First>=0then Zones[First].Flag02D:=True;end;
 HopSearch(StartZone,True);
 for J:=0to High(Zones)do with Zones[J]do if Flag02D then Simplify(Route);
 for J:=TZoneGroups(Zones)[StartZone].FirstAssigned to TZoneGroups(Zones)[StartZone].FirstAssigned+TZoneGroups(Zones)[StartZone].AssignedCount-1do
 with TMovingWorkerView(TObjectList(WorkA)[J])do begin
 if not Movement.ExplicitPosition then CurrentPoint:=MakeVector(Graphic.Position.X,0,Graphic.Position.Z)else CurrentPoint:=Movement.Position;
 Point:=Target;SX:=CurrentPoint.X;SY:=CurrentPoint.Z;
 X:=Floor(2*SX)+Width div 2;Y:=Floor(2*SY)+Height div 2;CurrentZone:=GetZone(X,Y);
 if(CurrentZone>=0)and(High(Zones[CurrentZone].Route)>=0)then begin
 if(I>=0)and(I<>CurrentZone)then begin HeadLimit:=-1;TailLimit:=-1;end;
 if(((HeadLimit=-1)and(TailLimit=-1))or(TailLimit=0))and CanConnect(AMode,CurrentPoint.X,CurrentPoint.Z,Point.X,Point.Z)then begin
 Movement.AppendPoint(CurrentPoint);if PlanarDistance(CurrentPoint,Point)>RouteEpsilon then Movement.AppendPoint(Point);
 if(HeadLimit=-1)and(TailLimit=-1)then begin HeadLimit:=0;TailLimit:=0;end;
 end else begin
 with Zones[CurrentZone]do if not Flag030 then begin FilterVisible(Route,Mode,False);Smooth(Route,AMode);Flag030:=True;end;
 Movement.AppendPoint(CurrentPoint);
 for I:=0to High(Zones[CurrentZone].Route)do
 if Zones[CurrentZone].Route[I].Enabled then begin RoutePoint:=MakeVector(Zones[CurrentZone].Route[I].X,0,Zones[CurrentZone].Route[I].Y);Movement.AppendPoint(RoutePoint);end;
 Movement.AppendPoint(Point);UnusedTailFlag:=True;AllowHead:=True;AllowTail:=True;

 if UnusedTailFlag then begin
 { Trim the tail using the target group's previous visibility boundary. }
 if TailLimit<=0then begin
 for First:=Movement.PathCount-2downto 0do begin RoutePoint:=Movement.GetPoint(First)^.Position;
 if not CanConnect(AMode,Point.X,Point.Z,RoutePoint.X,RoutePoint.Z)then begin UnusedFlag:=False;Break;end;end;
 Inc(First);if TailLimit<0then TailLimit:=First;
 end else begin
 First:=Movement.PathCount-1;
 if TailLimit<Movement.PathCount then begin RoutePoint:=Movement.GetPoint(TailLimit)^.Position;
 if not CanConnect(AMode,Point.X,Point.Z,RoutePoint.X,RoutePoint.Z)then begin
 First:=Movement.PathCount-1;
 for I:=TailLimit+1to Movement.PathCount-2do begin RoutePoint:=Movement.GetPoint(I)^.Position;
 if CanConnect(AMode,RoutePoint.X,RoutePoint.Z,Point.X,Point.Z)then begin First:=I;Break;end;end;
 end else begin First:=1;
 for I:=TailLimit-1downto 1do begin RoutePoint:=Movement.GetPoint(I)^.Position;
 if not CanConnect(AMode,RoutePoint.X,RoutePoint.Z,Point.X,Point.Z)then begin First:=I+1;Break;end;end;
 end;end;end;
 if First<Movement.PathCount-1then begin
 for I:=Movement.PathCount-2downto First+1do Movement.DeletePoint(I);
 end else if AllowTail then begin
 RouteHigh:=High(Zones[CurrentZone].Route);LastPathCount:=Movement.PathCount;First:=-1;Anchor:=-1;
 if LastPathCount>2then begin
 RoutePoint:=Movement.GetPoint(LastPathCount-3)^.Position;
 AX:=FloorValue(2*RoutePoint.X)+Width div 2;AY:=FloorValue(2*RoutePoint.Z)+Height div 2;
 if GetZone(AX,AY)<>StartZone then begin Anchor:=LastPathCount-3;
 for I:=High(Zones[CurrentZone].Route)-1downto 0do
 if Zones[CurrentZone].Route[I].Enabled and(Zones[CurrentZone].Route[I].X=RoutePoint.X)and(Zones[CurrentZone].Route[I].Y=RoutePoint.Z)then begin First:=I;Break;end;
 SearchPoint:=-1;
 for I:=RouteHigh-2downto First do begin
 RoutePoint:=MakeVector(Zones[CurrentZone].Route[I].X,0,Zones[CurrentZone].Route[I].Y);
 if CanConnect(AMode,RoutePoint.X,RoutePoint.Z,Zones[CurrentZone].Route[First].X,Zones[CurrentZone].Route[First].Y)then begin SearchPoint:=I;Break;end;end;
 end else begin SearchPoint:=-1;Anchor:=LastPathCount-2;
 for I:=High(Zones[CurrentZone].Route)-1downto 0do  if Zones[CurrentZone].Route[I].Enabled then begin
 Dec(Anchor);AX:=FloorValue(2*Zones[CurrentZone].Route[I].X)+Width div 2;AY:=FloorValue(2*Zones[CurrentZone].Route[I].Y)+Height div 2;
 if GetZone(AX,AY)<>StartZone then begin SearchPoint:=I;Break;end;end;
 end;end;
 { SearchPoint deliberately keeps the native uninitialized state when count<=2. }
 if(SearchPoint>=0)and CanConnect(AMode,Point.X,Point.Z,Zones[CurrentZone].Route[SearchPoint].X,Zones[CurrentZone].Route[SearchPoint].Y)then begin
 AfterGroup:=SearchPoint;
 for I:=SearchPoint downto 0do begin
 if(Movement.GetPoint(Anchor)^.Position.X=Zones[CurrentZone].Route[I].X)and(Movement.GetPoint(Anchor)^.Position.Z=Zones[CurrentZone].Route[I].Y)then Dec(Anchor);
 if not CanConnect(AMode,Point.X,Point.Z,Zones[CurrentZone].Route[I].X,Zones[CurrentZone].Route[I].Y)then Break;
 if not CanConnect(AMode,Movement.GetPoint(Anchor)^.Position.X,Movement.GetPoint(Anchor)^.Position.Z,Zones[CurrentZone].Route[I].X,Zones[CurrentZone].Route[I].Y)then Break;
 AfterGroup:=I;end;
 for I:=RouteHigh-1downto AfterGroup do
 if(Movement.GetPoint(LastPathCount-3)^.Position.X=Zones[CurrentZone].Route[I].X)and(Movement.GetPoint(LastPathCount-3)^.Position.Z=Zones[CurrentZone].Route[I].Y)then begin
 Movement.DeletePoint(LastPathCount-3);LastPathCount:=Movement.PathCount;end;
 RoutePoint.X:=Zones[CurrentZone].Route[AfterGroup].X;RoutePoint.Z:=Zones[CurrentZone].Route[AfterGroup].Y;
 Movement.GetPoint(LastPathCount-2)^.Position:=RoutePoint;
 end else begin
 SX:=Target.X;SY:=Target.Z;EX:=Movement.GetPoint(LastPathCount-2)^.Position.X;EY:=Movement.GetPoint(LastPathCount-2)^.Position.Z;
 if not CanConnect(Mode,SX,SY,EX,EY)then begin
 AX:=FloorValue(2*SX)+Width div 2;AY:=FloorValue(2*SY)+Height div 2;
 BuildAlternative(AX,AY,StartZone,Zones[StartZone].Alternative);
 RouteHigh:=Movement.PathCount;AfterGroup:=RouteHigh-2;
 if RouteHigh>2then begin RoutePoint:=Movement.GetPoint(RouteHigh-3)^.Position;
 for I:=0to High(Zones[StartZone].Alternative)do begin
 InsertedPoint:=MakeVector(Zones[StartZone].Alternative[I].X,0,Zones[StartZone].Alternative[I].Y);
 Movement.InsertPoint(RouteHigh-1,InsertedPoint);
 if CanConnect(AMode,RoutePoint.X,RoutePoint.Z,InsertedPoint.X,InsertedPoint.Z)then begin Movement.DeletePoint(RouteHigh-2);Break;end;end;end;
 AltEnd:=Movement.PathCount-1;
 end else begin AfterGroup:=Movement.PathCount-2;AltEnd:=Movement.PathCount-1;end;
 TPlannerParent(Parent).WorldToGrid(Movement.GetPoint(AfterGroup)^.Position,Grid);
 while(AfterGroup>0)and not TPlannerParent(Parent).Context.CellBlocked(Grid.X,Grid.Y)do begin
 Dec(AfterGroup);TPlannerParent(Parent).WorldToGrid(Movement.GetPoint(AfterGroup)^.Position,Grid);end;
 SetLength(Zones[StartZone].Alternative,AltEnd-AfterGroup+1);
 for I:=AfterGroup to AltEnd do begin
 Zones[StartZone].Alternative[I-AfterGroup].X:=Movement.GetPoint(AfterGroup)^.Position.X;
 Zones[StartZone].Alternative[I-AfterGroup].Y:=Movement.GetPoint(AfterGroup)^.Position.Z;
 Zones[StartZone].Alternative[I-AfterGroup].Enabled:=True;Movement.DeletePoint(AfterGroup);end;
 Smooth(Zones[StartZone].Alternative,AMode);
 for I:=0to High(Zones[StartZone].Alternative)do begin RoutePoint:=MakeVector(Zones[StartZone].Alternative[I].X,0,Zones[StartZone].Alternative[I].Y);
 Movement.InsertPoint(AfterGroup+I,RoutePoint);end;
 end;end;
 { Trim or repair the path head with an independent cached visibility boundary. }
 if HeadLimit<0then begin
 for First:=1to Movement.PathCount-1do begin RoutePoint:=Movement.GetPoint(First)^.Position;
 if not CanConnect(AMode,CurrentPoint.X,CurrentPoint.Z,RoutePoint.X,RoutePoint.Z)then Break;end;
 Dec(First);HeadLimit:=First;
 end else begin First:=0;
 if HeadLimit<Movement.PathCount then RoutePoint:=Movement.GetPoint(HeadLimit)^.Position
 else RoutePoint:=Movement.GetPoint(Movement.PathCount-1)^.Position;
 if not CanConnect(AMode,CurrentPoint.X,CurrentPoint.Z,RoutePoint.X,RoutePoint.Z)then begin
 for I:=HeadLimit-1downto 1do if I<Movement.PathCount then begin RoutePoint:=Movement.GetPoint(I)^.Position;
 if CanConnect(AMode,CurrentPoint.X,CurrentPoint.Z,RoutePoint.X,RoutePoint.Z)then begin First:=I;Break;end;end;
 end else begin
 if HeadLimit<Movement.PathCount then First:=HeadLimit else First:=Movement.PathCount-1;
 for I:=HeadLimit+1to Movement.PathCount-1do begin RoutePoint:=Movement.GetPoint(I)^.Position;
 if not CanConnect(AMode,RoutePoint.X,RoutePoint.Z,CurrentPoint.X,CurrentPoint.Z)then begin First:=I-1;Break;end;end;
 end;end;
 if First>0then begin for I:=First-1downto 1do Movement.DeletePoint(I);end else begin if AllowHead then begin
 First:=-1;Anchor:=-1;SearchPoint:=-1;
 if Movement.PathCount>2then begin RoutePoint:=Movement.GetPoint(2)^.Position;
 AX:=FloorValue(2*RoutePoint.X)+Width div 2;AY:=FloorValue(2*RoutePoint.Z)+Height div 2;
 if GetZone(AX,AY)<>CurrentZone then begin Anchor:=2;
 for I:=1to High(Zones[CurrentZone].Route)do
 if Zones[CurrentZone].Route[I].Enabled and(Zones[CurrentZone].Route[I].X=RoutePoint.X)and(Zones[CurrentZone].Route[I].Y=RoutePoint.Z)then begin First:=I;Break;end;
 for I:=1to First do begin RoutePoint:=MakeVector(Zones[CurrentZone].Route[I].X,0,Zones[CurrentZone].Route[I].Y);
 if CanConnect(AMode,RoutePoint.X,RoutePoint.Z,Zones[CurrentZone].Route[First].X,Zones[CurrentZone].Route[First].Y)then begin SearchPoint:=I;Break;end;end;
 end else begin Anchor:=1;
 for I:=1to High(Zones[CurrentZone].Route)do  if Zones[CurrentZone].Route[I].Enabled then begin
 Inc(Anchor);AX:=FloorValue(2*Zones[CurrentZone].Route[I].X)+Width div 2;AY:=FloorValue(2*Zones[CurrentZone].Route[I].Y)+Height div 2;
 if GetZone(AX,AY)<>CurrentZone then begin SearchPoint:=I;Break;end;end;
 end;end;
 if(SearchPoint>=0)and CanConnect(AMode,CurrentPoint.X,CurrentPoint.Z,Zones[CurrentZone].Route[SearchPoint].X,Zones[CurrentZone].Route[SearchPoint].Y)then begin
 AfterGroup:=SearchPoint;
 for I:=SearchPoint to High(Zones[CurrentZone].Route)do begin
 if(Movement.GetPoint(Anchor)^.Position.X=Zones[CurrentZone].Route[I].X)and(Movement.GetPoint(Anchor)^.Position.Z=Zones[CurrentZone].Route[I].Y)then Inc(Anchor);
 if not CanConnect(AMode,CurrentPoint.X,CurrentPoint.Z,Zones[CurrentZone].Route[I].X,Zones[CurrentZone].Route[I].Y)then Break;
 if not CanConnect(AMode,Movement.GetPoint(Anchor)^.Position.X,Movement.GetPoint(Anchor)^.Position.Z,Zones[CurrentZone].Route[I].X,Zones[CurrentZone].Route[I].Y)then Break;
 AfterGroup:=I;end;
 for I:=1to AfterGroup do
 if(Movement.GetPoint(2)^.Position.X=Zones[CurrentZone].Route[I].X)and(Movement.GetPoint(2)^.Position.Z=Zones[CurrentZone].Route[I].Y)then Movement.DeletePoint(2);
 RoutePoint.X:=Zones[CurrentZone].Route[AfterGroup].X;RoutePoint.Z:=Zones[CurrentZone].Route[AfterGroup].Y;
 Movement.GetPoint(1)^.Position:=RoutePoint;
 end else begin
 SX:=CurrentPoint.X;SY:=CurrentPoint.Z;EX:=Movement.GetPoint(1)^.Position.X;EY:=Movement.GetPoint(1)^.Position.Z;
 if not CanConnect(Mode,SX,SY,EX,EY)then begin
 AX:=FloorValue(2*SX)+Width div 2;AY:=FloorValue(2*SY)+Height div 2;
 BuildAlternative(AX,AY,CurrentZone,Zones[CurrentZone].Alternative);
 RouteHigh:=Movement.PathCount;AfterGroup:=0;
 if RouteHigh>2then begin RoutePoint:=Movement.GetPoint(2)^.Position;
 for I:=0to High(Zones[CurrentZone].Alternative)do begin
 InsertedPoint:=MakeVector(Zones[CurrentZone].Alternative[I].X,0,Zones[CurrentZone].Alternative[I].Y);
 Movement.InsertPoint(I+1,InsertedPoint);
 if CanConnect(AMode,RoutePoint.X,RoutePoint.Z,InsertedPoint.X,InsertedPoint.Z)then begin Movement.DeletePoint(I+2);Break;end;end;end;
 AltEnd:=Movement.PathCount+1-RouteHigh;
 end else begin AfterGroup:=0;AltEnd:=1;end;
 TPlannerParent(Parent).WorldToGrid(Movement.GetPoint(AltEnd)^.Position,Grid);
 while(AltEnd<Movement.PathCount-1)and not TPlannerParent(Parent).Context.CellBlocked(Grid.X,Grid.Y)do begin
 Inc(AltEnd);TPlannerParent(Parent).WorldToGrid(Movement.GetPoint(AltEnd)^.Position,Grid);end;
 { Keep the native distinction: builder CurrentZone, smoother/extracted storage StartZone. }
 SetLength(Zones[StartZone].Alternative,AltEnd-AfterGroup+1);
 for I:=AfterGroup to AltEnd do begin
 Zones[StartZone].Alternative[I-AfterGroup].X:=Movement.GetPoint(AfterGroup)^.Position.X;
 Zones[StartZone].Alternative[I-AfterGroup].Y:=Movement.GetPoint(AfterGroup)^.Position.Z;
 Zones[StartZone].Alternative[I-AfterGroup].Enabled:=True;Movement.DeletePoint(AfterGroup);end;
 Smooth(Zones[StartZone].Alternative,AMode);
 for I:=0to High(Zones[StartZone].Alternative)do begin CurrentPoint:=MakeVector(Zones[StartZone].Alternative[I].X,0,Zones[StartZone].Alternative[I].Y);
 Movement.InsertPoint(AfterGroup+I,CurrentPoint);end;
 TPlannerParent(Parent).WorldToGrid(Movement.GetPoint(0)^.Position,Grid);
 AnyTarget:=NativeContext.CellBlocked(Grid.X,Grid.Y);SegmentIndex:=0;
 { Native loop tests AfterGroup rather than SegmentIndex; do not silently repair it. }
 while not AnyTarget and(AfterGroup<Movement.PathCount-1)do begin
 InsertedPoint:=Movement.GetPoint(SegmentIndex)^.Position;StartPoint:=Movement.GetPoint(SegmentIndex+1)^.Position;
 AnyTarget:=Clip(AMode,InsertedPoint.X,InsertedPoint.Z,StartPoint.X,StartPoint.Z,NearPoint.X,NearPoint.Z,FarPoint.X,FarPoint.Z);
 if VectorDistance(FarPoint,InsertedPoint)>0then Break;Inc(SegmentIndex);end;
 if SegmentIndex>0then begin for I:=SegmentIndex downto 1do Movement.DeletePoint(I);Movement.InsertPoint(1,FarPoint);end;
 end;
 if HeadLimit=0then HeadLimit:=-1;
 end;end;

 end;
 end;
 I:=GetZone(X,Y);
 end;
 TMovingWorkerView(TObjectList(WorkA)[J]).Movement.SetPathState(-1);
 end;
 end;
 NativeContext.Current:=SavedContext;ClearRoutes;
 end;
end;

procedure TPlanner.RelocateObjects(AMode:Integer);begin Model(poRelocate,Self,Pointer(AMode),nil,nil,nil);end;
function TPlanner.Smooth(var Points:TTrackPoints;AMode:Integer):Boolean;begin Result:=Boolean(Model(poSmooth,Self,@Points,Pointer(AMode),nil,nil));end;
end.
