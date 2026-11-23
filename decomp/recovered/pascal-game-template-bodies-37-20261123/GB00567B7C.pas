unit GB00567B7C;
interface
type
TV00567B7C = class;
TW00567B7C_1 = class;
TV00567B7C = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: TW00567B7C_1;
  function sub_00567B7C: Integer;
end;
TW00567B7C_1 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: Integer;
end;
implementation
function TV00567B7C.sub_00567B7C: Integer;
begin
  if F1C <> nil then begin
Result := F1C.F14;
Exit;
end;
  Result := 0;
end;
end.
