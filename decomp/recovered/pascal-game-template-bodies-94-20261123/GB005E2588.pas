unit GB005E2588;
interface
type
TK = class(TObject)
end;
TX = class(TObject)
  F4: TK;
  procedure dep_005E26F0;
  destructor Destroy; override;
end;
implementation
procedure TX.dep_005E26F0; begin end;
destructor TX.Destroy;
begin
  dep_005E26F0;
  F4.Free;
  inherited;
end;
end.
