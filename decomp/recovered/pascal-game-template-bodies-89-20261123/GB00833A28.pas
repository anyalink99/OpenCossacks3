unit GB00833A28;
interface
function sub_00833A28: Byte;
function dep_00570BE8: Boolean;
function dep_0056D870: Boolean;
implementation
function dep_00570BE8: Boolean; begin Result := False; end;
function dep_0056D870: Boolean; begin Result := False; end;
function sub_00833A28: Byte;
begin
  if dep_00570BE8 then begin Result := 3; Exit; end;
  if dep_0056D870 then Result := 1 else Result := 0;
end;
end.
