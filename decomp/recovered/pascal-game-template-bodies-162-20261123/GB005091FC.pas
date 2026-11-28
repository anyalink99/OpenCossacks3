unit GB005091FC;
interface
type
TX = class(TObject)
  procedure D; dynamic;
  procedure M;
end;
implementation
procedure TX.D; begin end;
procedure TX.M;
begin
  repeat
    D;
  until True;
end;
end.
