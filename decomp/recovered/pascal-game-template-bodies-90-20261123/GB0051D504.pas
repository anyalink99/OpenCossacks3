unit GB0051D504;
interface
type
TY = class(TObject)
  Pad0: Integer;
  F8: TY;
end;
TX = class(TObject)
  Pad0: array[0..$64-5] of Byte;
  F64: TY;
  F68: TY;
  function M: TY;
end;
implementation
function TX.M: TY;
begin
  if F68 <> F64 then F68 := F68.F8;
  Result := F68;
end;
end.
