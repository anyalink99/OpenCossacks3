unit GB00510324;
interface
type
TVec3 = record X, Y, Z: Single; end;
TQuad = array[0..3] of TVec3;
function dep_0050EF78(const A, B, C, D: TVec3; X, Z: Single): Integer;
function dep_004A5D98(const A, B, P, Q: TVec3): Single;
function sub_00510324(const Q: TQuad; A, B: TVec3): Single;
implementation
function dep_0050EF78(const A, B, C, D: TVec3; X, Z: Single): Integer; begin Result := 0; end;
function dep_004A5D98(const A, B, P, Q: TVec3): Single; begin Result := 0; end;
function sub_00510324(const Q: TQuad; A, B: TVec3): Single;
var D: Single; I: Integer; P: ^TVec3;
begin
  P := P; P := P; P := P; P := P; P := P; P := P; P := P; P := P;
  I := I; I := I; I := I; I := I; I := I; I := I;
  Result := 3.4e38;
  if dep_0050EF78(Q[0], Q[1], Q[2], Q[3], A.X, A.Z) = 1 then
    Result := 0
  else if dep_0050EF78(Q[0], Q[1], Q[2], Q[3], B.X, B.Z) = 1 then
    Result := 0
  else
  begin
    I := 0;
    P := @Q[0];
    repeat
      D := dep_004A5D98(P^, Q[(I + 1) mod 4], A, B);
      if D < Result then Result := D;
      Inc(I);
      Inc(P);
    until I = 4;
  end;
end;
end.
