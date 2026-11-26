unit GB005D2984;
interface
type
TX = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: Integer;
  F48: Integer;
  Pad1: array[0..$54-$4C-1] of Byte;
  F54: Boolean;
  F55: Boolean;
  F56: Boolean;
  F57: Boolean;
  procedure sub_005D2984(A, B: Integer);
end;
implementation
procedure TX.sub_005D2984(A, B: Integer);
begin
  if F44 <> A then begin
    F44 := A;
    F54 := True;
    F56 := True;
    F57 := True;
  end;
  if F48 <> B then begin
    F48 := B;
    F54 := True;
    F56 := True;
    F57 := True;
  end;
end;
end.
