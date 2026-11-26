unit GB00729EE8;
interface
type
TX = class(TObject)
  F4, F8, FC, F10: Integer;
  F14: TObject;
  destructor Destroy; override;
end;
implementation
destructor TX.Destroy;
begin
  F14.Free;
  inherited;
end;
end.
