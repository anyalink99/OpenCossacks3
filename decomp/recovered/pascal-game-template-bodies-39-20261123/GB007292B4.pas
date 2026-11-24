unit GB007292B4;
interface
type
TV007292B4 = class;
TP007292B4 = class(TObject) constructor Create; end;
TV007292B4 = class(TP007292B4)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  F10: AnsiString;
  F14: Integer;
  F18: Single;
  constructor Create;
end;
implementation
constructor TP007292B4.Create;
begin end;
constructor TV007292B4.Create;
begin
  inherited Create;
  FC := 0;
  F10 := '';
  F14 := 0;
  F18 := 0;
end;
end.
