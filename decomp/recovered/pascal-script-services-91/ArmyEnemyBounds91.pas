unit ArmyEnemyBounds91;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils,ScriptNative80,ArmyRectangle91,ArmyBoundsSupport91;
type
 TEnemyBoundsGroup91=class(TObject)Gap004:array[0..67]of Byte;CachedPosition:TVector3;end;
 TArmyEnemyBounds91=class(TArmyRectangle91)
  procedure CalcEnemyRectangle(Index:Integer;const Direction:TVector3);
 end;
function EnemyPerpendicular91(const V:TVector3;Angle:Single):TVector3;
procedure EnemyIntersect91(Ax,Az,Bx,Bz,Cx,Cz,Dx,Dz:Single;var X,Z:Single);
function EnemyPoint91(X,Y,Z:Single):TVector3;
implementation
function EnemyPerpendicular91(const V:TVector3;Angle:Single):TVector3;begin raise Exception.Create('Native perpendicular vector3 result');end;
procedure EnemyIntersect91(Ax,Az,Bx,Bz,Cx,Cz,Dx,Dz:Single;var X,Z:Single);begin raise Exception.Create('Native line intersection used ABI, return ignored');end;
function EnemyPoint91(X,Y,Z:Single):TVector3;begin raise Exception.Create('Native vector3 construction');end;
procedure TArmyEnemyBounds91.CalcEnemyRectangle(Index:Integer;const Direction:TVector3);
var I:Integer;Army:TRectangleArmy91;Best,OutX,OutZ:Single;
 Perpendicular,Point,Low,SideLow,High,SideHigh:TVector3;Corners:TArmyCorners91;
begin
 Army:=Item(Index);Best:=3.4e38;
 for I:=0 to Army.Groups.Count-1 do begin
  RectProject91(TEnemyBoundsGroup91(Army.Groups.Item(I)).CachedPosition,NativeUniformDefault3,Direction,Point);
  if RectDot91(Point,Direction)<Best then begin Best:=RectDot91(Point,Direction);Low:=Army.Groups.Item(I).Center;end;
 end;
 Best:=-3.4e38;
 for I:=0 to Army.Groups.Count-1 do begin
  RectProject91(TEnemyBoundsGroup91(Army.Groups.Item(I)).CachedPosition,NativeUniformDefault3,Direction,Point);
  if RectDot91(Point,Direction)>Best then begin Best:=RectDot91(Point,Direction);High:=Army.Groups.Item(I).Center;end;
 end;
 Perpendicular:=EnemyPerpendicular91(Direction,Pi/2);Best:=3.4e38;
 for I:=0 to Army.Groups.Count-1 do begin
  RectProject91(TEnemyBoundsGroup91(Army.Groups.Item(I)).CachedPosition,NativeUniformDefault3,Perpendicular,Point);
  if RectDot91(Point,Perpendicular)<Best then begin Best:=RectDot91(Point,Perpendicular);SideLow:=Army.Groups.Item(I).Center;end;
 end;
 Best:=-3.4e38;
 for I:=0 to Army.Groups.Count-1 do begin
  RectProject91(TEnemyBoundsGroup91(Army.Groups.Item(I)).CachedPosition,NativeUniformDefault3,Perpendicular,Point);
  if RectDot91(Point,Perpendicular)>Best then begin Best:=RectDot91(Point,Perpendicular);SideHigh:=Army.Groups.Item(I).Center;end;
 end;
 EnemyIntersect91(Low.X,Low.Z,Low.X+Perpendicular.X,Low.Z+Perpendicular.Z,SideLow.X,SideLow.Z,SideLow.X+Direction.X,SideLow.Z+Direction.Z,OutX,OutZ);
 Corners[0]:=EnemyPoint91(OutX,0,OutZ);
 EnemyIntersect91(Low.X,Low.Z,Low.X+Perpendicular.X,Low.Z+Perpendicular.Z,SideHigh.X,SideHigh.Z,SideHigh.X+Direction.X,SideHigh.Z+Direction.Z,OutX,OutZ);
 Corners[1]:=EnemyPoint91(OutX,0,OutZ);
 EnemyIntersect91(High.X,High.Z,High.X+Perpendicular.X,High.Z+Perpendicular.Z,SideHigh.X,SideHigh.Z,SideHigh.X+Direction.X,SideHigh.Z+Direction.Z,OutX,OutZ);
 Corners[2]:=EnemyPoint91(OutX,0,OutZ);
 EnemyIntersect91(High.X,High.Z,High.X+Perpendicular.X,High.Z+Perpendicular.Z,SideLow.X,SideLow.Z,SideLow.X+Direction.X,SideLow.Z+Direction.Z,OutX,OutZ);
 Corners[3]:=EnemyPoint91(OutX,0,OutZ);
 TBoundsArmy91(Army).SetCorners(Corners);
 if RectCross91(RectSubtract91(Army.Corners[1],Army.Corners[0]),RectSubtract91(Army.Corners[2],Army.Corners[1])).Y<0 then begin
  Point:=Army.Corners[1];Army.Corners[1]:=Army.Corners[3];Army.Corners[3]:=Point;
 end;
end;
end.
