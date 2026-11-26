unit GB0057CD90;
interface
type
TV = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: Integer;
end;
TB = class(TObject)
  Pad0: array[0..$48-5] of Byte;
  F48: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TV;
  F34: TB;
  F38: TV;
  F3C: Byte;
  function GetWidth: Integer;
end;
implementation
function TX.GetWidth: Integer;
begin
  if F3C = 2 then Result := F30.F34
  else if F3C = 1 then Result := F34.F48
  else if F3C = 3 then Result := F38.F34
  else Result := 0;
end;
end.
