unit GB004A86C8;
interface
type
TVec3 = record X, Y, Z: Single; end;
TW3 = record X, Y, Z: Word; end;
function dep_004A862C(V, A, B: Single): Word;
procedure sub_004A86C8(const V: TVec3; var R: TW3; A, B: Single);
implementation
function dep_004A862C(V, A, B: Single): Word; begin Result := 0; end;
procedure sub_004A86C8(const V: TVec3; var R: TW3; A, B: Single);
begin
  R.X := dep_004A862C(V.X, A, B);
  R.Y := dep_004A862C(V.Y, A, B);
  R.Z := dep_004A862C(V.Z, A, B);
end;
end.
