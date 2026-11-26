unit GB005DDF24;
interface
type
TX = class(TObject)
  F4: TObject;
  procedure dep_005DE0C4;
  destructor Destroy; override;
end;
implementation
procedure TX.dep_005DE0C4; begin end;
destructor TX.Destroy;
begin
  dep_005DE0C4;
  F4.Destroy;
  inherited Destroy;
end;
end.
