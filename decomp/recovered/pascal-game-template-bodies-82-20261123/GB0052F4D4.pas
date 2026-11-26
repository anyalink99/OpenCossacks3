unit GB0052F4D4;
interface
type
TP0052F4D4 = class(TObject)
  constructor Create(X: Pointer; A, B: Integer);
end;
TX = class(TP0052F4D4)
  constructor Create(X: Pointer; A, B: Integer);
end;
implementation
constructor TP0052F4D4.Create(X: Pointer; A, B: Integer); begin end;
constructor TX.Create(X: Pointer; A, B: Integer);
begin
  inherited Create(X, A, B);
end;
end.
