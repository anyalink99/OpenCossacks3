unit C3TopologyContours;
interface
uses SysUtils,Math,C3TopologyStorage,C3TopologyPaths;
type
 TVector=record X,Y,Z:Single;end;
 TContourParent=class Width,Height:Integer;Gap00C:array[0..71]of Byte;Context:Pointer;
 function CellToWorld(Y,X:Integer):TVector;
 end;
 TContourTopology=class(TTopology)
 function BuildContourRoute(var Points:TTrackPoints;SX,SY,EX,EY:Single):Boolean;
 end;
 TCellQuery=function(Context:Pointer;X,Y:Integer):Boolean;
var ContourModels:Boolean=False;CellQuery:TCellQuery;ContourModelCalls:Integer;
function QueryCell(Context:Pointer;X,Y:Integer):Boolean;
function Within(Value,Low,High:Integer):Boolean;
function FloatWithin(Value,Low,High:Single):Boolean;
function MakeVector(X,Y,Z:Single):TVector;
function VectorDistance(const A,B:TVector):Single;
function MinInt(A,B:Integer):Integer;function MaxIntValue(A,B:Integer):Integer;
implementation
function QueryCell(Context:Pointer;X,Y:Integer):Boolean;
begin if not ContourModels or not Assigned(CellQuery)then raise Exception.Create('Retained native contour predicate');Inc(ContourModelCalls);Result:=CellQuery(Context,X,Y);end;
function Within(Value,Low,High:Integer):Boolean;begin Result:=(Value>=Low)and(Value<=High);end;
function FloatWithin(Value,Low,High:Single):Boolean;begin if Low<High then Result:=(Value>=Low)and(Value<=High)else Result:=(Value>=High)and(Value<=Low);end;
function MakeVector(X,Y,Z:Single):TVector;begin Result.X:=X;Result.Y:=Y;Result.Z:=Z;end;
function VectorDistance(const A,B:TVector):Single;begin Result:=Sqrt(Sqr(A.X-B.X)+Sqr(A.Y-B.Y)+Sqr(A.Z-B.Z));end;
function MinInt(A,B:Integer):Integer;begin if A<B then Result:=A else Result:=B;end;
function MaxIntValue(A,B:Integer):Integer;begin if A>B then Result:=A else Result:=B;end;
function TContourParent.CellToWorld(Y,X:Integer):TVector;
begin Result.X:=X*0.5-Width div 4+0.25;Result.Y:=0;Result.Z:=Y*0.5-Height div 4+0.25;end;
function TContourTopology.BuildContourRoute(var Points:TTrackPoints;SX,SY,EX,EY:Single):Boolean;
var N:Integer;StartV:TVector;EndX,EndY,EndDistance,StartX,StartY,StartDistance,CX,CY,NX,NY:Integer;
 TempV,EndV:TVector;NeighbourX,NeighbourY,OutX,OutY,LabelValue,I,J,A,B,Direction,Steps:Integer;
 {$I ContourHelpers.inc}
begin SetLength(Points,0);Result:=False;StartV:=MakeVector(SX,0,SY);EndV:=MakeVector(EX,0,EY);
with TContourParent(Parent)do if FloatWithin(SX,-Width/4,Width/4)and FloatWithin(SY,-Height/4,Height/4)and FloatWithin(EX,-Width/4,Width/4)and FloatWithin(EY,-Height/4,Height/4)then begin
StartX:=Floor(SX*2)+Width div 2;StartY:=Floor(SY*2)+Height div 2;EndX:=Floor(EX*2)+Width div 2;EndY:=Floor(EY*2)+Height div 2;
NeighbourX:=-1;NeighbourY:=-1;for I:=-1 to 1do for J:=-1 to 1do if((I<>0)or(J<>0))and Within(StartX+I,0,Self.Width-1)and Within(StartY+J,0,Self.Height-1)and not QueryCell(Context,StartX+I,StartY+J)then begin NeighbourX:=StartX+I;NeighbourY:=StartY+J;end;
if(NeighbourX>=0)and(NeighbourY>=0)then begin LabelValue:=-1;A:=CachedPoint(StartX,StartY,LabelValue);B:=CachedPoint(EndX,EndY,LabelValue);
if(A<0)or(B<0)then begin Inc(CurrentZone);A:=CurrentZone;if not Trace(StartX,StartY,A,OutX,OutY)then Trace(OutX,OutY,A,CX,CY);end;
LabelValue:=-1;A:=CachedPoint(StartX,StartY,LabelValue);B:=CachedPoint(EndX,EndY,LabelValue);
if(A<0)or(B<0)then begin AppendPoint(StartV.X,StartV.Z);AppendPoint(EndV.X,EndV.Z);end
else if(Abs(StartX-EndX)<=1)and(Abs(StartY-EndY)<=1)then begin AppendPoint(StartV.X,StartV.Z);TempV:=CellToWorld(StartY,StartX);if VectorDistance(StartV,TempV)>0then AppendPoint(TempV.X,TempV.Z);
TempV:=CellToWorld(EndY,EndX);if VectorDistance(EndV,TempV)>0then AppendPoint(TempV.X,TempV.Z);AppendPoint(EndV.X,EndV.Z);Result:=True;Exit;end
else begin if B>A then Direction:=-1 else Direction:=1;Steps:=WalkSegment(Direction,LabelValue);if(Steps=0)or(Abs(B-A)<Steps)then Steps:=WalkSegment(-Direction,LabelValue);Result:=Steps>0;end;
end;end;end;
end.
