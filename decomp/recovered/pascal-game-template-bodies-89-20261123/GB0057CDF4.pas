unit GB0057CDF4;
interface
type
TA = class(TObject)
  Pad0: array[0..$38-5] of Byte;
  F38: Integer;
  Pad1: array[0..$4C-$3C-1] of Byte;
  F4C: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TA;
  F34: TA;
  F38: TA;
  F3C: Byte;
  function sub_0057CDF4: Integer;
end;
implementation
function TX.sub_0057CDF4: Integer;
begin
  if F3C = 2 then Result := F30.F38
  else if F3C = 1 then Result := F34.F4C
  else if F3C = 3 then Result := F38.F38
  else Result := 0;
end;
end.
