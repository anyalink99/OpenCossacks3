unit GroupRetreat91;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils,ScriptNative80,GroupGeometry91,GroupBetween91;
type
 TGroupCandidateState91=class(TObject)Gap004:array[0..55]of Byte;State:Integer;end;
 TGroupRetreat91=class(TGroupBetween91)
  function PrimaryDistance(Index:Integer):Single;
  function NativeMove(const Position,Direction:TVector3;Distance,Step:Single):TVector3;
  function Retreat(Radius,Distance:Single):TVector3;
 end;
function RotateRetreat91(const Value:TVector3;Angle:Single):TVector3;
implementation
function TGroupRetreat91.PrimaryDistance(Index:Integer):Single;begin raise Exception.Create('Retained native candidate distance boundary');end;
function TGroupRetreat91.NativeMove(const Position,Direction:TVector3;Distance,Step:Single):TVector3;begin raise Exception.Create('Retained native group movement boundary');end;
function RotateRetreat91(const Value:TVector3;Angle:Single):TVector3;begin raise Exception.Create('Retained native vector rotation boundary');end;
function TGroupRetreat91.Retreat(Radius,Distance:Single):TVector3;
var N:Integer;DistanceA,DistanceB,DistanceC:Single;I:Integer;
 Direction,Start,Finish,A,B,C:TVector3;Other:TGroupBetween91;
begin
 N:=0;Result:=CenterPosition;Direction:=NativeUniformDefault3;
 for I:=0 to PrimaryCount-1 do begin
  Other:=PrimaryItem(I);
  if(PrimaryDistance(I)<=Radius)and(TGroupCandidateState91(Other).State<>8)then begin
   Direction:=Added91(Direction91(CenterPosition,Other.CenterPosition),Direction);Inc(N);
  end;
 end;
 if N<>0 then Direction:=Normalized91(Scaled91(Direction,1/N))else Direction:=Negated91(CenterDirection);
 Start:=CenterPosition;Finish:=Added91(CenterPosition,Scaled91(Direction,Distance));
 if CheckLine(Start,Finish,1)then Result:=Finish
 else begin
  A:=NativeMove(CenterPosition,Direction,Distance,1);
  B:=NativeMove(CenterPosition,RotateRetreat91(Direction,Pi/4),Distance,1);
  C:=NativeMove(CenterPosition,RotateRetreat91(Direction,-Pi/4),Distance,1);
  DistanceA:=PlanarDistance91(CenterPosition,A);
  DistanceB:=PlanarDistance91(CenterPosition,B);
  DistanceC:=PlanarDistance91(CenterPosition,C);
  if(DistanceA>=DistanceB)and(DistanceA>=DistanceC)then Result:=A
  else if(DistanceB>=DistanceA)and(DistanceB>=DistanceC)then Result:=B
  else Result:=C;
 end;
end;
end.
