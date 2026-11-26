unit GB0071CDD4;
interface
type
TP = class(TObject)
  destructor Destroy; override;
end;
TX = class(TP)

  destructor Destroy; override;
end;
implementation
destructor TP.Destroy; begin end;
destructor TX.Destroy;
begin

  inherited Destroy;
end;
end.
