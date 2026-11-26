unit GB00510190;
interface
type
TVec3 = record X, Y, Z: Single; end;
TQuad = array[0..3] of TVec3;
function dep_0050EF78(const A, B, C, D: TVec3; X, Y: Single): Integer;
function dep_004A2144(X, Y, Z: Single): TVec3;
function dep_004A5AD4(const P, A, B: TVec3): Single;
function sub_00510190(const Q: TQuad; X, Y: Single): Single;
implementation
function dep_0050EF78(const A, B, C, D: TVec3; X, Y: Single): Integer; begin end;
function dep_004A2144(X, Y, Z: Single): TVec3; begin end;
function dep_004A5AD4(const P, A, B: TVec3): Single; begin end;
function sub_00510190(const Q: TQuad; X, Y: Single): Single;
var D: Single; V: TVec3; I: Integer;
begin
  if dep_0050EF78(Q[0], Q[1], Q[2], Q[3], X, Y) = 1 then
    Result := 0
  else
  begin
    Result := 3.4E38;
    V := dep_004A2144(X, 0, Y);
    for I := 0 to 3 do
    begin
      D := dep_004A5AD4(V, Q[I], Q[(I + 1) mod 4]);
      if D < Result then Result := D;
    end;
  end;
end;
end.
