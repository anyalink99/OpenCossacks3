unit GB007E6DBC;
interface
type
TX = class(TObject)
  F4: TObject;
  procedure dep_007E6E8C;
  destructor Destroy; override;
end;
implementation
procedure TX.dep_007E6E8C; begin end;
destructor TX.Destroy;
begin
  dep_007E6E8C;
  F4.Free;
  inherited;
end;
end.
