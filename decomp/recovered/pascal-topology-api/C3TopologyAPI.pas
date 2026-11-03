unit C3TopologyAPI;
interface
uses SysUtils,Math,C3TopologyStorage;
type
 TApiTopology=class;
 TFlagContext=class Gap004:array[0..15]of Byte;Angle:Integer;Gap018:array[0..15]of Byte;Flags:Byte;end;
 TPoolView=class Width,Height:Integer;Gap00C:array[0..71]of Byte;Collision:TFlagContext;Gap058:array[0..7]of Byte;Topology:TApiTopology;Dirty,UpdateProfiles:Boolean;procedure RebuildAll;end;
 TWorldContext=class Pool:TPoolView;end;
 TScene=class Gap004:array[0..87]of Byte;Context:TWorldContext;end;
 TScriptThread=class Gap004:array[0..71]of Byte;Scene:TScene;function ResolveActor(Handle:Integer):Pointer;function ResolveGroup(Handle:Integer):Pointer;end;
 TWeightView=class Gap004:array[0..47]of Byte;Weight:Single;end;
 TFlagNames=array[0..7]of AnsiString;PFlagNames=^TFlagNames;
 TApiTopology=class(TTopology)
 constructor Create(Pool:TPoolView;W,H:Integer);
 procedure AddObject(Value:Pointer);procedure AddGroup(Value:Pointer);procedure ClearObjects;procedure ClearGroups;
 procedure PlanDefault;procedure Plan(Mode,Context:Integer;Flags:Byte);procedure Rebuild;procedure UpdateRegion(X0,Y0,X1,Y1:Integer);
 function NativeContext:TFlagContext;function RouteDistance(Special:Boolean;X0,Y0,X1,Y1:Single):Single;
 function AdjustToComponent(Region,Radius:Integer;X,Y:Single;var AX,AY:Single):Boolean;
 function HopSearch(Start:Integer;Expand:Boolean):Boolean;function FindTarget(Start,Goal:Integer):Boolean;function WeightedSearch(Start:Integer;Expand:Boolean):Integer;
 function GraphDistance(Start,Goal,Limit:Integer):Integer;
 procedure BuildContourRoute(var Points:TTrackPoints;X0,Y0,X1,Y1:Single);
 procedure SaveToFile(const Name:AnsiString);procedure LoadFromFile(const Name:AnsiString);
 end;
 TOperation=(aoCurrent,aoActor,aoGroup,aoNew,aoAddObject,aoAddGroup,aoClearObjects,aoClearGroups,aoPlanDefault,aoPlan,aoRebuild,aoUpdate,aoContext,aoDistance,aoAdjust,aoHop,aoFind,aoWeighted,aoGraph,aoContour,aoSave,aoLoad,aoRebuildAll,aoFlags);
 TApiHook=function(Op:TOperation;Instance:Pointer;const Args:array of Integer):Integer;
var ApiModels:Boolean=False;ApiHook:TApiHook;FlagsTable:PFlagNames;
function Lookup(const Table:array of AnsiString;const Name:AnsiString;Fallback:Integer):Integer;
function Current:TScriptThread;
function GridRound(V:Single):Integer;
function FloatWithin(V,L,H:Single):Boolean;
function Within(V,L,H:Integer):Boolean;
procedure TopologyCreate;stdcall;
procedure TopologyAddPathGameObjectByHandle(Handle:Integer);stdcall;
procedure TopologyClearPathGameObjects;stdcall;
procedure TopologyAddPathGroupByHandle(Handle:Integer);stdcall;
procedure TopologyClearPathGroups;stdcall;
procedure TopologyGetPath;stdcall;
procedure TopologyGetPathExt(Mode:Integer;Context:Integer;Name:AnsiString);stdcall;
procedure TopologyBuild;stdcall;
procedure TopologyRecalcAllQuadTrees;stdcall;
procedure TopologyUpdate(X0:Single;Y0:Single;X1:Single;Y1:Single);stdcall;
function TopologyGetZoneSize:Integer;stdcall;
procedure TopologySetZoneSize(Value:Integer);stdcall;
function TopologyGetMaxZoneSize:Integer;stdcall;
procedure TopologySetMaxZoneSize(Value:Integer);stdcall;
function TopologyGetTopologyQuadTree:Integer;stdcall;
procedure TopologySetTopologyQuadTree(Value:Integer);stdcall;
function TopologyGetPathQuadTree:Integer;stdcall;
procedure TopologySetPathQuadTree(Value:Integer);stdcall;
function TopologyGetTopologyPriority:Integer;stdcall;
procedure TopologySetTopologyPriority(Value:Integer);stdcall;
function TopologyGetPathPriority:Integer;stdcall;
procedure TopologySetPathPriority(Value:Integer);stdcall;
function TopologyGetPosSearchRadius:Integer;stdcall;
procedure TopologySetPosSearchRadius(Value:Integer);stdcall;
procedure TopologyGetBypassMap(Y:Integer;X:Integer;var Zone:Integer;var Path:Integer);stdcall;
function TopologyGetPathDistance(X0:Single;Y0:Single;X1:Single;Y1:Single;Special:Boolean):Single;stdcall;
function TopologyGetBufferSize:Integer;stdcall;
procedure TopologySetBufferSize(Value:Integer);stdcall;
function TopologyGetConnectionRadius:Integer;stdcall;
procedure TopologySetConnectionRadius(Value:Integer);stdcall;
function TopologyGetZoneIndex(X:Single;Y:Single):Integer;stdcall;
function TopologyGetZoneIndexByArrayIndices(X:Integer;Y:Integer):Integer;stdcall;
function TopologyGetZonesCount:Integer;stdcall;
procedure TopologyGetZoneCenterByIndex(Index:Integer;var X:Single;var Y:Single);stdcall;
function TopologyGetZoneTrackPointsCountByIndex(Index:Integer):Integer;stdcall;
procedure TopologyGetZoneTrackPointCoordsByIndex(Index:Integer;PointIndex:Integer;var X:Single;var Y:Single);stdcall;
function TopologyGetZoneWeightByIndex(Index:Integer):Single;stdcall;
procedure TopologySetZoneWeightByIndex(Index:Integer;Value:Single);stdcall;
function TopologyGetZoneBufferByIndex(Index:Integer):Integer;stdcall;
function TopologyGetZoneConnectionsCountByIndex(Index:Integer):Integer;stdcall;
function TopologyGetZoneConnectionByIndex(Index:Integer;Item:Integer):Integer;stdcall;
function TopologyGetZoneConnectionDistByIndex(Index:Integer;Item:Integer):Integer;stdcall;
function TopologyGetZoneNeighboursCountByIndex(Index:Integer):Integer;stdcall;
function TopologyGetZoneNeighbourByIndex(Index:Integer;Item:Integer):Integer;stdcall;
function TopologyGetZoneNeedPathByIndex(Index:Integer):Boolean;stdcall;
procedure TopologySetZoneNeedPathByIndex(Index:Integer;Value:Boolean);stdcall;
procedure TopologyGetZoneExtents(Index:Integer;var Left:Integer;var Top:Integer;var Right:Integer;var Bottom:Integer);stdcall;
function TopologyGetZoneCheckedByIndex(Index:Integer):Boolean;stdcall;
procedure TopologySetZoneCheckedByIndex(Index:Integer;Value:Boolean);stdcall;
function TopologyGetZoneRegionByIndex(Index:Integer):Integer;stdcall;
procedure TopologySetZoneRegionByIndex(Index:Integer;Value:Integer);stdcall;
function TopologyGetPositionInRegion(X:Single;Y:Single;Region:Integer;Radius:Integer;var AX:Single;var AY:Single):Boolean;stdcall;
function TopologyGetDistValue(X:Single;Y:Single):Integer;stdcall;
function TopologyGetZonesPath(Start:Integer;Goal:Integer):Boolean;stdcall;
procedure TopologyGetPathToZone(Index:Integer);stdcall;
function TopologyGetZonesWeightPath(Start:Integer;Goal:Integer):Boolean;stdcall;
function TopologyGetWeightPathFromZone(Start:Integer;Expand:Boolean):Integer;stdcall;
function TopologyGetZonesGraphDist(Start:Integer;Goal:Integer;Limit:Integer):Integer;stdcall;
procedure TopologyGetPathAroundCollision(X0:Single;Y0:Single;X1:Single;Y1:Single);stdcall;
procedure TopologySaveToFile(const Name:AnsiString);stdcall;
procedure TopologyLoadFromFile(const Name:AnsiString);stdcall;
implementation
function Model(Op:TOperation;Instance:Pointer;const Args:array of Integer):Integer;
begin if not ApiModels or not Assigned(ApiHook)then raise Exception.Create('Retained topology API boundary');Result:=ApiHook(Op,Instance,Args);end;
function Current:TScriptThread;begin Result:=TScriptThread(Model(aoCurrent,nil,[]));end;
function GridRound(V:Single):Integer;begin if not ApiModels then raise Exception.Create('Retained grid rounding');Result:=Floor(V);end;
function FloatWithin(V,L,H:Single):Boolean;begin Result:=(V>=L)and(V<=H);end;
function Within(V,L,H:Integer):Boolean;begin Result:=(V>=L)and(V<=H);end;
function TScriptThread.ResolveActor(Handle:Integer):Pointer;begin Result:=Pointer(Model(aoActor,Self,[Handle]));end;
function TScriptThread.ResolveGroup(Handle:Integer):Pointer;begin Result:=Pointer(Model(aoGroup,Self,[Handle]));end;
function Lookup(const Table:array of AnsiString;const Name:AnsiString;Fallback:Integer):Integer;begin Result:=Model(aoFlags,@Table[0],[High(Table),Integer(Pointer(Name)),Fallback]);end;
procedure TPoolView.RebuildAll;begin Model(aoRebuildAll,Self,[]);end;
constructor TApiTopology.Create(Pool:TPoolView;W,H:Integer);begin Model(aoNew,Self,[Integer(Pool),W,H]);end;
procedure TApiTopology.AddObject(Value:Pointer);begin Model(aoAddObject,Self,[Integer(Value)]);end;
procedure TApiTopology.AddGroup(Value:Pointer);begin Model(aoAddGroup,Self,[Integer(Value)]);end;
procedure TApiTopology.ClearObjects;begin Model(aoClearObjects,Self,[]);end;
procedure TApiTopology.ClearGroups;begin Model(aoClearGroups,Self,[]);end;
procedure TApiTopology.PlanDefault;begin Model(aoPlanDefault,Self,[]);end;
procedure TApiTopology.Plan(Mode,Context:Integer;Flags:Byte);begin Model(aoPlan,Self,[Mode,Context,Flags]);end;
procedure TApiTopology.Rebuild;begin Model(aoRebuild,Self,[]);end;
procedure TApiTopology.UpdateRegion(X0,Y0,X1,Y1:Integer);begin Model(aoUpdate,Self,[X0,Y0,X1,Y1]);end;
function TApiTopology.NativeContext:TFlagContext;begin Result:=TFlagContext(Model(aoContext,Self,[]));end;
function TApiTopology.RouteDistance(Special:Boolean;X0,Y0,X1,Y1:Single):Single;
begin Result:=Model(aoDistance,Self,[Ord(Special),PInteger(@X0)^,PInteger(@Y0)^,PInteger(@X1)^,PInteger(@Y1)^]);end;
function TApiTopology.AdjustToComponent(Region,Radius:Integer;X,Y:Single;var AX,AY:Single):Boolean;
begin Result:=Model(aoAdjust,Self,[Region,Radius,PInteger(@X)^,PInteger(@Y)^,Integer(@AX),Integer(@AY)])<>0;end;
function TApiTopology.HopSearch(Start:Integer;Expand:Boolean):Boolean;begin Result:=Model(aoHop,Self,[Start,Ord(Expand)])<>0;end;
function TApiTopology.FindTarget(Start,Goal:Integer):Boolean;begin Result:=Model(aoFind,Self,[Start,Goal])<>0;end;
function TApiTopology.WeightedSearch(Start:Integer;Expand:Boolean):Integer;begin Result:=Model(aoWeighted,Self,[Start,Ord(Expand)]);end;
function TApiTopology.GraphDistance(Start,Goal,Limit:Integer):Integer;begin Result:=Model(aoGraph,Self,[Start,Goal,Limit]);end;
procedure TApiTopology.BuildContourRoute(var Points:TTrackPoints;X0,Y0,X1,Y1:Single);begin Model(aoContour,Self,[Integer(@Points),PInteger(@X0)^,PInteger(@Y0)^,PInteger(@X1)^,PInteger(@Y1)^]);end;
procedure TApiTopology.SaveToFile(const Name:AnsiString);begin Model(aoSave,Self,[Integer(Pointer(Name))]);end;
procedure TApiTopology.LoadFromFile(const Name:AnsiString);begin Model(aoLoad,Self,[Integer(Pointer(Name))]);end;

procedure TopologyCreate;stdcall;
begin if Current.Scene.Context.Pool<>nil then begin with Current.Scene.Context.Pool do Topology:=TApiTopology.Create(Current.Scene.Context.Pool,Width,Height);end;end;

procedure TopologyAddPathGameObjectByHandle(Handle:Integer);stdcall;
var Item:Pointer;
begin Item:=Current.ResolveActor(Handle);if(Item<>nil)and(Current.Scene.Context.Pool.Topology<>nil)then Current.Scene.Context.Pool.Topology.AddObject(Item);end;

procedure TopologyClearPathGameObjects;stdcall;
begin if Current.Scene.Context.Pool.Topology<>nil then Current.Scene.Context.Pool.Topology.ClearObjects;end;

procedure TopologyAddPathGroupByHandle(Handle:Integer);stdcall;
var Item:Pointer;
begin Item:=Current.ResolveGroup(Handle);if(Item<>nil)and(Current.Scene.Context.Pool.Topology<>nil)then Current.Scene.Context.Pool.Topology.AddGroup(Item);end;

procedure TopologyClearPathGroups;stdcall;
begin if Current.Scene.Context.Pool.Topology<>nil then Current.Scene.Context.Pool.Topology.ClearGroups;end;

procedure TopologyGetPath;stdcall;
begin if Current.Scene.Context.Pool.Topology<>nil then Current.Scene.Context.Pool.Topology.PlanDefault;end;

procedure TopologyGetPathExt(Mode:Integer;Context:Integer;Name:AnsiString);stdcall;
var Flags:Integer;
begin if Current.Scene.Context.Pool.Topology<>nil then begin Flags:=Lookup(FlagsTable^,Name,Current.Scene.Context.Pool.Topology.NativeContext.Flags);Current.Scene.Context.Pool.Topology.Plan(Mode,Context,Byte(Flags));end;end;

procedure TopologyBuild;stdcall;
begin if Current.Scene.Context.Pool.Topology<>nil then Current.Scene.Context.Pool.Topology.Rebuild;end;

procedure TopologyRecalcAllQuadTrees;stdcall;
begin if Current.Scene.Context.Pool<>nil then begin Current.Scene.Context.Pool.UpdateProfiles:=True;Current.Scene.Context.Pool.RebuildAll;end;end;

procedure TopologyUpdate(X0:Single;Y0:Single;X1:Single;Y1:Single);stdcall;
var Topo:TApiTopology;A,B,C,D:Integer;
begin if Current.Scene.Context.Pool.Topology<>nil then begin Topo:=Current.Scene.Context.Pool.Topology;A:=GridRound(2*X0+Topo.Width/2);B:=GridRound(2*Y0+Topo.Height/2);C:=GridRound(2*X1+Topo.Width/2);D:=GridRound(2*Y1+Topo.Height/2);Current.Scene.Context.Pool.Topology.UpdateRegion(A,B,C,D);end;end;

function TopologyGetZoneSize:Integer;stdcall;
begin if Current.Scene.Context.Pool.Topology<>nil then Result:=Current.Scene.Context.Pool.Topology.ZoneSize else Result:=0;end;

procedure TopologySetZoneSize(Value:Integer);stdcall;
begin if Current.Scene.Context.Pool.Topology<>nil then Current.Scene.Context.Pool.Topology.ZoneSize:=Value;end;

function TopologyGetMaxZoneSize:Integer;stdcall;
begin if Current.Scene.Context.Pool.Topology<>nil then Result:=Current.Scene.Context.Pool.Topology.MaxRadius else Result:=0;end;

procedure TopologySetMaxZoneSize(Value:Integer);stdcall;
begin if Current.Scene.Context.Pool.Topology<>nil then Current.Scene.Context.Pool.Topology.MaxRadius:=Value;end;

function TopologyGetTopologyQuadTree:Integer;stdcall;
begin if Current.Scene.Context.Pool.Topology<>nil then Result:=Current.Scene.Context.Pool.Topology.Mode else Result:=-1;end;

procedure TopologySetTopologyQuadTree(Value:Integer);stdcall;
begin if Current.Scene.Context.Pool.Topology<>nil then Current.Scene.Context.Pool.Topology.Mode:=Value;end;

function TopologyGetPathQuadTree:Integer;stdcall;
begin if Current.Scene.Context.Pool.Topology<>nil then Result:=Current.Scene.Context.Pool.Topology.OtherIndex else Result:=-1;end;

procedure TopologySetPathQuadTree(Value:Integer);stdcall;
begin if Current.Scene.Context.Pool.Topology<>nil then Current.Scene.Context.Pool.Topology.OtherIndex:=Value;end;

function TopologyGetTopologyPriority:Integer;stdcall;
begin if Current.Scene.Context.Pool.Topology<>nil then Result:=Integer(Current.Scene.Context.Pool.Topology.Owner) else Result:=0;end;

procedure TopologySetTopologyPriority(Value:Integer);stdcall;
begin if Current.Scene.Context.Pool.Topology<>nil then Current.Scene.Context.Pool.Topology.SetOwner(Value);end;

function TopologyGetPathPriority:Integer;stdcall;
begin if Current.Scene.Context.Pool.Topology<>nil then Result:=Current.Scene.Context.Pool.Topology.OtherValue else Result:=-1;end;

procedure TopologySetPathPriority(Value:Integer);stdcall;
begin if Current.Scene.Context.Pool.Topology<>nil then Current.Scene.Context.Pool.Topology.SetOtherValue(Value);end;

function TopologyGetPosSearchRadius:Integer;stdcall;
begin if Current.Scene.Context.Pool.Topology<>nil then Result:=Current.Scene.Context.Pool.Topology.MaskMode else Result:=-1;end;

procedure TopologySetPosSearchRadius(Value:Integer);stdcall;
begin if Current.Scene.Context.Pool.Topology<>nil then Current.Scene.Context.Pool.Topology.MaskMode:=Value;end;

procedure TopologyGetBypassMap(Y:Integer;X:Integer;var Zone:Integer;var Path:Integer);stdcall;
begin if Current.Scene.Context.Pool.Topology<>nil then begin Zone:=Current.Scene.Context.Pool.Topology.Cells[Y,X].ZoneIndex;Path:=Current.Scene.Context.Pool.Topology.Cells[Y,X].PathIndex;end else begin Zone:=-1;Path:=-1;end;end;

function TopologyGetPathDistance(X0:Single;Y0:Single;X1:Single;Y1:Single;Special:Boolean):Single;stdcall;
begin if Current.Scene.Context.Pool.Topology<>nil then Result:=Current.Scene.Context.Pool.Topology.RouteDistance(Special,X0,Y0,X1,Y1)else Result:=-1;end;

function TopologyGetBufferSize:Integer;stdcall;
begin if Current.Scene.Context.Pool.Topology<>nil then Result:=Current.Scene.Context.Pool.Topology.MaskCount else Result:=0;end;

procedure TopologySetBufferSize(Value:Integer);stdcall;
begin if Current.Scene.Context.Pool.Topology<>nil then Current.Scene.Context.Pool.Topology.SetMaskCount(Value);end;

function TopologyGetConnectionRadius:Integer;stdcall;
begin if Current.Scene.Context.Pool.Topology<>nil then Result:=Current.Scene.Context.Pool.Topology.HopRadius else Result:=0;end;

procedure TopologySetConnectionRadius(Value:Integer);stdcall;
begin if Current.Scene.Context.Pool.Topology<>nil then Current.Scene.Context.Pool.Topology.SetHopRadius(Value);end;

function TopologyGetZoneIndex(X:Single;Y:Single):Integer;stdcall;
var Obj:TPoolView;A,B:Integer;
begin if Current.Scene.Context.Pool.Topology<>nil then begin Obj:=Current.Scene.Context.Pool;A:=GridRound(2*X+Obj.Width div 2);B:=GridRound(2*Y+Obj.Height div 2);Result:=Obj.Topology.GetZone(A,B);end else Result:=-1;end;

function TopologyGetZoneIndexByArrayIndices(X:Integer;Y:Integer):Integer;stdcall;
var Topo:TApiTopology;
begin if Current.Scene.Context.Pool.Topology<>nil then begin Topo:=Current.Scene.Context.Pool.Topology;if(X>=0)and(X<Topo.Width)and(Y>=0)and(Y<Topo.Height)then Result:=Topo.GetZone(X,Y)else Result:=-1;end;end;

function TopologyGetZonesCount:Integer;stdcall;
begin if Current.Scene.Context.Pool.Topology<>nil then Result:=(High(Current.Scene.Context.Pool.Topology.Zones)+1)else Result:=0;end;

procedure TopologyGetZoneCenterByIndex(Index:Integer;var X:Single;var Y:Single);stdcall;
begin if (Current.Scene.Context.Pool.Topology<>nil)and FloatWithin(Index,0,High(Current.Scene.Context.Pool.Topology.Zones)) then begin X:=Current.Scene.Context.Pool.Topology.Zones[Index].CenterX;Y:=Current.Scene.Context.Pool.Topology.Zones[Index].CenterY;end else begin X:=0;Y:=0;end;end;

function TopologyGetZoneTrackPointsCountByIndex(Index:Integer):Integer;stdcall;
begin if (Current.Scene.Context.Pool.Topology<>nil)and FloatWithin(Index,0,High(Current.Scene.Context.Pool.Topology.Zones))then Result:=(High(Current.Scene.Context.Pool.Topology.Zones[Index].Route)+1)else Result:=0;end;

procedure TopologyGetZoneTrackPointCoordsByIndex(Index:Integer;PointIndex:Integer;var X:Single;var Y:Single);stdcall;
var Topo:TApiTopology;
begin if Current.Scene.Context.Pool.Topology<>nil then begin Topo:=Current.Scene.Context.Pool.Topology;if FloatWithin(Index,0,High(Topo.Zones))and FloatWithin(PointIndex,0,High(Topo.Zones[Index].Route))then begin X:=Topo.Zones[Index].Route[PointIndex].X;Y:=Topo.Zones[Index].Route[PointIndex].Y;end else begin X:=0;Y:=0;end;end else begin X:=0;Y:=0;end;end;

function TopologyGetZoneWeightByIndex(Index:Integer):Single;stdcall;
begin if (Current.Scene.Context.Pool.Topology<>nil)and FloatWithin(Index,0,High(Current.Scene.Context.Pool.Topology.Zones))then Result:=TWeightView(Current.Scene.Context.Pool.Topology.Zones[Index]).Weight else Result:=0;end;

procedure TopologySetZoneWeightByIndex(Index:Integer;Value:Single);stdcall;
begin if (Current.Scene.Context.Pool.Topology<>nil)and FloatWithin(Index,0,High(Current.Scene.Context.Pool.Topology.Zones))then TWeightView(Current.Scene.Context.Pool.Topology.Zones[Index]).Weight:=Value;end;

function TopologyGetZoneBufferByIndex(Index:Integer):Integer;stdcall;
begin if (Current.Scene.Context.Pool.Topology<>nil)and FloatWithin(Index,0,High(Current.Scene.Context.Pool.Topology.Zones))then Result:=Integer(Current.Scene.Context.Pool.Topology.Zones[Index].Masks)else Result:=0;end;

function TopologyGetZoneConnectionsCountByIndex(Index:Integer):Integer;stdcall;
begin if (Current.Scene.Context.Pool.Topology<>nil)and FloatWithin(Index,0,High(Current.Scene.Context.Pool.Topology.Zones))then Result:=(High(Current.Scene.Context.Pool.Topology.Zones[Index].Hops)+1)else Result:=0;end;

function TopologyGetZoneConnectionByIndex(Index:Integer;Item:Integer):Integer;stdcall;
begin if (Current.Scene.Context.Pool.Topology<>nil)and FloatWithin(Index,0,High(Current.Scene.Context.Pool.Topology.Zones))and FloatWithin(Item,0,High(Current.Scene.Context.Pool.Topology.Zones[Index].Hops))then Result:=Current.Scene.Context.Pool.Topology.Zones[Index].Hops[Item].Target else Result:=-1;end;

function TopologyGetZoneConnectionDistByIndex(Index:Integer;Item:Integer):Integer;stdcall;
begin if (Current.Scene.Context.Pool.Topology<>nil)and FloatWithin(Index,0,High(Current.Scene.Context.Pool.Topology.Zones))and FloatWithin(Item,0,High(Current.Scene.Context.Pool.Topology.Zones[Index].Hops))then Result:=Current.Scene.Context.Pool.Topology.Zones[Index].Hops[Item].Cost else Result:=-1;end;

function TopologyGetZoneNeighboursCountByIndex(Index:Integer):Integer;stdcall;
begin if (Current.Scene.Context.Pool.Topology<>nil)and FloatWithin(Index,0,High(Current.Scene.Context.Pool.Topology.Zones))then Result:=(High(Current.Scene.Context.Pool.Topology.Zones[Index].Neighbours)+1)else Result:=0;end;

function TopologyGetZoneNeighbourByIndex(Index:Integer;Item:Integer):Integer;stdcall;
begin if (Current.Scene.Context.Pool.Topology<>nil)and FloatWithin(Index,0,High(Current.Scene.Context.Pool.Topology.Zones))and FloatWithin(Item,0,High(Current.Scene.Context.Pool.Topology.Zones[Index].Neighbours))then Result:=Current.Scene.Context.Pool.Topology.Zones[Index].Neighbours[Item].Target else Result:=-1;end;

function TopologyGetZoneNeedPathByIndex(Index:Integer):Boolean;stdcall;
begin if (Current.Scene.Context.Pool.Topology<>nil)and FloatWithin(Index,0,High(Current.Scene.Context.Pool.Topology.Zones))then Result:=Current.Scene.Context.Pool.Topology.Zones[Index].Flag02D else Result:=False;end;

procedure TopologySetZoneNeedPathByIndex(Index:Integer;Value:Boolean);stdcall;
begin if (Current.Scene.Context.Pool.Topology<>nil)and FloatWithin(Index,0,High(Current.Scene.Context.Pool.Topology.Zones))then Current.Scene.Context.Pool.Topology.Zones[Index].Flag02D:=Value;end;

procedure TopologyGetZoneExtents(Index:Integer;var Left:Integer;var Top:Integer;var Right:Integer;var Bottom:Integer);stdcall;
begin if (Current.Scene.Context.Pool.Topology<>nil)and FloatWithin(Index,0,High(Current.Scene.Context.Pool.Topology.Zones))then with Current.Scene.Context.Pool.Topology.Zones[Index]do begin Left:=MinX;Top:=MinY;Right:=MaxX;Bottom:=MaxY;end else begin Left:=-1;Top:=-1;Right:=-1;Bottom:=-1;end;end;

function TopologyGetZoneCheckedByIndex(Index:Integer):Boolean;stdcall;
begin if (Current.Scene.Context.Pool.Topology<>nil)and FloatWithin(Index,0,High(Current.Scene.Context.Pool.Topology.Zones))then Result:=Current.Scene.Context.Pool.Topology.Zones[Index].Visited else Result:=False;end;

procedure TopologySetZoneCheckedByIndex(Index:Integer;Value:Boolean);stdcall;
begin if (Current.Scene.Context.Pool.Topology<>nil)and FloatWithin(Index,0,High(Current.Scene.Context.Pool.Topology.Zones))then Current.Scene.Context.Pool.Topology.Zones[Index].Visited:=Value;end;

function TopologyGetZoneRegionByIndex(Index:Integer):Integer;stdcall;
begin if (Current.Scene.Context.Pool.Topology<>nil)and FloatWithin(Index,0,High(Current.Scene.Context.Pool.Topology.Zones))then Result:=Current.Scene.Context.Pool.Topology.Zones[Index].Component else Result:=-1;end;

procedure TopologySetZoneRegionByIndex(Index:Integer;Value:Integer);stdcall;
begin if (Current.Scene.Context.Pool.Topology<>nil)and FloatWithin(Index,0,High(Current.Scene.Context.Pool.Topology.Zones))then Current.Scene.Context.Pool.Topology.Zones[Index].Component:=Value;end;

function TopologyGetPositionInRegion(X:Single;Y:Single;Region:Integer;Radius:Integer;var AX:Single;var AY:Single):Boolean;stdcall;
begin if Current.Scene.Context.Pool.Topology<>nil then Result:=Current.Scene.Context.Pool.Topology.AdjustToComponent(Region,Radius,X,Y,AX,AY)else begin Result:=False;AX:=0;AY:=0;end;end;

function TopologyGetDistValue(X:Single;Y:Single):Integer;stdcall;
var Obj:TApiTopology;A,B:Integer;
begin if Current.Scene.Context.Pool.Topology<>nil then begin Obj:=Current.Scene.Context.Pool.Topology;A:=GridRound(2*X+Obj.Width div 2);B:=GridRound(2*Y+Obj.Height div 2);Result:=Obj.GetPath(A,B);end else Result:=-1;end;

function TopologyGetZonesPath(Start:Integer;Goal:Integer):Boolean;stdcall;
var Topo:TApiTopology;I:Integer;
begin if Current.Scene.Context.Pool.Topology<>nil then begin Topo:=Current.Scene.Context.Pool.Topology;if FloatWithin(Start,0,High(Topo.Zones))and FloatWithin(Goal,0,High(Topo.Zones))then begin for I:=0 to High(Topo.Zones)-1 do Topo.Zones[I].Flag02D:=False;Topo.Zones[Goal].Flag02D:=True;Topo.HopSearch(Start,False);Result:=High(Topo.Zones[Goal].Route)>=0;end else Result:=False;end;end;

procedure TopologyGetPathToZone(Index:Integer);stdcall;
begin if (Current.Scene.Context.Pool.Topology<>nil)and FloatWithin(Index,0,High(Current.Scene.Context.Pool.Topology.Zones))then Current.Scene.Context.Pool.Topology.HopSearch(Index,False);end;

function TopologyGetZonesWeightPath(Start:Integer;Goal:Integer):Boolean;stdcall;
begin if(Current.Scene.Context.Pool.Topology<>nil)and Within(Start,0,High(Current.Scene.Context.Pool.Topology.Zones))and Within(Goal,0,High(Current.Scene.Context.Pool.Topology.Zones))then Result:=Current.Scene.Context.Pool.Topology.FindTarget(Start,Goal)else Result:=False;end;

function TopologyGetWeightPathFromZone(Start:Integer;Expand:Boolean):Integer;stdcall;
begin if(Current.Scene.Context.Pool.Topology<>nil)and Within(Start,0,High(Current.Scene.Context.Pool.Topology.Zones))then Result:=Current.Scene.Context.Pool.Topology.WeightedSearch(Start,Expand)else Result:=-1;end;

function TopologyGetZonesGraphDist(Start:Integer;Goal:Integer;Limit:Integer):Integer;stdcall;
begin if Current.Scene.Context.Pool.Topology<>nil then Result:=Current.Scene.Context.Pool.Topology.GraphDistance(Start,Goal,Limit)else Result:=-1;end;

procedure TopologyGetPathAroundCollision(X0:Single;Y0:Single;X1:Single;Y1:Single);stdcall;
var Points:TTrackPoints;Pool:TPoolView;Saved:Integer;
begin if Current.Scene.Context.Pool.Topology<>nil then begin Pool:=Current.Scene.Context.Pool;Saved:=Pool.Collision.Angle;Pool.Collision.Angle:=Pool.Topology.OtherValue;Pool.Topology.BuildContourRoute(Points,X0,Y0,X1,Y1);Pool.Collision.Angle:=Saved;end;end;

procedure TopologySaveToFile(const Name:AnsiString);stdcall;
begin if Current.Scene.Context.Pool.Topology<>nil then Current.Scene.Context.Pool.Topology.SaveToFile(Name);end;

procedure TopologyLoadFromFile(const Name:AnsiString);stdcall;
begin if Current.Scene.Context.Pool.Topology<>nil then Current.Scene.Context.Pool.Topology.LoadFromFile(Name);end;
end.
