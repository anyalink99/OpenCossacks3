unit TerrainSmoothing98;
interface
uses TerrainHeightDispatch98;
type TTerrainSmoothing98=class(TTerrainHeightDispatch98)
 function GetHeightNative(X,Y:Integer):Single;
 procedure Smooth(CenterY,CenterX,Radius,Unused:Single);
end;
function RoundNative(Value:Single):Integer;
implementation
function RoundNative(Value:Single):Integer;begin Result:=0;end;
function TTerrainSmoothing98.GetHeightNative(X,Y:Integer):Single;begin Result:=0;end;
procedure TTerrainSmoothing98.Smooth(CenterY,CenterX,Radius,Unused:Single);
var MinX,MaxX,MinY,MaxY,X,Y:Integer;A,B,C,D:Single;
begin
 MinX:=RoundNative(CenterX-Radius);MaxX:=RoundNative(CenterX+Radius);
 MinY:=RoundNative(CenterY-Radius);MaxY:=RoundNative(CenterY+Radius);
 for X:=MinX to MaxX do for Y:=MinY to MaxY do
 if Sqr(X-CenterX)+Sqr(Y-CenterY)<Sqr(Radius)then begin
 A:=GetHeightNative(X-1,Y);B:=GetHeightNative(X+1,Y);
 C:=GetHeightNative(X,Y-1);D:=GetHeightNative(X,Y+1);
 SetHeight(X,Y,(A+B+C+D)/4);
 end;
end;
end.
