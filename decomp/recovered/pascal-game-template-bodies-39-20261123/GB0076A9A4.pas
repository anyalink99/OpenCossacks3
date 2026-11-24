unit GB0076A9A4;
interface
type
TV0076A9A4 = class;
TP0076A9A4 = class(TObject) constructor Create; end;
TV0076A9A4 = class(TP0076A9A4)
  Pad0: array[0..15] of Byte;
  F14: Integer;
  constructor Create;
end;
implementation
constructor TP0076A9A4.Create;
begin end;
constructor TV0076A9A4.Create;
begin
  F14 := 0;
  inherited Create;
end;
end.
