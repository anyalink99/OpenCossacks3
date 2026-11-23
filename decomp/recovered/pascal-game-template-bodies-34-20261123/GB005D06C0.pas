unit GB005D06C0;
interface
type
TV005D06C0 = class;
TV005D06C0 = class(TObject)
  Pad0: array[0..596] of Byte;
  F259: Byte;
  function dep_005D0610: Boolean;
  function sub_005D06C0: Boolean;
end;
implementation
function TV005D06C0.dep_005D0610: Boolean;
begin Result := False; end;
function TV005D06C0.sub_005D06C0: Boolean;
begin
  if (not dep_005D0610) or ((F259 and 2) = 0) then begin
Result := False;
Exit;
end;
  Result := True;
end;
end.
