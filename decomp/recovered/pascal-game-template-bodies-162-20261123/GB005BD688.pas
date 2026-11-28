unit GB005BD688;
interface
type
TY = class(TObject)
  destructor Destroy; override;
end;
TX = class(TObject)
  Pad4: array[0..$44-1] of Byte;
  F48: TY;
  procedure M;
end;
implementation
destructor TY.Destroy; begin end;
procedure TX.M;
begin
  if F48 <> nil then F48.Destroy;
  F48 := nil;
end;
end.
