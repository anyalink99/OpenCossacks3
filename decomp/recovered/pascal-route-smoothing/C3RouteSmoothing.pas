unit C3RouteSmoothing;
interface
uses SysUtils,Math,C3TopologyStorage;
type
 TVector=record X,Y,Z:Single;end;
 TGrid=packed record X,Y:Integer;end;
 { Two readonly8-byte lanes per owning16-byte TTrackPoint. Never allocate/free this view. }
 TPointLane=record X,Y:Single;end;TPointLanes=array[0..0]of TPointLane;PPointLanes=^TPointLanes;
 TPlannerParent=class Width,Height:Integer;Gap00C:array[0..71]of Byte;Context:Pointer;
 procedure WorldToGrid(const Point:TVector;var Grid:TGrid);
 end;
 TPlanner=class(TTopology)
 function Clip(AMode:Integer;X0,Y0,X1,Y1:Single;var AX,AY,BX,BY:Single):Boolean;
 function ClearPosition(X,Y:Single):Boolean;
 function BuildContour(var Points:TTrackPoints;SX,SY,EX,EY:Single):Boolean;
 function Smooth(var Points:TTrackPoints;AMode:Integer):Boolean;
 end;
 TClipQuery=function(Instance:TPlanner;Mode:Integer;X0,Y0,X1,Y1:Single;var AX,AY,BX,BY:Single):Boolean;
 TClearQuery=function(Instance:TPlanner;X,Y:Single):Boolean;
 TContourQuery=function(Instance:TPlanner;var Points:TTrackPoints;SX,SY,EX,EY:Single):Boolean;
 TGridQuery=procedure(Instance:TPlannerParent;const Point:TVector;var Grid:TGrid);
 TIntersectQuery=function(var X,Y:Single;AX,AY,BX,BY,CX,CY,DX,DY:Single):Boolean;
var SmoothingModels:Boolean=False;SmoothingModelCalls,MinimumCalls:Integer;LastMinimumCap:Single;
 SmoothingClip:TClipQuery;SmoothingClear:TClearQuery;SmoothingContour:TContourQuery;
 SmoothingGrid:TGridQuery;SmoothingIntersect:TIntersectQuery;
function MakeVector(X,Y,Z:Single):TVector;
function VectorLength(const A:TVector):Single;
function PlanarDistance(const A,B:TVector):Single;
function SubtractVector(const A,B:TVector):TVector;
procedure NormalizeVector(var A:TVector);
procedure ScaleVector(var A:TVector;Value:Single);
function MinimumSingle(A,B:Single):Single;
function IntersectSegments(var X,Y:Single;AX,AY,BX,BY,CX,CY,DX,DY:Single):Boolean;
implementation
procedure Gate;begin if not SmoothingModels then raise Exception.Create('Retained native smoothing service');Inc(SmoothingModelCalls);end;
procedure TPlannerParent.WorldToGrid(const Point:TVector;var Grid:TGrid);begin Gate;if not Assigned(SmoothingGrid)then raise Exception.Create('Missing grid callback');SmoothingGrid(Self,Point,Grid);end;
function TPlanner.Clip(AMode:Integer;X0,Y0,X1,Y1:Single;var AX,AY,BX,BY:Single):Boolean;begin Gate;if not Assigned(SmoothingClip)then raise Exception.Create('Missing clip callback');Result:=SmoothingClip(Self,AMode,X0,Y0,X1,Y1,AX,AY,BX,BY);end;
function TPlanner.ClearPosition(X,Y:Single):Boolean;begin Gate;if not Assigned(SmoothingClear)then raise Exception.Create('Missing clear callback');Result:=SmoothingClear(Self,X,Y);end;
function TPlanner.BuildContour(var Points:TTrackPoints;SX,SY,EX,EY:Single):Boolean;begin Gate;if not Assigned(SmoothingContour)then raise Exception.Create('Missing contour callback');Result:=SmoothingContour(Self,Points,SX,SY,EX,EY);end;
function MakeVector(X,Y,Z:Single):TVector;begin Result.X:=X;Result.Y:=Y;Result.Z:=Z;end;
function VectorLength(const A:TVector):Single;begin Result:=Sqrt(Sqr(A.X)+Sqr(A.Y)+Sqr(A.Z));end;
function PlanarDistance(const A,B:TVector):Single;begin Result:=Sqrt(Sqr(A.X-B.X)+Sqr(A.Z-B.Z));end;
function SubtractVector(const A,B:TVector):TVector;begin Result.X:=A.X-B.X;Result.Y:=A.Y-B.Y;Result.Z:=A.Z-B.Z;end;
procedure NormalizeVector(var A:TVector);var L:Single;begin L:=VectorLength(A);if L>0then begin A.X:=A.X/L;A.Y:=A.Y/L;A.Z:=A.Z/L;end;end;
procedure ScaleVector(var A:TVector;Value:Single);begin A.X:=A.X*Value;A.Y:=A.Y*Value;A.Z:=A.Z*Value;end;
function MinimumSingle(A,B:Single):Single;begin Gate;Inc(MinimumCalls);LastMinimumCap:=A;if A<B then Result:=A else Result:=B;end;
function IntersectSegments(var X,Y:Single;AX,AY,BX,BY,CX,CY,DX,DY:Single):Boolean;begin Gate;if not Assigned(SmoothingIntersect)then raise Exception.Create('Missing intersection callback');Result:=SmoothingIntersect(X,Y,AX,AY,BX,BY,CX,CY,DX,DY);end;
function TPlanner.Smooth(var Points:TTrackPoints;AMode:Integer):Boolean;
var ScratchX,ScratchY:Single;N:Integer;
 { Unreferenced native frame word -$24..-$20; keep it uninitialized. }
 Current,K,J,Next,Total,IX,IY,NativeReserved024:Integer;
 SX,SY,EX,EY,Step,BaseX,BaseY,OffsetX,OffsetY:Single;
 Temp:TTrackPoints;GridA,GridB:TGrid;
 NearPoint,FarPoint,Candidate,Near2,Far2,Direction:TVector;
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
var Visible:Boolean;
begin Result:=True;
 Current:=NextEnabled(-1);
 while(Current>=0)and(Current<High(Points))do begin
 SX:=Points[Current].X;SY:=Points[Current].Y;Next:=NextEnabled(Current);
 if Next>High(Points)then Continue;
 EX:=Points[Next].X;EY:=Points[Next].Y;
 if(SX<>EX)or(SY<>EY)then Visible:=Clip(AMode,SX,SY,EX,EY,NearPoint.X,NearPoint.Z,FarPoint.X,FarPoint.Z)else Visible:=True;
 if not Visible then begin
 Floor(2*NearPoint.X+TPlannerParent(Parent).Width/2);Floor(2*NearPoint.Z+TPlannerParent(Parent).Height/2);
 if ClearPosition(NearPoint.X,NearPoint.Z)then begin
 IX:=Floor(2*FarPoint.X+TPlannerParent(Parent).Width/2);IY:=Floor(2*FarPoint.Z+TPlannerParent(Parent).Height/2);if Blocked(IX,IY)then Visible:=True else begin SX:=FarPoint.X;SY:=FarPoint.Z;Visible:=Clip(AMode,SX,SY,EX,EY,NearPoint.X,NearPoint.Z,FarPoint.X,FarPoint.Z);end;end;
 if not Visible then begin Advance(Points,Current,FarPoint);Next:=NextEnabled(Current);
 IX:=Floor(2*FarPoint.X+TPlannerParent(Parent).Width/2);IY:=Floor(2*FarPoint.Z+TPlannerParent(Parent).Height/2);Visible:=Blocked(IX,IY);end;
 end;
 if not Visible then begin
 repeat
 Direction:=SubtractVector(FarPoint,NearPoint);Direction.Y:=0;
 if VectorLength(Direction)>0 then begin
 NormalizeVector(Direction);Step:=MinimumSingle(1,PlanarDistance(FarPoint,MakeVector(Points[Next].X,0,Points[Next].Y)));ScaleVector(Direction,Step);
 Candidate:=MakeVector(FarPoint.X+Direction.X,0,FarPoint.Z+Direction.Z);
 Visible:=Clip(AMode,FarPoint.X,FarPoint.Z,Candidate.X,Candidate.Z,Near2.X,Near2.Z,Far2.X,Far2.Z);
 Step:=PlanarDistance(FarPoint,Near2);
 if PlanarDistance(Candidate,Far2)=0 then begin
 IX:=Floor(2*Candidate.X+TPlannerParent(Parent).Width/2);IY:=Floor(2*Candidate.Z+TPlannerParent(Parent).Height/2);if Blocked(IX,IY)then begin
 Candidate:=MakeVector(Points[Next].X,0,Points[Next].Y);
 Clip(AMode,FarPoint.X,FarPoint.Z,Candidate.X,Candidate.Z,Near2.X,Near2.Z,Far2.X,Far2.Z);
 IX:=Floor(2*Far2.X+TPlannerParent(Parent).Width/2);IY:=Floor(2*Far2.Z+TPlannerParent(Parent).Height/2);
 if not Blocked(IX,IY)then FarPoint:=Far2 else begin
 Advance(Points,Current,Far2);Next:=NextEnabled(Current);
 IX:=Floor(2*Far2.X+TPlannerParent(Parent).Width/2);IY:=Floor(2*Far2.Z+TPlannerParent(Parent).Height/2);
 if not Blocked(IX,IY)then FarPoint:=Far2;end;end;
 Break;end;
 if not Visible and(Step<=1/Sqrt(2))then FarPoint:=Far2;
 end else Visible:=True;
 until Visible or(Step>1/Sqrt(2))or(PlanarDistance(Candidate,Far2)=0);
 if not BuildContour(Temp,NearPoint.X,NearPoint.Z,FarPoint.X,FarPoint.Z)then Result:=False;
 if High(Temp)>1then begin
 TPlannerParent(Parent).WorldToGrid(NearPoint,GridA);TPlannerParent(Parent).WorldToGrid(MakeVector(Points[Current].X,0,Points[Current].Y),GridB);
 if(GridA.X=GridB.X)and(GridA.Y=GridB.Y)then begin Temp[0].X:=Points[Current].X;Temp[0].Y:=Points[Current].Y;end else begin
 if Points[Current].X>NearPoint.X then OffsetX:=0.4999 else OffsetX:=0.0001;
 if Points[Current].Y>NearPoint.Z then OffsetY:=0.4999 else OffsetY:=0.0001;
 BaseX:=Floor(2*NearPoint.X)/2;BaseY:=Floor(2*NearPoint.Z)/2;
 if IntersectSegments(Candidate.X,Candidate.Z,NearPoint.X,NearPoint.Z,Points[Current].X,Points[Current].Y,BaseX,BaseY+OffsetY,BaseX+0.5,BaseY+OffsetY)then begin Temp[0].X:=Candidate.X;Temp[0].Y:=Candidate.Z;end else
 if IntersectSegments(Candidate.X,Candidate.Z,NearPoint.X,NearPoint.Z,Points[Current].X,Points[Current].Y,BaseX+OffsetX,BaseY,BaseX+OffsetX,BaseY+0.5)then begin Temp[0].X:=Candidate.X;Temp[0].Y:=Candidate.Z;end;end;
 TPlannerParent(Parent).WorldToGrid(FarPoint,GridA);IX:=Next*(SizeOf(TTrackPoint)div SizeOf(TPointLane));TPlannerParent(Parent).WorldToGrid(MakeVector(PPointLanes(Points)^[IX].X,0,PPointLanes(Points)^[IX].Y),GridB);
 if(GridA.X=GridB.X)and(GridA.Y=GridB.Y)then begin Temp[High(Temp)].X:=Points[Next].X;Temp[High(Temp)].Y:=Points[Next].Y;end else begin
 if Points[Next].X>FarPoint.X then OffsetX:=0.4999 else OffsetX:=0.0001;
 if Points[Next].Y>FarPoint.Z then OffsetY:=0.4999 else OffsetY:=0.0001;
 BaseX:=Floor(2*FarPoint.X)/2;BaseY:=Floor(2*FarPoint.Z)/2;
 if IntersectSegments(Candidate.X,Candidate.Z,FarPoint.X,FarPoint.Z,Points[Next].X,Points[Next].Y,BaseX,BaseY+OffsetY,BaseX+0.5,BaseY+OffsetY)then begin Temp[High(Temp)].X:=Candidate.X;Temp[High(Temp)].Y:=Candidate.Z;end else
 if IntersectSegments(Candidate.X,Candidate.Z,FarPoint.X,FarPoint.Z,Points[Next].X,Points[Next].Y,BaseX+OffsetX,BaseY,BaseX+OffsetX,BaseY+0.5)then begin Temp[High(Temp)].X:=Candidate.X;Temp[High(Temp)].Y:=Candidate.Z;end;end;
 end;
 if Next>Current+1then begin
 for K:=Current+1to High(Points)-(Next-Current-1)do Points[K]:=Points[K+Next-Current-1];
 SetLength(Points,High(Points)-(Next-Current-1)+1);end;
 { Copy the insertion, then choose exactly one advancement path. }
 repeat
 Total:=High(Points)+1;J:=High(Temp)+1;Inc(Total,J);SetLength(Points,Total);
 for K:=Total-1downto Current+J+1do Points[K]:=Points[K-J];
 for K:=Current+1to Current+J do Points[K]:=Temp[K-Current-1];
 if J>0then begin Inc(Current,J);Break;end;Current:=NextEnabled(Current);
 until True;
 end else Current:=NextEnabled(Current);
 end;SetLength(Temp,0);
end;
end.
