unit GB0078D9DC;
interface
type
TK = class(TObject)
end;
TX = class(TObject)
  Pad0: array[0..$C-1] of Byte;
  F10: TK;
  procedure dep_0078DBDC;
  destructor Destroy; override;
end;
implementation
procedure TX.dep_0078DBDC; begin end;
destructor TX.Destroy;
begin
  dep_0078DBDC;
  F10.Destroy;
  inherited;
end;
end.
