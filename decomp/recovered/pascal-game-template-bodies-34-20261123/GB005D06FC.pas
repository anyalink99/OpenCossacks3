unit GB005D06FC;
interface
type
TV005D06FC = class;
TV005D06FC = class(TObject)
  Pad0: array[0..596] of Byte;
  F259: Byte;
  function dep_005D0610: Boolean;
  function sub_005D06FC: Boolean;
end;
implementation
function TV005D06FC.dep_005D0610: Boolean;
begin Result := False; end;
function TV005D06FC.sub_005D06FC: Boolean;
begin
  if (not dep_005D0610) or ((F259 and 4) = 0) then begin
Result := False;
Exit;
end;
  Result := True;
end;
end.
