unit GB005D3210;
interface
type
TC = class(TObject)
  procedure dep_005D0758(B: Boolean);
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TC;
  function dep_005D3104: Boolean;
  procedure sub_005D3210(B: Boolean);
end;
implementation
procedure TC.dep_005D0758(B: Boolean); begin end;
function TX.dep_005D3104: Boolean; begin Result := False; end;
procedure TX.sub_005D3210(B: Boolean);
begin
  if dep_005D3104 then FC.dep_005D0758(B)
  else FC.dep_005D0758(False);
end;
end.
