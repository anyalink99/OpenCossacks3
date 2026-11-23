unit GB005D0684;
interface
type
TV005D0684 = class;
TV005D0684 = class(TObject)
  Pad0: array[0..596] of Byte;
  F259: Byte;
  function dep_005D0610: Boolean;
  function sub_005D0684: Boolean;
end;
implementation
function TV005D0684.dep_005D0610: Boolean;
begin Result := False; end;
function TV005D0684.sub_005D0684: Boolean;
begin
  if (not dep_005D0610) or ((F259 and 1) = 0) then begin
Result := False;
Exit;
end;
  Result := True;
end;
end.
