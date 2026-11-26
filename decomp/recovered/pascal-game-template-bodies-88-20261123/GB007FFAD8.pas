unit GB007FFAD8;
interface
type
TOSWAtmosphere = class(TObject)
  Pad0: array[0..$C0-5] of Byte;
  FC0: Single;
  function IsStoredOpacity: Boolean;
end;
implementation
function TOSWAtmosphere.IsStoredOpacity: Boolean;
begin
  Result := Abs(FC0 - 2.1) > 0.0001;
end;
end.
