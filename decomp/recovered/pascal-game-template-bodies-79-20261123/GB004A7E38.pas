unit GB004A7E38;
interface
type
TBox = record A, B: array[0..3] of Single; end;
TPlane = record
  X, Y, Z, W: Single;
end;
TPlanes = array[0..5] of TPlane;
function dep_004A5884(const P: TPlane; const V: TBox): Single;
function M004A7E38(const B: TBox; const P: TPlanes): Boolean;
implementation
function dep_004A5884(const P: TPlane; const V: TBox): Single; begin Result := 0; end;
function M004A7E38(const B: TBox; const P: TPlanes): Boolean;
var A0, A2, A1, A3, A5, A4: Single;
begin
  A0 := dep_004A5884(P[0], B);
  A2 := dep_004A5884(P[2], B);
  A1 := dep_004A5884(P[1], B);
  A3 := dep_004A5884(P[3], B);
  A4 := dep_004A5884(P[4], B);
  A5 := dep_004A5884(P[5], B);
  Result := (A0 > 0) and (A2 > 0) and (A1 > 0) and (A3 > 0) and (A4 > 0) and (A5 > 0);
end;
end.
