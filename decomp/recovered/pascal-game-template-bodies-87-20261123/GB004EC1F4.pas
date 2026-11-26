unit GB004EC1F4;
interface
type
TOSWTexture = class(TObject)
  Pad0: array[0..$D8-5] of Byte;
  FD8: Single;
  function IsStoredNormalMapScale: Boolean;
end;
implementation
function TOSWTexture.IsStoredNormalMapScale: Boolean;
begin
  Result := FD8 <> 0.125;
end;
end.