unit GB005725CC;
interface
type
TX = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: Int64;
  F38: Int64;
  Pad1: array[0..$335-$40-1] of Byte;
  F335: Boolean;
  function sub_005725CC: Boolean;
end;
implementation
function TX.sub_005725CC: Boolean;
begin
  Result := F335 or (F30 = F38);
end;
end.
