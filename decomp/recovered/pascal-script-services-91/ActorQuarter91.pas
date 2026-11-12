unit ActorQuarter91;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils,ScriptNative80;
type
 TQuarterCoordinates91=class(TObject)
  function Position:TVector3;
 end;
 TActorQuarter91=class(TObject)
  Gap004:array[0..63]of Byte;Coordinates:TQuarterCoordinates91;
  function TransformedDirection:TVector3;
  function RelativeQuarter(Other:TActorQuarter91):Byte;
  function RelativeQuarterExt(Other:TActorQuarter91;Fov:Single):Byte;
  function RelativeQuarterPoint(X,Y,Z,Fov:Single):Byte;
 end;
function QuarterEqual91(const A,B:TVector3):Boolean;
function QuarterSubtract91(const A,B:TVector3):TVector3;
procedure QuarterNormalize91(var A:TVector3);
function QuarterDot91(const A,B:TVector3):Single;
function QuarterCross91(const A,B:TVector3):TVector3;
function QuarterRadians32(Value:Single):Single;
function QuarterRadians80(Value:Extended):Extended;
implementation
function TQuarterCoordinates91.Position:TVector3;begin raise Exception.Create('Native coordinate copy boundary');end;
function TActorQuarter91.TransformedDirection:TVector3;begin raise Exception.Create('Installed actor direction boundary');end;
function QuarterEqual91(const A,B:TVector3):Boolean;begin raise Exception.Create('Native vector comparison boundary');end;
function QuarterSubtract91(const A,B:TVector3):TVector3;begin raise Exception.Create('Native vector subtraction boundary');end;
procedure QuarterNormalize91(var A:TVector3);begin raise Exception.Create('Native vector normalize boundary');end;
function QuarterDot91(const A,B:TVector3):Single;begin raise Exception.Create('Native scalar product boundary');end;
function QuarterCross91(const A,B:TVector3):TVector3;begin raise Exception.Create('Native cross product boundary');end;
function QuarterRadians32(Value:Single):Single;begin raise Exception.Create('Native single angle conversion boundary');end;
function QuarterRadians80(Value:Extended):Extended;begin raise Exception.Create('Native extended angle conversion boundary');end;
function TActorQuarter91.RelativeQuarter(Other:TActorQuarter91):Byte;
var Dot,Side:Single;Position,Target,Delta,Direction:TVector3;
begin
 Position:=Coordinates.Position;Target:=Other.Coordinates.Position;
 Position.Y:=0;Target.Y:=0;
 if QuarterEqual91(Position,Target)then Result:=2
 else begin
  Direction:=TransformedDirection;Delta:=QuarterSubtract91(Position,Target);
  QuarterNormalize91(Direction);QuarterNormalize91(Delta);
  Dot:=QuarterDot91(Direction,Delta);Side:=QuarterCross91(Direction,Delta).Y;
  if Cos(QuarterRadians32(45))<Dot then Result:=0
  else if Cos(QuarterRadians32(135))>Dot then Result:=2
  else if Side<0 then Result:=1 else Result:=3;
 end;
end;
function TActorQuarter91.RelativeQuarterExt(Other:TActorQuarter91;Fov:Single):Byte;
var Dot,Side:Single;Position,Target,Delta,Direction:TVector3;
begin
 if Fov>90 then Fov:=90;
 Position:=Coordinates.Position;Target:=Other.Coordinates.Position;
 Position.Y:=0;Target.Y:=0;
 if QuarterEqual91(Position,Target)then Result:=2
 else begin
  Direction:=TransformedDirection;Delta:=QuarterSubtract91(Position,Target);
  QuarterNormalize91(Direction);QuarterNormalize91(Delta);
  Dot:=QuarterDot91(Direction,Delta);Side:=QuarterCross91(Direction,Delta).Y;
  if Cos(QuarterRadians80(Fov*0.5))<Dot then Result:=0
  else if Cos(QuarterRadians80(180-Fov*0.5))>Dot then Result:=2
  else if Side<0 then Result:=1 else Result:=3;
 end;
end;
function TActorQuarter91.RelativeQuarterPoint(X,Y,Z,Fov:Single):Byte;
var Dot,Side:Single;Position,Target,Delta,Direction:TVector3;
begin
 if Fov>90 then Fov:=90;
 Position:=Coordinates.Position;Target.X:=X;Target.Y:=Y;Target.Z:=Z;
 Position.Y:=0;Target.Y:=0;
 if QuarterEqual91(Position,Target)then Result:=2
 else begin
  Direction:=TransformedDirection;Delta:=QuarterSubtract91(Position,Target);
  QuarterNormalize91(Direction);QuarterNormalize91(Delta);
  Dot:=QuarterDot91(Direction,Delta);Side:=QuarterCross91(Direction,Delta).Y;
  if Cos(QuarterRadians80(Fov*0.5))<Dot then Result:=0
  else if Cos(QuarterRadians80(180-Fov*0.5))>Dot then Result:=2
  else if Side<0 then Result:=1 else Result:=3;
 end;
end;
end.
