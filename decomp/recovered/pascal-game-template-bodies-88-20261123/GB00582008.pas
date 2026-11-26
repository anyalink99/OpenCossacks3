unit GB00582008;
interface
type
TOSWLensFlare = class(TObject)
  Pad0: array[0..$B0-5] of Byte;
  FB0: Single;
  function IsStoredSqueeze: Boolean;
end;
implementation
function TOSWLensFlare.IsStoredSqueeze: Boolean;
begin
  Result := FB0 <> 1;
end;
end.
