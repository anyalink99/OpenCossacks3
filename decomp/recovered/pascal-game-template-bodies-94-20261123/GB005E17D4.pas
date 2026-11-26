unit GB005E17D4;
interface
type
TX = class(TObject)
  F4: TObject;
  procedure dep_005E19B8;
  destructor Destroy; override;
end;
implementation
procedure TX.dep_005E19B8; begin end;
destructor TX.Destroy;
begin
  dep_005E19B8;
  F4.Free;
  inherited;
end;
end.
