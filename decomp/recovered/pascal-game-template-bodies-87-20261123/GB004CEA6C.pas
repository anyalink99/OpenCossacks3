unit GB004CEA6C;
interface
type
TOSWCamera = class(TObject)
  Pad0: array[0..$CC-5] of Byte;
  FCC: Single;
  FD0: Single;
  function IsStoredSceneScaleX: Boolean;
end;
implementation
function TOSWCamera.IsStoredSceneScaleX: Boolean;
begin
  Result := (FCC <> 1.0) and (FD0 <> 1.0);
end;
end.