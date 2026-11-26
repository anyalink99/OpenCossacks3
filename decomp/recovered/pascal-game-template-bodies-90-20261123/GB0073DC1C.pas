unit GB0073DC1C;
interface
type
TE = 0..31;
TS = set of TE;
TX = class(TObject)
  Pad0: Integer;
  F8: TS;
  function M(V: TE): Boolean;
end;
implementation
function TX.M(V: TE): Boolean;
begin
  if V in F8 then Result := True else Result := False;
end;
end.
