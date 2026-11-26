unit GB0084FE4C;
interface
type
TP = class(TObject)
  destructor Destroy; override;
end;
TX = class(TP)

  procedure dep_00850060;
  destructor Destroy; override;
end;
implementation
destructor TP.Destroy; begin end;
procedure TX.dep_00850060; begin end;
destructor TX.Destroy;
begin
  dep_00850060;
  inherited Destroy;
end;
end.
