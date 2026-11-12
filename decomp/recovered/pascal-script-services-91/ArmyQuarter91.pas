unit ArmyQuarter91;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils,ScriptNative80;
type
 TQuarterGroup91=class(TObject)
  procedure Recalculate;
  function Center:TVector3;
 end;
 TArmyQuarterItems91=array[0..0]of TQuarterGroup91;
 PArmyQuarterItems91=^TArmyQuarterItems91;
 TQuarterGroupList91=class(TObject)
  Reserved:Integer;Items:PArmyQuarterItems91;Count:Integer;
  function Item(Index:Integer):TQuarterGroup91;
 end;
 TArmyQuarterData91=class(TObject)
  Reserved:Integer;Groups:TQuarterGroupList91;Gap00C:array[0..95]of Byte;Direction,PositionCache:TVector3;
  function Position:TVector3;
 end;
 TArmyQuarter91=class(TObject)
  Reserved:Integer;Player:TPlayerView;
  function Item(Index:Integer):TArmyQuarterData91;
  function RelativeQuarter(Other:TPlayerView;Index,OtherIndex:Integer;Fov:Single):Byte;
 end;
procedure AddQuarterArmy91(var Value:TVector3;const Addend:TVector3);
procedure ScaleQuarterArmy91(var Value:TVector3;Factor:Single);
function ScaledQuarterArmy91(const Value:TVector3;Factor:Single):TVector3;
procedure RotateQuarterArmy91(var Value:TVector3;const Axis:TVector3;Angle:Single);
function SectorQuarterArmy91(const Position,Direction,Target:TVector3;Fov:Single):Boolean;
function SubtractQuarterArmy91(const A,B:TVector3):TVector3;
function DotQuarterArmy91(const A,B:TVector3):Single;
function EqualQuarterArmy91(const A,B:TVector3):Boolean;
implementation
function EqualQuarterArmy91(const A,B:TVector3):Boolean;begin raise Exception.Create('Native planar vector equality boundary');end;
procedure TQuarterGroup91.Recalculate;begin raise Exception.Create('Native group center refresh boundary');end;
function TQuarterGroup91.Center:TVector3;begin raise Exception.Create('Native group center result boundary');end;
function TQuarterGroupList91.Item(Index:Integer):TQuarterGroup91;begin raise Exception.Create('Native group list item boundary');end;
function TArmyQuarter91.Item(Index:Integer):TArmyQuarterData91;begin raise Exception.Create('Native army lookup boundary');end;
procedure AddQuarterArmy91(var Value:TVector3;const Addend:TVector3);begin raise Exception.Create('Native vector increment boundary');end;
procedure ScaleQuarterArmy91(var Value:TVector3;Factor:Single);begin raise Exception.Create('Native vector scale boundary');end;
function ScaledQuarterArmy91(const Value:TVector3;Factor:Single):TVector3;begin raise Exception.Create('Native scaled vector result boundary');end;
procedure RotateQuarterArmy91(var Value:TVector3;const Axis:TVector3;Angle:Single);begin raise Exception.Create('Native vector rotation boundary');end;
function SectorQuarterArmy91(const Position,Direction,Target:TVector3;Fov:Single):Boolean;begin raise Exception.Create('Native planar sector boundary');end;
function SubtractQuarterArmy91(const A,B:TVector3):TVector3;begin raise Exception.Create('Native vector subtraction boundary');end;
function DotQuarterArmy91(const A,B:TVector3):Single;begin raise Exception.Create('Native scalar product boundary');end;
function TArmyQuarter91.RelativeQuarter(Other:TPlayerView;Index,OtherIndex:Integer;Fov:Single):Byte;
var G:TQuarterGroup91;A,B:TArmyQuarterData91;Position,Target,Direction,Back,Side:TVector3;I:Integer;
begin
 Result:=2;A:=Item(Index);B:=TArmyQuarter91(Other.Armies).Item(OtherIndex);
 if(A<>nil)and(B<>nil)then begin
  Position:=NativeUniformDefault3;
  for I:=0 to A.Groups.Count-1 do begin G:=A.Groups.Item(I);G.Recalculate;AddQuarterArmy91(Position,G.Center);end;
  if A.Groups.Count>0 then ScaleQuarterArmy91(Position,1/A.Groups.Count);
  Target:=NativeUniformDefault3;
  for I:=0 to B.Groups.Count-1 do begin G:=B.Groups.Item(I);G.Recalculate;AddQuarterArmy91(Target,G.Center);end;
  if B.Groups.Count>0 then ScaleQuarterArmy91(Target,1/B.Groups.Count);
  Direction:=A.Direction;Back:=ScaledQuarterArmy91(Direction,-1);Side:=Direction;
  RotateQuarterArmy91(Side,NativeTransformUp,Pi/2);
  if SectorQuarterArmy91(Position,Direction,Target,Fov)then Result:=2
  else if SectorQuarterArmy91(Position,Back,Target,Fov)then Result:=0
  else if DotQuarterArmy91(Side,SubtractQuarterArmy91(Target,Position))>=0 then Result:=3 else Result:=1;
 end;
end;
function TArmyQuarterData91.Position:TVector3;
var G:TQuarterGroup91;I:Integer;
begin
 PositionCache:=NativeUniformDefault3;
 for I:=0 to Groups.Count-1 do begin G:=Groups.Items^[I];G.Recalculate;AddQuarterArmy91(PositionCache,G.Center);end;
 PositionCache.Y:=0;
 if Groups.Count>0 then ScaleQuarterArmy91(PositionCache,1/Groups.Count);
 if EqualQuarterArmy91(PositionCache,NativeUniformDefault3)then PositionCache:=NativeDefaultDirection;
 Result:=PositionCache;
end;
end.
