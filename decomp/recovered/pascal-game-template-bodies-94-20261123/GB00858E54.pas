unit GB00858E54;
interface
type
TK = class(TObject)
end;
TX = class(TObject)
  F4: TK;
  procedure dep_008590D4;
  destructor Destroy; override;
end;
implementation
procedure TX.dep_008590D4; begin end;
destructor TX.Destroy;
begin
  dep_008590D4;
  F4.Free;
  inherited;
end;
end.
