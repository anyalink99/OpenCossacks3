unit GB007415A0;
interface
type
TE = 0..15;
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
