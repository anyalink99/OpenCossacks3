unit GB005CF6A4;
interface
type
TX = class(TObject)
  procedure M(var P: TObject);
end;
implementation
procedure TX.M(var P: TObject);
begin
  if P <> nil then P.Destroy;
  P := nil;
end;
end.
