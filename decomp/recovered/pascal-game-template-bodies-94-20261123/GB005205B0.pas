unit GB005205B0;
interface
type
TP = class(TObject)
  constructor Create(X: Integer; A, B: Integer);
end;
TX = class(TP)
  Pad0: array[0..$1C-5] of Byte;
  F1C: AnsiString;
  constructor Create(X: Integer; A, B: Integer);
end;
implementation
constructor TP.Create(X: Integer; A, B: Integer); begin end;
constructor TX.Create(X: Integer; A, B: Integer);
begin
  inherited Create(X, A, B);
  F1C := '';
end;
end.
