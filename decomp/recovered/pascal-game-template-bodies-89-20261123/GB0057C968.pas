unit GB0057C968;
interface
type
TV = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TObject;
end;
TB = class(TObject)
  Pad0: array[0..$208-5] of Byte;
  F208: TObject;
end;
TX = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TV;
  F34: TB;
  F38: TV;
  F3C: Byte;
  function GetBuffer: TObject;
end;
implementation
function TX.GetBuffer: TObject;
begin
  if F3C = 1 then Result := F34.F208
  else if F3C = 2 then Result := F30.F30
  else if F3C = 3 then Result := F38.F30
  else Result := nil;
end;
end.
