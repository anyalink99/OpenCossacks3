unit GB005DF578;
interface
type
TX = class(TObject)
  F4: TObject;
  procedure dep_005DF6A0;
  destructor Destroy; override;
end;
implementation
procedure TX.dep_005DF6A0; begin end;
destructor TX.Destroy;
begin
  dep_005DF6A0;
  F4.Free;
  inherited Destroy;
end;
end.
