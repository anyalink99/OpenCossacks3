unit GB004ED258;
interface
type
TP = class(TObject)
  Pad0: array[0..26] of Byte;
  F1F: Byte;
  function M: Boolean;
end;
implementation
function TP.M: Boolean;
begin
  Result := F1F in [9..11];
end;
end.
