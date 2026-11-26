unit GB004EF1DC;
interface
type
TY = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: Pointer;
end;
TX = class(TObject)
  Pad0: array[0..$24-5] of Byte;
  F24: Pointer;
  Pad1: array[0..$38-$28-1] of Byte;
  F38: TY;
  function GetTextureLibrary: Pointer;
end;
implementation
function TX.GetTextureLibrary: Pointer;
begin
  Result := F24;
  if Result = nil then
    if F38 <> nil then Result := F38.F50;
end;
end.
