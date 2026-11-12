unit PlanarMath91;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils,ScriptNative80;
function PlanarAngle91(Sine,Cosine:Single):Single;
function VectorPlanarAngle91(const First,Last:TVector3):Single;
function DirectionBetween91(const First,Last:TVector3):TVector3;
function SameTrackPosition91(const First,Last:TVector3):Boolean;
function ClampPlanar91(Value,Low,High:Single):Single;
function ArcCosPlanar91(Value:Single):Single;
function NormalizePlanarAngle91(Value:Single):Single;
function NormalizePlanarVector91(const V:TVector3):TVector3;
function CosinePlanarVectors91(const A,B:TVector3):Single;
function CrossPlanarVectors91(const A,B:TVector3):TVector3;
function LengthPlanarVector91(const V:TVector3):Single;
function DegreesPlanar91(Value:Single):Single;
function InverseSqrtPlanar91(Value:Single):Single;
implementation
function ClampPlanar91(Value,Low,High:Single):Single;begin raise Exception.Create('Native clamped scalar');end;
function ArcCosPlanar91(Value:Single):Single;begin raise Exception.Create('Native arc cosine');end;
function NormalizePlanarAngle91(Value:Single):Single;begin raise Exception.Create('Native angle normalization');end;
function NormalizePlanarVector91(const V:TVector3):TVector3;begin raise Exception.Create('Native normalized vector3 result');end;
function CosinePlanarVectors91(const A,B:TVector3):Single;begin raise Exception.Create('Native vector cosine');end;
function CrossPlanarVectors91(const A,B:TVector3):TVector3;begin raise Exception.Create('Native cross vector3');end;
function LengthPlanarVector91(const V:TVector3):Single;begin raise Exception.Create('Native vector3 length');end;
function DegreesPlanar91(Value:Single):Single;begin raise Exception.Create('Native radians to degrees');end;
function InverseSqrtPlanar91(Value:Single):Single;begin raise Exception.Create('Native inverse square root');end;
function PlanarAngle91(Sine,Cosine:Single):Single;
begin
 Result:=ArcCosPlanar91(ClampPlanar91(Cosine,-1,1));
 if Sine<0 then Result:=-Result;
 Result:=NormalizePlanarAngle91(Result);
end;
function VectorPlanarAngle91(const First,Last:TVector3):Single;
var Cosine,Sine:Single;A,B,Cross:TVector3;
begin
 A:=NormalizePlanarVector91(First);B:=NormalizePlanarVector91(Last);
 Cosine:=CosinePlanarVectors91(A,B);Cross:=CrossPlanarVectors91(A,B);Sine:=LengthPlanarVector91(Cross);
 Result:=PlanarAngle91(Sine,Cosine);Cross:=CrossPlanarVectors91(A,B);
 if Cross.Y>0 then Result:=-Result;
 Result:=DegreesPlanar91(Result);
end;
function DirectionBetween91(const First,Last:TVector3):TVector3;
var Factor:Single;
begin
 Result.X:=Last.X-First.X;Result.Y:=Last.Y-First.Y;Result.Z:=Last.Z-First.Z;
 Factor:=InverseSqrtPlanar91(Result.X*Result.X+Result.Y*Result.Y+Result.Z*Result.Z);
 Result.X:=Result.X*Factor;Result.Y:=Result.Y*Factor;Result.Z:=Result.Z*Factor;
end;
function SameTrackPosition91(const First,Last:TVector3):Boolean;
begin
 Result:=(Abs(First.X-Last.X)<0.00001)and(Abs(First.Y-Last.Y)<0.00001)and(Abs(First.Z-Last.Z)<0.00001);
end;
end.
