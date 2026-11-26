unit GB00546A54;
interface
type
TK = class(TObject)
end;
TX = class(TObject)
  F4: TK;
  procedure dep_00546B10;
  destructor Destroy; override;
end;
implementation
procedure TX.dep_00546B10; begin end;
destructor TX.Destroy;
begin
  dep_00546B10;
  F4.Free;
  inherited;
end;
end.
