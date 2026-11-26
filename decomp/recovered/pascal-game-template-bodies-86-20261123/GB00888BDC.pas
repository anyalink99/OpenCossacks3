unit GB00888BDC;
interface
type
TVec3 = record X, Y, Z: Single; end;
PVec3 = ^TVec3;
TA = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TVec3;
end;
var dep_008FC880: PVec3;
function dep_004A36CC(const A: TVec3; S: Single): TVec3;
function dep_004A3264(const V: TVec3): Single;
procedure sub_00888BDC(B: Byte; var Out: TVec3; var S: Single; A: TA);
implementation
function dep_004A36CC(const A: TVec3; S: Single): TVec3; begin end;
function dep_004A3264(const V: TVec3): Single; begin Result := 0; end;
procedure sub_00888BDC(B: Byte; var Out: TVec3; var S: Single; A: TA);
var L4, L8, LC: Single; V: TVec3;
begin
  LC := LC;
  L4 := 2 * S;
  if A <> nil then
    V := dep_004A36CC(A.F1C, L4)
  else
    V := dep_004A36CC(dep_008FC880^, L4);
  case B of
    0: begin
      Out.X := (Random - 0.5) * V.X;
      Out.Y := (Random - 0.5) * V.Y;
      Out.Z := (Random - 0.5) * V.Z;
    end;
  else
    L8 := Sqr(0.5);
    repeat
      Out.X := Random - 0.5;
      Out.Y := Random - 0.5;
      Out.Z := Random - 0.5;
    until dep_004A3264(Out) <= L8;
    Out.X := Out.X * V.X;
    Out.Y := Out.Y * V.Y;
    Out.Z := Out.Z * V.Z;
  end;
end;
end.
