unit GB005B3DA0;
interface
type
TX = class(TObject)
  F4: Integer;
  F8: array of Byte;
  destructor Destroy; override;
end;
implementation
destructor TX.Destroy;
begin
  F8 := nil;
  inherited Destroy;
end;
end.
