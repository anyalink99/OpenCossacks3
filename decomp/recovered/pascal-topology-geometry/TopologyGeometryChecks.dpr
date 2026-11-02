program TopologyGeometryChecks;
{$APPTYPE CONSOLE}
uses SysUtils,Classes,Math,C3TopologyStorage,C3TopologyPaths,C3TopologySearch,C3TopologyGeometry;
const ExpectedVersion=0;ExpectedVisibilityAdjust=False;
type
 PText=^AnsiString;
 TFixtureList=class(TGeometryObjectList)
 constructor Create;destructor Destroy;override;procedure Clear;override;
 end;
 TFixtureWorker=class(TGeometryWorker)end;
 TFixturePlayer=class(TGeometryPlayer)end;
 TFixturePlayers=class(TGeometryPlayers)end;
 TFixtureGame=class(TGeometryGame)end;
 TFixtureParent=class(TGeometryParent)end;
 TFixtureContext=class(TGeometryContext)end;
 TFixtureCollection=class(TGeometryWorkerCollection)end;
 TFixtureStream=class(TMemoryStream)
 TransferName:AnsiString;NameOffset:Int64;FailRead,FailWrite,Reads,Writes:Integer;
 function Read(var Buffer;Count:Longint):Longint;override;
 function Write(const Buffer;Count:Longint):Longint;override;
 destructor Destroy;override;
 end;
var Checks,StreamDeaths,SegmentCalls,SmoothCalls,ExpectedMode,ObstacleMask,ObstacleCalls:Integer;
 ExpectedAdjust,SegResult,FilesExist,FailSmooth,FailFileRead,FailFileWrite:Boolean;
 LastX,LastY,PriorX,PriorY:Integer;
 SourceStream:TMemoryStream;NameOwner:AnsiString;ObjectFixture:TFixtureWorker;
 PlayerFixture:TFixturePlayer;PlayersFixture:TFixturePlayers;GameFixture:TFixtureGame;
 ContextFixture:TFixtureContext;

procedure Check(Value:Boolean;const LabelText:AnsiString);
begin Inc(Checks);if not Value then raise Exception.Create(LabelText);end;
constructor TFixtureList.Create;
begin inherited Create;Capacity:=8;GetMem(Data,Capacity*4);FillChar(Data^,Capacity*4,0);end;
destructor TFixtureList.Destroy;
begin FreeMem(Data);inherited Destroy;end;
procedure TFixtureList.Clear;begin Count:=0;end;
destructor TFixtureStream.Destroy;begin Inc(StreamDeaths);inherited Destroy;end;
function TFixtureStream.Read(var Buffer;Count:Longint):Longint;
var At:Int64;Transfer:AnsiString;
begin Inc(Reads);if(FailRead>0)and(Reads=FailRead)then raise Exception.Create('fixture read failure');
At:=Position;Result:=inherited Read(Buffer,Count);
if(At=NameOffset)and(Count=4)and(TransferName<>'')then begin
 Check(PInteger(@Buffer)^=Integer(Pointer(TransferName)),'modeled managed-slot token');
 Transfer:=TransferName;PInteger(@Buffer)^:=Integer(Pointer(Transfer));Pointer(Transfer):=nil;
end;end;
function TFixtureStream.Write(const Buffer;Count:Longint):Longint;
begin Inc(Writes);if(FailWrite>0)and(Writes=FailWrite)then raise Exception.Create('fixture write failure');Result:=inherited Write(Buffer,Count);end;

function Segment(Context:Pointer;AMode:Integer;const A:TVector;var NearPoint,FarPoint:TVector;Adjust:Boolean;const B:TVector):Boolean;
begin Inc(SegmentCalls);Check(Context=ContextFixture,'segment context');Check(AMode=ExpectedMode,'segment mode');
Check((A.Y=0)and(B.Y=0),'planar vector arguments');Check(Adjust=ExpectedAdjust,'visibility adjustment policy');NearPoint:=MakeVector(A.X+0.25,17,A.Z+0.5);FarPoint:=MakeVector(B.X-0.25,23,B.Z-0.5);Result:=SegResult;end;
function Obstacle(Context:Pointer;X,Y:Integer):Boolean;
var Bit:Integer;
begin Check(Context=ContextFixture,'obstacle context');Inc(ObstacleCalls);PriorX:=LastX;PriorY:=LastY;LastX:=X;LastY:=Y;
Bit:=((Y*4+X)and 7);Result:=(ObstacleMask and(1 shl Bit))<>0;end;
function Hook(Operation:TGeometryOperation;Instance,A,B,C:Pointer):Pointer;
var S:TFixtureStream;
begin Result:=nil;case Operation of
 goWorkerPlayer:begin Check(Instance=ObjectFixture,'worker owner binding');Result:=PlayerFixture;end;
 goPlayerIndex:begin Check(Instance=PlayerFixture,'player index binding');Result:=Pointer(0);end;
 goFindObject:begin Check(Instance=PlayersFixture,'object resolver receiver');if Integer(A)=ObjectFixture.Identity then Result:=ObjectFixture;end;
 goPlayerCount:begin Check(Instance=PlayersFixture,'count receiver');Result:=Pointer(1);end;
 goGetPlayer:begin Check((Instance=PlayersFixture)and(Integer(A)=0),'player lookup');Result:=PlayerFixture;end;
 goFindWorker:begin Check(Instance=PlayerFixture.Workers,'worker collection receiver');Check(PText(A)^=NameOwner,'managed name resolver');Result:=ObjectFixture;end;
 goSmooth:begin Inc(SmoothCalls);Check(ContextFixture.Current=123,'temporary smoothing context');Check(Integer(B)=9,'alternate route mode');if FailSmooth then raise Exception.Create('fixture smooth failure');end;
 goHopSearch:begin Check((Integer(A)=1)and(Integer(B)=1),'accepted hop-search arguments');Result:=Pointer(Ord(C3TopologySearch.TSearchTopology(Instance).HopSearch(Integer(A),Boolean(B))));end;
 goExists:begin Check(PText(A)^='owned-fixture','file predicate argument');Result:=Pointer(Ord(FilesExist));end;
 goOpenFile:begin
 Check(PText(A)^='owned-fixture','file open argument');Check(Integer(C)=0,'file option');Check((Integer(B)=$FFFF)or(Integer(B)=$20),'file mode');
 S:=TFixtureStream.Create;S.NameOffset:=60;S.TransferName:=NameOwner;
 if Integer(B)=$20 then begin SourceStream.Position:=0;S.CopyFrom(SourceStream,SourceStream.Size);S.Position:=0;if FailFileRead then S.FailRead:=2;end;
 if FailFileWrite then S.FailWrite:=2;Result:=S;
 end;
 end;end;

function NewTopology(N:Integer):TGeometryTopology;
var I:Integer;
begin Result:=TGeometryTopology.Create;Result.MaskCount:=0;SetLength(Result.Zones,N);
for I:=0 to N-1do begin Result.Zones[I]:=TZone.Create(Result);Result.Zones[I].Index:=I;end;end;
procedure FreeTopology(T:TGeometryTopology);
var I:Integer;
begin for I:=0 to High(T.Zones)do T.Zones[I].Free;T.Free;end;

procedure CheckGeometry;
var T:TGeometryTopology;P:TFixtureParent;G:TGeometryGrid;M,I,X,Y,Before:Integer;A,B,C,D,SX,SY:Single;Expected,Actual:Boolean;
begin T:=NewTopology(1);P:=TFixtureParent.Create;P.Width:=4;P.Height:=4;P.Context:=ContextFixture;T.Parent:=TParent(P);
Check(Integer(@P.Context)-Integer(P)=$54,'parent context offset');Check(Integer(@ContextFixture.Current)-Integer(ContextFixture)=$14,'context state offset');
ExpectedMode:=7;for I:=0 to 1do begin SegResult:=I<>0;
ExpectedAdjust:=ExpectedVisibilityAdjust;Check(T.CanConnect(7,-1,-0.5,1,0.5)=SegResult,'visibility result');
ExpectedAdjust:=True;Check(T.Clip(7,-1,-0.5,1,0.5,A,B,C,D)=SegResult,'clip result');
Check((A=-0.75)and(B=0)and(C=0.75)and(D=0),'both clip outputs, including false result');end;
for M:=0 to 255do begin ObstacleMask:=M;
for I:=0 to 2do begin ObstacleCalls:=0;
case I of
0:begin SX:=-0.125;SY:=-0.125;Expected:=(M and(1 shl 5))=0;end;
1:begin SX:=0.5;SY:=-0.125;Expected:=((M and(1 shl 5))=0)and((M and(1 shl 6))=0);end;
else begin SX:=-0.125;SY:=0.5;Expected:=((M and(1 shl 7))=0)and((M and(1 shl 1))=0);end;end;
Actual:=T.ClearPosition(SX,SY);Check(Actual=Expected,'independent obstacle truth table');
Check((ObstacleCalls>=1)and(ObstacleCalls<=2),'short circuit bounds');
end;end;
T.Resize(4,4);T.Zones[0].Component:=17;for X:=0 to 3do for Y:=0 to 3do T.ZoneMap[X,Y]:=0;
Check(T.AdjustToComponent(-1,0,100,-100,A,B)and(A=100)and(B=-100),'negative component preserves unclamped request');
Check(T.AdjustToComponent(17,0,-0.25,-0.25,A,B)and(A=-0.25)and(B=-0.25),'same component');
Check(not T.AdjustToComponent(18,2,-0.25,-0.25,A,B),'bounded component miss');Check((A=-0.25)and(B=-0.25),'failed search retains input');
for X:=0 to 3do for Y:=0 to 3do T.ZoneMap[X,Y]:=-1;T.ZoneMap[1,0]:=0;
Check(T.AdjustToComponent(17,1,-0.25,-0.25,A,B),'only top-edge match avoids undefined native tie distance');Check((A=-0.25)and(B=-0.75),'selected cell center');
P.Width:=5;P.Height:=7;P.WorldToGrid(MakeVector(-0.25,0,-0.25),G);Check((G.X=1)and(G.Y=2),'odd-grid integer half widths');
P.Free;FreeTopology(T);end;

procedure CheckGraph;
var T:TGeometryTopology;Mask,I,J,K,Start,Goal,Limit,Edges,N,Expected,Actual:Integer;Dist:array[0..2,0..2]of Integer;
begin T:=NewTopology(3);
for Mask:=0 to 63do begin Edges:=0;for I:=0 to 2do begin SetLength(T.Zones[I].Neighbours,0);for J:=0 to 2do begin
if I=J then Dist[I,J]:=0 else begin Dist[I,J]:=100;if(Mask and(1 shl Edges))<>0then begin Dist[I,J]:=1;N:=Length(T.Zones[I].Neighbours);SetLength(T.Zones[I].Neighbours,N+1);T.Zones[I].Neighbours[N].Target:=J;end;Inc(Edges);end;
end;end;
for K:=0 to 2do for I:=0 to 2do for J:=0 to 2do if Dist[I,J]>Dist[I,K]+Dist[K,J]then Dist[I,J]:=Dist[I,K]+Dist[K,J];
for Start:=0 to 2do for Goal:=0 to 2do for Limit:=-1 to 3do begin Expected:=Dist[Start,Goal];if(Expected=100)or((Limit>=0)and(Expected>Limit))then Expected:=-1;Actual:=T.GraphDistance(Start,Goal,Limit);Check(Actual=Expected,'Floyd-Warshall distance and depth cap');end;
end;
Check(T.GraphDistance(-1,-1,0)=0,'equal invalid indices return zero first');Check(T.GraphDistance(0,9,-1)=-1,'invalid goal');Check(T.GraphDistance(-1,1,-1)=-1,'invalid start');
for I:=0 to 2do begin SetLength(T.Zones[I].Route,2);SetLength(T.Zones[I].Alternative,3);T.Zones[I].Field028:=42;end;T.ClearRoutes;
for I:=0 to 2do Check((Length(T.Zones[I].Route)=0)and(Length(T.Zones[I].Alternative)=0)and(T.Zones[I].Field028=42),'cache cleanup only');FreeTopology(T);end;

procedure CheckRoute;
var T:TGeometryTopology;P:TFixtureParent;X,Y,Before:Integer;D:Single;
begin T:=NewTopology(2);P:=TFixtureParent.Create;P.Width:=8;P.Height:=8;P.Context:=ContextFixture;T.Parent:=TParent(P);T.Mode:=7;T.OtherIndex:=9;T.OtherValue:=123;T.Resize(8,8);
for X:=0 to 7do for Y:=0 to 7do T.ZoneMap[X,Y]:=Ord(X>=4);
T.Zones[0].CenterX:=-0.5;T.Zones[1].CenterX:=0.5;
SetLength(T.Zones[1].Neighbours,1);T.Zones[1].Neighbours[0].Target:=0;SetLength(T.Zones[0].Neighbours,1);T.Zones[0].Neighbours[0].Target:=1;T.Zones[0].Neighbours[0].Ready:=True;
ExpectedAdjust:=ExpectedVisibilityAdjust;ExpectedMode:=7;SegResult:=True;Check(T.RouteDistance(False,-0.25,0,0.25,0)=0.5,'direct planar distance');
SegResult:=False;Check(T.RouteDistance(False,-0.25,0,0.25,0)=1.5,'route includes endpoint and graph segments');
ContextFixture.Current:=42;ExpectedMode:=9;Before:=SmoothCalls;Check(T.RouteDistance(True,-0.25,0,0.25,0)=1.5,'alternate mode route');Check((ContextFixture.Current=42)and(SmoothCalls=Before+1),'normal context restore');
FailSmooth:=True;try T.RouteDistance(True,-0.25,0,0.25,0);Check(False,'missing smooth failure');except on E:Exception do Check(E.Message='fixture smooth failure','smooth exception');end;
Check(ContextFixture.Current=123,'native exception retains changed context');FailSmooth:=False;ContextFixture.Current:=42;
SetLength(T.Zones[1].Neighbours,0);ExpectedMode:=7;Check(T.RouteDistance(False,-0.25,0,0.25,0)=-1,'unreachable route');Before:=SegmentCalls;Check(T.RouteDistance(False,100,0,0,0)=-1,'invalid coordinate');Check(SegmentCalls=Before,'invalid coordinate skips geometry');P.Free;FreeTopology(T);end;

procedure Put(S:TStream;V:Integer);begin S.WriteBuffer(V,4);end;
procedure CheckState;
var A,B:TGeometryTopology;LA,LB:TFixtureList;Actual,Golden:TMemoryStream;S:TFixtureStream;I,J,Before,N:Integer;Raised:Boolean;
begin A:=NewTopology(1);B:=NewTopology(1);LA:=TFixtureList.Create;LB:=TFixtureList.Create;A.WorkA:=LA;A.WorkB:=LB;B.WorkA:=LA;B.WorkB:=LB;
Check(Integer(@LA.Count)-Integer(LA)=$0C,'native list count prefix');Check(Integer(@ObjectFixture.Identity)-Integer(ObjectFixture)=$174,'worker identity prefix');Check(Integer(@ObjectFixture.Name)-Integer(ObjectFixture)=$0C,'worker name prefix');
A.Resize(2,2);A.ZoneSize:=3;A.MaxRadius:=4;A.Owner:=Pointer(5);A.OtherValue:=6;A.Mode:=7;A.OtherIndex:=8;A.MaskMode:=9;A.MaskCount:=0;A.HopRadius:=11;
LA.Add(ObjectFixture);LB.Add(ObjectFixture);N:=12;for I:=0 to 1do for J:=0 to 1do begin A.ZoneMap[I,J]:=N;A.PathMap[I,J]:=N+4;A.Cells[I,J].ZoneIndex:=N+8;A.Cells[I,J].PathIndex:=N+12;Inc(N);end;
A.Zones[0].Count:=77;A.Zones[0].Component:=9;SetLength(A.Zones[0].Route,1);A.Zones[0].Route[0].X:=0.25;A.Zones[0].Route[0].Enabled:=True;
Actual:=TMemoryStream.Create;Golden:=TMemoryStream.Create;A.Save(Actual);
Put(Golden,2);for I:=2 to 9do Put(Golden,I);Put(Golden,0);Put(Golden,11);Put(Golden,1);Put(Golden,ObjectFixture.Identity);Put(Golden,1);Put(Golden,0);Put(Golden,Integer(Pointer(NameOwner)));
for I:=12 to 19do Put(Golden,I);for I:=20 to 23do begin Put(Golden,I);Put(Golden,I+4);end;Put(Golden,1);A.Zones[0].Save(Golden);Put(Golden,ExpectedVersion);
Check(Actual.Size=Golden.Size,'independent wire size');Check(CompareMem(Actual.Memory,Golden.Memory,Actual.Size),'independent header/lists/grids/cells/trailer and accepted zone payload');
S:=TFixtureStream.Create;S.NameOffset:=60;S.TransferName:=NameOwner;Actual.Position:=0;S.CopyFrom(Actual,Actual.Size);S.Position:=0;B.Load(S);Check(S.Position=S.Size,'full stream consumed');
Check((LA.Count=1)and(LB.Count=1)and(LA.Get(0)=ObjectFixture)and(LB.Get(0)=ObjectFixture),'identifier resolution and list clear/add');Check((B.Width=2)and(B.Height=2)and(B.Owner=Pointer(5))and(B.HopRadius=11),'loaded scalars');
for I:=0 to 1do for J:=0 to 1do Check((B.ZoneMap[I,J]=A.ZoneMap[I,J])and(B.PathMap[I,J]=A.PathMap[I,J])and(B.Cells[I,J].ZoneIndex=A.Cells[I,J].ZoneIndex)and(B.Cells[I,J].PathIndex=A.Cells[I,J].PathIndex),'loaded grid state');Check((B.Zones[0].Count=77)and(B.Zones[0].Component=9)and(Length(B.Zones[0].Route)=1),'existing zone restored');S.Free;
SourceStream:=Actual;FilesExist:=False;Before:=StreamDeaths;B.LoadFromFile('owned-fixture');Check(StreamDeaths=Before,'missing file does not open stream');FilesExist:=True;B.LoadFromFile('owned-fixture');Check(StreamDeaths=Before+1,'load wrapper disposes stream');A.SaveToFile('owned-fixture');Check(StreamDeaths=Before+2,'save wrapper disposes stream');
FailFileWrite:=True;Raised:=False;try A.SaveToFile('owned-fixture');except on E:Exception do Raised:=E.Message='fixture write failure';end;Check(Raised and(StreamDeaths=Before+3),'save failure closes stream');FailFileWrite:=False;
FailFileRead:=True;Raised:=False;B.Width:=99;B.Height:=99;try B.LoadFromFile('owned-fixture');except on E:Exception do Raised:=E.Message='fixture read failure';end;Check(Raised and(StreamDeaths=Before+4),'load failure closes stream');Check((B.Width=2)and(B.Height=99),'read exception preserves partial prefix');FailFileRead:=False;
A.Save(nil);B.Load(nil);Actual.Free;Golden.Free;LA.Free;LB.Free;A.WorkA:=nil;A.WorkB:=nil;B.WorkA:=nil;B.WorkB:=nil;FreeTopology(A);FreeTopology(B);end;

begin
try GeometryModels:=True;GeometryHook:=Hook;SegmentQuery:=Segment;ObstacleQuery:=Obstacle;StorageModels:=True;SearchModels:=True;
ContextFixture:=TFixtureContext.Create;ObjectFixture:=TFixtureWorker.Create;ObjectFixture.Identity:=314;NameOwner:='fixture-'+IntToStr(314);ObjectFixture.Name:=NameOwner;
PlayerFixture:=TFixturePlayer.Create;PlayerFixture.Workers:=TFixtureCollection.Create;PlayersFixture:=TFixturePlayers.Create;GameFixture:=TFixtureGame.Create;GameFixture.Players:=PlayersFixture;GeometryGame:=@GameFixture;
CheckGeometry;CheckGraph;CheckRoute;CheckState;
GameFixture.Free;PlayersFixture.Free;PlayerFixture.Workers.Free;PlayerFixture.Free;ObjectFixture.Free;ContextFixture.Free;
Writeln('checks ',Checks,' models ',GeometryModelCalls);
except on E:Exception do begin Writeln(E.ClassName,': ',E.Message);Halt(1);end;end;end.
