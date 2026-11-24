unit GB006CC03C;
interface
type
TV006CC03C = class;
TP006CC03C = class(TObject) constructor Create; end;
TV006CC03C = class(TP006CC03C)
  Pad0: array[0..11] of Byte;
  F10: Byte;
  Pad1: array[0..0] of Byte;
  F12: Byte;
  Pad2: array[0..0] of Byte;
  F14: Byte;
  F15: Byte;
  constructor Create;
end;
implementation
constructor TP006CC03C.Create;
begin end;
constructor TV006CC03C.Create;
begin
  F10 := 1;
  F12 := 1;
  F14 := 1;
  F15 := 0;
  inherited Create;
end;
end.
