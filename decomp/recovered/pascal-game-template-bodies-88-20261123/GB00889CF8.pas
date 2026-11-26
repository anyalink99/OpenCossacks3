unit GB00889CF8;
interface
type
TOSWParticleFXRenderer = class(TObject)
  Pad0: array[0..$B8-5] of Byte;
  FB8: Single;
  function IsStoredZMaxDistance: Boolean;
end;
implementation
function TOSWParticleFXRenderer.IsStoredZMaxDistance: Boolean;
begin
  Result := FB8 <> 0;
end;
end.
