unit GB005DEEA0;
interface
type
TX = class(TObject)
  F4: TObject;
  procedure dep_005DEF4C;
  destructor Destroy; override;
end;
implementation
procedure TX.dep_005DEF4C; begin end;
destructor TX.Destroy;
begin
  dep_005DEF4C;
  F4.Destroy;
  inherited;
end;
end.
