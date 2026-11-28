unit GB00855D78;
interface
type
TQ = class(TObject)
  destructor Destroy; override;
end;
TX = class(TObject)
  Pad0: array[0..$48-5] of Byte;
  F48: TQ;
  procedure M;
end;
implementation
destructor TQ.Destroy; begin end;
procedure TX.M;
begin
  if F48 <> nil then
  begin
    F48.Destroy;
    F48 := nil;
  end;
end;
end.
