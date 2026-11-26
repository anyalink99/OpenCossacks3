unit GB005761F4;
interface
type
TX = class(TObject)
  F4: TObject;
  procedure dep_00576258;
  destructor Destroy; override;
end;
implementation
procedure TX.dep_00576258; begin end;
destructor TX.Destroy;
begin
  dep_00576258;
  F4.Destroy;
  inherited Destroy;
end;
end.
