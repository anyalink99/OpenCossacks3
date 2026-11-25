unit GB0082B65C;
interface
type
TVec3 = record X, Y, Z: Single; end;
TMat = record V0, V1, V2, V3: TVec3; end;
TV0082B65C = class(TObject)
  Pad0: array[0..$12C-5] of Byte;
  F12C: Single;
  procedure dep_0082B4D0(var M: TMat);
  procedure sub_0082B65C(var R: TMat; A, B, C, D: Single);
end;
procedure dep_0050EA00(var A, B, C, D: TVec3);
procedure dep_0050F524(var A: TMat; const B: TMat);
function dep_00829FC0(const A, B: TMat): TMat;
implementation
procedure TV0082B65C.dep_0082B4D0(var M: TMat); begin end;
procedure dep_0050EA00(var A, B, C, D: TVec3); begin end;
procedure dep_0050F524(var A: TMat; const B: TMat); begin end;
function dep_00829FC0(const A, B: TMat): TMat; begin Result.V0.X := 0; end;
procedure TV0082B65C.sub_0082B65C(var R: TMat; A, B, C, D: Single);
var L, M1, M2: TMat;
begin
  F12C := A;
  dep_0082B4D0(L);
  dep_0050EA00(L.V0, L.V1, L.V2, L.V3);
  F12C := B;
  dep_0082B4D0(M1);
  dep_0050F524(M1, L);
  L := dep_00829FC0(L, M1);
  F12C := C;
  dep_0082B4D0(M1);
  dep_0050F524(M1, L);
  L := dep_00829FC0(L, M1);
  F12C := D;
  dep_0082B4D0(M2);
  dep_0050F524(M2, L);
  R := dep_00829FC0(L, M2);
end;
end.
