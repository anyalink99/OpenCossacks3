unit GB00835228;
interface
type
TS = class(TObject)
  F4: Integer;
  F8: Single;
end;
TXSoundManager = class(TObject)
  function GetMasterVolume: Single;
end;
function dep_00514920: TS;
implementation
function dep_00514920: TS; begin Result := nil; end;
function TXSoundManager.GetMasterVolume: Single;
begin
  if dep_00514920 <> nil then Result := dep_00514920.F8 else Result := 0;
end;
end.