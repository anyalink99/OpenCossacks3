unit GroupQuarter91;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils,ScriptNative80;
type TGroupQuarter91=class(TGroupView)
 function RelativeQuarterPoint(X,Z,Fov:Single):Byte;
 end;
function SubtractQuarter91(const A,B:TVector3):TVector3;
procedure NormalizeQuarter91(var Value:TVector3);
function DotQuarter91(const A,B:TVector3):Single;
function CrossQuarter91(const A,B:TVector3):TVector3;
function RadiansQuarter91(Value:Extended):Extended;
implementation
function SubtractQuarter91(const A,B:TVector3):TVector3;begin raise Exception.Create('Retained vector subtraction boundary');end;
procedure NormalizeQuarter91(var Value:TVector3);begin raise Exception.Create('Retained vector normalize boundary');end;
function DotQuarter91(const A,B:TVector3):Single;begin raise Exception.Create('Retained vector dot boundary');end;
function CrossQuarter91(const A,B:TVector3):TVector3;begin raise Exception.Create('Retained vector cross boundary');end;
function RadiansQuarter91(Value:Extended):Extended;begin raise Exception.Create('Retained extended angle conversion boundary');end;
function TGroupQuarter91.RelativeQuarterPoint(X,Z,Fov:Single):Byte;
var Dot,Side:Single;Position,Target,Delta,Direction:TVector3;
begin
 if Fov>90 then Fov:=90;
 Position:=CenterPosition;Position.Y:=0;
 Target.X:=X;Target.Y:=0;Target.Z:=Z;
 Direction:=CenterDirection;Delta:=SubtractQuarter91(Target,Position);
 NormalizeQuarter91(Direction);NormalizeQuarter91(Delta);
 Dot:=DotQuarter91(Direction,Delta);Side:=CrossQuarter91(Direction,Delta).Y;
 if Cos(RadiansQuarter91(Fov*0.5))<Dot then Result:=2
 else if Cos(RadiansQuarter91(180-Fov*0.5))>Dot then Result:=0
 else if Side<0 then Result:=3 else Result:=1;
end;
end.
