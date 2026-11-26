unit GB004C1BE8;
interface
type
TK = class(TObject)
end;
TX = class(TObject)
  F4: TK;
  destructor Destroy; override;
end;
implementation
destructor TX.Destroy;
begin
  F4.Free;
  inherited;
end;
end.
