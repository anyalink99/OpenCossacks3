unit GB00510C60;
interface
type
TVec = record X, Y, Z: Single; end;
function dep_004A2144(X, Y, Z: Single): TVec;
function dep_004A27D0(const A, B: TVec; P, Q: Single): TVec;
function dep_004A2504(const A, B: TVec): TVec;
procedure dep_004A328C(var V: TVec);
procedure dep_004A3B9C(var V: TVec; A: Single);
procedure dep_0050E24C(var P0, P1: Single; A, B, C, D, E, F, G, H: Single);
procedure sub_00510C60(var P0, P1: Single; A1, A2, B1, B2, C1, C2: Single);
implementation
function dep_004A2144(X, Y, Z: Single): TVec;
begin end;
function dep_004A27D0(const A, B: TVec; P, Q: Single): TVec;
begin end;
function dep_004A2504(const A, B: TVec): TVec;
begin end;
procedure dep_004A328C(var V: TVec);
begin end;
procedure dep_004A3B9C(var V: TVec; A: Single);
begin end;
procedure dep_0050E24C(var P0, P1: Single; A, B, C, D, E, F, G, H: Single);
begin end;
procedure sub_00510C60(var P0, P1: Single; A1, A2, B1, B2, C1, C2: Single);
var V1, V2, V3, V4, V5, V6, V7: TVec;
begin
  P0 := 0;
  P1 := 0;
  V1 := dep_004A2144(A1, 0, A2);
  V2 := dep_004A2144(B1, 0, B2);
  V3 := dep_004A2144(C1, 0, C2);
  V4 := dep_004A27D0(V1, V2, 0.5, 0.5);
  V5 := dep_004A27D0(V1, V3, 0.5, 0.5);
  V6 := dep_004A2504(V2, V1);
  V7 := dep_004A2504(V3, V1);
  dep_004A328C(V6);
  dep_004A328C(V7);
  dep_004A3B9C(V6, Pi / 2);
  dep_004A3B9C(V7, Pi / 2);
  dep_0050E24C(P0, P1, V4.X, V4.Z, V4.X + V6.X, V4.Z + V6.Z, V5.X, V5.Z, V5.X + V7.X, V5.Z + V7.Z);
end;
end.
