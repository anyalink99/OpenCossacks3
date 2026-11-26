unit GB0076072C;
{$G+}
interface
uses GC0076072C;
type
TC0075E9E4 = class(TObject) end;
TP = class(TObject)
  constructor Create(C: TClass);
end;
TX = class(TP)
  Pad0: array[0..$18-5] of Byte;
  F18: Boolean;
  F1C: Single;
  F20: Single;
  F24: Single;
  F28: Single;
  F2C: Single;
  F30: Single;
  F34: Single;
  F38: Single;
  F3C: Single;
  F40: Single;
  F44: Single;
  F48: Double;
  constructor Create;
end;
implementation
constructor TP.Create(C: TClass); begin end;
constructor TX.Create;
begin
  inherited Create(TC0075E9E4);
  F18 := False;
  F1C := 0;
  F20 := 0;
  F24 := 0;
  F28 := 0;
  F2C := 0;
  F30 := 0;
  F34 := 0;
  F38 := 0;
  F3C := 0;
  F40 := 0;
  F44 := 0;
  F48 := 0;
  dep_008F4D4C := Self;
end;
end.
