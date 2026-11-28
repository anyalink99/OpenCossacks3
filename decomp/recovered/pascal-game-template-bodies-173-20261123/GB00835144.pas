unit GB00835144;
// sym: GetSoundInterface
interface
var dep_0056D7B0, dep_00570B24: TClass;
function dep_00514920: TObject;
function GetSoundInterface: Byte;
implementation
function dep_00514920: TObject; begin Result := nil; end;
function GetSoundInterface: Byte;
begin
  if dep_00514920 = nil then begin Result := 0; Exit; end;
  if dep_00514920.ClassType = dep_0056D7B0 then Result := 1
  else if dep_00514920.ClassType = dep_00570B24 then Result := 3
  else Result := 0;
end;
end.
