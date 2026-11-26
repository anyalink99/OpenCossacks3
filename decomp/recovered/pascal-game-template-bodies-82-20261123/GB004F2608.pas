unit GB004F2608;
interface
type
TP = class(TObject)
  constructor Create(AOwner: TObject; C: TClass);
end;
TX = class(TP)
  constructor Create(AOwner: TObject);
end;
var dep_004E88F0: TClass;
implementation
constructor TP.Create(AOwner: TObject; C: TClass); begin end;
constructor TX.Create(AOwner: TObject);
begin
  inherited Create(AOwner, dep_004E88F0);
end;
end.
