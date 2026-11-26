unit GB005D5FA0;
interface
type
TX = class(TObject)
  F4: TObject;
  procedure dep_005D6044;
  destructor Destroy; override;
end;
implementation
procedure TX.dep_005D6044; begin end;
destructor TX.Destroy;
begin
  dep_005D6044;
  F4.Free;
  inherited Destroy;
end;
end.
