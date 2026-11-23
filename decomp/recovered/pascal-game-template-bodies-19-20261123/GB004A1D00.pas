unit GB004A1D00;
interface
type
TV004A1D00 = class;
TP004A1D00 = class(TObject) constructor Create; end;
TV004A1D00 = class(TP004A1D00)
  Pad0: array[0..15] of Byte;
  F14: AnsiString;
  constructor Create(const A: AnsiString);
end;
implementation
constructor TP004A1D00.Create;
begin end;
constructor TV004A1D00.Create(const A: AnsiString);
begin
  F14 := A;
  inherited Create;
end;
end.
