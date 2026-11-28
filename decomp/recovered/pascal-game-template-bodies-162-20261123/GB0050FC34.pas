unit GB0050FC34;
interface
type
TR8 = record A, B: Integer; end;
procedure M(var D: TR8; const S: TR8);
implementation
procedure M(var D: TR8; const S: TR8);
begin
  D := S;
end;
end.
