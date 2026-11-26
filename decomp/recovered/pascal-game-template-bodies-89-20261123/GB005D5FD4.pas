unit GB005D5FD4;
interface
type
TR = class(TObject)
  procedure dep_005D3FB8(P: Pointer; B: Boolean);
end;
TX = class(TObject)
  F4: Integer;
  F8: Pointer;
  FC: Pointer;
  function dep_005D618C(P: Pointer): TR;
  procedure sub_005D5FD4(V: Pointer);
end;
implementation
procedure TR.dep_005D3FB8(P: Pointer; B: Boolean); begin end;
function TX.dep_005D618C(P: Pointer): TR; begin Result := nil; end;
procedure TX.sub_005D5FD4(V: Pointer);
var R: TR;
begin
  FC := V;
  R := dep_005D618C(F8);
  if (R <> nil) and (FC <> nil) then R.dep_005D3FB8(FC, True);
end;
end.
