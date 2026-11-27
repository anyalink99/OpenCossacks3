unit GB0072D808;
interface
type
TXTileCover = record
  A: Integer;
  S: AnsiString;
end;
TX = class(TObject)
  F4: Integer;
  F8: array of TXTileCover;
  constructor Create;
end;
implementation
constructor TX.Create;
begin
  inherited Create;
  SetLength(F8, 0);
end;
end.
