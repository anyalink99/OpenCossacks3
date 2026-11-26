unit GB004F2D18;
interface
type
TV3 = record X, Y, Z: Single; end;
T8 = record A, B: Integer; end;
T16 = record A, B, C, D: Integer; end;
TE = record F0: T8; F8: T16; F18: TV3; F24: TV3; end;
TEA = array[0..0] of TE;
TX = class(TObject)
  Pad: array[0..$18-4-1] of Byte;
  F18: ^TEA;
  F1C: Integer;
  F20: Integer;
  procedure dep_004F2BF4;
  procedure sub_004F2D18(const A, B: TV3; const C: T16; const D: T8);
end;
implementation
procedure TX.dep_004F2BF4; begin end;
procedure TX.sub_004F2D18(const A, B: TV3; const C: T16; const D: T8);
begin
  if F1C = F20 then dep_004F2BF4;
  with F18^[F1C] do
  begin
    F0 := D;
    F8 := C;
    F18 := B;
    F24 := A;
  end;
  Inc(F1C);
end;
end.
