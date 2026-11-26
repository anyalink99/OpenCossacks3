unit GB004F8010;
interface
type
TY = class(TObject)
  Pad0: Integer;
  F8: Pointer;
end;
TX = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: TY;
  F18: TY;
  Pad1: Integer;
  F20: Boolean;
  function M: Pointer;
end;
implementation
function TX.M: Pointer;
begin
  if not F20 then Result := F14.F8 else Result := F18.F8;
end;
end.
