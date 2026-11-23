unit GB0043BE80;
interface
type
TV0043BE80 = class;
TV0043BE80 = class(TObject)
  Pad0: array[0..27] of Byte;
  F20: Integer;
  function sub_0043BE80: Integer;
end;
implementation
function TV0043BE80.sub_0043BE80: Integer;
begin
  Result := F20;
end;
end.
