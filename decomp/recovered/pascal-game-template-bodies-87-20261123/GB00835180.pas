unit GB00835180;
interface
type
TX = class(TObject)
  F4: Byte;
  procedure dep_008350C4(A: Byte);
  procedure SetV(V: Boolean);
end;
function dep_00514920: TObject;
implementation
function dep_00514920: TObject; begin Result := nil; end;
procedure TX.dep_008350C4(A: Byte); begin end;
procedure TX.SetV(V: Boolean);
begin
  if not V and (dep_00514920 <> nil) then dep_00514920.Free
  else if V then dep_008350C4(F4);
end;
end.
