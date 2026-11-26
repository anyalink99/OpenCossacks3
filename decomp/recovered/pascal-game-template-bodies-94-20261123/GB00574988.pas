unit GB00574988;
interface
type
TK = class(TObject)
end;
TX = class(TObject)
  F4: TK;
  procedure dep_00574A08;
  destructor Destroy; override;
end;
implementation
procedure TX.dep_00574A08; begin end;
destructor TX.Destroy;
begin
  dep_00574A08;
  F4.Destroy;
  inherited;
end;
end.
