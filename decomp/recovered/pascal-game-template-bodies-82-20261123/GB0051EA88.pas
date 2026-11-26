unit GB0051EA88;
interface
type
TP = class(TObject)
  constructor Create(A, B, C, D, E, F, G: Integer);
end;
TX = class(TP)
  constructor Create(A, B, C: Integer);
end;
implementation
constructor TP.Create(A, B, C, D, E, F, G: Integer); begin end;
constructor TX.Create(A, B, C: Integer);
begin
  inherited Create(A, B, C, 4, 0, 4, 0);
end;
end.
