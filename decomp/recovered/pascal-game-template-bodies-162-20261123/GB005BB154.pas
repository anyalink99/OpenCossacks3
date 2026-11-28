unit GB005BB154;
interface
type
TQ = class(TObject)
  Pad0: array[0..47] of Byte;
  W34: Word;
end;
TP = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TQ;
  function M: Word;
end;
implementation
function TP.M: Word;
begin
  if F8 <> nil then
    Result := F8.W34
  else
    Result := 0;
end;
end.
