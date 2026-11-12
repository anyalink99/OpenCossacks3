unit DecalDistance91;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils,ScriptNative80,ScriptLineQueries91;
type
 TDecalDistanceView91=class(TDecalView)
  Gap010:array[0..51]of Byte;Position,Direction:TCoordinatesView;
  Gap04C:array[0..103]of Byte;Width:Single;Gap0B8:array[0..11]of Byte;Scale:Single;
  function Roll:Single;
 end;
function ResolveDistanceDecal91(Context:TScriptLineContext91;Handle:Integer):TDecalDistanceView91;
function DecalRadians91(Angle:Single):Single;
function DecalRotate91(const V:TVector3;Angle:Single):TVector3;
function DecalSubtract91(const A,B:TVector3):TVector3;
function DecalSegmentDistance91(const Point,A,B:TVector3):Single;
function GetPointDecalDistance(Handle:Integer;X,Z:Single):Single;stdcall;
implementation
function TDecalDistanceView91.Roll:Single;begin raise Exception.Create('Native decal roll');end;
function ResolveDistanceDecal91(Context:TScriptLineContext91;Handle:Integer):TDecalDistanceView91;begin raise Exception.Create('Native borrowed decal lookup');end;
function DecalRadians91(Angle:Single):Single;begin raise Exception.Create('Native Single radians conversion');end;
function DecalRotate91(const V:TVector3;Angle:Single):TVector3;begin raise Exception.Create('Native rotated vector result');end;
function DecalSubtract91(const A,B:TVector3):TVector3;begin raise Exception.Create('Native vector subtract result');end;
function DecalSegmentDistance91(const Point,A,B:TVector3):Single;begin raise Exception.Create('Native point segment distance');end;
function GetPointDecalDistance(Handle:Integer;X,Z:Single):Single;stdcall;
var Decal:TDecalDistanceView91;First,A,B,Direction,Point:TVector3;
begin
 if ScriptLineContext91.World<>nil then begin
  Decal:=ResolveDistanceDecal91(ScriptLineContext91,Handle);
  if Decal<>nil then begin
   First:=Decal.Position.AsAffine;
   Direction:=DecalRotate91(Decal.Direction.AsAffine,DecalRadians91(Decal.Roll));
   A:=ScriptLineAdd91(First,ScriptLineScale91(Direction,Decal.Scale*Decal.Width/2));
   B:=DecalSubtract91(First,ScriptLineScale91(Direction,Decal.Scale*Decal.Width/2));
   Point:=ScriptLinePoint91(X,0,Z);
   Result:=DecalSegmentDistance91(Point,A,B);
  end;
 end;
end;
end.
