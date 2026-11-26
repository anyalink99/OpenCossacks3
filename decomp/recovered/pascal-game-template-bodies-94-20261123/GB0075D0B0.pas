unit GB0075D0B0;
interface
type
TP = class(TObject)
  destructor Destroy; override;
end;
TX = class(TP)
  F4: TObject;
  procedure dep_0075D1A0;
  destructor Destroy; override;
end;
implementation
destructor TP.Destroy; begin end;
procedure TX.dep_0075D1A0; begin end;
destructor TX.Destroy;
begin
  dep_0075D1A0;
  F4.Free;
  inherited Destroy;
end;
end.
