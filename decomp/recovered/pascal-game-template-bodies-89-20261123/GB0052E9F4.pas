//@TX64_LinkerProg.Create
unit GB0052E9F4;
interface
type
TX64_LinkerProg = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  constructor Create(A, B, C: Integer);
end;
implementation
constructor TX64_LinkerProg.Create(A, B, C: Integer);
begin
  F10 := A;
  F14 := B;
  F18 := C;
end;
end.
