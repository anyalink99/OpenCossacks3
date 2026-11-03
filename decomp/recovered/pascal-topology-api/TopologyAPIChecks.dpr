program TopologyAPIChecks;
{$APPTYPE CONSOLE}
uses SysUtils,Math,C3TopologyStorage,C3TopologyAPI;
const ExpectedMissingZoneSize=0;ExpectedZeroColumn=True;
var Checks,Cases,AllCalls:Integer;Calls:array[TOperation]of Integer;Last:array[TOperation,0..9]of Integer;
 Thread,OtherThread:TScriptThread;Pool:TPoolView;Topo,OtherTopo:TApiTopology;
 Names:TFlagNames;Alternate,FailFlags,FailContour,FailCreate:Boolean;Held:TTrackPoints;
procedure Check(Value:Boolean;const Text:AnsiString);begin Inc(Checks);if not Value then raise Exception.Create(Text);end;
function RC(const S:AnsiString):Integer;begin if Pointer(S)=nil then Result:=0 else Result:=PInteger(Integer(Pointer(S))-8)^;end;
function Hook(Op:TOperation;Instance:Pointer;const Args:array of Integer):Integer;
var I:Integer;S:AnsiString;P:^TTrackPoints;
begin
 Inc(AllCalls);Inc(Calls[Op]);if Op in [aoAddObject,aoAddGroup,aoClearObjects,aoClearGroups,aoPlanDefault,aoPlan,aoRebuild,aoUpdate,aoContext,aoDistance,aoAdjust,aoHop,aoFind,aoWeighted,aoGraph,aoContour,aoSave,aoLoad]then Check(Instance=Topo,'retained topology self');if Op in [aoActor,aoGroup]then Check(Instance=Thread,'resolver self');if Op=aoRebuildAll then Check(Instance=Pool,'rebuild pool self');for I:=0 to High(Args)do Last[Op,I]:=Args[I];Result:=0;
 case Op of
 aoCurrent:if Alternate and(Calls[aoCurrent]>1)then Result:=Integer(OtherThread)else Result:=Integer(Thread);
 aoActor:if Args[0]=44 then Result:=$1234;
 aoGroup:if Args[0]=55 then Result:=$5678;
 aoNew:begin Check(Instance<>nil,'constructor self');if FailCreate then raise Exception.Create('owned constructor failure');TApiTopology(Instance).Width:=Args[1];TApiTopology(Instance).Height:=Args[2];end;
 aoContext:Result:=Integer(Pool.Collision);
 aoFlags:begin
  Check(Instance=@Names[0],'open array pointer');Check(Args[0]=7,'open array high');
  if FailFlags then raise Exception.Create('owned lookup failure');S:=AnsiString(Pointer(Args[1]));Result:=Args[2];for I:=0 to 7 do if S=Names[I]then begin Result:=I;Break;end;
 end;
 aoDistance:Result:=17;
 aoAdjust:begin PSingle(Args[4])^:=12.5;PSingle(Args[5])^:=-3.25;Result:=1;end;
 aoFind:Result:=1;
 aoWeighted:Result:=42;
 aoGraph:Result:=57;
 aoContour:begin P:=Pointer(Args[0]);SetLength(P^,1);P^[0].X:=81;Held:=P^;if FailContour then raise Exception.Create('owned contour failure');end;
 end;
end;
function Storage(Op:TStorageOperation;Instance,A,B,C,D:Pointer):Pointer;
begin Check(Op=soChanged,'only retained changed callback');Result:=nil;end;
function NewThread:TScriptThread;
begin Result:=TScriptThread.Create;Result.Scene:=TScene.Create;Result.Scene.Context:=TWorldContext.Create;end;
procedure FreeThread(T:TScriptThread);begin T.Scene.Context.Free;T.Scene.Free;T.Free;end;
procedure Missing;
var X,Y:Single;A,B,C,D:Integer;S:AnsiString;Before:Integer;
begin
 Inc(Cases);Pool.Topology:=nil;
 Check(TopologyGetZoneSize=ExpectedMissingZoneSize,'missing zone size policy');Check(TopologyGetMaxZoneSize=0,'missing max zone');
 Check(TopologyGetTopologyQuadTree=-1,'missing topology tree');Check(TopologyGetPathQuadTree=-1,'missing path tree');Check(TopologyGetTopologyPriority=0,'missing topology priority');Check(TopologyGetPathPriority=-1,'missing path priority');Check(TopologyGetPosSearchRadius=-1,'missing position radius');Check(TopologyGetBufferSize=0,'missing buffer');Check(TopologyGetConnectionRadius=0,'missing connection radius');
 TopologySetZoneSize(5);TopologySetMaxZoneSize(5);TopologySetTopologyQuadTree(5);TopologySetPathQuadTree(5);TopologySetTopologyPriority(5);TopologySetPathPriority(5);TopologySetPosSearchRadius(5);TopologySetBufferSize(5);TopologySetConnectionRadius(5);
 TopologyClearPathGameObjects;TopologyClearPathGroups;TopologyGetPath;TopologyBuild;TopologyUpdate(1,2,3,4);
 TopologyGetBypassMap(0,0,A,B);Check((A=-1)and(B=-1),'missing bypass');Check(TopologyGetPathDistance(1,2,3,4,True)=-1,'missing distance');
 Check(TopologyGetZoneIndex(0,0)=-1,'missing world zone');Check(TopologyGetDistValue(0,0)=-1,'missing distance value');Check(TopologyGetZonesCount=0,'missing zone count');
 TopologyGetZoneCenterByIndex(0,X,Y);Check((X=0)and(Y=0),'missing center');TopologyGetZoneTrackPointCoordsByIndex(0,0,X,Y);Check((X=0)and(Y=0),'missing point');
 Check(TopologyGetZoneTrackPointsCountByIndex(0)=0,'missing points');Check(TopologyGetZoneWeightByIndex(0)=0,'missing weight');Check(TopologyGetZoneBufferByIndex(0)=0,'missing mask');Check(TopologyGetZoneConnectionsCountByIndex(0)=0,'missing links');Check(TopologyGetZoneConnectionByIndex(0,0)=-1,'missing target');Check(TopologyGetZoneConnectionDistByIndex(0,0)=-1,'missing cost');Check(TopologyGetZoneNeighboursCountByIndex(0)=0,'missing neighbours');Check(TopologyGetZoneNeighbourByIndex(0,0)=-1,'missing neighbour');
 Check(not TopologyGetZoneNeedPathByIndex(0),'missing need');Check(not TopologyGetZoneCheckedByIndex(0),'missing checked');Check(TopologyGetZoneRegionByIndex(0)=-1,'missing component');TopologySetZoneNeedPathByIndex(0,True);TopologySetZoneCheckedByIndex(0,True);TopologySetZoneRegionByIndex(0,7);TopologySetZoneWeightByIndex(0,7);
 TopologyGetZoneExtents(0,A,B,C,D);Check((A=-1)and(B=-1)and(C=-1)and(D=-1),'missing extents');Check(not TopologyGetPositionInRegion(1,2,3,4,X,Y),'missing adjust');Check((X=0)and(Y=0),'missing adjusted outputs');
 TopologyGetPathToZone(0);Check(not TopologyGetZonesWeightPath(0,0),'missing weighted route');Check(TopologyGetWeightPathFromZone(0,False)=-1,'missing weight search');Check(TopologyGetZonesGraphDist(0,1,2)=-1,'missing graph');TopologyGetPathAroundCollision(1,2,3,4);TopologySaveToFile('owned');TopologyLoadFromFile('owned');
 S:=StringOfChar('q',31);Before:=RC(S);TopologyGetPathExt(1,2,S);Check(RC(S)=Before,'missing extended name balance');
 { GetZoneIndexByArrayIndices and GetZonesPath deliberately have no initialized
   missing-topology result in the original; no fixture invents a return value. }
 Pool.Topology:=Topo;
end;
procedure Properties;
var Parent:TParent;
begin
 Inc(Cases);Parent:=TParent.Create;GetMem(Parent.Entries,16*12);FillChar(Parent.Entries^,16*12,0);Topo.Parent:=Parent;
 TopologySetZoneSize(3);Check(TopologyGetZoneSize=3,'zone size');TopologySetMaxZoneSize(4);Check(TopologyGetMaxZoneSize=4,'max size');
 TopologySetTopologyQuadTree(2);TopologySetPathQuadTree(3);Check(TopologyGetTopologyQuadTree=2,'tree mode');Check(TopologyGetPathQuadTree=3,'path tree mode');
 TopologySetTopologyPriority(41);TopologySetPathPriority(37);Check(TopologyGetTopologyPriority=41,'topology priority');Check(TopologyGetPathPriority=37,'path priority');Check(Parent.Entries^[2].Value=41,'parent priority entry');Check(Parent.Entries^[3].Value=37,'parent path entry');
 TopologySetPosSearchRadius(5);Check(TopologyGetPosSearchRadius=5,'search radius');TopologySetBufferSize(7);Check(TopologyGetBufferSize=7,'buffer size');TopologySetConnectionRadius(0);Check(TopologyGetConnectionRadius=0,'connection radius');
 Topo.Parent:=nil;FreeMem(Parent.Entries);Parent.Free;Topo.MaskCount:=0;
end;
procedure Geometry;
var I,J,A,B:Integer;X,Y:Single;
begin
 Inc(Cases);Topo.Width:=12;Topo.Height:=10;
 SetLength(Topo.ZoneMap,12,10);SetLength(Topo.PathMap,12,10);SetLength(Topo.Cells,3,4);
 for I:=0 to 11 do for J:=0 to 9 do begin Topo.ZoneMap[I,J]:=100*I+J;Topo.PathMap[I,J]:=1000+100*I+J;end;
 for I:=0 to 2 do for J:=0 to 3 do begin Topo.Cells[I,J].ZoneIndex:=10*I+J;Topo.Cells[I,J].PathIndex:=-10*I-J;TopologyGetBypassMap(I,J,A,B);Check((A=10*I+J)and(B=-10*I-J),'cell stride and output order');end;
 Check(TopologyGetZoneIndex(0.25,-1.25)=501,'pool dimensions and integer half');Check(TopologyGetDistValue(0.25,-1.25)=1602,'topology dimensions');
 if ExpectedZeroColumn then Check(TopologyGetZoneIndexByArrayIndices(0,0)=0,'zero column allowed')else Check(TopologyGetZoneIndexByArrayIndices(0,0)=-1,'edited zero column rejected');Check(TopologyGetZoneIndexByArrayIndices(11,9)=1109,'last cell');Check(TopologyGetZoneIndexByArrayIndices(12,9)=-1,'out of width');Check(TopologyGetZoneIndexByArrayIndices(-1,0)=-1,'negative index');
 TopologyUpdate(-4.125,-3.125,2.375,4.375);Check((Last[aoUpdate,0]=-3)and(Last[aoUpdate,1]=-2)and(Last[aoUpdate,2]=10)and(Last[aoUpdate,3]=13),'floor and update coordinate order');
 Check(TopologyGetPathDistance(1.25,-2.5,3.75,-4,True)=17,'distance result');Check(Last[aoDistance,0]=1,'distance flag');X:=1.25;Check(Last[aoDistance,1]=PInteger(@X)^,'distance coordinate bits');X:=-2.5;Check(Last[aoDistance,2]=PInteger(@X)^,'distance y0');X:=3.75;Check(Last[aoDistance,3]=PInteger(@X)^,'distance x1');X:=-4;Check(Last[aoDistance,4]=PInteger(@X)^,'distance y1');
 Check(TopologyGetPositionInRegion(1.25,2.5,7,8,X,Y),'adjust result');Check((X=12.5)and(Y=-3.25),'adjust output forwarding');Check((Last[aoAdjust,0]=7)and(Last[aoAdjust,1]=8),'region/radius order');X:=1.25;Check(Last[aoAdjust,2]=PInteger(@X)^,'region input x');Y:=2.5;Check(Last[aoAdjust,3]=PInteger(@Y)^,'region input y');
 Check(TopologyGetZonesGraphDist(1,2,3)=57,'graph return');Check((Last[aoGraph,0]=1)and(Last[aoGraph,1]=2)and(Last[aoGraph,2]=3),'graph parameters');
end;
procedure Zones;
var I,J,K,A,B,C,D:Integer;X,Y:Single;Valid:Boolean;
begin
 SetLength(Topo.Zones,3);
 for I:=0 to 2 do begin
  Topo.Zones[I]:=TZone.Create(nil);with Topo.Zones[I]do begin CenterX:=I+0.25;CenterY:=-I-0.5;MinX:=21;MinY:=41;MaxX:=31;MaxY:=51;Component:=I+10;Flag02D:=False;Visited:=False;SetLength(Route,3);SetLength(Hops,2);SetLength(Neighbours,2);end;
  for J:=0 to 2 do begin Topo.Zones[I].Route[J].X:=10*I+J+0.25;Topo.Zones[I].Route[J].Y:=-10*I-J-0.5;end;
  for J:=0 to 1 do begin Topo.Zones[I].Hops[J].Target:=J;Topo.Zones[I].Hops[J].Cost:=11*(J+1);Topo.Zones[I].Neighbours[J].Target:=J;end;
 end;
 Check(TopologyGetZonesCount=3,'zone count');TopologySetBufferSize(3);
 for I:=-1 to 3 do begin
  Inc(Cases);Valid:=(I>=0)and(I<3);TopologyGetZoneCenterByIndex(I,X,Y);
  if Valid then begin Check((X=I+0.25)and(Y=-I-0.5),'center');Check(TopologyGetZoneTrackPointsCountByIndex(I)=3,'point count');Check(TopologyGetZoneConnectionsCountByIndex(I)=2,'connection count');Check(TopologyGetZoneNeighboursCountByIndex(I)=2,'neighbour count');Check(TopologyGetZoneBufferByIndex(I)=Integer(Topo.Zones[I].Masks),'mask pointer');Check(PByte(Topo.Zones[I].Masks)^=0,'mask allocation zero fill');end
  else begin Check((X=0)and(Y=0),'invalid center');Check(TopologyGetZoneTrackPointsCountByIndex(I)=0,'invalid point count');Check(TopologyGetZoneConnectionsCountByIndex(I)=0,'invalid connection count');Check(TopologyGetZoneNeighboursCountByIndex(I)=0,'invalid neighbour count');Check(TopologyGetZoneBufferByIndex(I)=0,'invalid mask pointer');end;
  TopologySetZoneWeightByIndex(I,-2.5);TopologySetZoneNeedPathByIndex(I,True);TopologySetZoneCheckedByIndex(I,True);TopologySetZoneRegionByIndex(I,77);
  if Valid then begin Check(TopologyGetZoneWeightByIndex(I)=-2.5,'weight bits');Check(TopologyGetZoneNeedPathByIndex(I),'need flag');Check(TopologyGetZoneCheckedByIndex(I),'visited flag');Check(TopologyGetZoneRegionByIndex(I)=77,'region');end
  else begin Check(TopologyGetZoneWeightByIndex(I)=0,'invalid weight');Check(not TopologyGetZoneNeedPathByIndex(I),'invalid need');Check(not TopologyGetZoneCheckedByIndex(I),'invalid visited');Check(TopologyGetZoneRegionByIndex(I)=-1,'invalid region');end;
  TopologyGetZoneExtents(I,A,B,C,D);if Valid then Check((A=21)and(B=41)and(C=31)and(D=51),'extents order')else Check((A=-1)and(B=-1)and(C=-1)and(D=-1),'invalid extents');
  for J:=-1 to 3 do begin
   Inc(Cases);TopologyGetZoneTrackPointCoordsByIndex(I,J,X,Y);
   if Valid and(J>=0)and(J<3)then Check((X=10*I+J+0.25)and(Y=-10*I-J-0.5),'point stride/order')else Check((X=0)and(Y=0),'invalid point outputs');
   if Valid and(J>=0)and(J<2)then begin Check(TopologyGetZoneConnectionByIndex(I,J)=J,'connection target');Check(TopologyGetZoneConnectionDistByIndex(I,J)=11*(J+1),'connection distance');Check(TopologyGetZoneNeighbourByIndex(I,J)=J,'neighbour stride28');end
   else begin Check(TopologyGetZoneConnectionByIndex(I,J)=-1,'invalid target');Check(TopologyGetZoneConnectionDistByIndex(I,J)=-1,'invalid distance');Check(TopologyGetZoneNeighbourByIndex(I,J)=-1,'invalid neighbour');end;
  end;
 end;
 for I:=-1 to 3 do for J:=-1 to 3 do begin
  Inc(Cases);for K:=0 to 2 do Topo.Zones[K].Flag02D:=True;
  Check(TopologyGetZonesPath(I,J)=((I>=0)and(I<3)and(J>=0)and(J<3)),'zone path validation');
  if(I>=0)and(I<3)and(J>=0)and(J<3)then begin Check(Topo.Zones[2].Flag02D,'legacy High-1 preserves last flag');for K:=0 to 1 do Check(Topo.Zones[K].Flag02D=(K=J),'goal marker and cleared prefix');end;
  Check(TopologyGetZonesWeightPath(I,J)=((I>=0)and(I<3)and(J>=0)and(J<3)),'weighted pair validation');
 end;
 Inc(Cases);Check(TopologyGetZonesWeightPath(0,2),'explicit ordered search');Check((Last[aoFind,0]=0)and(Last[aoFind,1]=2),'ordered source target');Inc(Cases);Check(TopologyGetWeightPathFromZone(1,False)=42,'weighted false expansion');Check((Last[aoWeighted,0]=1)and(Last[aoWeighted,1]=0),'weighted arguments');Inc(Cases);TopologyGetPathToZone(1);Check((Last[aoHop,0]=1)and(Last[aoHop,1]=0),'hop arguments');for I:=-1 to 3 do begin Inc(Cases);A:=Calls[aoHop];TopologyGetPathToZone(I);Check(Calls[aoHop]=A+Ord((I>=0)and(I<3)),'single zone dispatch');if(I>=0)and(I<3)then Check(TopologyGetWeightPathFromZone(I,True)=42,'weighted source result')else Check(TopologyGetWeightPathFromZone(I,True)=-1,'weighted source invalid');end;
end;
procedure Dispatch;
var Before,I:Integer;S:AnsiString;Raised:Boolean;
begin
 Inc(Cases);Before:=Calls[aoAddObject];TopologyAddPathGameObjectByHandle(0);Check(Calls[aoAddObject]=Before,'nil actor skipped');TopologyAddPathGameObjectByHandle(44);Check(Last[aoAddObject,0]=$1234,'actor handle forwarded');
 TopologyAddPathGroupByHandle(55);Check(Last[aoAddGroup,0]=$5678,'group handle forwarded');Before:=Calls[aoAddGroup];TopologyAddPathGroupByHandle(0);Check(Calls[aoAddGroup]=Before,'nil group skipped');
 TopologyClearPathGameObjects;TopologyClearPathGroups;TopologyGetPath;TopologyBuild;TopologyRecalcAllQuadTrees;Check(Pool.UpdateProfiles,'recalc dirty flag');
 S:='flag3';TopologyGetPathExt(7,11,S);Check((Last[aoPlan,0]=7)and(Last[aoPlan,1]=11)and(Last[aoPlan,2]=3),'extended plan flags');
 S:=StringOfChar('x',31);Before:=RC(S);Pool.Collision.Flags:=$E7;TopologyGetPathExt(-2,17,S);Check(Last[aoPlan,2]=$E7,'fallback widened byte');Check(RC(S)=Before,'name reference balanced');
 FailFlags:=True;Raised:=False;try TopologyGetPathExt(1,2,S);except on E:Exception do Raised:=E.Message='owned lookup failure';end;FailFlags:=False;Check(Raised,'lookup exception');Check(RC(S)=Before,'exception name balance');
 TopologySaveToFile(S);TopologyLoadFromFile(S);Check(AnsiString(Pointer(Last[aoSave,0]))=S,'save filename');Check(AnsiString(Pointer(Last[aoLoad,0]))=S,'load filename');
 Pool.Collision.Angle:=37;Topo.OtherValue:=-5;TopologyGetPathAroundCollision(1,2,3,4);Check(Pool.Collision.Angle=37,'normal angle restored');Check((Last[aoContour,1]=$3F800000)and(Last[aoContour,2]=$40000000)and(Last[aoContour,3]=$40400000)and(Last[aoContour,4]=$40800000),'contour coordinate order');Check(Length(Held)=1,'contour managed output');Check(PInteger(Integer(Pointer(Held))-8)^=1,'temporary array finalized');Held:=nil;
 FailContour:=True;Raised:=False;try TopologyGetPathAroundCollision(1,2,3,4);except on E:Exception do Raised:=E.Message='owned contour failure';end;FailContour:=False;Check(Raised,'contour exception');Check(Pool.Collision.Angle=-5,'legacy angle not restored on exception');Check(PInteger(Integer(Pointer(Held))-8)^=1,'exception array finalized');Held:=nil;
 OtherThread:=NewThread;OtherThread.Scene.Context.Pool:=TPoolView.Create;OtherTopo:=TApiTopology.Create(nil,1,1);OtherThread.Scene.Context.Pool.Topology:=OtherTopo;OtherTopo.ZoneSize:=92;Alternate:=True;Calls[aoCurrent]:=0;Check(TopologyGetZoneSize=92,'repeated current lookup not cached');Alternate:=False;OtherTopo.Free;OtherThread.Scene.Context.Pool.Free;FreeThread(OtherThread);
 for I:=0 to 2 do Topo.Zones[I].Free;SetLength(Topo.Zones,0);
end;
var I,Total:Integer;Op:TOperation;Saved:TApiTopology;
begin
 ApiModels:=True;ApiHook:=Hook;StorageModels:=True;StorageHook:=Storage;
 Thread:=NewThread;Pool:=TPoolView.Create;Thread.Scene.Context.Pool:=Pool;Pool.Width:=11;Pool.Height:=9;Pool.Collision:=TFlagContext.Create;
 for I:=0 to 7 do Names[I]:='flag'+IntToStr(I);FlagsTable:=@Names;
 TopologyCreate;Topo:=Pool.Topology;Check((Topo.Width=11)and(Topo.Height=9),'constructor dimensions');Check(Last[aoNew,0]=Integer(Pool),'constructor parent');Check(Topo.InstanceSize=84,'full topology size');Check(Integer(@Thread.Scene)-Integer(Thread)=$4C,'thread scene offset');Check(Integer(@Thread.Scene.Context)-Integer(Thread.Scene)=$5C,'scene context offset');Check(Integer(@Pool.Topology)-Integer(Pool)=$60,'pool topology offset');Check(Integer(@Pool.UpdateProfiles)-Integer(Pool)=$65,'pool dirty offset');Check(Integer(@Pool.Collision.Flags)-Integer(Pool.Collision)=$28,'context flags offset');
 Thread.Scene.Context.Pool:=nil;TopologyCreate;TopologyRecalcAllQuadTrees;Thread.Scene.Context.Pool:=Pool;
 Saved:=Topo;FailCreate:=True;try TopologyCreate;except on E:Exception do Check(E.Message='owned constructor failure','constructor failure');end;FailCreate:=False;Check(Pool.Topology=Saved,'failed constructor preserves old pointer');
 Missing;Properties;Geometry;Zones;Dispatch;
 Topo.Free;Pool.Collision.Free;Pool.Free;FreeThread(Thread);Total:=AllCalls;
 Writeln('checks ',Checks,' model_calls ',Total,' cases ',Cases);
end.
