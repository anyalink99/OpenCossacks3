unit GB00541FD8;
interface
type
TP = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Single;
  F1C: Single;
  function M: Boolean;
end;
implementation
function TP.M: Boolean;
begin
  Result := F1C <> F18;
end;
end.
