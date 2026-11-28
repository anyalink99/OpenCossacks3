unit GB00858E04;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TP = class(TObject)
  Pad0: array[0..3] of Byte;
  FV: TVec4;
  function M: TVec4;
end;
implementation
function TP.M: TVec4;
begin
  Result := FV;
end;
end.
