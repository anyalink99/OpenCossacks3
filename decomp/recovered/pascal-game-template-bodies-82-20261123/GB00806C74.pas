unit GB00806C74;
interface
type
TP00806C74 = class(TObject)
  constructor Create;
end;
TX = class(TP00806C74)
  Pad: array[0..$1C-5] of Byte;
  F1C: Integer;
  F20: Integer;
  F24: Boolean;
  F28: Int64;
  constructor Create;
end;
implementation
constructor TP00806C74.Create; begin end;
constructor TX.Create;
begin
  inherited Create;
  F1C := 0;
  F20 := 0;
  F24 := False;
  F28 := Random($7FFFFFFF);
end;
end.
