unit GB00859A3C;
interface
type
TX = class(TObject)
  F4: TObject;
  F8, FC, F10: Integer;
  F14: TObject;
  F18: TObject;
  procedure dep_00859D2C;
  destructor Destroy; override;
end;
implementation
procedure TX.dep_00859D2C; begin end;
destructor TX.Destroy;
begin
  F4.Free;
  dep_00859D2C;
  F14.Free;
  F18.Free;
  inherited;
end;
end.
