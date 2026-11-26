unit GB0082B518;
interface
type
TVec3 = record X, Y, Z: Single; end;
TM = record A, B, C, D: TVec3; end;
TS = class(TObject) public
  FPad: array[0..$127] of Byte; F12C: Integer;
  function dep_0082B4D0: TM;
  procedure sub_0082B518(var R: TM; U, A, B: Integer);
end;
procedure dep_0050EA00(var M, A, B, C: TVec3);
procedure dep_0050F524(var A: TM; const B: TM);
function dep_00829FC0(const A, B: TM): TM;
implementation
function TS.dep_0082B4D0: TM; begin end;
procedure dep_0050EA00(var M, A, B, C: TVec3); begin end;
procedure dep_0050F524(var A: TM; const B: TM); begin end;
function dep_00829FC0(const A, B: TM): TM; begin end;
procedure TS.sub_0082B518(var R: TM; U, A, B: Integer);
var M1, M2: TM;
begin
  F12C := A;
  M1 := dep_0082B4D0;
  F12C := B;
  M2 := dep_0082B4D0;
  dep_0050EA00(M1.A, M1.B, M1.C, M1.D);
  dep_0050F524(M2, M1);
  R := dep_00829FC0(M1, M2);
end;
end.
