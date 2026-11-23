unit GB005D0650;
interface
type
TV005D0650 = class;
TV005D0650 = class(TObject)
  Pad0: array[0..595] of Byte;
  F258: Byte;
  function dep_005D0610: Boolean;
  function sub_005D0650: Boolean;
end;
implementation
function TV005D0650.dep_005D0610: Boolean;
begin Result := False; end;
function TV005D0650.sub_005D0650: Boolean;
begin
  if (not dep_005D0610) or (F258 <> 1) then begin
Result := False;
Exit;
end;
  Result := True;
end;
end.
