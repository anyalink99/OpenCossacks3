unit GB00510D6C;
interface
type
TVec3 = record X, Y, Z: Single; end;
procedure dep_0050E24C(var A, B: Pointer; X1, Z1, X2, Z2, X3, Z3, X4, Z4: Single);
function dep_004A2144(X, Y, Z: Single): TVec3;
function dep_004A2504(const A, B: TVec3): TVec3;
procedure dep_004A328C(var V: TVec3);
procedure dep_004A3B9C(var V: TVec3; S: Single);
procedure sub_00510D6C(var A, B: Pointer; A1, A2, A3, A4, A5, A6: Single);
implementation
procedure dep_0050E24C(var A, B: Pointer; X1, Z1, X2, Z2, X3, Z3, X4, Z4: Single); begin end;
function dep_004A2144(X, Y, Z: Single): TVec3; begin end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
procedure dep_004A328C(var V: TVec3); begin end;
procedure dep_004A3B9C(var V: TVec3; S: Single); begin end;
procedure sub_00510D6C(var A, B: Pointer; A1, A2, A3, A4, A5, A6: Single);
var V1, V2, V3, D1, D2: TVec3;
begin
  A := nil;
  B := nil;
  V1 := dep_004A2144(A1, 0, A2);
  V2 := dep_004A2144(A3, 0, A4);
  V3 := dep_004A2144(A5, 0, A6);
  D1 := dep_004A2504(V1, V2);
  D2 := dep_004A2504(V3, V2);
  dep_004A328C(D1);
  dep_004A328C(D2);
  dep_004A3B9C(D1, 1.5707963705062866);
  dep_004A3B9C(D2, 1.5707963705062866);
  dep_0050E24C(A, B, V1.X, V1.Z, V1.X + D1.X, V1.Z + D1.Z, V3.X, V3.Z, V3.X + D2.X, V3.Z + D2.Z);
end;
end.
