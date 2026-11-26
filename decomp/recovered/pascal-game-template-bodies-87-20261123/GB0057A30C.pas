unit GB0057A30C;
interface
type
TC = class(TObject)
  function dep_004CE900(A: Single): Single;
end;
TOSWSceneViewer = class(TObject)
  Pad0: array[0..$48-5] of Byte;
  F48: Integer;
  F4C: Integer;
  function dep_00579FAC: TC;
  function GetFieldOfView: Single;
end;
implementation
function TC.dep_004CE900(A: Single): Single; begin Result := 0; end;
function TOSWSceneViewer.dep_00579FAC: TC; begin Result := nil; end;
function TOSWSceneViewer.GetFieldOfView: Single;
begin
  if dep_00579FAC = nil then Result := 0
  else if F48 < F4C then Result := dep_00579FAC.dep_004CE900(F48)
  else Result := dep_00579FAC.dep_004CE900(F4C);
end;
end.