unit GB008D1C20;
interface
type
TX = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: Integer;
  F34: Integer;
  F38: Integer;
  F3C: Integer;
  F40: Boolean;
  constructor Create;
end;
implementation
constructor TX.Create;
begin
  F30 := 320;
  F34 := 200;
  F38 := 0;
  F3C := 0;
  F40 := False;
end;
end.
