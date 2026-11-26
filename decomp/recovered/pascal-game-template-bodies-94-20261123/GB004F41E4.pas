unit GB004F41E4;
interface
type
TX = class(TObject)
  procedure dep_004F4248;
  destructor Destroy; override;
end;
implementation
procedure TX.dep_004F4248; begin end;
destructor TX.Destroy;
begin
  dep_004F4248;
  inherited;
end;
end.
