unit GB004A870C;
interface
type
TVec3 = record X, Y, Z: Single; end;
TW3 = record A, B, C: Word; end;
function dep_004A8694(W: Word; D: Double): Single;
procedure sub_004A870C(const W: TW3; var V: TVec3; D: Double);
implementation
function dep_004A8694(W: Word; D: Double): Single; begin Result := 0; end;
procedure sub_004A870C(const W: TW3; var V: TVec3; D: Double);
begin
  V.X := dep_004A8694(W.A, D);
  V.Y := dep_004A8694(W.B, D);
  V.Z := dep_004A8694(W.C, D);
end;
end.
