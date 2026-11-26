unit GB0082B594;
interface
type
TVec3 = record X, Y, Z: Single; end;
TMat = record R0, R1, R2, R3: TVec3; end;
TV = class(TObject)
  Pad0: array[0..$12C-5] of Byte;
  F12C: Single;
  function dep_0082B4D0: TMat;
  procedure sub_0082B594(var R: TMat; A, B, C: Single);
end;
procedure dep_0050EA00(var A, X, Y, Z: TVec3);
function dep_0050F524(const M: TMat): TMat;
function dep_00829FC0(const A, B: TMat): TMat;
implementation
function TV.dep_0082B4D0: TMat; begin end;
procedure dep_0050EA00(var A, X, Y, Z: TVec3); begin end;
function dep_0050F524(const M: TMat): TMat; begin end;
function dep_00829FC0(const A, B: TMat): TMat; begin end;
procedure TV.sub_0082B594(var R: TMat; A, B, C: Single);
var M1, M2, M3: TMat;
begin
  F12C := A;
  M1 := dep_0082B4D0;
  dep_0050EA00(M1.R0, M1.R1, M1.R2, M1.R3);
  F12C := B;
  M2 := dep_0082B4D0;
  M1 := dep_0050F524(M2);
  M1 := dep_00829FC0(M1, M2);
  F12C := C;
  M3 := dep_0082B4D0;
  M1 := dep_0050F524(M3);
  R := dep_00829FC0(M1, M3);
end;
end.
