unit ArrowAngle91;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils,ScriptNative80,LaunchPhysics91;
function LaunchAngle91(const First,Last:TVector3;Speed:Single):Single;
function SubtractLaunch91(const A,B:TVector3):TVector3;
function LengthLaunch91(const V:TVector3):Single;
function ClampLaunch91(Value,Low,High:Single):Single;
function ArcCosLaunch91(Value:Single):Single;
function DegreesLaunch91(Value:Extended):Extended;
function RadiansLaunch91(Value:Single):Single;
implementation
function SubtractLaunch91(const A,B:TVector3):TVector3;begin raise Exception.Create('Native vector3 subtraction');end;
function LengthLaunch91(const V:TVector3):Single;begin raise Exception.Create('Native vector3 length');end;
function ClampLaunch91(Value,Low,High:Single):Single;begin raise Exception.Create('Native scalar clamp');end;
function ArcCosLaunch91(Value:Single):Single;begin raise Exception.Create('Native scalar arc cosine');end;
function DegreesLaunch91(Value:Extended):Extended;begin raise Exception.Create('Native Extended radians to degrees');end;
function RadiansLaunch91(Value:Single):Single;begin raise Exception.Create('Native Single degrees to radians');end;
function LaunchAngle91(const First,Last:TVector3;Speed:Single):Single;
var Distance,F,G,H,Discriminant:Single;Delta:TVector3;
begin
 Delta:=SubtractLaunch91(First,Last);Delta.Y:=0;Distance:=LengthLaunch91(Delta);
 if Distance<>0 then begin
  F:=Speed/2;G:=(Last.Y-First.Y)*Speed/2/Distance;
  H:=(Last.Y-First.Y)*Speed/2/Distance+LaunchGravity*Distance/2/Speed;
  Discriminant:=G*G*H*H-(F*F+G*G)*(H*H-F*F);
  if Discriminant>0 then begin
   Result:=DegreesLaunch91(ArcCosLaunch91(ClampLaunch91((Sqrt(Discriminant)+(-G)*H)/(F*F+G*G),-1,1))/2);
   if Abs(F*Sin(RadiansLaunch91(Result)*2)-(G*Cos(RadiansLaunch91(Result)*2)+H))>0.01 then Result:=-Result;
  end else Result:=45;
 end else Result:=90;
end;
end.
