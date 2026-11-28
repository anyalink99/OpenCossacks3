unit GB00728200;
interface
type
TX = class(TObject)
  function dep_007281BC: Single;
  procedure M(I: Integer);
end;
procedure dep_004A698C(S: Single);
implementation
function TX.dep_007281BC: Single; begin Result := 0; end;
procedure dep_004A698C(S: Single); begin end;
procedure TX.M(I: Integer);
begin
  dep_004A698C(dep_007281BC * I);
end;
end.
