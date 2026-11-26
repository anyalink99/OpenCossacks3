unit GB005D29B0;
//SYM TX.sub_005D29B0
interface
type
TX = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: Integer;
  F50: Integer;
  F54: Byte;
  F55: Boolean;
  procedure sub_005D29B0(A, B: Integer);
end;
implementation
procedure TX.sub_005D29B0(A, B: Integer);
begin
  if A <> F4C then begin
    F4C := A;
    F55 := True;
  end;
  if B <> F50 then begin
    F50 := B;
    F55 := True;
  end;
end;
end.
