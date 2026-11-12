unit ArmyBoundsSupport91;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils,ScriptNative80,ArmyRectangle91;
type
 TArmyCorners91=TRectangleCorners91;
 TBoundsArmy91=class(TRectangleArmy91)
  procedure SetCorners(const Value:TArmyCorners91);
  procedure SetDirectionValue(const Value:TVector3);
 end;
 TArmyBoundsSupport91=class(TArmyRectangle91)
  procedure Align(Index:Integer;const Average:TVector3);
 end;
implementation
procedure TBoundsArmy91.SetCorners(const Value:TArmyCorners91);begin Corners:=Value;end;
procedure TBoundsArmy91.SetDirectionValue(const Value:TVector3);begin Direction:=Value;end;
procedure TArmyBoundsSupport91.Align(Index:Integer;const Average:TVector3);
var I,J:Integer;Army:TRectangleArmy91;Dot,BestDot:Single;Direction:TVector3;Corners:TArmyCorners91;
begin
 BestDot:=-3.4e38;Army:=Item(Index);Corners:=Army.Corners;
 for I:=0 to 3 do begin
  Direction:=RectSubtract91(Army.Corners[I],Army.Corners[(I+1)mod 4]);
  RectRotate91(Direction,NativeTransformUp,-Pi/2);
  if RectLength91(Direction)>0.000001 then begin
   RectNormalizeInPlace91(Direction);Dot:=RectDot91(Average,Direction);
   if Dot>BestDot then begin
    BestDot:=Dot;Army.SetDirection(Direction);
    for J:=0 to 3 do Corners[J]:=Army.Corners[(I+J)mod 4];
   end;
  end;
 end;
 TBoundsArmy91(Army).SetCorners(Corners);
end;
end.
