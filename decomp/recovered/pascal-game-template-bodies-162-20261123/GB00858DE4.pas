unit GB00858DE4;
interface
type
TP = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Single;
  function M: Single;
end;
implementation
function TP.M: Single;
begin
  Result := F8;
end;
end.
