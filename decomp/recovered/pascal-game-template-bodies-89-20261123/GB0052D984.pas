//@TX64_InstrStream.Create
unit GB0052D984;
interface
type
TX64_InstrStream = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  constructor Create;
end;
implementation
constructor TX64_InstrStream.Create;
begin
  F10 := 0;
  F14 := 0;
  F18 := 0;
end;
end.
