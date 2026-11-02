unit C3TopologyGeometry;
interface
uses SysUtils,Classes,Math,C3TopologyStorage,C3TopologyPaths;
type
 TVector=record X,Y,Z:Single;end;
 TGeometryContext=class
 Gap004:array[0..15]of Byte;Current:Integer;
 function QuerySegment(AMode:Integer;A,B:TVector;Adjust:Boolean;var NearPoint,FarPoint:TVector):Boolean;
 end;
 TGeometryGrid=record X,Y:Integer;end;
 TGeometryParent=class
 Width,Height:Integer;Gap00C:array[0..71]of Byte;Context:TGeometryContext;
 procedure WorldToGrid(const Point:TVector;var Grid:TGeometryGrid);
 procedure CellToWorld(Y,X:Integer;var Point:TVector);
 end;
 TGeometryWorker=class
 Gap004:array[0..7]of Byte;Name:AnsiString;Gap010:array[0..355]of Byte;Identity:Integer;
 function Player:Pointer;
 end;
 TGeometryWorkerCollection=class
 function FindWorker(const Name:AnsiString):TGeometryWorker;
 end;
 TGeometryPlayer=class
 Gap004:array[0..43]of Byte;Workers:TGeometryWorkerCollection;
 end;
 TGeometryPlayers=class
 function FindObject(Identity:Integer):TGeometryWorker;function PlayerCount:Integer;function GetPlayer(Index:Integer):TGeometryPlayer;
 end;
 TGeometryGame=class Gap004:array[0..91]of Byte;Players:TGeometryPlayers;end;PGeometryGame=^TGeometryGame;
 TGeometryObjects=array[0..$FFFFFF]of TGeometryWorker;PGeometryObjects=^TGeometryObjects;
 TGeometryObjectList=class
 References:Integer;Data:PGeometryObjects;Count,Capacity,Growth:Integer;OwnsObjects:Boolean;
 procedure V00;virtual;abstract;procedure V04;virtual;abstract;procedure V08;virtual;abstract;procedure V0C;virtual;abstract;procedure V10;virtual;abstract;procedure V14;virtual;abstract;procedure V18;virtual;abstract;procedure V1C;virtual;abstract;procedure V20;virtual;abstract;procedure V24;virtual;abstract;procedure V28;virtual;abstract;procedure V2C;virtual;abstract;procedure V30;virtual;abstract;procedure V34;virtual;abstract;procedure V38;virtual;abstract;procedure V3C;virtual;abstract;procedure V40;virtual;abstract;procedure V44;virtual;abstract;
 procedure Clear;virtual;abstract;
 function Get(Index:Integer):TGeometryWorker;function Add(Item:TGeometryWorker):Integer;
 end;
 TGeometryTopology=class(TPathTopology)
 function HopSearch(Start:Integer;ExpandPortals:Boolean):Boolean;
 function CanConnect(AMode:Integer;X0,Y0,X1,Y1:Single):Boolean;
 function Clip(AMode:Integer;X0,Y0,X1,Y1:Single;var AX,AY,BX,BY:Single):Boolean;
 function ClearPosition(X,Y:Single):Boolean;
 procedure Smooth(var Points:TTrackPoints;AMode:Integer);
 function RouteDistance(Special:Boolean;X0,Y0,X1,Y1:Single):Single;
 function GraphDistance(Start,Goal,Limit:Integer):Integer;
 procedure ClearRoutes;
 procedure Save(Stream:TStream);procedure Load(Stream:TStream);
 procedure SaveToFile(const Name:AnsiString);procedure LoadFromFile(const Name:AnsiString);
 function AdjustToComponent(Component,Radius:Integer;X,Y:Single;var AX,AY:Single):Boolean;
 end;
 TGeometryOperation=(goOpenFile,goExists,goWorkerPlayer,goPlayerIndex,goFindObject,goPlayerCount,goGetPlayer,goFindWorker,goSmooth,goHopSearch);
 TGeometryHook=function(Operation:TGeometryOperation;Instance,A,B,C:Pointer):Pointer;
 TSegmentQuery=function(Context:Pointer;AMode:Integer;const A:TVector;var NearPoint,FarPoint:TVector;Adjust:Boolean;const B:TVector):Boolean;
 TObstacleQuery=function(Context:Pointer;X,Y:Integer):Boolean;
var GeometryHook:TGeometryHook;GeometryGame:PGeometryGame;GeometryModels:Boolean=False;SegmentQuery:TSegmentQuery;ObstacleQuery:TObstacleQuery;GeometryModelCalls:Integer;
function QueryObstacle(Context:Pointer;X,Y:Integer):Boolean;
function OpenFile(const Name:AnsiString;Mode:Word;Flag:Boolean):TStream;
function FileExistsNative(const Name:AnsiString):Boolean;
function PlayerIndex(Player:Pointer):Integer;
function MakeVector(X,Y,Z:Single):TVector;
function Within(Value,Low,High:Integer):Boolean;
function MaxIntValue(A,B:Integer):Integer;
function DistanceInteger(Value:Single):Integer;
function GridRound(Value:Single):Integer;
function CheckedRange(Value,Low,High:Integer):Boolean;
function PlanarDistance(const A,B:TVector):Single;
function ClampFloat(Value,Low,High:Single):Single;
implementation
function MakeVector(X,Y,Z:Single):TVector;begin Result.X:=X;Result.Y:=Y;Result.Z:=Z;end;
function Within(Value,Low,High:Integer):Boolean;begin Result:=(Value>=Low)and(Value<=High);end;
function MaxIntValue(A,B:Integer):Integer;begin if A>B then Result:=A else Result:=B;end;
function Model(Operation:TGeometryOperation;Instance,A,B,C:Pointer):Pointer;
begin if not GeometryModels or not Assigned(GeometryHook)then raise Exception.Create('Retained native topology service');Inc(GeometryModelCalls);Result:=GeometryHook(Operation,Instance,A,B,C);end;
function OpenFile(const Name:AnsiString;Mode:Word;Flag:Boolean):TStream;begin Result:=TStream(Model(goOpenFile,nil,@Name,Pointer(Mode),Pointer(Ord(Flag))));end;
function FileExistsNative(const Name:AnsiString):Boolean;begin Result:=Boolean(Model(goExists,nil,@Name,nil,nil));end;
function PlanarDistance(const A,B:TVector):Single;begin Result:=Sqrt(Sqr(A.X-B.X)+Sqr(A.Z-B.Z));end;
procedure TGeometryTopology.Smooth(var Points:TTrackPoints;AMode:Integer);begin Model(goSmooth,Self,@Points,Pointer(AMode),nil);end;
function TGeometryTopology.HopSearch(Start:Integer;ExpandPortals:Boolean):Boolean;begin Result:=Boolean(Model(goHopSearch,Self,Pointer(Start),Pointer(Ord(ExpandPortals)),nil));end;
function DistanceInteger(Value:Single):Integer;begin Result:=Round(Value);end;
function TGeometryWorker.Player:Pointer;begin Result:=Model(goWorkerPlayer,Self,nil,nil,nil);end;
function TGeometryObjectList.Get(Index:Integer):TGeometryWorker;begin if not GeometryModels then raise Exception.Create('Native list');Result:=Data[Index];end;
function TGeometryObjectList.Add(Item:TGeometryWorker):Integer;begin if not GeometryModels then raise Exception.Create('Native list');Result:=Count;Data[Count]:=Item;Inc(Count);end;
function PlayerIndex(Player:Pointer):Integer;begin Result:=Integer(Model(goPlayerIndex,Player,nil,nil,nil));end;
function TGeometryPlayers.FindObject(Identity:Integer):TGeometryWorker;begin Result:=TGeometryWorker(Model(goFindObject,Self,Pointer(Identity),nil,nil));end;
function TGeometryPlayers.PlayerCount:Integer;begin Result:=Integer(Model(goPlayerCount,Self,nil,nil,nil));end;
function TGeometryPlayers.GetPlayer(Index:Integer):TGeometryPlayer;begin Result:=TGeometryPlayer(Model(goGetPlayer,Self,Pointer(Index),nil,nil));end;
function TGeometryWorkerCollection.FindWorker(const Name:AnsiString):TGeometryWorker;begin Result:=TGeometryWorker(Model(goFindWorker,Self,@Name,nil,nil));end;
function GridRound(Value:Single):Integer;begin Result:=Floor(Value);end;
function CheckedRange(Value,Low,High:Integer):Boolean;begin Result:=(Value>=Low)and(Value<=High);end;
function ClampFloat(Value,Low,High:Single):Single;
begin if Value<Low then Result:=Low else if Value>High then Result:=High else Result:=Value;end;
function TGeometryContext.QuerySegment(AMode:Integer;A,B:TVector;Adjust:Boolean;var NearPoint,FarPoint:TVector):Boolean;
begin if not GeometryModels or not Assigned(SegmentQuery)then raise Exception.Create('Retained native segment query');Inc(GeometryModelCalls);Result:=SegmentQuery(Self,AMode,A,NearPoint,FarPoint,Adjust,B);end;
function QueryObstacle(Context:Pointer;X,Y:Integer):Boolean;
begin if not GeometryModels or not Assigned(ObstacleQuery)then raise Exception.Create('Retained native obstacle query');Inc(GeometryModelCalls);Result:=ObstacleQuery(Context,X,Y);end;
procedure TGeometryParent.WorldToGrid(const Point:TVector;var Grid:TGeometryGrid);
begin Grid.X:=GridRound(2*Point.X)+Width div 2;Grid.Y:=GridRound(2*Point.Z)+Height div 2;end;
procedure TGeometryParent.CellToWorld(Y,X:Integer;var Point:TVector);
begin Point.X:=X*0.5-Width div 4+0.25;Point.Y:=0;Point.Z:=Y*0.5-Height div 4+0.25;end;
function TGeometryTopology.CanConnect(AMode:Integer;X0,Y0,X1,Y1:Single):Boolean;
var A,B,NearPoint,FarPoint:TVector;
begin A:=MakeVector(X0,0,Y0);B:=MakeVector(X1,0,Y1);
Result:=TGeometryParent(Parent).Context.QuerySegment(AMode,A,B,False,NearPoint,FarPoint);end;
function TGeometryTopology.Clip(AMode:Integer;X0,Y0,X1,Y1:Single;var AX,AY,BX,BY:Single):Boolean;
var A,B,NearPoint,FarPoint:TVector;
begin A:=MakeVector(X0,0,Y0);B:=MakeVector(X1,0,Y1);
Result:=TGeometryParent(Parent).Context.QuerySegment(AMode,A,B,True,NearPoint,FarPoint);
AX:=NearPoint.X;AY:=NearPoint.Z;BX:=FarPoint.X;BY:=FarPoint.Z;end;
function TGeometryTopology.ClearPosition(X,Y:Single):Boolean;
var GX,GY:Single;IX,IY,I,J:Integer;
begin GX:=2*X+Parent.Width/2;GY:=2*Y+Parent.Height/2;IX:=Floor(GX);IY:=Floor(GY);
if Abs(GX-IX)<0.000001 then begin
if Abs(GY-IY)<0.000001 then begin
for I:=0 to 1do for J:=0 to 1do begin Result:=Result and not QueryObstacle(Parent.Context,IX,IY);if not Result then Exit;end;
end else Result:=not QueryObstacle(Parent.Context,IY,IY)and not QueryObstacle(Parent.Context,IX-1,IY);
end else if Abs(GY-IY)<0.000001 then Result:=not QueryObstacle(Parent.Context,IY,IY)and not QueryObstacle(Parent.Context,IX,IY-1)
else Result:=not QueryObstacle(Parent.Context,IX,IY);end;
function TGeometryTopology.AdjustToComponent(Component,Radius:Integer;X,Y:Single;var AX,AY:Single):Boolean;
var BestX,BestY,OtherDistance,CX,CY,BestDistance,R,I,CurrentComponent:Integer;Grid:TGeometryGrid;Point:TVector;
 function SameComponent(X,Y:Integer):Boolean;
 begin if Within(GetZone(X,Y),0,High(Zones))then Result:=Zones[GetZone(X,Y)].Component=Component else Result:=False;end;
begin ClampFloat(X,-Width/4,Width/4);ClampFloat(Y,-Height/4,Height/4);AX:=X;AY:=Y;Result:=True;
if Component>=0then begin TGeometryParent(Parent).WorldToGrid(MakeVector(X,0,Y),Grid);CX:=Grid.X;CY:=Grid.Y;
if Within(GetZone(CX,CY),0,High(Zones))then CurrentComponent:=Zones[GetZone(CX,CY)].Component else CurrentComponent:=-1;
if CurrentComponent<>Component then begin Result:=False;
if Radius>=0then CurrentComponent:=Radius else begin Radius:=MaxIntValue(Width-CX,CX);CurrentComponent:=MaxIntValue(Radius,MaxIntValue(Height-CY,CY));end;
BestX:=-1;BestY:=-1;BestDistance:=MaxInt;
for R:=0 to CurrentComponent do if(BestX<0)or(BestY<0)then for I:=0 to R*2do begin
if SameComponent(CX-R,CY-R+I)and(Abs(R-I)<BestDistance)then begin BestX:=CX-R;BestY:=CY-R+I;BestDistance:=OtherDistance;end;
if SameComponent(CX+R,CY-R+I)and(Abs(R-I)<BestDistance)then begin BestX:=CX+R;BestY:=CY-R+I;BestDistance:=OtherDistance;end;
if SameComponent(CX-R+I,CY-R)and(Abs(R-I)<BestDistance)then begin BestX:=CX-R+I;BestY:=CY-R;BestDistance:=Abs(R-I);end;
if SameComponent(CX-R+I,CY+R)and(Abs(R-I)<BestDistance)then begin BestX:=CX-R+I;BestY:=CY+R;BestDistance:=OtherDistance;end;
end;
if(BestX>=0)and(BestY>=0)then begin TGeometryParent(Parent).CellToWorld(BestY,BestX,Point);Result:=True;AX:=Point.X;AY:=Point.Z;end;
end;end;end;
function TGeometryTopology.GraphDistance(Start,Goal,Limit:Integer):Integer;
var Depth,VisitedCount,I,J:Integer;
begin if Start=Goal then begin Result:=0;Exit;end;
if CheckedRange(Start,0,High(Zones))and CheckedRange(Goal,0,High(Zones))then begin
for I:=0 to High(Zones)do with Zones[I]do begin Field024:=-1;Field028:=-1;Visited:=False;end;
Zones[Start].Field024:=0;Depth:=0;VisitedCount:=1;
while(VisitedCount>0)and(Zones[Goal].Field024<0)and((Limit<0)or(Depth<Limit))do begin
VisitedCount:=0;for I:=0 to High(Zones)do with Zones[I]do if(Field024=Depth)and not Visited then begin
for J:=0 to High(Neighbours)do if Self.Zones[Neighbours[J].Target].Field024<0then Self.Zones[Neighbours[J].Target].Field024:=Depth+1;
Visited:=True;Inc(VisitedCount);end;Inc(Depth);end;Result:=DistanceInteger(Zones[Goal].Field024);
end else Result:=-1;end;
procedure TGeometryTopology.ClearRoutes;
var I:Integer;begin for I:=0 to High(Zones)do begin SetLength(Zones[I].Route,0);SetLength(Zones[I].Alternative,0);end;end;
procedure TGeometryTopology.Save(Stream:TStream);
var I,J,N,PlayerID,ObjectID,Version:Integer;Worker:TGeometryWorker;
begin if Stream<>nil then begin
Stream.Write(Width,4);Stream.Write(Height,4);Stream.Write(ZoneSize,4);Stream.Write(MaxRadius,4);Stream.Write(Owner,4);Stream.Write(OtherValue,4);Stream.Write(Mode,4);Stream.Write(OtherIndex,4);Stream.Write(MaskMode,4);Stream.Write(MaskCount,4);Stream.Write(HopRadius,4);
N:=TGeometryObjectList(WorkA).Count;Stream.Write(N,4);for I:=0 to N-1do begin ObjectID:=TGeometryObjectList(WorkA).Get(I).Identity;Stream.Write(ObjectID,4);end;
N:=TGeometryObjectList(WorkB).Count;Stream.Write(N,4);for I:=0 to N-1do begin Worker:=TGeometryObjectList(WorkB).Get(I);PlayerID:=PlayerIndex(Worker.Player);Stream.Write(PlayerID,4);Stream.Write(Worker.Name,4);end;
for I:=0 to Width-1do for J:=0 to Height-1do begin N:=ZoneMap[I,J];Stream.Write(N,4);end;
for I:=0 to Width-1do for J:=0 to Height-1do begin N:=PathMap[I,J];Stream.Write(N,4);end;
for I:=0 to Width-1do for J:=0 to Height-1do begin N:=Cells[I,J].ZoneIndex;Stream.Write(N,4);N:=Cells[I,J].PathIndex;Stream.Write(N,4);end;
N:=High(Zones)+1;Stream.Write(N,4);for I:=0 to N-1do Zones[I].Save(Stream);Version:=0;Stream.Write(Version,4);end;end;
procedure TGeometryTopology.Load(Stream:TStream);
var I,J,N,PlayerID,ObjectID,Version:Integer;Name:AnsiString;Worker:TGeometryWorker;
begin if Stream<>nil then begin
Stream.Read(Width,4);Stream.Read(Height,4);Stream.Read(ZoneSize,4);Stream.Read(MaxRadius,4);Stream.Read(Owner,4);Stream.Read(OtherValue,4);Stream.Read(Mode,4);Stream.Read(OtherIndex,4);Stream.Read(MaskMode,4);Stream.Read(MaskCount,4);Stream.Read(HopRadius,4);
Stream.Read(N,4);TGeometryObjectList(WorkA).Clear;for I:=0 to N-1do begin Stream.Read(ObjectID,4);Worker:=GeometryGame^.Players.FindObject(ObjectID);if Worker<>nil then TGeometryObjectList(WorkA).Add(Worker);end;
Stream.Read(N,4);TGeometryObjectList(WorkB).Clear;for I:=0 to N-1do begin Stream.Read(PlayerID,4);Stream.Read(Name,4);if(PlayerID>=0)and(PlayerID<GeometryGame^.Players.PlayerCount)then begin Worker:=GeometryGame^.Players.GetPlayer(PlayerID).Workers.FindWorker(Name);if Worker<>nil then TGeometryObjectList(WorkB).Add(Worker);end;end;
SetLength(ZoneMap,Width,Height);for I:=0 to Width-1do for J:=0 to Height-1do begin Stream.Read(N,4);ZoneMap[I,J]:=N;end;
SetLength(PathMap,Width,Height);for I:=0 to Width-1do for J:=0 to Height-1do begin Stream.Read(N,4);PathMap[I,J]:=N;end;
SetLength(Cells,Width,Height);for I:=0 to Width-1do for J:=0 to Height-1do begin Stream.Read(N,4);Cells[I,J].ZoneIndex:=N;Stream.Read(N,4);Cells[I,J].PathIndex:=N;end;
Stream.Read(N,4);SetLength(Zones,N);for I:=0 to N-1do Zones[I].Load(Stream);Stream.Read(Version,4);end;end;
procedure TGeometryTopology.SaveToFile(const Name:AnsiString);
var S:TStream;begin S:=OpenFile(Name,$FFFF,False);try Save(S);finally S.Free;end;end;
procedure TGeometryTopology.LoadFromFile(const Name:AnsiString);
var S:TStream;begin if FileExistsNative(Name)then begin try S:=OpenFile(Name,$20,False);Load(S);finally S.Free;end;end;end;
function TGeometryTopology.RouteDistance(Special:Boolean;X0,Y0,X1,Y1:Single):Single;
var StartZone,EndZone,AMode:Integer;AGrid,BGrid:TGeometryGrid;Z:TZone;A,B:TVector;I,Saved,Last:Integer;
begin A:=MakeVector(X0,0,Y0);B:=MakeVector(X1,0,Y1);TGeometryParent(Parent).WorldToGrid(A,AGrid);TGeometryParent(Parent).WorldToGrid(B,BGrid);
StartZone:=GetZone(AGrid.X,AGrid.Y);EndZone:=GetZone(BGrid.X,BGrid.Y);
if(StartZone>=0)and(EndZone>=0)then begin if Special then AMode:=OtherIndex else AMode:=Mode;
if CanConnect(AMode,A.X,A.Z,B.X,B.Z)then Result:=PlanarDistance(A,B)else begin
for I:=0 to High(Zones)do Zones[I].Flag02D:=False;Zones[StartZone].Flag02D:=True;HopSearch(EndZone,True);
Z:=Zones[StartZone];FilterVisible(Z.Route,Mode,False);
if Special then begin Saved:=TGeometryContext(Context).Current;TGeometryContext(Context).Current:=OtherValue;Smooth(Z.Route,AMode);TGeometryContext(Context).Current:=Saved;end;
if High(Z.Route)>=0then begin
Result:=Sqrt(Sqr(X0-Z.Route[0].X)+Sqr(Y0-Z.Route[0].Y));
for I:=0 to High(Z.Route)-1do Result:=Result+Sqrt(Sqr(Z.Route[I+1].X-Z.Route[I].X)+Sqr(Z.Route[I+1].Y-Z.Route[I].Y));
Last:=High(Z.Route);Result:=Result+Sqrt(Sqr(X1-Z.Route[Last].X)+Sqr(Y1-Z.Route[Last].Y));
end else Result:=-1;end;end else Result:=-1;end;
end.
