unit GB00575D54;
interface
type
TP = class(TObject)
  destructor Destroy; override;
end;
TX = class(TP)
  F4: TObject;
  F8: TObject;
  FC: TObject;
  destructor Destroy; override;
end;
implementation
destructor TP.Destroy; begin end;
destructor TX.Destroy;
begin
  F4.Free;
  F8.Free;
  FC.Free;
  inherited Destroy;
end;
end.
