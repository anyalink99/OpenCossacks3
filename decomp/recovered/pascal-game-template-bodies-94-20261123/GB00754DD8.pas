unit GB00754DD8;
interface
type
TX = class(TObject)
  F4: Integer;
  F8: TObject;
  FC: TObject;
  F10: TObject;
  procedure dep_00754F54;
  destructor Destroy; override;
end;
implementation
procedure TX.dep_00754F54; begin end;
destructor TX.Destroy;
begin
  dep_00754F54;
  F10.Free;
  FC.Free;
  F8.Free;
  inherited Destroy;
end;
end.
