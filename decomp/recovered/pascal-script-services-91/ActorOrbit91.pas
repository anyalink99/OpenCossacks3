unit ActorOrbit91;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils,ScriptNative80;
type
 POrbitVector91=^TVector4;
 TOrbitCoordinates91=class(TObject)procedure AssignXYZ(const V:TVector4);end;
 TActorOrbit91=class(TObject)
  Gap004:array[0..63]of Byte;Coordinates:TOrbitCoordinates91;Gap048:array[0..15]of Byte;Parent:TActorOrbit91;
  function Position:POrbitVector91;
  function AbsoluteUp:TVector4;
  function ToLocal(const V:TVector4):TVector4;
  procedure MoveAround(Pivot:TVector4;Vertical,Horizontal:Single);
 end;
function OrbitSubtract91(const A,B:TVector4):TVector4;
function OrbitAdd91(const A,B:TVector4):TVector4;
procedure OrbitCopy91(var Target:TVector4;const Source:TVector4);
function OrbitLength91(const V:TVector4):Single;
procedure OrbitNormalize91(var V:TVector4);
function OrbitCross91(const A,B:TVector4):TVector4;
procedure OrbitSetAffine91(var Target:TVector4;const Source:TVector3;W:Single);
function OrbitDot91(const A,B:TVector4):Single;
function OrbitArcCos91(Value:Single):Single;
function OrbitRadians91(Value:Single):Single;
function OrbitClamp91(Value,Low,High:Single):Single;
procedure OrbitRotate91(var V:TVector4;const Axis:TVector4;Angle:Single);
procedure OrbitScale91(var V:TVector4;Factor:Single);
implementation
procedure TOrbitCoordinates91.AssignXYZ(const V:TVector4);begin raise Exception.Create('Native coordinate XYZ assignment');end;
function TActorOrbit91.Position:POrbitVector91;begin raise Exception.Create('Native absolute position pointer');end;
function TActorOrbit91.AbsoluteUp:TVector4;begin raise Exception.Create('Native absolute up record');end;
function TActorOrbit91.ToLocal(const V:TVector4):TVector4;begin raise Exception.Create('Native parent local conversion');end;
function OrbitSubtract91(const A,B:TVector4):TVector4;begin raise Exception.Create('Native vector4 subtraction');end;
function OrbitAdd91(const A,B:TVector4):TVector4;begin raise Exception.Create('Native vector4 addition');end;
procedure OrbitCopy91(var Target:TVector4;const Source:TVector4);begin raise Exception.Create('Native vector4 copy');end;
function OrbitLength91(const V:TVector4):Single;begin raise Exception.Create('Native vector4 length');end;
procedure OrbitNormalize91(var V:TVector4);begin raise Exception.Create('Native vector4 normalize');end;
function OrbitCross91(const A,B:TVector4):TVector4;begin raise Exception.Create('Native vector4 cross product');end;
procedure OrbitSetAffine91(var Target:TVector4;const Source:TVector3;W:Single);begin raise Exception.Create('Native vector3 to vector4 copy');end;
function OrbitDot91(const A,B:TVector4):Single;begin raise Exception.Create('Native vector4 dot');end;
function OrbitArcCos91(Value:Single):Single;begin raise Exception.Create('Native arc cosine');end;
function OrbitRadians91(Value:Single):Single;begin raise Exception.Create('Native degrees to radians');end;
function OrbitClamp91(Value,Low,High:Single):Single;begin raise Exception.Create('Native angle clamp');end;
procedure OrbitRotate91(var V:TVector4;const Axis:TVector4;Angle:Single);begin raise Exception.Create('Native vector4 rotation');end;
procedure OrbitScale91(var V:TVector4;Factor:Single);begin raise Exception.Create('Native vector4 scale');end;
procedure TActorOrbit91.MoveAround(Pivot:TVector4;Vertical,Horizontal:Single);
var Angle,Radius:Single;Delta,Direction,Axis,Target:TVector4;
begin
 Delta:=OrbitSubtract91(Position^,Pivot);OrbitCopy91(Direction,Delta);
 Radius:=OrbitLength91(Direction);OrbitNormalize91(Direction);
 Axis:=OrbitCross91(AbsoluteUp,Direction);
 if OrbitLength91(Axis)<0.001 then OrbitSetAffine91(Axis,NativeDefaultDirection,0)else OrbitNormalize91(Axis);
 Angle:=OrbitArcCos91(OrbitDot91(AbsoluteUp,Direction));
 Angle:=OrbitClamp91(Angle+OrbitRadians91(Vertical),0.025,Pi-0.025);
 OrbitCopy91(Direction,AbsoluteUp);
 OrbitRotate91(Direction,Axis,-Angle);
 OrbitRotate91(Direction,AbsoluteUp,-OrbitRadians91(Horizontal));
 OrbitScale91(Direction,Radius);
 Target:=OrbitAdd91(Position^,OrbitSubtract91(Direction,Delta));
 if Parent<>nil then Target:=Parent.ToLocal(Target);
 Coordinates.AssignXYZ(Target);
end;
end.
