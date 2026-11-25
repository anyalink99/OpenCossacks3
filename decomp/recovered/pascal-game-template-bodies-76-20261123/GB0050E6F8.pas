unit GB0050E6F8;
{$G+}
interface
uses GC0050E6F8;
type
PVec3 = ^TVec3;
TQ = array[0..3] of TVec3;
procedure dep_004A21B4(var V: TVec3; const Src: TVec3);
function dep_004A2504(const A, B: TVec3): TVec3;
function dep_004A2338(const A, B: TVec3): TVec3;
procedure dep_004A35D4(var V: TVec3; F: Single);
procedure dep_0050E4D0(A: Pointer; var X, Z: Single; X0, Z0, X2, Z2, X1, Z1, X3, Z3: Single);
procedure sub_0050E6F8(var P: TQ; S: Single);
implementation
procedure dep_004A21B4(var V: TVec3; const Src: TVec3); begin end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
function dep_004A2338(const A, B: TVec3): TVec3; begin end;
procedure dep_004A35D4(var V: TVec3; F: Single); begin end;
procedure dep_0050E4D0(A: Pointer; var X, Z: Single; X0, Z0, X2, Z2, X1, Z1, X3, Z3: Single); begin end;
procedure sub_0050E6F8(var P: TQ; S: Single);
var C, T2: TVec3;
begin

  dep_004A21B4(C, dep_008F4A98);
  dep_0050E4D0(nil, C.X, C.Z, P[0].X, P[0].Z, P[2].X, P[2].Z, P[1].X, P[1].Z, P[3].X, P[3].Z);
  dep_004A21B4(T2, dep_004A2504(P[0], C));
  dep_004A35D4(T2, S / 100 + 1);
  dep_004A21B4(P[0], dep_004A2338(C, T2));
  dep_004A21B4(T2, dep_004A2504(P[1], C));
  dep_004A35D4(T2, S / 100 + 1);
  dep_004A21B4(P[1], dep_004A2338(C, T2));
  dep_004A21B4(T2, dep_004A2504(P[2], C));
  dep_004A35D4(T2, S / 100 + 1);
  dep_004A21B4(P[2], dep_004A2338(C, T2));
  dep_004A21B4(T2, dep_004A2504(P[3], C));
  dep_004A35D4(T2, S / 100 + 1);
  dep_004A21B4(P[3], dep_004A2338(C, T2));
end;
end.
