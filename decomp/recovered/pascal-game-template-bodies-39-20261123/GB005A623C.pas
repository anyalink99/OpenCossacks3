unit GB005A623C;
interface
type
TV005A623C = class;
TP005A623C = class(TObject) constructor Create; end;
TV005A623C = class(TP005A623C)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  F10: AnsiString;
  F14: AnsiString;
  F18: AnsiString;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
  constructor Create;
end;
implementation
constructor TP005A623C.Create;
begin end;
constructor TV005A623C.Create;
begin
  inherited Create;
  FC := 0;
  F10 := '<noname>';
  F14 := '';
  F18 := '';
  F1C := 0;
  F20 := 0;
  F24 := 0;
end;
end.
