unit GB005D31C0;
interface
type
TA = class(TObject)
  procedure dep_005D071C(V: Boolean);
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TA;
  function dep_005D3104: Boolean;
  procedure SetSSAOEnabled(Value: Boolean);
end;
implementation
procedure TA.dep_005D071C(V: Boolean); begin end;
function TX.dep_005D3104: Boolean; begin Result := False; end;
procedure TX.SetSSAOEnabled(Value: Boolean);
begin
  if dep_005D3104 then FC.dep_005D071C(Value)
  else FC.dep_005D071C(False);
end;
end.
