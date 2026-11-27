unit GB0086F5C4;
interface
type
TX = class(TObject)
  procedure dep_0086EDB8(N: Integer);
  destructor Destroy; override;
end;
implementation
procedure TX.dep_0086EDB8(N: Integer); begin end;
destructor TX.Destroy;
begin
  dep_0086EDB8(0);
  inherited;
end;
end.
