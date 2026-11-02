unit C3ContourFixtures;
interface
uses C3TopologyStorage,C3TopologyPaths,C3TopologyContours;
type TContourArgs=record X,Y,AX,AY,LabelValue,Direction,Answer,OutX,OutY:Integer;SX,SY,EX,EY:Single;end;
 TContourFixture=class(TContourTopology)
 function Exercise(var Points:TTrackPoints;Operation:Integer;var Args:TContourArgs):Integer;
 end;
implementation
function TContourFixture.Exercise(var Points:TTrackPoints;Operation:Integer;var Args:TContourArgs):Integer;
var N:Integer;StartV:TVector;EndX,EndY,EndDistance,StartX,StartY,StartDistance,CX,CY,NX,NY:Integer;
 TempV,EndV:TVector;NeighbourX,NeighbourY,OutX,OutY,LabelValue,I,J,A,B,Direction,Steps:Integer;
 {$I ContourHelpers.inc}
begin Result:=0;
case Operation of
0:begin AppendPoint(Args.SX,Args.SY);Args.Answer:=N;end;
1:Args.Answer:=Ord(HasExit(Args.X,Args.Y,Args.AX,Args.AY));
2:begin CX:=Args.X;CY:=Args.Y;LabelValue:=Args.LabelValue;Args.Answer:=CachedPoint(CX,CY,LabelValue);Args.X:=CX;Args.Y:=CY;Args.LabelValue:=LabelValue;end;
3:begin StartV:=MakeVector(Args.SX,0,Args.SY);EndV:=MakeVector(Args.EX,0,Args.EY);StartX:=Args.X;StartY:=Args.Y;EndX:=Args.AX;EndY:=Args.AY;Args.Answer:=WalkSegment(Args.Direction,Args.LabelValue);end;
4:begin Args.Answer:=Ord(Trace(Args.X,Args.Y,Args.LabelValue,CX,CY));Args.OutX:=CX;Args.OutY:=CY;end;
end;Result:=Args.Answer;end;
end.
