unit GB00866184;
interface
type
TX = class(TObject)
  procedure dep_00866AB0;
  destructor Destroy; override;
end;
implementation
procedure TX.dep_00866AB0; begin end;
destructor TX.Destroy;
begin
  dep_00866AB0;
  inherited Destroy;
end;
end.
