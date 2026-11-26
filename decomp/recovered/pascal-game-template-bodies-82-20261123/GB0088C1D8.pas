unit GB0088C1D8;
interface
type
TC0088827C = class(TObject)
end;
TP = class(TObject)
  constructor Create(AOwner: TObject; C: TClass);
end;
TX = class(TP)
  constructor Create(AOwner: TObject);
end;
implementation
constructor TP.Create(AOwner: TObject; C: TClass); begin end;
constructor TX.Create(AOwner: TObject);
begin
  inherited Create(AOwner, TC0088827C);
end;
end.
