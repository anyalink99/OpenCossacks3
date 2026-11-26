unit GB005707AC;
//SYM sub_005707AC
interface
var
  dep_008F6F78: Boolean;
  dep_008F6F7C: Boolean;
  dep_008F6F80: Boolean;
  dep_008F6F84: Boolean;
  dep_008F6F88: Boolean;
function dep_0056FC14: Boolean;
function dep_005700B8: Boolean;
function dep_00570228: Boolean;
function dep_00570318: Boolean;
function dep_005706A0: Boolean;
function sub_005707AC: Boolean;
implementation
function dep_0056FC14: Boolean; begin Result := False; end;
function dep_005700B8: Boolean; begin Result := False; end;
function dep_00570228: Boolean; begin Result := False; end;
function dep_00570318: Boolean; begin Result := False; end;
function dep_005706A0: Boolean; begin Result := False; end;
function sub_005707AC: Boolean;
begin
  Result := ((not dep_008F6F78) or dep_0056FC14) and ((not dep_008F6F7C) or dep_005700B8) and
    ((not dep_008F6F80) or dep_00570228) and ((not dep_008F6F84) or dep_00570318) and
    ((not dep_008F6F88) or dep_005706A0);
end;
end.
