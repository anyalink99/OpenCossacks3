unit GB0052093C;
interface
type
TP = class(TObject)
  constructor Create(X: Integer; A, B: Integer);
end;
TX = class(TP)
  constructor Create(X: Integer; A, B: Integer);
end;
implementation
constructor TP.Create(X: Integer; A, B: Integer); begin end;
constructor TX.Create(X: Integer; A, B: Integer);
begin
  inherited Create(X, A, B);
end;
end.
