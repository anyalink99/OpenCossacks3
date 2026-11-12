unit Ballistics91;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils,ScriptNative80;
var GameGravity:Single=9.8;
function BallisticPlanarDistance91(const A,B:TVector3):Single;
function BallisticTan91(Value:Single):Single;
function ArrowSpeedFromAngle91(const A,B:TVector3;Angle:Single):Single;
implementation
function BallisticPlanarDistance91(const A,B:TVector3):Single;begin raise Exception.Create('Native planar distance boundary');end;
function BallisticTan91(Value:Single):Single;begin raise Exception.Create('Native tangent boundary');end;
function ArrowSpeedFromAngle91(const A,B:TVector3;Angle:Single):Single;
var Distance,Height,Radians:Single;
begin
 Distance:=BallisticPlanarDistance91(A,B);Height:=B.Y-A.Y;Radians:=Angle/180*Pi;
 Result:=GameGravity*Distance*Distance/((Distance*BallisticTan91(Radians)-Height)*2*Cos(Radians)*Cos(Radians));
 if Result>0 then Result:=Sqrt(Result)else Result:=50;
end;
end.
